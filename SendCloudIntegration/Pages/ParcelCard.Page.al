page 50101 "Parcel Card"
{
  Caption = 'Parcel';
  PageType = Card;
  ApplicationArea = All;
  SourceTable = "Parcel";
  
  layout
  {
    area(Content)
    {
      group(General)
      {
        Caption = 'General';
        field("No."; Rec."No.") { ApplicationArea = All; }
        field("Sales Shipment No."; Rec."Sales Shipment No.") { ApplicationArea = All; }
        field("Sendcloud Shipment No."; Rec."Sendcloud Shipment No.") { ApplicationArea = All; }
        field(Status; Rec.Status) { ApplicationArea = All; }
        field("External ID"; Rec."External ID") { ApplicationArea = All; }
      }

      group(Carrier)
      {
        Caption = 'Carrier';
        field("Shipping Agent Code"; Rec."Shipping Agent Code") { ApplicationArea = All; }
        field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code") { ApplicationArea = All; }
        field("Tracking Number"; Rec."Tracking Number") { ApplicationArea = All; }
        field("Tracking URL"; Rec."Tracking URL") { ApplicationArea = All; }
      }

      group(Dimension)
      {
        Caption = 'Weight && Dimensions';
        field("Weight (KG)"; Rec.Weight) { ApplicationArea = All; }
        field("Length (CM)"; Rec.Length) { ApplicationArea = All; }
        field("Width (CM)"; Rec.Width) { ApplicationArea = All; }
        field("Height (CM)"; Rec.Height) { ApplicationArea = All; }
      }

      group(Recipient)
      {
        Caption = 'Recipient';
        field("Ship-to Name"; Rec."Ship-to Name") { ApplicationArea = All; }
        field("Ship-to Address"; Rec."Ship-to Address") { ApplicationArea = All; }
        field("Ship-to Post Code"; Rec."Ship-to Post Code") { ApplicationArea = All; }
        field("Ship-to City"; Rec."Ship-to City") { ApplicationArea = All; }
        field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code") { ApplicationArea = All; }
      }

      group(Date)
      {
        Caption = 'Dates';
        field("Creation Date"; Rec."Creation Date") { ApplicationArea = All; }
        field("Shipped Date"; Rec."Shipped Date") { ApplicationArea = All; }
        field("Delivered Date"; Rec."Delivered Date") { ApplicationArea = All; }
      }
    }
  }
  
  actions
  {
    area(Processing)
    {
      action(MarkReady)
      {
        Caption = 'Mark as Ready to Ship';
        ApplicationArea = All;
        Image = ReleaseDoc;
        Promoted = true;
        PromotedCategory = Process;
        PromotedOnly = true;
        
        trigger OnAction()
        begin
          if Rec.Status <> Rec.Status::Draft then
            Error('Seul un colis en Brouillon peut être marqué prêt à expédier.');
          
          Rec.Status := Rec.Status::Ready;
          Rec.Modify(true)
        end;
      }

      action(PrintLabel)
      {
        Caption = 'Print Label';
        ApplicationArea = All;
        Image = Print;

        trigger OnAction()
        begin
          Message('Action "Print Label": récupérera et imprimera l''étiquette de ce colis.')          
        end;
      }
    }
  }
  
  var
    myInt: Integer;
}