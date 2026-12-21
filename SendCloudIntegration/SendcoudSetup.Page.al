page 50112 "Sendcloud Setup"
{
  Caption = 'Sendcloud Setup';
  PageType = Card;
  SourceTable = "Sendcloud Setup";
  ApplicationArea = All;
  UsageCategory = Administration;
  InsertAllowed = false;
  DeleteAllowed = false;
  
  layout
  {
    area(Content)
    {
      group(Numbering)
      {
        Caption = 'Numbering';

        field("Shipment Nos."; Rec."Shipment Nos.") { ApplicationArea = All; }
        field("Parcel Nos."; Rec."Parcel Nos.") { ApplicationArea = All; }
      }
    }
  }
  
  trigger OnOpenPage()
  begin
    Rec.Reset();
    if not Rec.Get() then begin
      Rec.Init();
      Rec.Insert();
    end;
  end;
}