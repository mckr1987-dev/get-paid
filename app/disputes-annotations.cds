using DisputeService as srv from '../srv/dispute-service';

annotate srv.CustomerInvoices with {
  InvoiceNo   @title: 'Invoice';
  CompanyCode @title: 'Company code';
  Customer    @title: 'Customer';
  ContractNo  @title: 'Contract';
  Amount      @title: 'Amount'  @Measures.ISOCurrency: Currency;
  Currency    @title: 'Currency';
  NetDueDate  @title: 'Net due date';
  Level       @title: 'Hold level';
  HoldUntil   @title: 'Hold until';
  IsCleared   @UI.Hidden;
};

annotate srv.CustomerInvoices with @(
  // The agent must enter a customer before anything is loaded
  Capabilities.FilterRestrictions.RequiredProperties: [ Customer ],
  Capabilities.SearchRestrictions.Searchable: false,

  UI.HeaderInfo: {
    TypeName      : 'Invoice',
    TypeNamePlural: 'Customer invoices',
    Title         : { Value: InvoiceNo },
    Description   : { Value: Customer }
  },

  UI.SelectionFields: [ Customer, CompanyCode ],

  UI.LineItem: [
    { Value: InvoiceNo },
    { Value: ContractNo },
    { Value: Amount },
    { Value: NetDueDate },
    { Value: Level },
    { Value: HoldUntil },
    { $Type: 'UI.DataFieldForAction', Action: 'DisputeService.raiseDispute',    Label: 'Raise dispute' },
    { $Type: 'UI.DataFieldForAction', Action: 'DisputeService.setPromiseToPay', Label: 'Promise to pay' }
  ]
);

annotate srv.CustomerInvoices actions {
  raiseDispute (
    reason         @title: 'Reason',
    disputedAmount @title: 'Disputed amount',
    comment        @title: 'Comment' @UI.MultiLineText
  );
  setPromiseToPay (
    promisedDate @title: 'Promised payment date',
    comment      @title: 'Comment' @UI.MultiLineText
  );
};