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
                    Caption = 'Step 1: Select Renter and Car';
                    field(RenterNo; RenterNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Renter No.';
                        TableRelation = Renter."Renter No.";
                    }
                    field(CarNo; CarNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Car No.';
                        TableRelation = Car."No.";
                    }
                }
            }

            group(Step2)
            {
                Visible = Step = 2;
                group(DatesGroup)
                {
                    Caption = 'Step 2: Rental Period';
                    field(FromDate; FromDate)
                    {
                        ApplicationArea = All;
                        Caption = 'From Date';
                    }
                    field(ToDate; ToDate)
                    {
                        ApplicationArea = All;
                        Caption = 'To Date';
                    }
                }
            }

            group(Step3)
            {
                Visible = Step = 3;
                group(FinishGroup)
                {
                    Caption = 'Step 3: Summary & Create';
                    field(SummaryCustomer; RenterNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Selected Customer';
                        Editable = false;
                    }
                    field(SummaryCar; CarNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Selected Car';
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
        FromDate := Today();
        ToDate := CalcDate('<+7D>', Today());
        EnableControls();
    end;

    var
        MediaResourcesStandard: Record "Media Resources";
        MediaRepositoryStandard: Record "Media Repository";
        Step: Integer;
        TopBannerVisible: Boolean;
        BackEnabled: Boolean;
        NextEnabled: Boolean;
        FinishEnabled: Boolean;
        RenterNo: Code[20];
        CarNo: Code[20];
        FromDate: Date;
        ToDate: Date;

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
        NextEnabled := Step < 3;
        FinishEnabled := Step = 3;
    end;

    local procedure LoadTopBanners()
    begin
        if MediaRepositoryStandard.Get('AssistedSetup-NoText-400px.png', Format(CurrentClientType())) and
           MediaResourcesStandard.Get(MediaRepositoryStandard."Media Resources Ref")
        then
            TopBannerVisible := MediaResourcesStandard."Media Reference".HasValue();
    end;

    local procedure CreateRentalCard()
    var
        Rental: Record Rental;
    begin
        Rental.Init();
        Rental.Insert(true);
        Rental.Validate("Renter No.", RenterNo);
        Rental.Validate("From Date", FromDate);
        Rental.Validate("To Date", ToDate);
        Rental.Modify(true);
        Page.Run(Page::"Rental Card", Rental);
    end;
}