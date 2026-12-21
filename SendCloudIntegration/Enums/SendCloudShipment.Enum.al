enum 50101 "SendCloud Shipment Status"
{
  Extensible = true;

  value(0; Draft) { Caption = 'Draft'; }
  value(1; Submitted) { Caption = 'Submitted to SendCloud'; }
  value(2; "Label Created") { Caption = 'Label Created'; }
  value(3; Shipped) { Caption = 'Shipped'; }
  value(4; Delivered) { Caption = 'Delivered'; }
  value(5; Cancelled) { Caption = 'Cancelled'; }
  value(6; Error) { Caption = 'Error'; }
}