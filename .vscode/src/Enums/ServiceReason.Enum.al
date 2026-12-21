enum 50111 "Service Reason"
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "Scheduled Maintenance")
    {
        Caption = 'Scheduled Maintenance';
    }
    value(2; "Repair / Damage")
    {
        Caption = 'Repair / Damage';
    }
    value(3; "Tire Change")
    {
        Caption = 'Tire Change';
    }
    value(4; "Inspection")
    {
        Caption = 'Inspection';
    }
}