table 50112 "Sendcloud Setup"
{
  Caption = 'Sendcloud Setup';
  DataClassification = CustomerContent;
  
  fields
  {
    field(1; "Primary Key"; Code[10]) { Caption = 'Primary Key'; }
    field(2; "Shipment Nos."; Code[20]) { Caption = 'Shipment Nos.'; TableRelation = "No. Series"; }
    field(3; "Parcel Nos."; Code[20]) { Caption = 'Parcel Nos.'; TableRelation = "No. Series"; }
  }
  
  keys
  {
    key(PK; "Primary Key")
    {
      Clustered = true;
    }
  }  
}