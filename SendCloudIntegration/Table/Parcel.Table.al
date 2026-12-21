table 50100 Parcel
{
  Caption = 'Parcel';
  DataClassification = CustomerContent;
  LookupPageId = "Parcel List";
  DrillDownPageId = "Parcel List";
  
  fields
  {
    field(1; "No."; Code[20])
    {
      Caption = 'No.';
    }
    field(2; "Sales Shipment No."; Code[20])
    {
      Caption = 'Sales Shipment No.';
      TableRelation = "Sales Shipment Header"."No.";
    }
    field(3; "Shipping Agent Code"; Code[10])
    {
      Caption = 'Shipping agent code';
      TableRelation = "Shipping Agent".Code;
    }
    field(4; "Shipping Agent Service Code"; Code[10])
    {
      Caption = 'Shipping agent service code';
      TableRelation = "Shipping Agent Services".Code;
    }
    field(5; "Tracking Number"; Text[50])
    {
      Caption = 'Tracking Number';
    }
    field(6; "Tracking URL"; Text[250])
    {
      Caption = 'Tracking Url';
      ExtendedDatatype = URL;
    }
    field(7; Weight; Decimal)
    {
      Caption = 'Weight (kg)';
      DecimalPlaces = 0 : 3;
      MinValue = 0;
    }
    field(8; Length; Decimal)
    {
      Caption = 'Length (cm)';
      DecimalPlaces = 0 : 2;
      MinValue = 0;
    }
    field(9; Width; Decimal)
    {
      Caption = 'Width (cm)';
      DecimalPlaces = 0 : 2;
      MinValue = 0;
    }
    field(10; Height; Decimal)
    {
      Caption = 'Height (cm)';
      DecimalPlaces = 0 : 2;
      MinValue = 0;
    }
    field(11; Status; Enum "Parcel Status")
    {
      Caption = 'Status';
      Editable = false;
    }
    field(12; "Creation Date"; DateTime)
    {
      Caption = 'Creation date';
      Editable = false;
    }
    field(13; "Shipped Date"; DateTime)
    {
      Caption = 'Shipped date';
      Editable = false;
    }
    field(14; "Delivered Date"; DateTime)
    {
      Caption = 'Shipped date';
      Editable = false;
    }
    field(15; "Ship-to Name"; Text[100])
    {
      Caption = 'Ship-tp name';
    }
    field(16; "Ship-to Address"; Text[100])
    {
      Caption = 'Ship-to address';
    }
    field(17; "Ship-to City"; Text[30])
    {
      Caption = 'Ship-to city';
    }
    field(18; "Ship-to Post Code"; Code[20])
    {
      Caption = 'Ship-to post code';
    }
    field(19; "Ship-to Country/Region Code"; Code[10])
    {
      Caption = 'Ship-to country / region';
      TableRelation = "Country/Region".Code;
    }
    field(20; "External ID"; Text[50])
    {
      Caption = 'External ID';
      Editable = false;
    }
    field(21; "Sendcloud Shipment No."; Code[20])
    {
      Caption = 'Sendcloud Shipment No.';
      TableRelation = "Sendcloud Shipment"."No.";
      Editable = false; 
    }

  }
  
  keys
  {
    key(PK; "No.") { Clustered = true; }
    key(SalesShipment; "Sales Shipment No.") { }
    key(Shipment; "Sendcloud Shipment No.") { }
    key(Tracking; "Tracking Number") { }
  }
  
  
  trigger OnInsert()
  var
    SendcloudSetup: Record "Sendcloud Setup";
    NoSeries: Codeunit "No. Series";
  begin
    if "No." = '' then begin
      SendcloudSetup.Get();
      SendcloudSetup.TestField("Parcel Nos.");
      "No." := NoSeries.GetNextNo(SendcloudSetup."Parcel Nos.", WorkDate(), true)
    end;

    "Creation Date" := CurrentDateTime();
  end;
  
  trigger OnDelete()
  begin
    if "Sendcloud Shipment No." <> '' then
      Error ('Le colis %1 est rattaché à l''expédition %2. Retirez-le avant de le supprimer.', "No.", "Sendcloud Shipment No.")
  end;  
}