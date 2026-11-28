/* checksum : c8c897140953f4cd3389e737af0c3e8e */
@cds.external : true
service ZFI_OPEN_ITEMS_SRV {
  @cds.external : true
  @cds.persistence.skip : true
  @Capabilities.DeleteRestrictions.Deletable : false
  @Capabilities.InsertRestrictions.Insertable : false
  @Capabilities.UpdateRestrictions.Updatable : false
  entity OpenItems {
    key InvoiceNo : String(10) not null;
    key CompanyCode : String(4) not null;
    Customer : String(10);
    ContractNo : String(20);
    Amount : Decimal(15, 2);
    Currency : String(3);
    NetDueDate : Date;
    IsCleared : Boolean;
    @Validation.AllowedValues : [
      {
        $Type: 'Validation.AllowedValue',
        @Core.SymbolicName: 'None',
        Value: {  }
      },
      {
        $Type: 'Validation.AllowedValue',
        @Core.SymbolicName: 'Disputed',
        Value: 'D'
      },
      {
        $Type: 'Validation.AllowedValue',
        @Core.SymbolicName: 'PromiseToPay',
        Value: 'P'
      },
      {
        $Type: 'Validation.AllowedValue',
        @Core.SymbolicName: 'CargoLock',
        Value: 'CG'
      },
      {
        $Type: 'Validation.AllowedValue',
        @Core.SymbolicName: 'CreditLock',
        Value: 'CR'
      },
      {
        $Type: 'Validation.AllowedValue',
        @Core.SymbolicName: 'DunningLock',
        Value: 'L'
      }
    ]
    Level : String(2) default '';
    HoldUntil : Date;
  };
};

