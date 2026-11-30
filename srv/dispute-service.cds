using { ZFI_OPEN_ITEMS_SRV as items } from './external/ZFI_OPEN_ITEMS_SRV';

@path: 'disputes'
service DisputeService {

  @readonly
  entity CustomerInvoices as projection on items.OpenItems
    actions {
      action raiseDispute(
        reason         : String(100),
        disputedAmount : Decimal(15, 2),
        comment        : String(500)
      ) returns String;

      action setPromiseToPay(
        promisedDate : Date,
        comment      : String(500)
      ) returns String;
    };
}