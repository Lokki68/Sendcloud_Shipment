page 50104 "Sendcloud Shipment Card"
{
  Caption = 'Sendcloud Shipment';
  PageType = Card;
  ApplicationArea = All;
  SourceTable = "Sendcloud Shipment";
  
  layout
  {
    area(Content)
    {
      group(General)
      {
        Caption = 'General';
        field("No."; Rec."No.") { ApplicationArea = All; }
        field("Sendcloud Shipment ID"; Rec."Sendcloud Shipment ID") { ApplicationArea = All; }
        field("Sales Shipment No."; Rec."Sales Shipment No.") { ApplicationArea = All; }
        field(Status; Rec.Status) { ApplicationArea = All; StyleExpr = StatusStyle; }
        field("Last Status Update"; Rec."Last Status Update") { ApplicationArea = All; }
        field("Last Error Message"; Rec."Last Error Message") { ApplicationArea = All; }
      }

      group(Recipient)
      {
        Caption = 'Recipient';
        field("Customer No."; Rec."Customer No.") { ApplicationArea = All; }
        field("Ship-to Name"; Rec."Ship-to Name") { ApplicationArea = All; }
        field("Ship-to Address"; Rec."Ship-to Address") { ApplicationArea = All; }
        field("Ship-to Post Code"; Rec."Ship-to Post Code") { ApplicationArea = All; }
        field("Ship-to City"; Rec."Ship-to City") { ApplicationArea = All; }
        field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code") { ApplicationArea = All; }
      }

      group(Summary)
      {
        Caption = 'Summary';
        field("Parcel Count"; Rec."Parcel Count") { ApplicationArea = All; }
        field("Total Weight (KG)"; Rec."Total Weight") { ApplicationArea = All; }
      }

      part(Parcels; "Sendcloud Shipment Parcels")
      {
        ApplicationArea = All;
        Caption = 'Parcels';
        SubPageLink = "Sendcloud Shipment No." = field("No.");
        UpdatePropagation = Both;
      }
    }
  }
  
  actions
  {
    area(Processing)
    {
      action(AddParcels)
      {
        Caption = 'Add Parcels';
        ApplicationArea = All;
        Image = Add;
        Promoted = true;
        PromotedCategory = Process;
        PromotedOnly = true;
        
        trigger OnAction()
        var
          Parcel: Record Parcel;
          ParcelSelection: Page "Parcel Selection";
          SendcloudShipmentMgt: Codeunit "Sendcloud Shipment Mgt.";
          Count: Integer;
        begin
          ParcelSelection.LookupMode(true);
          if ParcelSelection.RunModal() <> Action::LookupOK then
            exit;

          ParcelSelection.SetSelectionFilter(Parcel);
          if Parcel.FindSet(true) then
            repeat
              SendcloudShipmentMgt.AssignParcel(Rec, Parcel);
              Count += 1;
            until Parcel.Next() = 0;
          
          CurrPage.Update(false);
          Message('%1 colis ajouté(s) à l''expédition %2 (statut: Assigned).', Count, Rec."No.")
        end;
      }

      action(SendToSendcloud)
      {
        Caption = 'Send to Sendcloud';
        ApplicationArea = All;
        Image = SendTo;
        Promoted = true;
        PromotedCategory = Process;
        PromotedOnly = true;

        trigger OnAction()
        var
          SendcloudShipmentMgt: Codeunit "Sendcloud Shipment Mgt.";
        begin
          Rec.CalcFields("Parcel Count");
          if Rec."Parcel Count" = 0 then
            Error('Ajoutez au moins un colis avant d''envoyer l''expédition.');

          Message('Action "Send to sendcloud": enverra l''expédition et ses colis à l''API Sendcloud (POST /parcels). Statut simulé : Submitted.');

          SendcloudShipmentMgt.SetShipementStatus(Rec, Rec.Status::Submitted);
          CurrPage.Update(false);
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
          Message('Action "Update Status": interrogera l''API Sendcloud (GET /parcels/{id}) pour rafraichir le statut de l''expédition et de chaque colis.');          
        end;
      }

      action(PrintLabels)
      {
        Caption = 'Print Labels';
        ApplicationArea = All;
        Image = Print;

        trigger OnAction()
        begin
          Message('Action "Print Labels": téléchargera et imprimera les étiquettes de tous les colis (GET /labels). ')
        end;
      }

      action(CancelShipment)
      {
        Caption = 'Cancel Shipment';
        ApplicationArea = All;
        Image = Cancel;

        trigger OnAction()
        begin
          Message('Action "Cancel Shipment": demandera l''annulation chez Sendcloud (POST /parcels/{id}/cancel). ')
        end;
      }

      action(CreateReturn)
      {
        Caption = 'Create Return';
        ApplicationArea = All;
        Image = ReturnOrder;

        trigger OnAction()
        begin
          Message('Action "Create Return": créera un retour associé à cette expédition via l''API Sendcloud (Returns). ')
        end;
      }
    }

    area(Navigation)
    {
      action(OpenTrackingPage)
      {
        Caption = 'Open Tracking';
        ApplicationArea = All;
        Image = Link;

        trigger OnAction()
        begin
          Message('Action "Open Tracking": ouvrira la page de suivi Sendcloud / transporteur. ')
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