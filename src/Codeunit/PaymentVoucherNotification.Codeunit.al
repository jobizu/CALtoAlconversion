codeunit 57005 "Payment Voucher Notification"
{

    trigger OnRun()
    begin
        SendNotification();
    end;

    var
        Text000: Label 'Dear %1, <br/><br/>Kindly note that your payment of a gross amount of KES %2, Retention amount of KES %3, VAT amount of KES %4, Withheld VAT of KES %5, Withholding tax of KES %6  totalling to a net of <b>KES %7</b> has been processed';

    local procedure SendNotification()
    var
        PVRec: Record Payments;
        PVLines: Record "PV Lines";
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        VendorRec: Record Vendor;
        CompInfo: Record "Company Information";
        MsgSent: Boolean;
    begin
        CompInfo.GET;
        CompInfo.TESTFIELD("E-Mail");
        PVRec.RESET;
        PVRec.SETRANGE("No.",'PV_15-16:0055');
        PVRec.SETRANGE("Payment Type",PVRec."Payment Type"::"Payment Voucher");
        PVRec.SETRANGE(Status,PVRec.Status::Released);
        PVRec.SETRANGE("Notification Sent",FALSE);
        PVRec.SETRANGE(Posted,TRUE);
         IF PVRec.FIND('-') THEN
            REPEAT
              MsgSent:=FALSE;
              PVLines.RESET;
              PVLines.SETRANGE(No,PVRec."No.");
              PVLines.SETRANGE("Account Type",PVLines."Account Type"::Vendor);
               IF PVLines.FINDFIRST THEN
                 BEGIN
                  PVRec.CALCFIELDS("Total Amount","Total Net Amount","Total VAT Amount","Total Witholding Tax Amount",
                                   "VAT Wthheld six %","Total Retention Amount");
                  IF VendorRec.GET(PVLines."Account No") THEN;
                   IF VendorRec."E-Mail"<>'' THEN
                     BEGIN
                      //SMTP.AddRecipients(VendorRec."E-Mail");
                      SMTP.Create(VendorRec."E-Mail", PVRec."Payment Narration", STRSUBSTNO(Text000,PVRec.Payee,PVRec."Total Amount",PVRec."Total Retention Amount",PVRec."Total VAT Amount",
                                PVRec."VAT Wthheld six %",PVRec."Total Witholding Tax Amount",PVRec."Total Net Amount"), TRUE);
                      if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
                          Error(GetLastErrorText());
                      MsgSent:=TRUE;
                     END;
                 END;
                 IF MsgSent THEN
                   BEGIN
                     PVRec."Notification Sent":=TRUE;
                     PVRec."DateTime Sent":=CREATEDATETIME(TODAY,TIME);
                     PVRec.MODIFY;
                   END;
            UNTIL PVRec.NEXT=0;
    end;
}
