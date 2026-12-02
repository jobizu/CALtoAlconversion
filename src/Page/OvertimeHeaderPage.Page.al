page 69130 "Overtime Header Page"
{
    SourceTable = "Overtime Header";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Application Code"; "Application Code")
                {
                    Editable = true;
                }
                field("EMp No."; "EMp No.")
                {
                    Editable = false;
                }
                field(Name; Name)
                {
                    Editable = false;
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Convert to pay"; "Convert to pay")
                {
                }
                field("Convert to Leave"; "Convert to Leave")
                {
                }
                field("Weekday Hours"; "Weekday Hours")
                {
                }
                field("Weekend Hours"; "Weekend Hours")
                {
                    Editable = true;
                }
                field("Application Date"; "Application Date")
                {
                }
                field("Dim Code 1"; "Dim Code 1")
                {
                    Editable = false;
                }
                field("Dim Code 2"; "Dim Code 2")
                {
                    Editable = false;
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                    Editable = false;
                }
            }
            group(Control1000000017)
            {
                Caption = 'Overtime Details';
                part(Control1000000004; "Overtime Lines")
                {
                    SubPageLink = "EmpNo." = field("EMp No."), "Application Code" = field("Application Code");
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action(Action1000000007)
            {

                trigger OnAction()
                begin
                    //IF "Convert to Leave" = TRUE THEN
                end;
            }
            action(Action1000000008)
            {
            }
            action(Approval)
            {
                Caption = 'Approvals';
                Promoted = true;
                Image = Approval;
                PromotedCategory = Category4;

                trigger OnAction()
                var
                    ApprovalEntries: Page "Approval Entries";
                begin
                    /*DocumentType:=DocumentType::Overtime;
                    ApprovalEntries.SetRecordFilters(DATABASE::Overtime,BC14Compatibility.ApprovalDocumentType(DocumentType),"Application Code");
                    ApprovalEntries.RUN;*/
                end;
            }
            action("Send Approval Request")
            {
                Caption = 'Send A&pproval Request';
                Promoted = true;
                Image = SendApprovalRequest;
                PromotedCategory = Category4;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                    Text001: Label 'This transaction is already pending approval';
                begin



                    /*
                    IF "Paying Type"="Paying Type"::" " THEN
                    ERROR('Kindly spceify the paying type')

                    ELSE IF ("Paying Vendor Account"<>'') AND ("Paying Bank Account"<>'') THEN
                    ERROR('You cannot have both paying bank and paying vendor, choose one')

                    ELSE IF ("Paying Type"="Paying Type"::Vendor) AND ("Paying Vendor Account"='') THEN
                    ERROR('Kindly spceify the paying vendor account')

                    ELSE IF ("Paying Type"="Paying Type"::Bank) AND ("Paying Bank Account"='') THEN
                    ERROR('Kindly spceify the paying bank account');


                    IF NOT LinesExists THEN
                       ERROR('There are no Lines created for this Document');
                    //Ensure No Items That should be committed that are not
                    IF LinesCommitmentStatus THEN
                      ERROR('There are some lines that have not been committed');

                    PayLine.RESET;
                    PayLine.SETRANGE(PayLine.No,"No.");
                    PayLine.SETRANGE(PayLine.Type,'MEMBER');
                    IF PayLine.FIND('-') THEN BEGIN
                    IF PayLine."Transaction Type"=PayLine."Transaction Type"::" " THEN
                    ERROR('Transaction Type cannot be blank in payment lines');
                    END;

                    TESTFIELD(Payee);
                    //Release the PV for Approval


                    BankAcc.RESET;
                    BankAcc.SETRANGE(BankAcc."No.","Paying Bank Account");
                    BankAcc.SETRANGE(BankAcc."Bank Type",BankAcc."Bank Type"::Cash);
                    IF BankAcc.FIND('-') THEN BEGIN
                    BankAcc.CALCFIELDS(BankAcc.Balance);

                    IF  BankAcc.Balance<0 THEN
                    ERROR('Kindly ensure that the petty cash float is enough') ;
                    END;
                    */

                    IF CustomApprovalsMgmt.CheckOvertimeApprovalsWorkflowEnabled(Rec) THEN
                      CustomApprovalsMgmt.OnSendOvertimeForApproval(Rec);
                end;
            }
            action("Cancel Approval REquest")
            {
                Caption = 'Cancel Approval Re&quest';
                Promoted = true;
                Image = Cancel;
                PromotedCategory = Category4;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                begin
                    CustomApprovalsMgmt.OnCancelOvertimeApprovalRequest(Rec);
                end;
            }
            // BC29: Page 'Missing Page 52018537' is missing
            // action("Fill Overtime Details")
            // {
                // RunObject = page "Missing Page 52018537";
                // Visible = false;
            // }
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        HRSETUP: Record "Human Resources Setup";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,JV,"Member Closure","Account Opening",Batch,"Payment Voucher","Petty Cash",Requisition,Loan,Interbank,Imprest,Checkoff,"FOSA Account Opening",StandingOrder,HRJob,HRLeave,HRTraining,"HREmp Requsition",MicroTrans,"Account Reactivation","Overdraft ",BLA,"Benevolent Fund","Staff Claim",TransportRequisition,FuelRequisition,DailyWorkTicket,StaffLoan,HRBatch,Overtime,FTransfer,"Edit Member","Loan Officer",HREmp;
}
