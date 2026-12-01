codeunit 50004 "Email Notifications"
{

    trigger OnRun()
    begin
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

        //MESSAGE('receipient %1',SenderAddress);
        SMTP.Create(Recipient, Subject, Body, TRUE);
        //SMTP.AddCC(Recipient);

         SMTP.AppendToBody(Body);

         Body:='Dear Sir/Madam '+HRLeaveReq.Names;
         SMTP.AppendToBody(Body);
         Body :='Your'+HRLeaveReq."Leave Type"+' leave has been approved to start from date '+FORMAT(HRLeaveReq."Start Date") +' up to '+FORMAT(HRLeaveReq."Return Date");
         SMTP.AppendToBody(Body);
         Body :='your reliever is '+HRLeaveReq."Reliever Name";
         SMTP.AppendToBody(Body);
         HRLeaveReq.CALCFIELDS(HRLeaveReq.RelieverAddress);

        // SMTP.AppendBody(Body);
         //SMTP.AddCC(HRLeaveReq.RelieverAddress);
         //SMTP.AddCC(HRLeaveReq."Supervisor E-mail");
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

    local procedure InsuranceNotifications()
    begin
    end;

    local procedure TenderOpenigNotifications()
    begin
    end;

    procedure SendPRNApprovedMail(PRN: Record "Purchase Header")
    var
        CR: Char;
        LF: Char;
        ProcSetup: Record "Procurement Setup";
        Text00009: Label 'Final Approval of Purchase Requisition No: %1';
        Emp: Record Employee;
        CompInfo: Record "Company Information";
        ApprovalEntry: Record "Approval Entry";
    begin
        /*ApprovalEntry.RESET;
        ApprovalEntry.SETRANGE("Document No.",PRN."No.");
        ApprovalEntry.SETRANGE("Table ID",38);

         SetTemplate(ApprovalEntry);*/
         Emp.RESET;
         Emp.SETRANGE("No.",PRN."Request-By No.");
         IF Emp.FINDSET THEN BEGIN
           Recipient:=Emp."Company E-Mail";
           END;
        CompInfo.GET;
         ProcSetup.GET;
         SenderAddress:=ProcSetup."Default Proc Email Contact";
         SenderName:=CompInfo.Name;
         Subject := STRSUBSTNO(Text00009,PRN."No.");//+'Testing -Please Ignore';
        //Body := Text013;
         SMTP.Create(Recipient, Subject, Body, TRUE);
         SMTP.AppendToBody(Body);
         Body:='Dear '+PRN."Request-By Name";
         SMTP.AppendToBody(Body);
         Body :='Your Purchase Requisition Note Has now been fully approved/Released.';
         SMTP.AppendToBody(Body);
         Body :='PRN No:'+PRN."No.";
         SMTP.AppendToBody(Body);
         Body :='Requisition Summary:'+PRN.Description;
         SMTP.AppendToBody(Body);
         Body :='Total Requisition Amount Inc Taxes (LCY):'+FORMAT(PRN."Amount Including VAT");
         SMTP.AppendToBody(Body);
         Body :='Please note taht you shall be notified once Procurement raises the invitation For supply (IFS) for this PRN';
         SMTP.AppendToBody(Body);
         Body :='NB: This is a system generated Email. Yu do not need to respond to it. in case of any further clarifications or help, kindly contact the Procurement Department';
         SMTP.AppendToBody(Body);



         if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
             Error(GetLastErrorText());
         MESSAGE('Notifications sent successfully');
    end;

    procedure SendPRNApprovedMailAfterIFSCreation(PRN: Record "Purchase Header")
    var
        CR: Char;
        LF: Char;
        ProcSetup: Record "Procurement Setup";
        Text00009: Label 'Final Approval of Purchase Requisition No: %1';
        Emp: Record Employee;
        CompInfo: Record "Company Information";
        ApprovalEntry: Record "Approval Entry";
    begin
        /*ApprovalEntry.RESET;
        ApprovalEntry.SETRANGE("Document No.",PRN."No.");
        ApprovalEntry.SETRANGE("Table ID",38);

         SetTemplate(ApprovalEntry);*/
         Emp.RESET;
         Emp.SETRANGE("No.",PRN."Request-By No.");
         IF Emp.FINDSET THEN BEGIN
           Recipient:=Emp."Company E-Mail";
           END;
        CompInfo.GET;
         ProcSetup.GET;
         SenderAddress:=ProcSetup."Default Proc Email Contact";
         SenderName:=CompInfo.Name;
         Subject := STRSUBSTNO(Text00009,PRN."No.");//+'Testing -Please Ignore';
        //Body := Text013;
         SMTP.Create(Recipient, Subject, Body, TRUE);
         SMTP.AppendToBody(Body);
         Body:='Dear '+PRN."Request-By Name";
         SMTP.AppendToBody(Body);
         Body :='The Sourcing Process for your Purchase Requisition: '+PRN."No."+
         ' has begun<BR>. An invitation for supply(IFS) Notice has been created by procurement Department.'+
         'You can track progress based on below summary:';
         SMTP.AppendToBody(Body);
         Body :='Purchase Requisition Note:'+PRN."No.";
         SMTP.AppendToBody(Body);
         Body :='Invitation Notice No:'+PRN."Linked IFS No.";
         SMTP.AppendToBody(Body);
         Body :='Notice Type:'+FORMAT(PRN."PP  Invitation Notice Type");
         SMTP.AppendToBody(Body);
         Body :='Responsible Procurement Officer:'+FORMAT(PRN."Purchaser Code");
         SMTP.AppendToBody(Body);
         Body :='Please note that you shall be notified once Procurement publishes this IFS to the bidders/vendors';
         SMTP.AppendToBody(Body);
         Body :='NB: This is a system generated Email. You do not need to respond to it. in case of any further clarifications or help, kindly contact the Procurement Department';
         SMTP.AppendToBody(Body);



         if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
             Error(GetLastErrorText());
         MESSAGE('Notifications sent successfully');
    end;

    procedure SendStoreRequisitonIssued(Store: Record "Purchase Header")
    var
        CR: Char;
        LF: Char;
        ProcSetup: Record "Procurement Setup";
        Text00009: Label 'Final Approval of Purchase Requisition No: %1';
        Emp: Record Employee;
        CompInfo: Record "Company Information";
        ApprovalEntry: Record "Approval Entry";
        StoreLines: Record "Purchase Line";
        PersonIssuedTo: Text;
        QuantityRequested: Decimal;
        QuantityIssued: Decimal;
        RequestorEmail: Text;
    begin
        /*ApprovalEntry.RESET;
        ApprovalEntry.SETRANGE("Document No.",PRN."No.");
        ApprovalEntry.SETRANGE("Table ID",38);

         SetTemplate(ApprovalEntry);*/

         StoreLines.RESET;
          StoreLines.SETRANGE("Document No.",Store."No.");
          IF StoreLines.FINDSET THEN BEGIN
          REPEAT
          StoreLines.CALCFIELDS(StoreLines."Employee Name");
              PersonIssuedTo:=StoreLines."Employee Name";
              QuantityIssued:=StoreLines."Quantity  issued";
              QuantityRequested:=StoreLines."Qty. Requested";


         Emp.RESET;
         Emp.SETRANGE("No.",StoreLines."Employee No");
         IF Emp.FINDSET THEN BEGIN
           Recipient:=Emp."Company E-Mail";
           END;
        Emp.RESET;
         Emp.SETRANGE("No.",Store."Request-By No.");
         IF Emp.FINDSET THEN BEGIN
           RequestorEmail:=Emp."Company E-Mail";
           END;

        CompInfo.GET;
         ProcSetup.GET;
         SenderAddress:=ProcSetup."Default Proc Email Contact";
         SenderName:=CompInfo.Name;
         Subject := STRSUBSTNO(Text00009,Store."No.");//+'Testing -Please Ignore';
        //Body := Text013;
         SMTP.Create(Recipient, Subject, Body, TRUE);
         EmailHelper.AddRecipients(SMTP, Enum::"Email Recipient Type"::Cc, RequestorEmail);
         SMTP.AppendToBody(Body);
         Body:='Dear '+Store."Request-By Name"+'<BR>';
         SMTP.AppendToBody(Body);
         Body :='<BR> Your Store Requisition No';
         SMTP.AppendToBody(Body);
         Body :=':'+Store."No."+'<BR>';
         SMTP.AppendToBody(Body);


         Body :='Has been Issued To:'+PersonIssuedTo+'<BR>';
         SMTP.AppendToBody(Body);
         Body :='Requisition Summary:'+Store.Description+'<BR>';
         SMTP.AppendToBody(Body);
         Body :='Quantity Requested:'+FORMAT(QuantityRequested)+'<BR>';
         SMTP.AppendToBody(Body);
         Body :='Quantity Issued:'+FORMAT(QuantityIssued)+'<BR>';
         SMTP.AppendToBody(Body);

         /*Body :='Total Requisition Amount Inc Taxes (LCY):'+FORMAT(PRN."Amount Including VAT");
         SMTP.AppendBody(Body);
         Body :='Please note that you shall be notified once Procurement raises the invitation For supply (IFS) for this PRN';
         SMTP.AppendBody(Body);*/
         Body :='NB: This is a system generated Email. You do not need to respond to it. in case of any further clarifications or help, kindly contact the Procurement Department';
         SMTP.AppendToBody(Body);



         if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
             Error(GetLastErrorText());
         UNTIL StoreLines.NEXT=0
        END;
         MESSAGE('Notifications sent successfully');
    end;
}
