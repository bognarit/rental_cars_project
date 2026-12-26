codeunit 50110 "Rental Invoicing Management"
{
    procedure CreateAndPostSalesInvoice(var Rental: Record Rental)
    var
        PostedSalesInvHeader: Record "Sales Invoice Header";
        RentalDayCost: Decimal;
        RentSetup: Record "Rent Setup";
        SalesHeader: Record "Sales Header";
        Service: Record Service;
    begin
        if Rental."Posted Sales Invoice No." <> '' then
            Error(Text001Err, Rental."Posted Sales Invoice No.");

        if (Rental."Previous Damages" = true) or (Rental."New Damages" = true) and (Rental."Service Status" <> Rental."Service Status"::Repaired) then
            Error(Text002Err, Rental."No.");

        Rental.TestField("Customer No.");
        if Rental."Rental Day(s)" <= 0 then
            Error(Text003Err);

        RentSetup.Get();
        RentSetup.TestField("Rental Revenue Account");

        // 1. Károkozási szerviz ellenőrzése és összegzése még a számla létrehozása előtt
        Service.SetRange("Rental No.", Rental."No.");
        Service.SetRange("Service Reason", Service."Service Reason"::"Repair / Damage");
        if Service.FindSet() then
            repeat
                if Service.Status <> Service.Status::Repaired then
                    Error(Text004Err, Service."Service No.");
            until Service.Next() = 0;

        // 2. Számlafej létrehozása
        SalesHeader.Init();
        SalesHeader."Document Type" := SalesHeader."Document Type"::Invoice;
        SalesHeader.Insert(true);

        SalesHeader.Validate("Sell-to Customer No.", Rental."Customer No.");
        SalesHeader."Rental No." := Rental."No.";
        SalesHeader.Modify(true);

        // 3. Számlasorok létrehozása egymás után (10000, 20000, 30000)
        RentalDayCost := Rental."Rental Day(s) Cost" / Rental."Rental Day(s)";
        CreateSalesLine(SalesHeader, 10000, RentSetup."Rental Revenue Account", 'Car Rental', Rental."Rental Day(s)", RentalDayCost);

        if Rental."Car Insurance Cost" > 0 then begin
            RentSetup.TestField("Insurance Revenue Account");
            CreateSalesLine(SalesHeader, 20000, RentSetup."Insurance Revenue Account", 'Insurance', 1, Rental."Car Insurance Cost");
        end;

        if Rental."Repair Costs" > 0 then begin
            RentSetup.TestField("Damage Revenue Account");
            CreateSalesLine(SalesHeader, 30000, RentSetup."Damage Revenue Account", 'Damage Repair', 1, Rental."Repair Costs");
        end;

        Codeunit.Run(Codeunit::"Sales-Post", SalesHeader);

        Rental."Posted Sales Invoice No." := SalesHeader."Last Posting No.";
        Rental.Modify(true);

        if PostedSalesInvHeader.Get(Rental."Posted Sales Invoice No.") then
            Page.Run(Page::"Posted Sales Invoice", PostedSalesInvHeader);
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

    var
        Text001Err: Label 'Sales invoice %1 has already been posted for this rental.';
        Text002Err: Label 'Rental %1 cannot be invoiced until the vehicle service is completed.';
        Text003Err: Label 'Rental days must be greater than zero.';
        Text004Err: Label 'Service %1 must be completed before invoicing.';
}