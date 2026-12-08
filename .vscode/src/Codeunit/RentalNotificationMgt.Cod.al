codeunit 50120 "Rental Notification Mgt."
{
    procedure CheckCarServiceMileage(CarNo: Code[20])
    var
        CarLine: Record "Car Card Lines";
        ServiceNotification: Notification;
    begin
        CarLine.SetRange("No.", CarNo);
        CarLine.SetFilter("Car Status", '<>%1', CarLine."Car Status"::Service);
        if CarLine.FindSet() then
            repeat
                if (CarLine.Mileage - CarLine."Last Service Mileage") >= 15000 then begin
                    if RegNoBuilder.Length > 0 then
                        RegNoBuilder.Append(', ');
                    RegNoBuilder.Append(CarLine."Registration No.");
                end;
            until CarLine.Next() = 0;

        if RegNoBuilder.Length > 0 then begin
            ServiceNotification.Id := '4f8b2a10-9c3e-4d1a-8b7f-1234567890ab';
            ServiceNotification.Message := StrSubstNo(Text001, CarNo, RegNoBuilder.ToText());
            ServiceNotification.Scope := NotificationScope::LocalScope;
            ServiceNotification.Send();
        end;
    end;

    procedure OpenCarCardAction(ServiceNotification: Notification)
    var
        Car: Record Car;
        CarNo: Code[20];
    begin
        CarNo := CopyStr(ServiceNotification.GetData('CarNo'), 1, MaxStrLen(Car."No."));
        if Car.Get(CarNo) then
            Page.Run(Page::"Car Card", Car);
    end;

    var
        RegNoBuilder: TextBuilder;
        Text001: Label 'Service due for Vehicle %1 - Reg. Nos.: %2';
}