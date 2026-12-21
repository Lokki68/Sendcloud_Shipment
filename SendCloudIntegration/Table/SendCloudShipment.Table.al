table 50101 "Sendcloud Shipment"
{
  Caption = 'Sendcloud Shipment';
  DataClassification = CustomerContent;
  LookupPageId = "Sendcloud Shipment List";
  DrillDownPageId = "Sendcloud Shipment List";
  
  fields
  {
    field(1; "No."; Code[20])
    {
      Caption = 'No.';
      
    }
    field(2; "Sendcloud Shipment ID"; Text[50])
    {
      Caption = 'Sendcloud Shipment ID';
      Editable = false;
      
    }
    field(3; "Sales Shipment No."; Code[20])
    {
      Caption = 'Sales shipment No.';
      TableRelation = "Sales Shipment Header"."No.";
      
    }
    field(4; "Customer No."; Code[20])
    {
      Caption = 'Customer No.';
      TableRelation = Customer."No.";
      
    }
    field(5; "Ship-to Name"; Text[100])
    {
      Caption = 'Ship-to name';
      
    }
    field(6; "Ship-to Address"; Text[100])
    {
      Caption = 'Ship-to address';
      
    }
    field(7; "Ship-to City"; Text[30])
    {
      Caption = 'Ship-to city';
      
    }
    field(8; "Ship-to Post Code"; Code[20])
    {
      Caption = 'Ship-to post code';
      
    }
    field(9; "Ship-to Country/Region Code"; Code[10])
    {
      Caption = 'Ship-to country / region code';
      TableRelation = "Country/Region".Code;
    }
    field(10; Status; Enum "SendCloud Shipment Status")
    {
      Caption = 'Status';
      Editable = false;
    }
    field(11; "Creation Date"; DateTime)
    {
      Caption = 'Creation date';
      Editable = false;
    }
    field(12; "Last Status Update"; DateTime)
    {
      Caption = 'Last status update';
      Editable = false;
    }
    field(13; "Last Error Message"; Text[50])
    {
      Caption = 'Last error message';
      Editable = false;
    }
    field(14; "Parcel Count"; Integer)
    {
      Caption = 'Parcel count';
      FieldClass = FlowField;
      CalcFormula = count("Parcel" where("Sendcloud Shipment No." = field("No.")));
      Editable = false;
    }
    field(15; "Total Weight"; Decimal)
    {
      Caption = 'Total weight (kg)';
      FieldClass = FlowField;
      CalcFormula = sum("Parcel".Weight where("Sendcloud Shipment No." = field("No.")));
      DecimalPlaces = 0 : 3;
      Editable = false;
    }
  }
  
  keys
  {
    key(PK; "No."){ Clustered = true; }
    key(Status; Status) {}
  }
  

  trigger OnInsert()
  var
    SendcloudSetup: Record "Sendcloud Setup";
    NoSeries: Codeunit "No. Series";
  begin
    if "No." = '' then begin
      SendcloudSetup.Get();
      SendcloudSetup.TestField("Shipment Nos.");
      "No." := NoSeries.GetNextNo(SendcloudSetup."Shipment Nos.", WorkDate(), true)
    end;

    "Creation Date" := CurrentDateTime();
    "Last Status Update" := CurrentDateTime();
  end;
  
  trigger OnDelete()
  var
    SendcloudShipmentMgt: Codeunit "Sendcloud Shipment Mgt.";
  begin
    if Status in [Status::Shipped, Status::Delivered] then
      Error('Impossible de supprimer une expédition au status %1', Status);

    SendcloudShipmentMgt.ReleaseAllParcels(Rec);
  end;
  
  
}