page 50105 "Sendcloud Shipment Parcels"
{
  Caption = 'Parcels';
  PageType = ListPart;
  SourceTable = Parcel;
  InsertAllowed = false;
  DeleteAllowed = false;
  
  layout
  {
    area(Content)
    {
      repeater(Group)
      {
        field("No."; Rec."No.") { ApplicationArea = All; Editable = false; }
        field("Shipping Agent Code"; Rec."Shipping Agent Code") { ApplicationArea = All; Editable = false; }
        field("Weight (kg)"; Rec.Weight) { ApplicationArea = All; Editable = false; }
        field("Tracking Number"; Rec."Tracking Number") { ApplicationArea = All; Editable = false; }
        field(Status; Rec.Status) { ApplicationArea = All; Editable = false; }
      }
    }
  }
  
  actions
  {
    area(Processing)
    {
      action(RemoveParcel)
      {
        Caption = 'Remove Parcel';
        ApplicationArea = All;
        Image = RemoveLine;
        
        trigger OnAction()
        var
          SendcloudShipment: Record "Sendcloud Shipment";
          SendcloudShipmentMgt: Codeunit "Sendcloud Shipment Mgt.";
        begin
          SendcloudShipment.Get(Rec."Sendcloud Shipment No.");
          SendcloudShipmentMgt.RemoveParcel(SendcloudShipment, Rec);
          CurrPage.Update(false);
        end;
      }

      action(PrintLabel)
      {
        Caption = 'Print Label';
        ApplicationArea = All;
        Image = Print;

        trigger OnAction()
        begin
          Message('Action "Print Label": imprimera l''étiquette du colis %1.', Rec."No.");
        end;
      }

      action(OpenTracking)
      {
        Caption = 'Open Tracking';
        ApplicationArea = All;
        Image = Link;

        trigger OnAction()
        begin
          Message('Action "Open Tracking": ouvrira l''URL de suivi du colis %1.', Rec."No.");  
        end;
      }
    }
  }
  
  var
    myInt: Integer;
}
