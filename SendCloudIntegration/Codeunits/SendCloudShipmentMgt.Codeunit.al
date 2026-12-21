codeunit 50100 "Sendcloud Shipment Mgt."
{
  procedure AssignParcel(var SendcloudShipment: Record "Sendcloud Shipment"; var Parcel: Record Parcel)
  begin
    if SendcloudShipment.Status <> SendcloudShipment.Status::Draft then
      Error('Seule une expédition au statut Brouillon accepte un nouveau colis.');
    
    if Parcel.Status <> Parcel.Status::Ready then
      Error('Le colis %1 doit être au statut "Ready to Ship" (actuel: %2).', Parcel."No.", Parcel.Status);

    if Parcel."Sendcloud Shipment No." <> '' then
      Error('Le colis %1 est déjà rattaché à l''expédition %2.', Parcel."No.", Parcel."Sendcloud Shipment No.");

    Parcel."Sendcloud Shipment No." := SendcloudShipment."No.";
    Parcel.Status := Parcel.Status::Assigned;
    Parcel.Modify(true);
  end;

  procedure RemoveParcel(var SendcloudShipment: Record "Sendcloud Shipment"; var Parcel: Record Parcel)
  begin
    if SendcloudShipment.Status <> SendcloudShipment.Status::Draft then
      Error('Impossible de retirer un colis : l''expédition n''est plus statut Brouillon.');

    Parcel."Sendcloud Shipment No." := '';
    Parcel.Status := Parcel.Status::Ready;
    Parcel.Modify(true);
  end;

  procedure ReleaseAllParcels(var SendcloudShipment: Record "Sendcloud Shipment")
  var
    Parcel: Record Parcel;
  begin
    Parcel.SetRange("Sendcloud Shipment No.", SendcloudShipment."No.");

    if Parcel.FindSet(true) then
      repeat
        Parcel."Sendcloud Shipment No." := '';
        Parcel.Status := Parcel.Status::Ready;
        Parcel.Modify(true)
      until Parcel.Next() = 0
  end;

  procedure SetShipementStatus(var SendcloudShipment: Record "Sendcloud Shipment"; NewStatus: Enum "SendCloud Shipment Status")
  var
    Parcel: Record Parcel;
    NewParcelStatus: Enum "Parcel Status";
  begin
    case NewStatus of
      NewStatus::Submitted:
        NewParcelStatus := NewParcelStatus::Assigned;
      NewStatus::"Label Created":
        NewParcelStatus := NewParcelStatus::"Label Created";
      NewStatus::Shipped:
        NewParcelStatus := NewParcelStatus::"In Transit";
      NewStatus::Delivered:
        NewParcelStatus := NewParcelStatus::Delivered;
      NewStatus::Cancelled:
        NewParcelStatus := NewParcelStatus::Cancelled;
      NewStatus::Error:
        NewParcelStatus := NewParcelStatus::Error;
      else
        NewParcelStatus := NewParcelStatus::Assigned;
    end;

    SendcloudShipment.Status := NewStatus;
    SendcloudShipment."Last Status Update" := CurrentDateTime();
    SendcloudShipment.Modify(true);

    Parcel.SetRange("Sendcloud Shipment No.", SendcloudShipment."No.");
    if Parcel.FindSet(true) then
      repeat
        Parcel.Status := NewParcelStatus;
        
        if NewStatus = NewStatus::Shipped then
          Parcel."Shipped Date" := CurrentDateTime();

        if NewStatus = NewStatus::Delivered then
          Parcel."Delivered Date" := CurrentDateTime();

        Parcel.Modify(true)

      until Parcel.Next() = 0
  end;
}