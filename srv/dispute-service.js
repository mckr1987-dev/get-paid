import cds from '@sap/cds';
import { callS4, fromS4 } from './lib/s4.js';
const LOG = cds.log('disputes');

export default class DisputeService extends cds.ApplicationService {
  async init() {
    const items = await cds.connect.to('ZFI_OPEN_ITEMS_SRV');
    const s4disputes = await cds.connect.to('ZFI_DISPUTE_SRV');
    const { CustomerInvoices } = this.entities;

    // 1. Only open invoices, forwarded to S/4
    this.before('READ', CustomerInvoices, req => {
      req.query.where({ IsCleared: false });
    });
    this.on('READ', CustomerInvoices, req => fromS4(items, req));

    // Shared: create a dispute or promise in S/4 for the invoice the action was called on
    async function createInS4(req, type, extra) {
      const { InvoiceNo, CompanyCode } = req.params[0];

      const inv = await callS4(req, 'load invoice', () => items.run(
        SELECT.one.from(items.entities.OpenItems).where({ InvoiceNo, CompanyCode })
      ));
      if (!inv) return req.reject(404, `Invoice ${InvoiceNo} was not found in S/4.`);
      if (inv.Level) return req.reject(409, `Invoice ${InvoiceNo} is already on hold (level ${inv.Level}).`);

      const created = await callS4(req, 'create case', () => s4disputes.run(
        INSERT.into(s4disputes.entities.Disputes).entries({
          InvoiceNo, CompanyCode, Customer: inv.Customer, Type: type, ...extra
        })
      ));
      LOG.info(`${type} ${created.CaseNo} created for invoice ${InvoiceNo}`);
      return `${type === 'PROMISE' ? 'Promise to pay' : 'Dispute'} ${created.CaseNo} recorded in S/4.`;
    }

    // 2. and 3. The two actions
    this.on('raiseDispute', CustomerInvoices, req => createInS4(req, 'DISPUTE', {
      Reason: req.data.reason, DisputedAmount: req.data.disputedAmount, Comment: req.data.comment
    }));
    this.on('setPromiseToPay', CustomerInvoices, req => createInS4(req, 'PROMISE', {
      PromisedDate: req.data.promisedDate, Comment: req.data.comment
    }));

    return super.init();
  }
}