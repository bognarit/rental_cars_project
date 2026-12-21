report 50104 "Service Order - Word"
{
    Caption = 'Service Order';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultRenderingLayout = ServiceOrderLayout;

    dataset
    {
        dataitem(Service; Service)
        {

            column(CarNo; "Car No.")
            {
            }
            column(RegistrationNo; "Registration No.")
            {
            }
            column(ServiceReason; "Service Reason")
            {
            }
            column(Mileage; Mileage)
            {
            }
            column(FromDate; "From Date")
            {
            }
            column(Details; Details)
            {
            }
        }
    }

    rendering
    {
        layout(ServiceOrderLayout)
        {
            Type = Word;
            LayoutFile = './.vscode/src/Reports/ServiceOrderLayout.docx';
            Caption = 'ServiceOrderLayout';
            Summary = 'Word Layout of Service Order.';
        }
    }
}