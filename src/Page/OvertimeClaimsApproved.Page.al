page 69134 "Overtime Claims Approved"
{
    SourceTable = "Overtime Header";
    SourceTableView = where(Status = const(Approved));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Application Code"; "Application Code")
                {
                }
                field("EMp No."; "EMp No.")
                {
                }
                field(Name; Name)
                {
                }
                field(Status; Status)
                {
                }
                field("Convert to pay"; "Convert to pay")
                {
                }
                field("Convert to Leave"; "Convert to Leave")
                {
                }
                field("Weekend Hours"; "Weekend Hours")
                {
                }
                field("Application Date"; "Application Date")
                {
                }
                field("Dim Code 1"; "Dim Code 1")
                {
                }
                field("Dim Code 2"; "Dim Code 2")
                {
                }
                field("Responsibility Center"; "Responsibility Center")
                {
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
                    IF "Convert to Leave" = TRUE THEN
                    "Convert Overtime"();
                end;
            }
            action(Action1000000008)
            {
            }
            action("Send Approval Request")
            {
                Caption = 'Send A&pproval Request';
                Promoted = true;
                Image = SendApprovalRequest;
                PromotedCategory = Category4;

                trigger OnAction()
                var
                    ApprovalMgt: Codeunit "Approvals Mgmt.";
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
                    //ApprovalMgt.SendOvertimeApprovalReq(Rec) ;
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
                    ApprovalMgt: Codeunit "Approvals Mgmt.";
                begin
                    //IF ApprovalMgt.CancelOvertimeAppRequest(Rec,TRUE,TRUE) THEN;
                end;
            }
            // BC29: Page 'Missing Page 52018537' is missing
            // action("Fill Overtime Details`")
            // {
                // RunObject = page "Missing Page 52018537";
            // }
        }
    }

    var
        HRSETUP: Record "Human Resources Setup";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,JV,"Member Closure","Account Opening",Batches,"Payment Voucher","Petty Cash",Requisition,Loan,Imprest,ImprestSurrender,Interbank,Overtime;
}
