page 50122 "Service Date Selector"
{
    PageType = StandardDialog;
    Caption = 'Service Date Selector';

    layout
    {
        area(Content)
        {
            field(ServiceStartDate; ServiceStartDate)
            {
                ApplicationArea = All;
                Caption = 'Service Start Date';
            }
        }
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        Service: Record Service;
    begin
        if CloseAction in [Action::OK, Action::LookupOK] then begin
            if ServiceStartDate < Today then
                Error(Text001Err);

            if (Date2DWY(ServiceStartDate, 1) in [6, 7]) then
                Error(Text002Err, ServiceStartDate)
        end;
    end;

    procedure GetDatum(): Date
    begin
        exit(ServiceStartDate);
    end;

    var
        ServiceStartDate: Date;
        Text001Err: Label 'You cannot choose an earlier date. Please choose another date!';
        Text002Err: Label 'Service operations cannot be scheduled on weekends (%1 is a weekend day). Please select a weekday.';
}