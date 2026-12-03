import cds from '@sap/cds';
import { today } from './lib/due.js';
const LOG = cds.log('job');

export default class JobService extends cds.ApplicationService {
  async init() {
    const { ReminderLog } = cds.entities('reminder');

    this.on('logReminder', async req => {
      const d = req.data;
      if (!d.invoiceNo || !d.companyCode) {
        return req.reject(400, 'invoiceNo and companyCode are required.');
      }
      if (!['SENT', 'FAILED'].includes(d.status)) {
        return req.reject(400, 'status must be SENT or FAILED.');
      }

      await INSERT.into(ReminderLog).entries({
        invoiceNo: d.invoiceNo, companyCode: d.companyCode, customer: d.customer,
        sentTo: d.sentTo, language: d.language, subject: d.subject,
        status: d.status, message: d.message, sentOn: today()
      });
      LOG.info(`Job reminder ${d.status} logged for invoice ${d.invoiceNo}`);
      return `Logged ${d.status} for invoice ${d.invoiceNo}`;
    });

    this.on('remindedToday', async () => {
      const rows = await SELECT.from(ReminderLog).columns('invoiceNo')
        .where({ status: 'SENT', sentOn: today() });
      return rows.map(r => r.invoiceNo);
    });

    return super.init();
  }
}