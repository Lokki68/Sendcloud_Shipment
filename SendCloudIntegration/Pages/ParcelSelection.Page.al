page 50102 "Parcel Selection"
{
  Caption = 'Select Parcels';
  PageType = List;
  SourceTable = "Parcel";
  SourceTableView = where(Status = const(Ready), "Sendcloud Shipment No." = const(''));
  Editable = false;
  InsertAllowed = false;
  DeleteAllowed = false;
  ModifyAllowed = false;
  
  layout
  {
    area(Content)
    {
      repeater(Group)
      {
        field("No."; Rec."No.") { ApplicationArea = All; }
        field("Sales Shipment No."; Rec."Sales Shipment No.") { ApplicationArea = All; }
        field("Shipping Agent Code"; Rec."Shipping Agent Code") { ApplicationArea = All; }
        field ("Weight (KG)"; Rec.Weight) { ApplicationArea = All; }
        field ("Ship-to Name"; Rec."Ship-to Name") { ApplicationArea = All; }
        field ("Ship-to City"; Rec."Ship-to City") { ApplicationArea = All; }
      }
    }
  }
}