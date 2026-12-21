codeunit 50107 "Service Control Management"
{
    procedure SendCarToService(var CarCardLines: Record "Car Card Lines")
    var
        Car: Record Car;
        Service: Record "Service";
        RentSetup: Record "Rent Setup";
        NoSeries: Codeunit "No. Series";
        ServiceDateSelector: Page "Service Date Selector";
        ServiceReason: Enum "Service Reason";
        ServiceStartDate: Date;
    begin
        if ServiceDateSelector.RunModal() in [Action::OK, Action::LookupOK] then begin
            ServiceReason := ServiceDateSelector.GetServiceReason();
            ServiceStartDate := ServiceDateSelector.GetDatum();

            CarCardLines."Car Status" := CarCardLines."Car Status"::Service;
            CarCardLines."Last Service Mileage" := CarCardLines.Mileage;
            CarCardLines.Modify();

            RentSetup.Get();
            RentSetup.TestField("Service Data No. Series");

            Car.Get(CarCardLines."No.");

            Service.Init();
            Service."Service No." := NoSeries.GetNextNo(RentSetup."Service Data No. Series", WorkDate(), false);
            Service."Rental No." := 'INTERN-SERVICE';
            Service."Car No." := Car."No.";
            Service."Car Brand" := Car.Brand;
            Service."Car Model" := Car.Model;
            Service."Service Reason" := ServiceReason;
            Service."Registration No." := CarCardLines."Registration No.";
            Service."From Date" := ServiceStartDate;
            Service.Status := Service.Status::Service;
            Service.Insert(true);
        end;
    end;

    procedure CompleteService(var Service: Record Service)
    var
        CarCardLines: Record "Car Card Lines";
        ServiceCardLines: Record "Service Card Lines";
    begin
        if (Service."To Date" <> 0D) and (Service."Service Costs" <> 0) and (Service.Status = Service.Status::Service) then begin
            Service.Status := Service.Status::Repaired;
            Service.Modify();

            ServiceCardLines.SetRange("Service No.", Service."Service No.");
            if ServiceCardLines.Findset() then begin
                repeat
                    ServiceCardLines.Status := ServiceCardLines.Status::Repaired;
                    ServiceCardLines.Modify();
                until ServiceCardLines.Next() = 0;
            end;

            CarCardLines.SetRange("No.", Service."Car No.");
            CarCardLines.SetRange("Registration No.", Service."Registration No.");
            if CarCardLines.FindFirst() then begin
                CarCardLines."Car Status" := CarCardLines."Car Status"::Available;
                CarCardLines.Modify();
            end;

            Message(Text001);

        end else if (Service."To Date" = 0D) or (Service."Service Costs" = 0) then
                Error(Text001Err);
    end;

    var
        Text001: Label 'The Service has been closed.';
        Text001Err: Label 'Please fill ''To Date'' and ''Cost'' fields!';
}