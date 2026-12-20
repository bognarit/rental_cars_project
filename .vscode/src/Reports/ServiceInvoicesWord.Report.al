report 50103 "Service Invoices - Word"
{
    Caption = 'Service Invoices';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultRenderingLayout = ServiceInvoiceLayout;

    dataset
    {
        dataitem(Service; Service)
        {
            column(ServiceNo; "Service No.")
            {
            }
            column(CarNo; "Car No.")
            {
            }
            column(RegistrationNo; "Registration No.")
            {
            }
            column(FromDate; "From Date")
            {
            }
            column(ToDate; "To Date")
            {
            }
            column(TotalCost; TotalCost)
            {
            }
            dataitem(ServiceDataLines; "Service Card Lines")
            {
                DataItemLink = "Service No." = field("Service No.");

                column(LineNo; "Line No.")
                {
                }
                column(Type; Type)
                {
                }
                column(CarPart; "Car Part")
                {
                }
                column(Manufacturer; Manufacturer)
                {
                }
                column(OrderNec; "Order Necessary")
                {
                }
                column(OrderDate; "Order Date")
                {
                }
                column(DeliveryDate; "Delivery Date")
                {
                }
                column(Quantity; Quantity)
                {
                }
                column(UnitPrice; "Unit Price")
                {
                }
                column(Cost; Cost)
                {
                }
            }
            trigger OnAfterGetRecord()
            var
                ServiceCardLines: Record "Service Card Lines";
            begin
                ServiceCardLines.SetRange("Service No.", "Service No.");
                ServiceCardLines.Calcsums(Cost);
                TotalCost := ServiceCardLines.Cost;
            end;
        }
    }

    rendering
    {
        layout(ServiceInvoiceLayout)
        {
            Type = Word;
            LayoutFile = './.vscode/src/Reports/ServiceInvoicesLayout.docx';
            Caption = 'ServiceInvoicesLayout';
            Summary = 'Word Layout of Service Invoices.';
        }
    }

    var
        TotalCost: Decimal;
}