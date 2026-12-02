codeunit 50017 "Custom Workflow Resp. Handling"
{
    // Customizations that the BC14 database made inside codeunit 1521 "Workflow Response Handling":
    // release/reopen of the custom documents, approval e-mails and response predecessors.

    Permissions = tabledata "Sales Header" = rm, tabledata "Purchase Header" = rm, tabledata "Notification Entry" = imd;

    trigger OnRun()
    begin
    end;

    var
        WorkflowResponseHandling: Codeunit "Workflow Response Handling";
        CustomWorkflowEventHandling: Codeunit "Custom Workflow Event Handling";

    procedure FnSendEmaiNotificationOnPurchDocApproval(PurchaseHeader: Record "Purchase Header")
    var
        PurchaseH: Record "Purchase Header";
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        FileDirectory: Text[100];
        FileName: Text[100];
        ReportID: Integer;
        Object: Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer2: Record Customer;
        Cust: Record Customer;
        cr: Integer;
        lf: Integer;
        EmailBody: array[2] of Text[30];
        BodyText: Text[250];
        mymail: Codeunit Mail;
        DefaultPrinter: Text[200];
        WindowisOpen: Boolean;
        SendingDate: Date;
        SendingTime: Time;
        Counter: Integer;
        cu400: Codeunit "Email Message";
        cu400Email: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        DocLog: Record "Document E-mail Log";
        BranchName: Code[80];
        DimValue: Record "Dimension Value";
        SenderAddress: Text[100];
        CustEmail: Text[100];
        UserSetup: Record "User Setup";
        HRSetup: Record "Company Information";
        Emp: Record Vendor;
        PayrollMonth: Date;
        PayrollMonthText: Text[30];
        PayPeriodtext: Text;
        PayPeriod: Record "Payroll PeriodX";
        CompInfo: Record "Company Information";
        DateFilter: Text;
        FromDate: Date;
        ToDate: Date;
        FromDateS: Text;
        ToDateS: Text;
        vend: Record Vendor;
        StartDate: Date;
        EndDAte: Date;
        EmailVerifier: Codeunit Payroll3;
        IsEmailValid: Boolean;
        PPayableSetup: Record "Purchases & Payables Setup";
        RequesterName: Text[100];
        RequesterEmail: Text[100];
        emailhdr: Text[100];
    begin
        ///Notifying Procurement Manager and the Requester on Document approval 22.10.2019 Hunaina
        PurchaseH.RESET;
        PurchaseH.SETRANGE(PurchaseH."No.",PurchaseHeader."No.");
        PurchaseH.SETRANGE("Document Type",PurchaseH."Document Type"::"Purchase Requisition");
        IF PurchaseH.FIND('-') THEN BEGIN

           CompInfo.GET;
           HRSetup.GET;
           PPayableSetup.GET;

        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", PurchaseHeader."Requester ID");
        //UserSetup.SETRANGE("User ID", PurchaseH."Requester ID");
        IF UserSetup.FINDSET THEN BEGIN
        RequesterName:= UserSetup."Employee Name";
        RequesterEmail:=UserSetup."E-Mail";
        END;

        Window.OPEN('Notifying the Requester and Deputy Director SCM...');

        WindowisOpen := TRUE;


        Counter:=Counter+1;

        //Create message
        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";

        IF PPayableSetup."Procurement Manager Email" = '' THEN
          ERROR('Please Contact the IT Admin to specify the Procurement Manager E-mail address under Purchases&Payable Setup page!!');
          CustEmail:=PPayableSetup."Procurement Manager Email";

        IF RequesterEmail='' THEN
         ERROR('Please Contact the IT Admin to specify the Requester E-mail address under User Setup page!!');
          RequesterEmail:=UserSetup."E-Mail";

        IF CustEmail='' THEN
         EXIT;
        emailhdr:='DOCUMENT APPROVAL NOTIFICATION:';

        cu400.Create(RequesterEmail, emailhdr, 'Dear '+RequesterName+'<BR>This is to notify you that purchase Requisition No. '+ PurchaseH."No."+' has been approved</BR>', TRUE);

        EmailHelper.AddRecipients(cu400, Enum::"Email Recipient Type"::Cc, CustEmail);

        cu400.AppendToBody('<BR><BR>Kind Regards,'+
        '<BR><BR>'+CompInfo.Name+'.<BR>');


        if not cu400Email.Send(cu400, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        SendingDate:=TODAY;
        SendingTime:=TIME;

         SLEEP(1000);
         Window.CLOSE;

        END;
    end;

    procedure FnSendEmaiNotificationOnCommitteeDocApproval(CommitteeH: Record "Tender Commitee Appointment1")
    var
        CommitteeHeader: Record "Tender Commitee Appointment1";
        CommitteeLines: Record "Commitee Members";
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        ReportID: Integer;
        Object: Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer2: Record Customer;
        Cust: Record Customer;
        cr: Integer;
        lf: Integer;
        EmailBody: array[2] of Text[30];
        BodyText: Text[250];
        mymail: Codeunit Mail;
        DefaultPrinter: Text[200];
        WindowisOpen: Boolean;
        SendingDate: Date;
        SendingTime: Time;
        Counter: Integer;
        cu400: Codeunit "Email Message";
        cu400Email: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        DocLog: Record "Document E-mail Log";
        BranchName: Code[80];
        DimValue: Record "Dimension Value";
        SenderAddress: Text[100];
        CommitteeMemberEmail: Text[100];
        CommitteeMemberName: Text[100];
        UserSetup: Record "User Setup";
        HRSetup: Record "Company Information";
        Emp: Record Employee;
        CompInfo: Record "Company Information";
        DateFilter: Text;
        FromDate: Date;
        ToDate: Date;
        FromDateS: Text;
        ToDateS: Text;
        StartDate: Date;
        EndDAte: Date;
        RequesterName: Text[100];
        RequesterEmail: Text[100];
        emailhdr: Text[100];
    begin
        ///Notifying Committee Members on Committee Document fully approval 22.10.2019 Hunaina
        CommitteeHeader.RESET;
        CommitteeHeader.SETRANGE(CommitteeHeader."Appointment No",CommitteeH."Appointment No");
        IF CommitteeHeader.FIND('-') THEN BEGIN
          CommitteeLines.RESET;
          CommitteeLines.SETRANGE("Appointment No", CommitteeHeader."Appointment No");
          IF CommitteeLines.FINDSET THEN BEGIN
            REPEAT
            Emp.RESET;
            Emp.SETRANGE("No.",CommitteeLines."Employee No");
            IF Emp.FINDSET THEN BEGIN
            CommitteeMemberEmail:= Emp."Company E-Mail";
            CommitteeMemberName:=Emp."First Name"+'  '+Emp."Middle Name"+'  '+Emp."Last Name";

        CompInfo.GET;
        HRSetup.GET;

        Window.OPEN('Notifying the Committee Members...');

        WindowisOpen := TRUE;

        Counter:=Counter+1;

        //Create message
        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";

        IF CommitteeMemberEmail='' THEN
         ERROR('Please Contact the IT Admin to specify the Member E-mail address under Employee Card Setup page!!');
          CommitteeMemberEmail:= Emp."Company E-Mail";
        emailhdr:='DOCUMENT APPROVAL NOTIFICATION:';

        cu400.Create(CommitteeMemberEmail, emailhdr, 'Dear '+CommitteeMemberName +'<BR> You have been appointed to participate in the  '+ CommitteeHeader."Committee Name" + 'for' + CommitteeHeader.Title + 'at' + CommitteeHeader.Location +' offices</BR>', TRUE);

        cu400.AppendToBody('<BR><BR>Kind Regards,'+
        '<BR><BR>'+CompInfo.Name+'.<BR>');
        if not cu400Email.Send(cu400, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        SendingDate:=TODAY;
        SendingTime:=TIME;

         SLEEP(1000);
         Window.CLOSE;
         END;
            UNTIL CommitteeLines.NEXT=0;
            END;
        END;
    end;

    procedure FnSendEmaiNotificationOnPaymentDocApproval(PaymentsTable: Record Payments)
    var
        Payments: Record Payments;
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        FileDirectory: Text[100];
        FileName: Text[100];
        ReportID: Integer;
        Object: Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer2: Record Customer;
        Cust: Record Customer;
        cr: Integer;
        lf: Integer;
        EmailBody: array[2] of Text[30];
        BodyText: Text[250];
        mymail: Codeunit Mail;
        DefaultPrinter: Text[200];
        WindowisOpen: Boolean;
        SendingDate: Date;
        SendingTime: Time;
        Counter: Integer;
        cu400: Codeunit "Email Message";
        cu400Email: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        DocLog: Record "Document E-mail Log";
        BranchName: Code[80];
        DimValue: Record "Dimension Value";
        SenderAddress: Text[100];
        CustEmail: Text[100];
        UserSetup: Record "User Setup";
        HRSetup: Record "Company Information";
        Emp: Record Vendor;
        PayrollMonth: Date;
        PayrollMonthText: Text[30];
        PayPeriodtext: Text;
        PayPeriod: Record "Payroll PeriodX";
        CompInfo: Record "Company Information";
        DateFilter: Text;
        FromDate: Date;
        ToDate: Date;
        FromDateS: Text;
        ToDateS: Text;
        vend: Record Vendor;
        StartDate: Date;
        EndDAte: Date;
        EmailVerifier: Codeunit Payroll3;
        IsEmailValid: Boolean;
        PPayableSetup: Record "Purchases & Payables Setup";
        RequesterName: Text[100];
        RequesterEmail: Text[100];
        emailhdr: Text[100];
    begin
        ///Notifying Procurement Manager and the Requester on Document approval 22.10.2019 Hunaina
        Payments.RESET;
        Payments.SETRANGE(Payments."No.",PaymentsTable."No.");
        //Payments.SETRANGE("Document Type",Payments."Document Type"::);
        IF Payments.FIND('-') THEN BEGIN

           CompInfo.GET;
           HRSetup.GET;
           PPayableSetup.GET;

        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", PaymentsTable."Created By");
        //UserSetup.SETRANGE("User ID", Payments."Requester ID");
        IF UserSetup.FINDSET THEN BEGIN
        RequesterName:= UserSetup."Employee Name";
        RequesterEmail:=UserSetup."E-Mail";
        END;

        Window.OPEN('Notifying the Requester......');

        WindowisOpen := TRUE;


        Counter:=Counter+1;

        //Create message
        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";

        // IF PPayableSetup."Procurement Manager Email" = '' THEN
        //  ERROR('Please Contact the IT Admin to specify the Procurement Manager E-mail address under Purchases&Payable Setup page!!');
        //  CustEmail:=PPayableSetup."Procurement Manager Email";

        IF RequesterEmail='' THEN
         ERROR('Please Contact the IT Admin to specify the Requester E-mail address under User Setup page!!');
          RequesterEmail:=UserSetup."E-Mail";

        // IF CustEmail='' THEN
        // EXIT;

        //MESSAGE:='This is to notify you that Payment No. ' +  Payments."No." + ' has been approved';
        emailhdr:='DOCUMENT APPROVAL NOTIFICATION:';

        cu400.Create(RequesterEmail, emailhdr, 'Dear '+RequesterName+'<BR>This is to notify you that Payment No. '+ Payments."No."+' has been approved</BR>', TRUE);

        //cu400.AddCC(CustEmail);

        cu400.AppendToBody('<BR><BR>Kind Regards,'+
        '<BR><BR>'+CompInfo.Name+'.<BR>');


        if not cu400Email.Send(cu400, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        SendingDate:=TODAY;
        SendingTime:=TIME;

         SLEEP(1000);
         Window.CLOSE;

        END;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnReleaseDocument', '', false, false)]
    local procedure HandleReleaseDocument(RecRef: RecordRef; var Handled: Boolean)
    var
        ApprovalEntry: Record "Approval Entry";
        WorkflowWebhookEntry: Record "Workflow Webhook Entry";
        ReleasePurchaseDocument: Codeunit "Release Purchase Document";
        ReleaseSalesDocument: Codeunit "Release Sales Document";
        ReleaseIncomingDocument: Codeunit "Release Incoming Document";
        ReleaseImprestMemo: Codeunit "Imprest Memo";
        ReleasePayments: Codeunit Payments;
        ReleasePayPeriod: Codeunit "Release Payroll period";
        ReleaseDoc: Codeunit "Release Approval Document";
        LeaveApp: Record "HR Leave Application";
        Procurement: Record "Procurement Request";
        Variant: Variant;
    begin
        Variant := RecRef;
        CASE RecRef.NUMBER OF
          DATABASE::"Imprest Memo":
            ReleaseImprestMemo.PerformManualRelease(Variant);
          DATABASE::Payments:
          BEGIN
            ReleasePayments.PerformManualRelease(Variant);
            ///Sending Notifications on approvals of Payments...30.03.2021 Muraya
            FnSendEmaiNotificationOnPaymentDocApproval(Variant);
            ///.....End 0.03.2021 Muraya
           END;
          //
           //Added by Kugun on 01/05/2016
          DATABASE::"Payroll PeriodX":
          ReleasePayPeriod.PerformManualRelease(Variant);
          //Salary Vouchers
           DATABASE::"Payroll Header":
            ReleasePayments.PerformSalaryRelease(Variant);
          //
          DATABASE::"HR Leave Application":
          ReleaseDoc.ReleaseLeaveApp(Variant);

          DATABASE::"Copyright Registration Table":
          ReleaseDoc.ReleaseCopyReg(Variant);
          //overtime
          DATABASE::"Overtime Header":
          ReleaseDoc.ReleaseOvertime(Variant);
          DATABASE::"Training Requests":
          ReleaseDoc.ReleaseTrainingApp(Variant);

        //Grant Funding Application
          DATABASE::"Grant Funding Application":
          ReleaseDoc.ReleaseGFA(Variant);

        //Project Contract
          DATABASE::"Project Contract Header":
          ReleaseDoc.ReleaseProjectContract(Variant);

        //Fleet Requisition
          DATABASE::"Transport Requisition":
          ReleaseDoc.ReleaseFleet(Variant);

        DATABASE::"File Movement Header":
        ReleaseDoc.ReleaseFileMovement(Variant);
         //Procurement method
          DATABASE::"Procurement Request":
          ReleaseDoc.ReleaseProcDOc(Variant);

         //Inspection......22.10.2019 Hunaina
          DATABASE::"Inspection Header1":
          ReleaseDoc.ReleaseInspectionDOc(Variant);

         //Committee......22.10.2019 Hunaina
          DATABASE::"Tender Commitee Appointment1":
          BEGIN
          ReleaseDoc.ReleaseCommitteeDOc(Variant);
          ///Sending Notifications on approvals of Committee Document...22.10.2019 Hunaina
            FnSendEmaiNotificationOnCommitteeDocApproval(Variant);
        ///.....End 22.10.2019 Hunaina
          END;
        //File Movement
         /* DATABASE::"File Movement Header":
          ReleaseDoc.ReleaseFileMovement(Variant)*/
           //RFI
          DATABASE::"Request For Information":
          ReleaseDoc.ReleaseIFP(Variant);
          //Vendor Debarment Voucher
          DATABASE::"Vendor Debarment Voucher":
          ReleaseDoc.ReleaseVendDebarment(Variant);

        //Procurement Plan
          DATABASE::"Procurement Plan":
          ReleaseDoc.ReleaseProcPlan(Variant);
          //Tender Committe
          DATABASE::"IFS Tender Committee":
          ReleaseDoc.ReleaseTenderCommitte(Variant);
          //Bid Evaluation
          DATABASE::"Bid Evaluation Register":
          ReleaseDoc.ReleaseBidEvaluation(Variant);
          //Bid Opening
          DATABASE::"Bid Opening Register":
          ReleaseDoc.ReleaseBidOpening(Variant);
          //Bid Tabulation
          DATABASE::"Bid Tabulation Header":
          ReleaseDoc.ReleaseBidTabulation(Variant);
          //IFS
          DATABASE::"Standard Purchase Code":
          ReleaseDoc.ReleaseITT(Variant);


          ELSE
            EXIT;
        END;
        Handled := TRUE;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnOpenDocument', '', false, false)]
    local procedure HandleOpenDocument(RecRef: RecordRef; var Handled: Boolean)
    var
        ApprovalEntry: Record "Approval Entry";
        WorkflowWebhookEntry: Record "Workflow Webhook Entry";
        ReleasePurchaseDocument: Codeunit "Release Purchase Document";
        ReleaseSalesDocument: Codeunit "Release Sales Document";
        ReleaseIncomingDocument: Codeunit "Release Incoming Document";
        ReleaseImprestMemo: Codeunit "Imprest Memo";
        ReleasePayments: Codeunit Payments;
        ReleasePayPeriod: Codeunit "Release Payroll period";
        ReleaseDoc: Codeunit "Release Approval Document";
        Variant: Variant;
    begin
        Variant := RecRef;
        CASE RecRef.NUMBER OF
            DATABASE::"Imprest Memo":
            ReleaseImprestMemo.Reopen(Variant);
          DATABASE::Payments:
            ReleasePayments.Reopen(Variant);
          DATABASE::"Payroll PeriodX":
          ReleasePayPeriod.Reopen(Variant);
          DATABASE::"HR Leave Application":
          ReleaseDoc.ReopenLeaveApp(Variant);
          DATABASE::"Copyright Registration Table":
          ReleaseDoc.ReopenCopyReg(Variant);
          DATABASE::"Overtime Header":
          ReleaseDoc.ReopenOvertime(Variant);
          DATABASE::"Training Requests":
          ReleaseDoc.ReopenTrainingApp(Variant);
           DATABASE::"Grant Funding Application":
          ReleaseDoc.ReopenGFA(Variant);
           DATABASE::"Project Contract Header":
          ReleaseDoc.ReopenProjectContract(Variant);
            DATABASE::"Transport Requisition":
          ReleaseDoc.ReopenFleet(Variant);
          DATABASE::"Payroll Header":
          ReleasePayments.PerformSalaryReopen(Variant);
          DATABASE::"Procurement Request":
           ReleaseDoc.ReopenProcDoc(Variant);
          ///Inspection....22.10.2019 Hunaina
           DATABASE::"Inspection Header1":
           ReleaseDoc.ReopenInspectionDoc(Variant);
           ///Committee....22.10.2019 Hunaina
           DATABASE::"Tender Commitee Appointment1":
           ReleaseDoc.ReopenCommitteeDoc(Variant);

            DATABASE::"File Movement Header":
           ReleaseDoc.ReopenFileMovement(Variant);
           DATABASE::"Request For Information":
          ReleaseDoc.ReopenIFP(Variant);

          DATABASE::"Vendor Debarment Voucher":
          ReleaseDoc.ReopenVendDebarment(Variant);

          DATABASE::"Procurement Plan":
          ReleaseDoc.ReopenProcPlan(Variant);
          //Tender Committe
          DATABASE::"IFS Tender Committee":
          ReleaseDoc.ReopenTenderCommitte(Variant);

          //Bid Evaluation
          DATABASE::"Bid Evaluation Register":
          ReleaseDoc.ReopenBidEvaluation(Variant);
          //Bid Opening
          DATABASE::"Bid Opening Register":
          ReleaseDoc.ReopenBidOpening(Variant);
          //Bid Tabulation
          DATABASE::"Bid Tabulation Header":
          ReleaseDoc.ReopenBidTabulation(Variant);
          //IFS
          DATABASE::"Standard Purchase Code":
          ReleaseDoc.ReopenITT(Variant);



          ELSE
            EXIT;
        END;
        Handled := TRUE;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnBeforeReleaseDocument', '', false, false)]
    local procedure NotifyOnPurchDocApproval(var Variant: Variant)
    var
        RecRef: RecordRef;
    begin
        // BC14 sent this notification right after an approved purchase document was released.
        RecRef.GETTABLE(Variant);
        IF RecRef.NUMBER = DATABASE::"Purchase Header" THEN
          FnSendEmaiNotificationOnPurchDocApproval(Variant);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnAddWorkflowResponsePredecessorsToLibrary', '', false, false)]
    local procedure AddCustomResponsePredecessors(ResponseFunctionName: Code[128])
    begin
        CASE ResponseFunctionName OF
          WorkflowResponseHandling.SetStatusToPendingApprovalCode:
            BEGIN
            //Added By Coremen on 28/11/2015
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendImpMemoForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendPaymentsForApprovalCode);
              //
              //Added By Kugun on 01/05/2016
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendPayPeriodForApprovalCode);
              //
              //Salaryvouchers
               WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendSalaryForApprovalCode);
              //copyright registration
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendCopyRegForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendOvertimeForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendTrainingAppForApprovalCode);
              //Grant Funding Application
               WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendGFAForApprovalCode);
               //Fleet Requisition
               WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendFleetForApprovalCode);
              //Project Contracts
               WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendProjectContractForApprovalCode);
               WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendProcDocForApprovalCode);
               WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendFileMovementForApprovalCode);
               ///Committee....22.10.2019 Hunaina
               WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendCommitteeDocForApprovalCode);
               ///Inspection...22.10.2019 Hunainah
               WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendInspectionDocForApprovalCode);
               WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendIFPForApprovalCode);
               WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendVendDebarmentForApprovalCode);
               WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendProcPlanForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendTenderCommitteForApprovalCode);
                 WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendBidEvaluationForApprovalCode);
                 WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendBidOpeningForApprovalCode);
                 WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendBidTabulationForApprovalCode);
                 WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendIFSForApprovalCode);
            END;
          WorkflowResponseHandling.CreateApprovalRequestsCode:
            BEGIN
            //Added by Coremen on 28/11/2015
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendImpMemoForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendPaymentsForApprovalCode);
              //
              //Added by Kugun on 01/05/2016
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendPayPeriodForApprovalCode);
              //Salary Vouchers;
               WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendSalaryForApprovalCode);
              //Copyright Registration
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendCopyRegForApprovalCode);
              //Overtime Application
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendOvertimeForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendTrainingAppForApprovalCode);
              //Grant Funding Application
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendGFAForApprovalCode);
              //Fleet Requisition
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendFleetForApprovalCode);
              //Project Contract
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendProjectContractForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendProcDocForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendFileMovementForApprovalCode);
              ///Inspection...22.10.2019 Hunaina
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendInspectionDocForApprovalCode);
              ///Committee...22.10.2019 Hunaina
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendCommitteeDocForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendIFPForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendVendDebarmentForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendProcPlanForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendTenderCommitteForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendBidEvaluationForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendBidOpeningForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendBidTabulationForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendIFSForApprovalCode);
            END;
          WorkflowResponseHandling.SendApprovalRequestForApprovalCode:
            BEGIN
            //Added by Coremen on 28/11/2015
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendImpMemoForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendPaymentsForApprovalCode);
              //
              //Added by Kugun on 01/05/2016
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendPayPeriodForApprovalCode);
              //Salary Voucher
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendSalaryForApprovalCode);
              //Copyright registration
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendCopyRegForApprovalCode);
              //Overtime Application
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendOvertimeForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendTrainingAppForApprovalCode);
              //Grant Funding Application
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendGFAForApprovalCode);
              //Fleet Requisition
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendFleetForApprovalCode);
              //Project Contracts
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode,CustomWorkflowEventHandling.RunWorkflowOnSendProjectContractForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendProcDocForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendFileMovementForApprovalCode);
              ///Inspection....22.10.2019 Hunaina
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendInspectionDocForApprovalCode);
              ///Committee.....22.10.2019 Hunaina
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendCommitteeDocForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendIFPForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendVendDebarmentForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendProcPlanForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendTenderCommitteForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendBidEvaluationForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendBidOpeningForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendBidTabulationForApprovalCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnSendIFSForApprovalCode);
            END;
          WorkflowResponseHandling.OpenDocumentCode:
            BEGIN
            //Added by Coremen on 28/11/2015
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode,CustomWorkflowEventHandling.RunWorkflowOnCancelImpMemoApprovalRequestCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode,CustomWorkflowEventHandling.RunWorkflowOnCancelPaymentsApprovalRequestCode);
              //
              //Added by Kugun on 01/05/2016
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode,CustomWorkflowEventHandling.RunWorkflowOnCancelPayPeriodApprovalRequestCode);
              //Salary Vouchers
               WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode,CustomWorkflowEventHandling.RunWorkflowOnCancelSalaryApprovalRequestCode);
              //Copyright Registration
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode,CustomWorkflowEventHandling.RunWorkflowOnCancelCopyRegApprovalRequestCode);
              //Overtime application
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode,CustomWorkflowEventHandling.RunWorkflowOnCancelOvertimeApprovalRequestCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode,CustomWorkflowEventHandling.RunWorkflowOnCancelTrainingAppApprovalRequestCode);
               //Grant Funding Application
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode,CustomWorkflowEventHandling.RunWorkflowOnCancelGFAApprovalRequestCode);
              //Fleet Requisition
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode,CustomWorkflowEventHandling.RunWorkflowOnCancelFleetApprovalRequestCode);
              //Project Contracts
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode,CustomWorkflowEventHandling.RunWorkflowOnCancelProjectContractApprovalRequestCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode,CustomWorkflowEventHandling.RunWorkflowOnCancelProcDocApprovalRequestCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode,CustomWorkflowEventHandling.RunWorkflowOnCancelFileMovementApprovalRequestCode);
              ///Inspection.....22.10.2019 Hunaina
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode,CustomWorkflowEventHandling.RunWorkflowOnCancelInspectionDocApprovalRequestCode);
              ///Committee.....22.10.2019 Hunaina
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode,CustomWorkflowEventHandling.RunWorkflowOnCancelCommitteeDocApprovalRequestCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode,CustomWorkflowEventHandling.RunWorkflowOnCancelIFPApprovalRequestCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode,CustomWorkflowEventHandling.RunWorkflowOnCancelVendDebarmentApprovalRequestCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode,CustomWorkflowEventHandling.RunWorkflowOnCancelProcPlanApprovalRequestCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode,CustomWorkflowEventHandling.RunWorkflowOnCancelTenderCommitteApprovalRequestCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode,CustomWorkflowEventHandling.RunWorkflowOnCancelBidEvaluationApprovalRequestCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode,CustomWorkflowEventHandling.RunWorkflowOnCancelBidOpeningApprovalRequestCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode,CustomWorkflowEventHandling.RunWorkflowOnCancelBidTabulationApprovalRequestCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode,CustomWorkflowEventHandling.RunWorkflowOnCancelIFSApprovalRequestCode);
            END;
          WorkflowResponseHandling.CancelAllApprovalRequestsCode:
            BEGIN
             //Added by Coremen on 28/11/2015
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnCancelImpMemoApprovalRequestCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnCancelPaymentsApprovalRequestCode);
              //
             //Added by Kugun on 01/05/2016
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnCancelPayPeriodApprovalRequestCode);
              //Salary Vouchers
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnCancelSalaryApprovalRequestCode);
              //Copyright reg
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnCancelCopyRegApprovalRequestCode);
              //Overtime Application
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnCancelOvertimeApprovalRequestCode);
               WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnCancelTrainingAppApprovalRequestCode);
               //Grant Funding Application
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnCancelGFAApprovalRequestCode);
               //Fleet Requisition
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnCancelFleetApprovalRequestCode);
               //Project Contracts
               WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnCancelProjectContractApprovalRequestCode);
               WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnCancelProcDocApprovalRequestCode);
               WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnCancelFileMovementApprovalRequestCode);
               ///Inspection.....22.10.2019 Hunaina
               WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnCancelInspectionDocApprovalRequestCode);
               ///Committee....22.10.2019 Hunaina
               WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnCancelCommitteeDocApprovalRequestCode);
               WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnCancelIFPApprovalRequestCode);
               WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnCancelVendDebarmentApprovalRequestCode);
               WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnCancelProcPlanApprovalRequestCode);
               WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnCancelTenderCommitteApprovalRequestCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnCancelBidEvaluationApprovalRequestCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnCancelBidOpeningApprovalRequestCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnCancelBidTabulationApprovalRequestCode);
              WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode,CustomWorkflowEventHandling.RunWorkflowOnCancelIFSApprovalRequestCode);
            END;
        END;
    end;
}
