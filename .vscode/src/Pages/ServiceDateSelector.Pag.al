page 50122 "Service Date Selector"
{
    PageType = StandardDialog;
    Caption = 'Service Date Selector';

    layout
    {
        area(Content)
        {
            field(ServiceReason; ServiceReason)
            {
                ApplicationArea = All;
                Caption = 'Service Reason';
            }
            field(ServiceStartDate; ServiceStartDate)
            {
                ApplicationArea = All;
                Caption = 'Service Start Date';
            }
        }
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        if CloseAction in [Action::OK, Action::LookupOK] then begin
            if ServiceReason = ServiceReason::" " then
                Error(Text001Err);

            if ServiceStartDate < Today then
                Error(Text002Err);

            if (Date2DWY(ServiceStartDate, 1) in [6, 7]) then
                Error(Text003Err, ServiceStartDate)
        end;
    end;

    procedure GetServiceReason(): Enum "Service Reason"
    begin
        exit(ServiceReason);
    end;

    procedure GetDatum(): Date
    begin
        exit(ServiceStartDate);
    end;

    var
        ServiceReason: Enum "Service Reason";
        ServiceStartDate: Date;
        Text001Err: Label 'Please fill the ''Service Reason'' field!';
        Text002Err: Label 'You cannot choose an earlier date. Please choose another date!';
        Text003Err: Label 'Service operations cannot be scheduled on weekends (%1 is a weekend day). Please select a weekday.';
}