codeunit 50109 "Email Management"
{
    procedure SendServiceEmail(Rental: Record Rental)
    var
        Email: Codeunit Email;
        EmailMessage: Codeunit "Email Message";
        RentSetup: Record "Rent Setup";
    begin
        RentSetup.Get();
        RentSetup.TestField("Service Email");
        EmailMessage.Create(RentSetup."Service Email", StrSubstNo(SubjectTxt, Rental."Car No.", Rental."Registration No."),
                                                       StrSubstNo(BodyTxt, Rental."Car No.", Rental."Registration No.",
                                                       Rental."Ending Mileage", Rental."Service From Date"), true);
        Email.Send(EmailMessage, Enum::"Email Scenario"::Notification);
    end;

    var
        SubjectTxt: Label 'Service Request – Vehicle %1 (%2)';
        BodyTxt: Label 'Hello Service Team,<br><br>A vehicle has been sent to service with the following details:<br><br>- Car No.: %1<br>- Registration No.: %2<br>- Current Mileage: %3 km<br>- Service Date: %4<br><br>Please confirm receipt and share the expected completion date.<br><br>Best regards,<br>Fleet Management';
}