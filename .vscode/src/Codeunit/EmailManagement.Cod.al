codeunit 50109 "Email Management"
{
    procedure SendServiceEmail(Rental: Record Rental)
    var
        Email: Codeunit Email;
        EmailMessage: Codeunit "Email Message";
        InStr: InStream;
        OutStr: OutStream;
        RecRef: RecordRef;
        RentSetup: Record "Rent Setup";
        TempBlob: Codeunit "Temp Blob";
        ServiceRec: Record Service;
    begin
        RentSetup.Get();
        RentSetup.TestField("Service Email");

        ServiceRec.SetRange("Service No.", Rental."Service No.");
        RecRef.GetTable(ServiceRec);

        TempBlob.CreateOutStream(OutStr);
        Report.SaveAs(Report::"Service Order - Word", '', ReportFormat::Pdf, OutStr, RecRef);
        TempBlob.CreateInStream(InStr);

        EmailMessage.Create(RentSetup."Service Email", StrSubstNo(Subject001Txt, Rental."Car No.", Rental."Registration No."),
                                                       StrSubstNo(Body001Txt, Rental."Car No.", Rental."Registration No.",
                                                       Rental."Ending Mileage", Rental."Service From Date"), true);
        EmailMessage.AddAttachment(StrSubstNo('Service Order_%1_%2.pdf', Rental."Car No.", Rental."Registration No."), 'application/pdf', InStr);
        Email.Send(EmailMessage, Enum::"Email Scenario"::Notification);
    end;

    procedure SendServiceInvoiceEmail(Service: Record Service)
    var
        Email: Codeunit Email;
        EmailMessage: Codeunit "Email Message";
        InStr: InStream;
        OutStr: OutStream;
        RecRef: RecordRef;
        RentSetup: Record "Rent Setup";
        TempBlob: Codeunit "Temp Blob";
        ServiceRec: Record Service;
    begin
        RentSetup.Get();
        RentSetup.TestField("Company Email");

        ServiceRec.SetRange("Service No.", Service."Service No.");
        RecRef.GetTable(ServiceRec);

        TempBlob.CreateOutStream(OutStr);
        Report.SaveAs(Report::"Service Invoices - Word", '', ReportFormat::Pdf, OutStr, RecRef);
        TempBlob.CreateInStream(InStr);

        EmailMessage.Create(RentSetup."Company Email", StrSubstNo(Subject002Txt, Service."Service No.", Service."Car No.", Service."Registration No."),
                                                        StrSubstNo(Body002Txt, Service."Service No.", Service."Car No.", Service."Registration No."), true);
        EmailMessage.AddAttachment(StrSubstNo('ServiceInvoice_%1.pdf', Service."Service No."), 'application/pdf', InStr);
        Email.Send(EmailMessage, Enum::"Email Scenario"::Notification);
    end;

    var
        Subject001Txt: Label 'Service Request – Vehicle %1 (%2)';
        Subject002Txt: Label 'Service Completed – %1 (%2 / %3)';
        Body001Txt: Label 'Hello Service Team,<br><br>A vehicle has been sent to service with the following details:<br><br>- Car No.: %1<br>- Registration No.: %2<br>- Current Mileage: %3 km<br>- Service Date: %4<br><br>Please find the service order attached as a PDF. Please confirm receipt and share the expected completion date.<br><br>Best regards,<br>Fleet Management';
        Body002Txt: Label 'Hello Fleet Team,<br><br>The service for the following vehicle has been completed:<br><br>- Service No.: %1<br>- Car No.: %2<br>- Registration No.: %3<br><br>Please find the detailed service report attached as a PDF.<br><br>Best regards,<br>Service / Workshop';
}