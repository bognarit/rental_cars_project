page 50123 "New Rental Wizard"
{
    ApplicationArea = All;
    Caption = 'New Rental Wizard';
    PageType = NavigatePage;
    UsageCategory = Tasks;

    layout
    {
        area(Content)
        {
            group(StandardBanner)
            {
                Caption = '';
                Editable = false;
                Visible = TopBannerVisible;
                field(MediaResourcesStd; MediaResourcesStandard."Media Reference")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
            }

            group(Step1)
            {
                Visible = Step = 1;
                group(WelcomeGroup)
                {
                    Caption = 'Step 1: Select Dispatcher and Renter';
                    field(DispatcherNo; DispatcherNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Dispatcher No.';
                        TableRelation = Employee."No." where("Rent Role" = const(Dispatcher));
                        trigger OnValidate()
                        var
                            Employee: Record Employee;
                        begin
                            if DispatcherNo <> '' then begin
                                Employee.Get(DispatcherNo);
                                DispatcherName := Employee.FullName();
                            end;
                        end;
                    }
                    field(DispatcherName; DispatcherName)
                    {
                        ApplicationArea = All;
                        Caption = 'Dispatcher Name';
                        Editable = false;
                    }
                    field(RenterNo; RenterNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Renter No.';
                        TableRelation = Renter."Renter No.";
                        trigger OnValidate()
                        var
                            Renter: Record Renter;
                        begin
                            if RenterNo <> '' then begin
                                Renter.Get(RenterNo);
                                RenterName := Renter."Renter Name";
                            end;
                        end;
                    }
                    field(RenterName; RenterName)
                    {
                        ApplicationArea = All;
                        Caption = 'Renter Name';
                        Editable = false;
                    }
                }
            }

            group(Step2)
            {
                Visible = Step = 2;
                group(DatesGroup)
                {
                    Caption = 'Step 2: Rental Car and Period';
                    field(CarNo; CarNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Car No.';
                        TableRelation = Car."No.";

                        trigger OnValidate()
                        begin
                            Clear(RegistrationNo);
                        end;
                    }
                    field(RegistrationNo; RegistrationNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Registration No.';

                        Editable = RegNoEditable;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            CarCardLines: Record "Car Card Lines";
                        begin
                            CarCardLines.SetRange("No.", CarNo);
                            CarCardLines.SetRange("Car Status", "Car Status"::Available);

                            if CarCardLines.IsEmpty() then
                                Error('There are no available vehicles for the selected car model.');

                            if Page.RunModal(Page::"Car Card Lines Lookup", CarCardLines) = Action::LookupOK then begin
                                Text := CarCardLines."Registration No.";
                                RegistrationNo := CarCardLines."Registration No.";
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        var
                            CarCardLines: Record "Car Card Lines";
                        begin
                            if RegistrationNo <> '' then begin
                                CarCardLines.SetRange("No.", CarNo);
                                CarCardLines.SetRange("Car Status", "Car Status"::Available);
                                CarCardLines.SetRange("Registration No.", RegistrationNo);
                            end;
                        end;
                    }
                    field(FromDate; FromDate)
                    {
                        ApplicationArea = All;
                        Caption = 'From Date';

                        trigger OnValidate()
                        begin
                            ChooseFromDateAndToDate();
                        end;
                    }
                    field(ToDate; ToDate)
                    {
                        ApplicationArea = All;
                        Caption = 'To Date';

                        trigger OnValidate()
                        begin
                            ChooseFromDateAndToDate();
                        end;
                    }
                }
            }

            group(Step3)
            {
                Visible = Step = 3;
                group(InsuranceGroup)
                {
                    Caption = 'Step 3: Select Car Insurance Type';
                    field(CarInsurance; CarInsurance)
                    {
                        ApplicationArea = All;
                        Caption = 'Car Insurance';
                    }
                    field(CarInsuranceTypes; CarInsuranceTypes)
                    {
                        ApplicationArea = All;
                        Caption = 'Car insurance types';
                        Editable = (CarInsurance = true);
                    }
                }
            }
            group(Step4)
            {
                Visible = Step = 4;
                group(FinishGroup)
                {
                    Caption = 'Step 4: Summary & Create';
                    field(ChosenRenterMo; RenterNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Renter No.';
                        Editable = false;
                    }
                    field(ChosenRenterName; RenterName)
                    {
                        ApplicationArea = All;
                        Caption = 'Renter Name';
                        Editable = false;
                    }
                    field(ChosenCar; CarNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Selected Car';
                        Editable = false;
                    }
                    field(ChosenRegistrationNo; RegistrationNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Registration No.';
                        Editable = false;
                    }
                    field(ChosenCarInsurance; CarInsurance)
                    {
                        ApplicationArea = All;
                        Caption = 'Car Insurance';
                        Editable = false;
                    }
                    field(CarInsuranceCost; CarInsuranceCost)
                    {
                        ApplicationArea = All;
                        Caption = 'Car Insurance Cost(€)';
                        Editable = false;
                    }
                    field(RentalDaysCost; RentalDaysCost)
                    {
                        ApplicationArea = All;
                        Caption = 'Rental Day(s) Cost(€)';
                        Editable = false;
                    }
                    field(TotalCost; TotalCost)
                    {
                        ApplicationArea = All;
                        Caption = 'Total Cost(€)';
                        Editable = false;
                    }
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionBack)
            {
                ApplicationArea = All;
                Caption = 'Back';
                Enabled = BackEnabled;
                Image = PreviousRecord;
                InFooterBar = true;

                trigger OnAction()
                begin
                    NextStep(true);
                end;
            }
            action(ActionNext)
            {
                ApplicationArea = All;
                Caption = 'Next';
                Enabled = NextEnabled;
                Image = NextRecord;
                InFooterBar = true;

                trigger OnAction()
                begin
                    ValidateStepAndCalculate();
                    NextStep(false);
                end;
            }
            action(ActionFinish)
            {
                ApplicationArea = All;
                Caption = 'Finish';
                Enabled = FinishEnabled;
                Image = Approve;
                InFooterBar = true;

                trigger OnAction()
                begin
                    CreateRentalCard();
                    CurrPage.Close();
                end;
            }
        }
    }

    trigger OnInit()
    begin
        LoadTopBanners();
    end;

    trigger OnOpenPage()
    begin
        Step := 1;
        RegNoEditable := false;
        EnableControls();
    end;

    local procedure NextStep(Backwards: Boolean)
    begin
        if Backwards then
            Step -= 1
        else
            Step += 1;

        EnableControls();
    end;

    local procedure EnableControls()
    begin
        BackEnabled := Step > 1;
        NextEnabled := Step < 4;
        FinishEnabled := Step = 4;
    end;

    local procedure LoadTopBanners()
    begin
        if MediaRepositoryStandard.Get('AssistedSetup-NoText-400px.png', Format(CurrentClientType())) and
           MediaResourcesStandard.Get(MediaRepositoryStandard."Media Resources Ref")
        then
            TopBannerVisible := MediaResourcesStandard."Media Reference".HasValue();
    end;

    local procedure ChooseFromDateAndToDate()
    var
        Rental: Record Rental;
        Renter: Record Renter;
    begin
        if CarNo = '' then
            Error('Please choose a Car No. first!');

        if FromDate = 0D then
            FromDate := ToDate;
        if ToDate = 0D then
            ToDate := FromDate;

        if Today < FromDate then begin
            RegNoEditable := false;
            Clear(RegistrationNo);
        end else begin
            RegNoEditable := true
        end;

        Rental.SetRange("Renter No.", RenterNo);
        Rental.SetFilter("From Date", '<=%1', ToDate);
        Rental.SetFilter("To Date", '>=%1', FromDate);
        Rental.SetFilter("Rental Status", '<>%1', Rental."Rental Status"::Returned);

        if Rental.FindFirst() then begin
            if (Rental."Renter Type" = Rental."Renter Type"::Company) then begin
                if Rental.Count() >= 6 then
                    Error('Company renter %1 already has 6 active rentals during the selected period. A maximum of 6 vehicles can be rented at the same time.', Rental."Renter Name");
            end else if (Rental."Renter Type" = Rental."Renter Type"::Private) then begin
                if Rental.Count() >= 1 then
                    Error('Private renter %1 already has an active rental during the selected period.', Rental."Renter Name");
            end;
        end;
    end;

    local procedure ValidateStepAndCalculate()
    begin
        if Step = 1 then
            if (DispatcherNo = '') or (RenterNo = '') then
                Error('Please fill ''Dispatcher No.'' and ''Renter No.'' fields!');

        if Step = 2 then begin
            if (CarNo = '') or (FromDate = 0D) or (ToDate = 0D) then
                Error('Please fill ''Car No.'', ''From Date'' and ''To Date'' fields!');

            if (RegistrationNo = '') and (FromDate = Today) then
                Error('Please fill ''Registration No.'' field!');

            if (FromDate <> 0D) and (ToDate <> 0D) then begin
                if FromDate > ToDate then
                    Error('The From Date %1 cannot be after the To Date %2.', FromDate, ToDate);

                if (FromDate < Today) then
                    Error('You cannot choose an earlier date. Please choose another date!');
            end;
        end;

        if Step = 3 then begin
            if (CarInsurance = true) and (CarInsuranceTypes = CarInsuranceTypes::" ") then
                Error('Please fill ''Car Insurance Type'' field!');

            RentalDays := (ToDate + 1) - FromDate;
            case RentalDays of
                1:
                    RentalDaysCost := 70;
                2 .. 7:
                    RentalDaysCost := 60 * RentalDays;
                8 .. 30:
                    RentalDaysCost := 50 * RentalDays;
                else
                    RentalDaysCost := 40 * RentalDays;
            end;

            case CarInsuranceTypes of
                CarInsuranceTypes::" ":
                    CarInsuranceCost := 0;
                CarInsuranceTypes::TwentyFivePercent:
                    CarInsuranceCost := 25;
                CarInsuranceTypes::FiftyPercent:
                    CarInsuranceCost := 50;
                CarInsuranceTypes::HundredPercent:
                    CarInsuranceCost := 100;
            end;

            TotalCost := RentalDaysCost + CarInsuranceCost;
        end;
    end;

    local procedure CreateRentalCard()
    var
        Rental: Record Rental;
    begin
        Rental.Init();
        Rental.Insert(true);
        Rental.Validate("Dispatcher No.", DispatcherNo);
        Rental.Validate("Renter No.", RenterNo);
        Rental.Validate("Car No.", CarNo);
        Rental.Validate("Registration No.", RegistrationNo);
        Rental.Validate("From Date", FromDate);
        Rental.Validate("To Date", ToDate);
        Rental.Modify(true);
        Page.Run(Page::"Rental Card", Rental);
    end;

    var
        MediaResourcesStandard: Record "Media Resources";
        MediaRepositoryStandard: Record "Media Repository";
        Step: Integer;
        TopBannerVisible: Boolean;
        BackEnabled: Boolean;
        NextEnabled: Boolean;
        FinishEnabled: Boolean;
        DispatcherNo: Code[20];
        DispatcherName: Text[100];
        RenterNo: Code[20];
        RenterName: Text[50];
        CarNo: Code[20];
        RegistrationNo: Text[50];
        FromDate: Date;
        ToDate: Date;
        CarInsurance: Boolean;
        CarInsuranceTypes: Enum "Car Insurance Types";
        RegNoEditable: Boolean;
        RentalDays: Integer;
        CarInsuranceCost: Decimal;
        RentalDaysCost: Decimal;
        TotalCost: Decimal;
}