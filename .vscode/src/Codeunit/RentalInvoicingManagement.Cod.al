codeunit 50110 "Rental Invoicing Management"
{
    procedure CreateAndPostSalesInvoice(var Rental: Record Rental)
    var
        RentSetup: Record "Rent Setup";
        SalesHeader: Record "Sales Header";
    begin
        Rental.TestField("Customer No.");

        RentSetup.Get();
        RentSetup.TestField("Rental Revenue Account");

        SalesHeader.Init();
        SalesHeader."Document Type" := SalesHeader."Document Type"::Invoice;
        SalesHeader.Insert(true);

        SalesHeader.Validate("Sell-to Customer No.", Rental."Customer No.");
        SalesHeader.Modify(true);

        CreateSalesLine(SalesHeader, 10000, RentSetup."Rental Revenue Account", 'Car Rental', Rental."Rental Day(s)", 60);

        Page.Run(Page::"Sales Invoice", SalesHeader);
    end;

    local procedure CreateSalesLine(SalesHeader: Record "Sales Header"; LineNo: Integer; AccountNo: Code[20]; DescriptionTxt: Text; Qty: Decimal; UnitPrice: Decimal)
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Init();
        SalesLine."Document Type" := SalesHeader."Document Type";
        SalesLine."Document No." := SalesHeader."No.";
        SalesLine."Line No." := LineNo;
        SalesLine.Type := SalesLine.Type::"G/L Account";
        SalesLine.Validate("No.", AccountNo);
        SalesLine.Description := DescriptionTxt;
        SalesLine.Validate(Quantity, Qty);
        SalesLine.Validate("Unit Price", UnitPrice);
        SalesLine.Insert(true);
    end;
}