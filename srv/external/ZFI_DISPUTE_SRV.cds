/* checksum : 736f8fe3c2e083d1bf89b7aa7b0da8b9 */
@cds.external : true
service ZFI_DISPUTE_SRV {
  @cds.external : true
  @cds.persistence.skip : true
  entity Disputes {
    key CaseNo : String(10) not null;
    InvoiceNo : String(10);
    CompanyCode : String(4);
    Customer : String(10);
    Type : String(20);
    Reason : String(100);
    DisputedAmount : Decimal(15, 2);
    PromisedDate : Date;
    Comment : String(500);
    @odata.Precision : 7
    @odata.Type : 'Edm.DateTimeOffset'
    CreatedAt : Timestamp;
  };
};

