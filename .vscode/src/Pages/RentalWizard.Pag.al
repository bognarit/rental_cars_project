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
                                CustomerNo := Renter."Customer No.";
                            end;
                        end;
                    }
                    field(RenterName; RenterName)
                    {
                        ApplicationArea = All;
                        Caption = 'Renter Name';
                        Editable = false;
                    }
                    field(CustomerNo; CustomerNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Customer No.';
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
                                Error(Text001Err);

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
                        var
                            RentalWizardMgt: Codeunit "Rental Wizard Management";
                        begin
                            RentalWizardMgt.ChooseFromDateAndToDate(RenterNo, CarNo, RegistrationNo, FromDate, ToDate, RegNoEditable);
                        end;
                    }
                    field(ToDate; ToDate)
                    {
                        ApplicationArea = All;
                        Caption = 'To Date';

                        trigger OnValidate()
                        var
                            RentalWizardMgt: Codeunit "Rental Wizard Management";
                        begin
                            RentalWizardMgt.ChooseFromDateAndToDate(RenterNo, CarNo, RegistrationNo, FromDate, ToDate, RegNoEditable);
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
                    if Step = 4 then begin
                        RentalDays := 0;
                        RentalDaysCost := 0;
                        CarInsuranceCost := 0;
                        TotalCost := 0;
                    end;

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
                var
                    RentalWizardMgt: Codeunit "Rental Wizard Management";
                begin
                    RentalWizardMgt.ValidateStepAndCalculate(Step, DispatcherNo, RenterNo, CarNo, RegistrationNo, FromDate, ToDate, CarInsurance,
                                                             CarInsuranceTypes, CarInsuranceCost, RentalDays, RentalDaysCost, TotalCost);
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
                var
                    RentalWizardMgt: Codeunit "Rental Wizard Management";
                begin
                    RentalWizardMgt.CreateRentalCard(DispatcherNo, RenterNo, CarNo, FromDate, ToDate, RegistrationNo, CarInsurance, CarInsuranceTypes,
                                                    CarInsuranceCost, RentalDaysCost, TotalCost);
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
        CustomerNo: Code[20];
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
        Text001Err: Label 'There are no available vehicles for the selected car model.';
}