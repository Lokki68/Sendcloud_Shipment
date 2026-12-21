page 50103 "Sendcloud Shipment List"
{
  Caption = 'Sendcloud Shipments';
  PageType = List;
  ApplicationArea = All;
  UsageCategory = Lists;
  SourceTable = "Sendcloud Shipment";
  CardPageId = "Sendcloud Shipment Card";
  Editable = false;
  
  layout
  {
    area(Content)
    {
      repeater(Group)
      {
        field("No."; Rec."No.") { ApplicationArea = All; }
        field("Sendcloud Shipment ID"; Rec."Sendcloud Shipment ID") { ApplicationArea = All; }
        field("Sales Shipment No."; Rec."Sales Shipment No.") { ApplicationArea = All; }
        field("Ship-to Name"; Rec."Ship-to Name") { ApplicationArea = All; }
        field("Ship-to City"; Rec."Ship-to City") { ApplicationArea = All; }
        field(Status; Rec.Status) { ApplicationArea = All; StyleExpr = StatusStyle; }
        field("Parcel Count"; Rec."Parcel Count") { ApplicationArea = All; }
        field("Total Weight (KG)"; Rec."Total Weight") { ApplicationArea = All; }
        field("Last Status Update"; Rec."Last Status Update") { ApplicationArea = All; }
      }
     
    }
  }
  
  actions
  {
    area(Processing)
    {
      action(SendToSendcloud)
      {
        Caption = 'Send to Sendcloud API';
        ApplicationArea = All;
        Image = SendTo;
        Promoted = true;
        PromotedCategory = Process;
        PromotedOnly = true;
        
        trigger OnAction()
        begin
          Message('Action "Send To Sendcloud API": enverra l''expédition %1 et ses colis à l''API Sendcloud(POST)', Rec."No.");
        end;
      }

      action(UpdateStatus)
      {
        Caption = 'Update Status';
        ApplicationArea = All;
        Image = Refresh;
        Promoted = true;
        PromotedCategory = Process;
        PromotedOnly = true;

        trigger OnAction()
        begin
          Message('Action "Update Status": interrogera l''API Sendcloud (GET) pour mettre à jour le statut de l''expédition %1 et de ses colis.', Rec."No.")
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
      Rec.Status::Submitted, Rec.Status::Shipped, Rec.Status::"Label Created":
        StatusStyle := 'Ambiguous';
      else
        StatusStyle := 'Standard';

    end;
  end;
}