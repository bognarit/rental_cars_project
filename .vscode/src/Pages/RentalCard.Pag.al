page 50103 "Rental Card"
{
    ApplicationArea = All;
    Caption = 'Rental';
    PageType = Card;
    SourceTable = "Rental";
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Rental Status"; Rec."Rental Status")
                {
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = StatusStyle;
                }
                field(Availability; Rec.Availability)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Dispatcher No."; Rec."Dispatcher No.")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                    Editable = (Rec.Availability = Rec.Availability::Available) and (Rec."Rental Status" = Rec."Rental Status"::Open);
                }
                field("Dispatcher Name"; Rec."Dispatcher Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Renter No."; Rec."Renter No.")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                    Editable = (Rec.Availability = Rec.Availability::Available) and (Rec."Rental Status" = Rec."Rental Status"::Open);
                    trigger OnValidate()
                    begin
                        UpdatePageVisibility();
                        CurrPage.Update(false);
                    end;
                }
                field("Renter Type"; Rec."Renter Type")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Renter Name"; Rec."Renter Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    Editable = (Rec.Availability = Rec.Availability::Available) and (Rec."Rental Status" = Rec."Rental Status"::Open);
                }
                group(CompanyDetailsGroup)
                {
                    ShowCaption = false;
                    Visible = isCompany;

                    field("Contact Person"; Rec."Contact Person")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("VAT Registration No."; Rec."VAT Registration No.")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                }
                field("Address"; Rec."Address")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("City"; Rec."City")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            group(InvoiceDetails)
            {
                Caption = 'Invoice Details';
                Editable = ((Rec."Rental Status" = Rec."Rental Status"::Open) or (Rec."Rental Status" = Rec."Rental Status"::Released));

                field(BillRequired; Rec."BillRequired")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        if Rec.BillRequired then
                            Rec."Bill-to Same Data" := true
                        else
                            Rec."Bill-to Same Data" := false;

                        UpdatePageVisibility();
                        CurrPage.Update(true);
                    end;
                }

                group(BillSameDataGroup)
                {
                    ShowCaption = false;
                    Visible = IsBillRequired;

                    field("Bill-to Data"; Rec."Bill-to Same Data")
                    {
                        ApplicationArea = All;
                        trigger OnValidate()
                        begin
                            UpdatePageVisibility();
                            CurrPage.Update(true);
                        end;
                    }
                }
                group(BillCustomAddressGroup)
                {
                    ShowCaption = false;
                    Visible = ShowCustomBillFields;

                    field("Bill-to Name"; Rec."Bill-to Name")
                    {
                        ApplicationArea = All;
                    }
                    field("Bill-to Address"; Rec."Bill-to Address")
                    {
                        ApplicationArea = All;
                    }
                    field("Bill-to City"; Rec."Bill-to City")
                    {
                        ApplicationArea = All;
                    }
                    field("Bill-to Post Code"; Rec."Bill-to Post Code")
                    {
                        ApplicationArea = All;
                    }
                    field("Bill-to Country/Region Code"; Rec."Bill-to Country/Region Code")
                    {
                        ApplicationArea = All;
                    }
                }
            }
            group(CarRental)
            {
                Caption = 'Car Rental';

                field("Car No."; Rec."Car No.")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                    Editable = (Rec.Availability = Rec.Availability::Available) and (Rec."Rental Status" = Rec."Rental Status"::Open);
                }
                field("Car Brand"; Rec."Car Brand")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Car Model"; Rec."Car Model")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Registration No."; Rec."Registration No.")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                    Editable = (Rec."Rental Status" = Rec."Rental Status"::Open) and IsFieldEditable;
                }
                field("From Date"; Rec."From Date")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                    Editable = (Rec.Availability = Rec.Availability::Available) and (Rec."Rental Status" = Rec."Rental Status"::Open);
                    trigger OnValidate()
                    begin
                        SetFieldEditableStatus();
                    end;
                }
                field("To Date"; Rec."To Date")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                    Editable = (Rec.Availability = Rec.Availability::Available) or (Rec."Rental Status" = Rec."Rental Status"::Released);
                }
                field("Rental Day(s)"; Rec."Rental Day(s)")
                {
                    ApplicationArea = All;
                    BlankZero = true;
                    Editable = false;
                }
                field("Car Insurance"; Rec."Car Insurance")
                {
                    ApplicationArea = All;
                    Editable = (Rec."Rental Status" = Rec."Rental Status"::Open) and IsFieldEditable;
                }
                field("Car Insurance Types"; Rec."Car Insurance Types")
                {
                    ApplicationArea = All;
                    Editable = (Rec."Rental Status" = Rec."Rental Status"::Open) and IsFieldEditable;
                }
                field("Car Insurance Cost"; Rec."Car Insurance Cost")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Style = Strong;
                }
                field("Rental Day(s) Cost"; Rec."Rental Day(s) Cost")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Style = Strong;
                }
                field("Starting Km"; Rec."Starting Mileage")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Ending Km"; Rec."Ending Mileage")
                {
                    ApplicationArea = All;
                    Editable = ((Rec."Rental Status" = Rec."Rental Status"::Open) or (Rec."Rental Status" = Rec."Rental Status"::Released)) and IsFieldEditable;
                    ShowMandatory = true;
                }
                field("Mileage Cost"; Rec."Mileage Cost")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Style = Strong;
                }
                field("Posted Sales Invoice No."; Rec."Posted Sales Invoice No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Total Cost"; Rec."Total Cost")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Style = StrongAccent;
                }
            }
            group(CarDamage)
            {
                Caption = 'Car Damages';

                group(PreviousDamages)
                {
                    Caption = 'Previous Damages';
                    Editable = (Rec."Rental Status" = Rec."Rental Status"::Open) and IsFieldEditable;

                    field("Previous Damages"; Rec."Previous Damages")
                    {
                        ApplicationArea = All;
                    }
                    field("Prev Damage Details"; Rec."Prev Damage Details")
                    {
                        ApplicationArea = All;
                        Editable = Rec."Previous Damages";
                    }
                    field("Prev Damage Picture 1"; Rec."Prev Damage Picture 1")
                    {
                        ApplicationArea = All;
                        Editable = Rec."Previous Damages";
                    }
                    field("Prev Damage Picture 2"; Rec."Prev Damage Picture 2")
                    {
                        ApplicationArea = All;
                        Editable = Rec."Previous Damages";
                    }
                }
                group(NewDamages)
                {
                    Caption = 'New Damages';
                    Editable = (Rec."Rental Status" = Rec."Rental Status"::Released);

                    field("New Damages"; Rec."New Damages")
                    {
                        ApplicationArea = All;
                    }
                    field("New Damage Details"; Rec."New Damage Details")
                    {
                        ApplicationArea = All;
                        Editable = Rec."New Damages";
                    }
                    field("New Damage Picture 1"; Rec."New Damage Picture 1")
                    {
                        ApplicationArea = All;
                        Editable = Rec."New Damages";
                    }
                    field("New Damage Picture 2"; Rec."New Damage Picture 2")
                    {
                        ApplicationArea = All;
                        Editable = Rec."New Damages";
                    }
                }
            }
            group(Service)
            {
                Caption = 'Service';

                field("Service No."; Rec."Service No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Service From Date"; Rec."Service From Date")
                {
                    ApplicationArea = All;
                    Editable = Rec."New Damages" and (Rec."Rental Status" = Rec."Rental Status"::Returned) and (Rec."Service Status" = Rec."Service Status"::" ");
                }
                field("Service To Date"; Rec."Service To Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Service Status"; Rec."Service Status")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Repair Costs"; Rec."Repair Costs")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Style = Strong;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(CloseRental)
            {
                Caption = 'Close Rental';
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                Image = Close;
                Enabled = (Rec."Rental Status" = Rec."Rental Status"::Returned);

                trigger OnAction()
                var
                    RentalMgt: Codeunit "Rental Management";
                begin
                    RentalMgt.ProcessRentalClosure(Rec);
                    CurrPage.Close();
                end;
            }
            action(BookRental)
            {
                Caption = 'Book Rental';
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                Image = Approve;
                Enabled = (Rec."Rental Status" = Rec."Rental Status"::Open) and (Rec.Availability = Rec.Availability::Available) and (Rec."Registration No." = '');

                trigger OnAction()
                begin
                    if (Rec."Renter No." = '') or (Rec."Car No." = '') or (Rec."From Date" = 0D) or (Rec."To Date" = 0D) then
                        Error(Text001Err);

                    if (Rec."From Date" = Today) then
                        Error(Text002Err);

                    if Rec."From Date" > Rec."To Date" then
                        Error(Text003Err, Rec."From Date", Rec."To Date");

                    if Confirm(Text001, true) then begin
                        Rec.Availability := Rec.Availability::Booked;
                        Rec."Registration No." := '';
                        Rec.Modify(true);
                        CurrPage.Update(false);
                    end;
                end;
            }
            action(ReleaseRental)
            {
                Caption = 'Release Car';
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                Image = ReleaseDoc;
                Enabled = (Rec."Rental Status" = Rec."Rental Status"::Open);

                trigger OnAction()
                var
                    RentalMgt: Codeunit "Rental Management";
                begin
                    if (Rec."Renter No." = '') or (Rec."Car No." = '') or (Rec."Registration No." = '') or (Rec."From Date" = 0D) or (Rec."To Date" = 0D) then
                        Error(Text004Err);

                    if Rec."From Date" > Rec."To Date" then
                        Error(Text003Err, Rec."From Date", Rec."To Date");

                    if Confirm(Text002, true) then begin
                        Rec."Rental Status" := Rec."Rental Status"::Released;
                        Rec.Availability := Rec.Availability::Booked;
                        RentalMgt.UpdateCarStatus(Rec);
                        Rec.Modify(true);
                        CurrPage.Update(false);
                    end;
                end;
            }
            action(ReturnRental)
            {
                Caption = 'Return Car';
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                Image = ReturnOrder;
                Enabled = (Rec."Rental Status" = Rec."Rental Status"::Released);

                trigger OnAction()
                var
                    RentalMgt: Codeunit "Rental Management";
                begin
                    CurrPage.SaveRecord();

                    if Rec."From Date" > Rec."To Date" then
                        Error(Text003Err, Rec."From Date", Rec."To Date");

                    if Rec."Ending Mileage" = 0 then
                        Error(Text005Err);

                    if Confirm(Text003, true) then begin
                        Rec."Rental Status" := Rec."Rental Status"::Returned;
                        RentalMgt.UpdateCarStatus(Rec);

                        Rec.Modify(true);
                        CurrPage.Update(false);
                    end;
                end;
            }
            action(SendToService)
            {
                Caption = 'Send to Service';
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                Image = ServiceSetup;
                Enabled = (Rec."Rental Status" = Rec."Rental Status"::Returned) and (Rec."Service Status" = Rec."Service Status"::" ") and Rec."New Damages";

                trigger OnAction()
                var
                    EmailMgt: Codeunit "Email Management";
                    RentalMgt: Codeunit "Rental Management";
                    ServiceMgt: Codeunit "Service Management";
                begin
                    ServiceMgt.SendTheCarToTheService(Rec);
                    RentalMgt.UpdateCarStatus(Rec);
                    Rec.Modify(true);

                    EmailMgt.SendServiceEmail(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(ReopenServiceFromRental)
            {
                Caption = 'Reopen Service for Modification';
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                Image = ReOpen;
                Enabled = (Rec."Service Status" = Rec."Service Status"::Repaired);

                trigger OnAction()
                var
                    ServiceHeader: Record Service;
                    NewActiveService: Record Service;
                    ServiceMgt: Codeunit "Service Management";
                begin
                    if ServiceHeader.Get(Rec."Service No.", Rec."No.") then begin
                        if ServiceHeader.Canceled then
                            Error(Text007Err);

                        if StrPos(ServiceHeader."Service No.", '-SER') > 0 then
                            Error(Text006Err, ServiceHeader."Service No.");

                        if Confirm(Text004, true) then begin
                            NewActiveService := ServiceMgt.PerformServiceCancelAndReopen(ServiceHeader);

                            Commit();

                            Page.Run(Page::"Service Card", NewActiveService);
                            CurrPage.Update(false);
                        end;
                    end;
                end;
            }
            action(CreateSalesInvoice)
            {
                Caption = 'Create Sales Invoice';
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                Image = "Invoicing-MDL-New";
                Enabled = (Rec."Rental Status" = Rec."Rental Status"::Returned) and (Rec."Posted Sales Invoice No." = '');

                trigger OnAction()
                var
                    RentalInvoicingMgt: Codeunit "Rental Invoicing Management";
                begin
                    RentalInvoicingMgt.CreateAndPostSalesInvoice(Rec);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if Rec."Rental Status" = Rec."Rental Status"::Released then
            StatusStyle := 'Unfavorable'
        else if Rec."Rental Status" = Rec."Rental Status"::Returned then
            StatusStyle := 'Favorable'
        else
            StatusStyle := 'Standard';

        SetFieldEditableStatus();
        UpdatePageVisibility();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        NoSeries: Codeunit "No. Series";
        RentSetup: Record "Rent Setup";
    begin
        RentSetup.Get();
        RentSetup.TestField("Rental List No. Series");
        if Rec."No." <> '' then begin
            NoSeries.TestManual(RentSetup."Rental List No. Series")
        end else begin
            Rec."No." := NoSeries.GetNextNo(RentSetup."Rental List No. Series", WorkDate(), false);
        end;

        UpdatePageVisibility();
    end;

    procedure SetFieldEditableStatus()
    begin
        if Today < Rec."From Date" then
            IsFieldEditable := false
        else begin
            IsFieldEditable := true
        end;
    end;

    local procedure UpdatePageVisibility()
    begin
        IsCompany := (Rec."Renter Type" = Rec."Renter Type"::Company);
        IsBillRequired := Rec.BillRequired;
        ShowCustomBillFields := Rec.BillRequired and (not Rec."Bill-to Same Data");
    end;

    var
        IsBillRequired: Boolean;
        isCompany: Boolean;
        IsFieldEditable: Boolean;
        ShowCustomBillFields: Boolean;
        StatusStyle: Text;
        Text001: Label 'Are you sure you want to book this car for the selected period?';
        Text002: Label 'Are you sure you want to release the car? This will lock the renter details and departure date.';
        Text003: Label 'Are you sure the car has been returned? This will lock the return date.';
        Text004: Label 'Are you sure you want to cancel this closed service and create a correctable draft?';
        Text001Err: Label 'Please fill ''Renter No.'', ''Car No.'', ''From Date'' and ''To Date'' fields!';
        Text002Err: Label 'For rentals starting today, please select a Registration Number and use the ''Release Car'' button instead.';
        Text003Err: Label 'The From Date %1 cannot be after the To Date %2.';
        Text004Err: Label 'Please fill ''Renter No.'', ''Car No.'', ''Registration No.'', ''From Date'' and ''To Date'' fields!';
        Text005Err: Label 'The Ending Mileage cannot be 0 when returning the car. Please enter the current mileage!';
        Text006Err: Label 'This service contract (%1) is already a corrected version. You cannot modify a corrected contract again!';
        Text007Err: Label 'This rental has already been canceled!';
}