codeunit 50125 "Rental Upgrade Mgt."
{
    Subtype = Upgrade;

    trigger OnUpgradePerCompany()
    var
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        if UpgradeTag.HasUpgradeTag(GetInitLastServiceMileageTag()) then
            exit;

        InitializeLastServiceMileage();

        UpgradeTag.SetUpgradeTag(GetInitLastServiceMileageTag());
    end;

    local procedure InitializeLastServiceMileage()
    var
        CarLine: Record "Car Card Lines";
    begin
        if CarLine.FindSet(true) then
            repeat
                if CarLine."Last Service Mileage" = 0 then begin
                    CarLine."Last Service Mileage" := CarLine.Mileage;
                    CarLine.Modify();
                end;
            until CarLine.Next() = 0;
    end;

    local procedure GetInitLastServiceMileageTag(): Code[250]
    begin
        exit('RentalCars-InitLastServiceMileage-2.0.0.0');
    end;
}