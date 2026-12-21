page 50100 "Parcel List"
{
  PageType = List;
  ApplicationArea = All;
  UsageCategory = Lists;
  SourceTable = Parcel;
  
  layout
  {
    area(Content)
    {
     repeater(Group)
     {
      field("No."; Rec."No.") { ApplicationArea = All; }
      field("Sales Shipment No."; Rec."Sales Shipment No.") { ApplicationArea = All; }
      field("Sendcloud Shipment No."; Rec."Sendcloud Shipment No.") { ApplicationArea = All; }
      field("Shipping Agent Code"; Rec."Shipping Agent Code") { ApplicationArea = All; }
      field("Tracking Number"; Rec."Tracking Number") { ApplicationArea = All; }
      field("Weight (KG)"; Rec.Weight) { ApplicationArea = All; }
      field("Ship-to Name"; Rec."Ship-to Name") { ApplicationArea = All; }
      field("Ship-to City"; Rec."Ship-to City") { ApplicationArea = All; }
      field(Status; Rec.Status) { ApplicationArea = All; StyleExpr = StatusStyle; }
      field("Creation Date"; Rec."Creation Date") { ApplicationArea = All; }
     }
    }
    area(Factboxes)
    {
      
    }
  }
  
  actions
  {
    area(Processing)
    {
      action(MarkReady)
      {
        Caption = 'Mark as Ready to ship';
        ApplicationArea = All;
        Image = ReleaseDoc;
        Promoted = true;
        PromotedCategory = Process;
        PromotedOnly = true;
        
        trigger OnAction()
        begin
          If Rec.Status <> Rec.Status::Draft then
            Error('Seul un colis en Brouillon peut être marqué prêt à expédier.');
          
          Rec.Status := Rec.Status::Ready;
          Rec.Modify(true);
        end;
      }

      action(OpenTracking)
      {
        Caption = 'Open Tracking';
        ApplicationArea = All;
        Image = Link;

        trigger OnAction()
        begin
          Message('Action "Open Tracking": Ouvrira l''URL de suivi du colis %1. ', Rec."No.");
        end;
      }

      action(PrintLabel)
      {
        Caption = 'Print label';
        ApplicationArea = All;
        Image = Print;

        trigger OnAction()
        begin
          Message('Action "Print Label": récupérera et imprimera l''étiquette du colis %1.', Rec."No.")          
        end;
      }
    }
  }

  var
    StatusStyle: Text;
  trigger OnAfterGetRecord()
  begin
    case Rec.Status of
      Rec.Status::Delivered:
        StatusStyle := 'Favorable';
      Rec.Status::Error, Rec.Status::Cancelled: 
        StatusStyle := 'UnFavorable';
      Rec.Status::Assigned, Rec.Status::"In Transit", Rec.Status::"Label Created":
        StatusStyle := 'Ambiguous';
      else
        StatusStyle := 'Standard';

    end;
  end;
}