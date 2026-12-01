codeunit 50005 "Insurance Notifications"
{

    trigger OnRun()
    begin
        InsuranceNotifications(ObjInsurance,'',TODAY);
        TenderOpeningNotifications(ProcurementRequest);
    end;

    var
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        TemplateFile: File;
        SenderName: Text[100];
        SenderAddress: Text[100];
        Recipient: Text[100];
        Subject: Text[100];
        Body: Text[1024];
        InStreamTemplate: InStream;
        InSReadChar: Text[1];
        CharNo: Text[4];
        I: Integer;
        FromUser: Text[100];
        MailCreated: Boolean;
        HRSEtup: Record "Human Resources Setup";
        Text001: Label 'Sales %1';
        Text002: Label 'Purchase %1';
        Text003: Label 'requires your approval.';
        Text004: Label 'To view your documents for approval, please use the following link:';
        Text005: Label 'Customer';
        Text007: Label 'Microsoft Dynamics NAV: %1 Mail';
        Text008: Label 'Approval';
        Text009: Label 'Cancellation';
        Text010: Label 'Rejection';
        Text011: Label 'Delegation';
        Text012: Label 'Overdue Approvals';
        Text013: Label 'Mwalimu Sacco Microsoft Dynamics NAV Document Approval System';
        Text014: Label 'has been cancelled.';
        Text015: Label 'To view the cancelled document, please use the following link:';
        Text016: Label 'has been rejected.';
        Text017: Label 'To view the rejected document, please use the following link:';
        Text018: Label 'Vendor';
        Text020: Label 'has been delegated.';
        Text021: Label 'To view the delegated document, please use the following link:';
        Text022: Label 'Overdue approval';
        Text030: Label 'Not yet overdue';
        Text033: Label 'Rejection comments:';
        Text040: Label 'You must import an Approval Template in Approval Setup.';
        Text041: Label 'You must import an Overdue Approval Template in Approval Setup.';
        Text042: Label 'Available Credit Limit (LCY)';
        Text043: Label 'Request Amount (LCY)';
        Text044: Label 'Times U Sacco Welfare: %1 Mail';
        Text045: Label 'Event Notification';
        Text046: Label 'Microsoft Dynamics NAV Event Notification System';
        Text047: Label 'Event ID :';
        Text048: Label 'Requires your attention';
        Text049: Label 'Welfare Message';
        Text050: Label ' Event Venue';
        Text051: Label ' .Kindly Contact the HR if you have any comments/queries regarding this event/activity';
        CompanyInformation: Record "Company Information";
        ObjInsurance: Record Insurance;
        ProcurementRequest: Record "Procurement Request";

    procedure SendLeaveAppApprovalsMail(HRLeaveApp: Record "HR Leave Application"; ApprovalEntry: Record "Approval Entry")
    begin

        SetTemplate(ApprovalEntry);
        Subject := STRSUBSTNO(Text007,Text008);
        Body := Text013;

        SMTP.Create(Recipient, Subject, Body, TRUE);
        Body := '';

        WHILE InStreamTemplate.EOS() = FALSE DO BEGIN
          InStreamTemplate.READTEXT(InSReadChar,1);
          IF InSReadChar = '%' THEN BEGIN
            SMTP.AppendToBody(Body);
            Body := InSReadChar;
            IF InStreamTemplate.READTEXT(InSReadChar,1) <> 0 THEN;
            IF (InSReadChar >= '0') AND (InSReadChar <= '9') THEN BEGIN
              Body := Body + '1';
              CharNo := InSReadChar;
              WHILE (InSReadChar >= '0') AND (InSReadChar <= '9') DO BEGIN
                IF InStreamTemplate.READTEXT(InSReadChar,1) <> 0 THEN;
                IF (InSReadChar >= '0') AND (InSReadChar <= '9') THEN
                  CharNo := CharNo + InSReadChar;
              END;
            END ELSE
              Body := Body + InSReadChar;
            FillLeaveApprovalNotMail(Body,CharNo,HRLeaveApp,ApprovalEntry,0);
            SMTP.AppendToBody(Body);
            Body := InSReadChar;
          END ELSE BEGIN
            Body := Body + InSReadChar;
            I := I + 1;
            IF I = 500 THEN BEGIN
              SMTP.AppendToBody(Body);
              Body := '';
              I := 0;
            END;
          END;
        END;
        SMTP.AppendToBody(Body);
        if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
    end;

    procedure SendLeaveAppCancellationsMail(HRLeaveApp: Record "HR Leave Application"; ApprovalEntry: Record "Approval Entry")
    begin

        IF MailCreated THEN BEGIN
          GetEmailAddress(ApprovalEntry);
          IF Recipient <> SenderAddress THEN
            EmailHelper.AddRecipients(SMTP, Enum::"Email Recipient Type"::Cc, Recipient);
        END ELSE BEGIN
          SetTemplate(ApprovalEntry);
          Subject := STRSUBSTNO(Text007,Text009);
          Body := Text013;

          SMTP.Create(SenderAddress, Subject, Body, TRUE);
          IF Recipient <> SenderAddress THEN
            EmailHelper.AddRecipients(SMTP, Enum::"Email Recipient Type"::Cc, Recipient);

          Body := '';

          WHILE InStreamTemplate.EOS() = FALSE DO BEGIN
            InStreamTemplate.READTEXT(InSReadChar,1);
            IF InSReadChar = '%' THEN BEGIN
              SMTP.AppendToBody(Body);
              Body := InSReadChar;
              IF InStreamTemplate.READTEXT(InSReadChar,1) <> 0 THEN;
              IF (InSReadChar >= '0') AND (InSReadChar <= '9') THEN BEGIN
                Body := Body + '1';
                CharNo := InSReadChar;
                WHILE (InSReadChar >= '0') AND (InSReadChar <= '9') DO BEGIN
                  IF InStreamTemplate.READTEXT(InSReadChar,1) <> 0 THEN;
                  IF (InSReadChar >= '0') AND (InSReadChar <= '9') THEN
                    CharNo := CharNo + InSReadChar;
                END;
              END ELSE
                Body := Body + InSReadChar;
               FillLeaveApprovalNotMail(Body,CharNo,HRLeaveApp,ApprovalEntry,1);
              SMTP.AppendToBody(Body);
              Body := InSReadChar;
            END ELSE BEGIN
              Body := Body + InSReadChar;
              I := I + 1;
              IF I = 500 THEN BEGIN
                SMTP.AppendToBody(Body);
                Body := '';
                I := 0;
              END;
            END;
          END;
          SMTP.AppendToBody(Body);
          MailCreated := TRUE;
        END;
    end;

    procedure SendLeaveRejectionsMail(HRLeaveApp: Record "HR Leave Application"; ApprovalEntry: Record "Approval Entry")
    var
        AppCommentLine: Record "Approval Comment Line";
    begin

        IF MailCreated THEN BEGIN
          GetEmailAddress(ApprovalEntry);
          IF Recipient <> SenderAddress THEN
            EmailHelper.AddRecipients(SMTP, Enum::"Email Recipient Type"::Cc, Recipient);
        END ELSE BEGIN
          SetTemplate(ApprovalEntry);
          Subject := STRSUBSTNO(Text007,Text010);
          Body := Text013;

          SMTP.Create(SenderAddress, Subject, Body, TRUE);
          EmailHelper.AddRecipients(SMTP, Enum::"Email Recipient Type"::Cc, Recipient);
          Body := '';

          WHILE InStreamTemplate.EOS() = FALSE DO BEGIN
            InStreamTemplate.READTEXT(InSReadChar,1);
            IF InSReadChar = '%' THEN BEGIN
              SMTP.AppendToBody(Body);
              Body := InSReadChar;
              IF InStreamTemplate.READTEXT(InSReadChar,1) <> 0 THEN;
              IF (InSReadChar >= '0') AND (InSReadChar <= '9') THEN BEGIN
                Body := Body + '1';
                CharNo := InSReadChar;
                WHILE (InSReadChar >= '0') AND (InSReadChar <= '9') DO BEGIN
                  IF InStreamTemplate.READTEXT(InSReadChar,1) <> 0 THEN;
                  IF (InSReadChar >= '0') AND (InSReadChar <= '9') THEN
                    CharNo := CharNo + InSReadChar;
                END;
              END ELSE
                Body := Body + InSReadChar;
              FillLeaveApprovalNotMail(Body,CharNo,HRLeaveApp,ApprovalEntry,2);
              SMTP.AppendToBody(Body);
              Body := InSReadChar;
            END ELSE BEGIN
              Body := Body + InSReadChar;
              I := I + 1;
              IF I = 500 THEN BEGIN
                SMTP.AppendToBody(Body);
                Body := '';
                I := 0;
              END;
            END;
          END;
          SMTP.AppendToBody(Body);

          // Append Comment Lines
          ApprovalEntry.CALCFIELDS(Comment);
          IF ApprovalEntry.Comment THEN BEGIN
            AppCommentLine.SETCURRENTKEY("Table ID","Document Type","Document No.");
            AppCommentLine.SETRANGE("Table ID",ApprovalEntry."Table ID");
            AppCommentLine.SETRANGE("Document Type",ApprovalEntry."Document Type");
            AppCommentLine.SETRANGE("Document No.",ApprovalEntry."Document No.");
            IF AppCommentLine.FIND('-') THEN BEGIN
              Body := STRSUBSTNO('<p class="MsoNormal"><font face="Arial size 2"><b>%1</b></font></p>',Text033);
              SMTP.AppendToBody(Body);
              REPEAT
                BuildCommentLine(AppCommentLine);
              UNTIL AppCommentLine.NEXT = 0;
            END;
          END;
          MailCreated := TRUE;
        END;
        if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
    end;

    procedure SendLeaveDelegationsMail(HRLeaveApp: Record "HR Leave Application"; ApprovalEntry: Record "Approval Entry")
    begin

        SetTemplate(ApprovalEntry);
        Subject := STRSUBSTNO(Text007,Text011);
        Body := Text013;

        SMTP.Create(Recipient, Subject, Body, TRUE);
        EmailHelper.AddRecipients(SMTP, Enum::"Email Recipient Type"::Cc, SenderAddress);
        Body := '';

        WHILE InStreamTemplate.EOS() = FALSE DO BEGIN
          InStreamTemplate.READTEXT(InSReadChar,1);
          IF InSReadChar = '%' THEN BEGIN
            SMTP.AppendToBody(Body);
            Body := InSReadChar;
            IF InStreamTemplate.READTEXT(InSReadChar,1) <> 0 THEN;
            IF (InSReadChar >= '0') AND (InSReadChar <= '9') THEN BEGIN
              Body := Body + '1';
              CharNo := InSReadChar;
              WHILE (InSReadChar >= '0') AND (InSReadChar <= '9') DO BEGIN
                IF InStreamTemplate.READTEXT(InSReadChar,1) <> 0 THEN;
                IF (InSReadChar >= '0') AND (InSReadChar <= '9') THEN
                  CharNo := CharNo + InSReadChar;
              END;
            END ELSE
              Body := Body + InSReadChar;
             FillLeaveApprovalNotMail(Body,CharNo,HRLeaveApp,ApprovalEntry,3);
            SMTP.AppendToBody(Body);
            Body := InSReadChar;
          END ELSE BEGIN
            Body := Body + InSReadChar;
            I := I + 1;
            IF I = 500 THEN BEGIN
              SMTP.AppendToBody(Body);
              Body := '';
              I := 0;
            END;
          END;
        END;
        SMTP.AppendToBody(Body);
        if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
    end;

    procedure SetTemplate(AppEntry: Record "Approval Entry")
    begin
        /*AppSetup.GET;
        AppSetup.CALCFIELDS("Approval Template");
        IF NOT AppSetup."Approval Template".HASVALUE THEN
          ERROR(Text040);
        AppSetup."Approval Template".CREATEINSTREAM(InStreamTemplate);*/
        SenderName := COMPANYNAME;
        CLEAR(SenderAddress);
        CLEAR(Recipient);
        GetEmailAddress(AppEntry);
    end;

    procedure FillLeaveApprovalNotMail(var Body: Text[254]; TextNo: Text[30]; HRLeaveApp: Record "HR Leave Application"; AppEntry: Record "Approval Entry"; CalledFrom: Option Approve,Cancel,Reject,Delegate)
    var
        DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,"Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Bank Slip",Grant,"Grant Surrender","Employee Requisition","Leave Application";
    begin

        CASE TextNo OF
          '1': Body := STRSUBSTNO('','Leave Application');
          '2': Body := STRSUBSTNO(Body,HRLeaveApp."Application Code");
          '3': CASE CalledFrom OF
              CalledFrom::Approve: Body := STRSUBSTNO(Body,Text003);
              CalledFrom::Cancel: Body := STRSUBSTNO(Body,Text014);
              CalledFrom::Reject: Body := STRSUBSTNO(Body,Text016);
              CalledFrom::Delegate: Body := STRSUBSTNO(Body,Text020);
            END;
          '4': CASE CalledFrom OF
              CalledFrom::Approve: Body := '';
              CalledFrom::Cancel: Body := '';
              CalledFrom::Reject: Body := '';
              CalledFrom::Delegate: Body := '';
            END;
          '5': Body := '';
          '6': Body := '';
          '7': Body := STRSUBSTNO(Body,AppEntry.FIELDCAPTION(Amount));
          '8': Body := STRSUBSTNO(Body,AppEntry."Currency Code");
          '9': Body := STRSUBSTNO(Body,AppEntry.Amount);
          '10': Body := STRSUBSTNO(Body,AppEntry.FIELDCAPTION("Amount (LCY)"));
          '11': Body := STRSUBSTNO(Body,AppEntry."Amount (LCY)");
          '12': Body := STRSUBSTNO(Body,Text005);
          '13': Body := STRSUBSTNO(Body,HRLeaveApp."Application Code");
          //'14': Body := STRSUBSTNO(Body,Header.Payee);
          '15': Body := STRSUBSTNO(Body,AppEntry.FIELDCAPTION("Due Date"));
          '16': Body := STRSUBSTNO(Body,AppEntry."Due Date");
          '17': Body := Text042;
          '18': Body := STRSUBSTNO(Body,AppEntry."Available Credit Limit (LCY)");
        END;
    end;

    procedure GetEmailAddress(AppEntry: Record "Approval Entry")
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.GET(AppEntry."Sender ID");
        UserSetup.TESTFIELD("E-Mail");
        SenderAddress := UserSetup."E-Mail";
        UserSetup.GET(AppEntry."Approver ID");
        UserSetup.TESTFIELD("E-Mail");
        Recipient := UserSetup."E-Mail";
        UserSetup.GET(USERID);
        UserSetup.TESTFIELD("E-Mail");
        FromUser := UserSetup."E-Mail";
    end;

    procedure BuildCommentLine(Comments: Record "Approval Comment Line")
    var
        CommentLine: Text[500];
    begin
        CommentLine := '<p class="MsoNormal"><span style="font-family:Arial size 2">' +
          Comments.Comment + '</span></p>';
        SMTP.AppendToBody(CommentLine);
    end;

    procedure SendLeaveApprovedMail(HRLeaveReq: Record "HR Leave Application"; ApprovalEntry: Record "Approval Entry")
    var
        CR: Char;
        LF: Char;
    begin
        SetTemplate(ApprovalEntry);

        Subject := STRSUBSTNO(Text007,Text008);//+'Testing -Please Ignore';
        //Body := Text013;
        SMTP.Create(Recipient, Subject, Body, TRUE);
         SMTP.AppendToBody(Body);

         Body:='Dear Sir/Madam '+HRLeaveReq.Names;
         SMTP.AppendToBody(Body);
         Body :='Your leave has been approved to start from date '+FORMAT(HRLeaveReq."Start Date") +' up to '+FORMAT(HRLeaveReq."Return Date");
         SMTP.AppendToBody(Body);
         Body :='your reliever is '+HRLeaveReq."Reliever Name";
         SMTP.AppendToBody(Body);
         HRLeaveReq.CALCFIELDS(HRLeaveReq.RelieverAddress);

        // SMTP.AppendBody(Body);
         EmailHelper.AddRecipients(SMTP, Enum::"Email Recipient Type"::Cc, HRLeaveReq.RelieverAddress);
         EmailHelper.AddRecipients(SMTP, Enum::"Email Recipient Type"::Cc, HRLeaveReq."Fax Number");
         if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
             Error(GetLastErrorText());
         MESSAGE('Sent');
    end;

    procedure FnSendEmail(SenderEmailAddress: Text; SenderName: Text; RecepientsMail: Text; Subject: Text; Body: Text)
    var
        SMTPMail: Codeunit "Email Message";
        smtpmailEmail: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
    begin
        IF (SenderEmailAddress<>'') AND (RecepientsMail<>'') AND (Subject<>'') THEN
          BEGIN
            SMTPMail.Create(RecepientsMail, Subject, Body, TRUE);
            if not smtpmailEmail.Send(SMTPMail, Enum::"Email Scenario"::Default) then
                Error(GetLastErrorText());
          END;
    end;

    procedure InsuranceNotifications(Insurance: Record Insurance; InsuranceNo: Code[40]; EndDate: Date)
    var
        SenderName: Text[250];
        SenderEmailAddress: Text[250];
        Recipients: Text[250];
        Subject: Text[250];
        Body: Text[250];
    begin
        WITH Insurance DO BEGIN
          IF Insurance."Expiration Date" = TODAY THEN
            BEGIN
              SenderEmailAddress:=CompanyInformation."Administrator Email";
              SenderName:='ERP SCHEDULED REMINDERS';
              Recipient:=CompanyInformation."E-Mail";
              Subject:='EXPIRY OF AN INSURANCE POLICY';
              Body:='Please note that this insurance policy is expiring today.'+' '+Insurance."No.";
              Body:='<br>Kind Regards,</br>';
              Body:='<b>ERP REMINDERS</b>';
              FnSendEmail(SenderEmailAddress,SenderName,Recipient,Subject,Body);
              MESSAGE('Successfully Sent');
            END;
          END;
    end;

    procedure TenderOpeningNotifications(ProcReq: Record "Procurement Request")
    var
        SenderName: Text[250];
        SenderEmailAddress: Text[250];
        Recipients: Text[250];
        Subject: Text[250];
        Body: Text[250];
    begin
        WITH ProcReq DO BEGIN
          IF ProcReq."Tender Opening Date" = TODAY THEN
            BEGIN
              MESSAGE(FORMAT(ProcReq."Tender Opening Date"));
              SenderEmailAddress:=CompanyInformation."Administrator Email";
              SenderName:='ERP SCHEDULED REMINDERS';
              Recipient:=CompanyInformation."E-Mail";
              Subject:='TENDER OPENING DUE';
              Body:='Please note that this RFQ/Tender is due for opening today.'+' '+ProcReq.No;
              Body:='<br>Kind Regards,</br>';
              Body:='<b>ERP REMINDERS</b>';
              FnSendEmail(SenderEmailAddress,SenderName,Recipient,Subject,Body);
              MESSAGE('Successfully Sent');
            END;
          END;
    end;
}
