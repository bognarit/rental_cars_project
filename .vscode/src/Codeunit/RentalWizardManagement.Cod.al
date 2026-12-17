codeunit 50108 "Rental Wizard Management"
{
    procedure ChooseFromDateAndToDate(RenterNo: Code[20]; CarNo: Code[20]; var RegistrationNo: Text[50]; var FromDate: Date; var ToDate: Date;
                                      var RegNoEditable: Boolean)
    begin
        if CarNo = '' then
            Error(Text001Err);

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
    end;

    procedure ValidateStepAndCalculate(Step: Integer; DispatcherNo: Code[20]; RenterNo: Code[20]; CarNo: Code[20]; RegistrationNo: Text[50];
                                       FromDate: Date; ToDate: Date; CarInsurance: Boolean; CarInsuranceTypes: Enum "Car Insurance Types";
                                       var CarInsuranceCost: Decimal; var RentalDays: Integer; var RentalDaysCost: Decimal; var TotalCost: Decimal)
    var
        Rental: Record Rental;
        Renter: Record Renter;
    begin
        if Step = 1 then
            if (DispatcherNo = '') or (RenterNo = '') then
                Error(Text002Err);

        if Step = 2 then begin
            if (CarNo = '') or (FromDate = 0D) or (ToDate = 0D) then
                Error(Text003Err);

            if (RegistrationNo = '') and (FromDate = Today) then
                Error(Text004Err);

            if (FromDate <> 0D) and (ToDate <> 0D) then begin
                if FromDate > ToDate then
                    Error(Text005Err, FromDate, ToDate);

                if (FromDate < Today) then
                    Error(Text006Err);
            end;

            Rental.SetRange("Renter No.", RenterNo);
            Rental.SetFilter("From Date", '<=%1', ToDate);
            Rental.SetFilter("To Date", '>=%1', FromDate);
            Rental.SetFilter("Rental Status", '<>%1', Rental."Rental Status"::Returned);

            if Rental.FindFirst() then begin
                if (Rental."Renter Type" = Rental."Renter Type"::Company) then begin
                    if Rental.Count() >= 6 then
                        Error(Text007Err, Rental."Renter Name");
                end else if (Rental."Renter Type" = Rental."Renter Type"::Private) then begin
                    if Rental.Count() >= 1 then
                        Error(Text008Err, Rental."Renter Name");
                end;
            end;
        end;

        if Step = 3 then begin
            if (CarInsurance = true) and (CarInsuranceTypes = CarInsuranceTypes::" ") then
                Error(Text009Err);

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

    procedure CreateRentalCard(DispatcherNo: Code[20]; RenterNo: Code[20]; CarNo: Code[20]; FromDate: Date; ToDate: Date; RegistrationNo: Text[50];
                               CarInsurance: Boolean; CarInsuranceTypes: Enum "Car Insurance Types"; CarInsuranceCost: Decimal; RentalDaysCost: Decimal;
                               TotalCost: Decimal)
    var
        CarCardLines: Record "Car Card Lines";
        Rental: Record Rental;
        RentSetup: Record "Rent Setup";
        NoSeries: Codeunit "No. Series";
    begin
        Rental.Init();

        RentSetup.Get();
        RentSetup.TestField("Rental List No. Series");

        Rental."No." := NoSeries.GetNextNo(RentSetup."Rental List No. Series", WorkDate(), false);

        Rental.Validate(Availability, Rental.Availability::Booked);
        Rental.Validate("Dispatcher No.", DispatcherNo);
        Rental.Validate("Renter No.", RenterNo);
        Rental.Validate("Car No.", CarNo);
        Rental.Validate("From Date", FromDate);
        Rental.Validate("To Date", ToDate);

        if FromDate = Today then begin
            Rental.Validate("Registration No.", RegistrationNo);
            Rental.Validate("Rental Status", Rental."Rental Status"::Released);
        end;

        Rental.Validate("Car Insurance", CarInsurance);

        if CarInsurance then begin
            Rental.Validate("Car Insurance Types", CarInsuranceTypes);
            Rental.Validate("Car Insurance Cost", CarInsuranceCost);
        end;

        Rental.Validate("Rental Day(s) Cost", RentalDaysCost);
        Rental.Validate("Total Cost", TotalCost);
        Rental.Insert(true);

        if FromDate = Today then begin
            CarCardLines.SetRange("No.", CarNo);
            CarCardLines.SetRange("Registration No.", RegistrationNo);

            if CarCardLines.FindFirst() then begin
                CarCardLines."Car Status" := CarCardLines."Car Status"::Rented;
                CarCardLines.Modify();
            end;
        end;

        Page.Run(Page::"Rental Card", Rental);
    end;

    var
        Text001Err: Label 'Please choose a ''Car No.'' first!';
        Text002Err: Label 'Please fill ''Dispatcher No.'' and ''Renter No.'' fields!';
        Text003Err: Label 'Please fill ''Car No.'', ''From Date'' and ''To Date'' fields!';
        Text004Err: Label 'Please fill ''Registration No.'' field!';
        Text005Err: Label 'The From Date %1 cannot be after the To Date %2.';
        Text006Err: Label 'You cannot choose an earlier date. Please choose another date!';
        Text007Err: Label 'Company renter %1 already has 6 active rentals during the selected period. A maximum of 6 vehicles can be rented at the same time.';
        Text008Err: Label 'Private renter %1 already has an active rental during the selected period.';
        Text009Err: Label 'Please fill ''Car Insurance Type'' field!';
}