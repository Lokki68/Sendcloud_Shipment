enum 50100 "Parcel Status"
{
  Extensible = true;

  value(0; Draft) { Caption = 'Draft'; }
  value(1; Ready) { Caption = 'Ready to Ship'; }
  value(2; Assigned) { Caption = 'Assigned to Shipment'; }
  value(3; "Label Created") { Caption = 'Label created'; }
  value(4; "In Transit") { Caption = 'In transit'; }
  value(5; Delivered) { Caption = 'Delivered'; }
  value(6; Cancelled) { Caption = 'Cancelled'; }
  value(7; Error) { Caption = 'Error'; }
}