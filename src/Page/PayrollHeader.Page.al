page 69029 "Payroll Header"
{
    SourceTable = "Payroll Header";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; "No.")
                {
                }
                field("Document Date"; "Document Date")
                {
                    Editable = false;
                }
                field("Payroll Period"; "Payroll Period")
                {
                }
                field("Gross Pay"; "Gross Pay")
                {
                }
                field("Net Pay"; "Net Pay")
                {
                }
                field("Total Deductions"; "Total Deductions")
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Department Name"; "Department Name")
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
                field("Project Name"; "Project Name")
                {
                }
                field(Posted; Posted)
                {
                }
                field(Status; Status)
                {
                }
                field("Created By"; "Created By")
                {
                    Editable = false;
                }
                field("Date Created"; "Date Created")
                {
                    Editable = false;
                }
                field("Time Created"; "Time Created")
                {
                    Editable = false;
                }
                field("Posted By"; "Posted By")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Time Posted"; "Time Posted")
                {
                    Visible = false;
                    Editable = false;
                }
                field(Description; Description)
                {
                }
            }
            part(Control14; "Payroll Lines")
            {
                SubPageLink = "Payroll Header" = field("No.");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action16)
            {
                action("Run Payroll")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Recalculate;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        emp: Record Employee;
                    begin
                        //CurrPage.SETSELECTIONFILTER(FORMAT("Payroll Period"));
                        //REPORT.RUNMODAL(69004,TRUE,FALSE,REC);


                        emp.SETFILTER(emp."Pay Period Filter",FORMAT("Payroll Period"));
                        //REPORT.RUN(69004,TRUE,TRUE,emp);
                        REPORT.RUN(69007,TRUE,TRUE,emp)


                        /*
                        Assignmat.RESET;
                        Assignmat.SETRANGE(Assignmat.Type,Assignmat.Type::Payment);
                        Assignmat.SETRANGE(Assignmat."Payroll Period","Payroll Period");
                        IF Assignmat.FIND('-') THEN BEGIN
                         REPEAT
                           LineNo:=LineNo+1000;
                           PayrollLines."Line No":=LineNo;
                           PayrollLines."Payroll Header":="No.";
                           PayrollLines."Payroll Group":=Assignmat."Posting Group Filter";
                           PayrollLines."Annuitant Name":=Assignmat."First Name"+' '+Assignmat."Last Name"+' '+Assignmat."Middle Name";
                           //PayrollLines."Basic Arrears":=Assignmat."Basic Pay Arrears";
                           PayrollLines."Basic Pension":=Assignmat."Basic Pay";
                           PayrollLines."Gross Pay":=Assignmat.Amount;
                           PayrollLines.Netpay:=Assignmat.Amount;
                           PayrollLines.Wtax:=Assignmat.Amount;
                           PayrollLines."Annuitant No":=Assignmat."Employee No";
                           PayrollLines."Payroll Period":="Payroll Period";
                           PayrollLines.INSERT;
                         UNTIL Assignmat.NEXT=0;
                        END;
                        */
                    end;
                }
                action("Master Roll")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Report;
                    PromotedCategory = Report;

                    trigger OnAction()
                    begin
                        emp.SETFILTER(emp."Pay Period Filter",FORMAT("Payroll Period"));
                        REPORT.RUN(69032,TRUE,TRUE,emp)
                    end;
                }
                action("Payroll Cost Analysis")
                {
                    RunObject = report "Payroll Cost Analysis";
                    Caption = ' Payroll Cost Analysis';

                    trigger OnAction()
                    begin
                        emp.SETFILTER(emp."Pay Period Filter",FORMAT("Payroll Period"));
                        REPORT.RUN(69055,TRUE,TRUE,emp)
                    end;
                }
                action("Post Payroll")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Post;
                    PromotedCategory = New;

                    trigger OnAction()
                    begin
                        // IF Status<>Status::Approved THEN
                        //   ERROR('Payroll Must be fully approved first before Posting');

                        PayPeriod.SETFILTER(PayPeriod."Starting Date",FORMAT("Payroll Period"));
                        REPORT.RUN(65015,TRUE,TRUE,PayPeriod);


                        DocNumber:='PAYROLL'+FORMAT(DATE2DMY("Payroll Period", 2))+FORMAT(DATE2DMY("Payroll Period", 3));
                        GLEntry.RESET;
                        GLEntry.SETRANGE(GLEntry."Document No.",DocNumber);
                        GLEntry.SETRANGE(GLEntry.Reversed,FALSE);
                        IF GLEntry.FINDFIRST THEN BEGIN
                        Posted:=TRUE;
                        "Posted By":=USERID;
                        "Date Created":=TODAY;
                        "Time Posted":=TIME;
                        MODIFY;


                        END;
                    end;
                }
                action("Post Payroll (Project)")
                {
                    Caption = 'Post Payroll ((Project)';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Post;
                    PromotedCategory = New;

                    trigger OnAction()
                    begin
                        // IF Status<>Status::Approved THEN
                        //   ERROR('Payroll Must be fully approved first before Posting');

                        PayPeriod.SETFILTER(PayPeriod."Starting Date",FORMAT("Payroll Period"));
                        REPORT.RUN(69059,TRUE,TRUE,PayPeriod);

                        DocNumber:='PAYROLL'+FORMAT(DATE2DMY("Payroll Period", 2))+FORMAT(DATE2DMY("Payroll Period", 3));
                        GLEntry.RESET;
                        GLEntry.SETRANGE(GLEntry."Document No.",DocNumber);
                        GLEntry.SETRANGE(GLEntry.Reversed,FALSE);
                        IF GLEntry.FINDFIRST THEN BEGIN
                        Posted:=TRUE;
                        "Posted By":=USERID;
                        "Date Created":=TODAY;
                        "Time Posted":=TIME;
                        MODIFY;


                        END;
                    end;
                }
                action("EFT Export")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = report2;
                    PromotedCategory = Report;

                    trigger OnAction()
                    begin
                        emp.SETFILTER(emp."Pay Period Filter",FORMAT("Payroll Period"));
                        REPORT.RUN(69005,TRUE,TRUE,emp)
                    end;
                }
            }
            group(Action1000000002)
            {
                Caption = 'Print';
                Image = Print;
                action(Action1000000001)
                {
                    Ellipsis = true;
                    Caption = '&Print';
                    Promoted = true;
                    Image = Print;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //DocPrint.PrintPurchHeader(Rec);


                        SETRANGE("No.","No.");
                        REPORT.RUN(69001,TRUE,TRUE,Rec)
                    end;
                }
            }
            group(Action32)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    Promoted = true;
                    Enabled = NOT OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    begin

                        IF CustomApprovalsMgmt.CheckSalaryApprovalsWorkflowEnabled(Rec) THEN
                          CustomApprovalsMgmt.OnSendSalaryForApproval(Rec);
                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    Promoted = true;
                    Enabled = true;
                    Image = Cancel;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    begin
                        CustomApprovalsMgmt.OnCancelSalaryApprovalRequest(Rec);
                    end;
                }
                separator(Action29)
                {
                }
                action(Action28)
                {
                    Caption = 'Approvals';
                    Promoted = true;
                    PromotedIsBig = false;
                    Image = Approvals;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                    begin
                        ApprovalEntries.SetRecordFilters(DATABASE::"Payroll Header","Approval Document Type"::"Salary Voucher","No.");
                        ApprovalEntries.RUN;
                    end;
                }
                action("Re-Open")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = ReOpen;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //OpenDoc.ReopenPayroll(Rec)
                    end;
                }
            }
            group(Action26)
            {
                action(Action24)
                {
                    Caption = '&Navigate';
                    Promoted = true;
                    Image = Navigate;
                    PromotedCategory = Process;
                    Scope = Repeater;

                    trigger OnAction()
                    begin
                        Navigate.SetDoc("Payroll Period","No.");
                        Navigate.RUN;
                    end;
                }
                action("General Ledger Entries")
                {
                    RunObject = page "General Ledger Entries";
                    RunPageLink = "Document No." = field("No."), "Posting Date" = field("Payroll Period");
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = LedgerBook;
                    PromotedCategory = Process;
                }
                action(Action22)
                {
                    RunObject = page "Default Dimensions";
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    RunPageLink = "No." = field("No.");
                    Image = Dimensions;
                }
                action(Action21)
                {
                    RunObject = page "Comment Sheet";
                    Caption = 'Co&mments';
                    Image = ViewComments;
                }
            }
        }
    }

    var
        emp: Record Employee;
        Assignmat: Record "Assignment Matrix-X";
        PayrollLines: Record "Payroll Pay Mode";
        LineNo: Integer;
        OpenApprovalEntriesExist: Boolean;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
        Navigate: Page Navigate;
        Post: Boolean;
        GenLedgerSetup: Record "General Ledger Setup";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",Sclaims,"Imprest Memo","Payment Voucher","Petty Cash"," Imprest","Imprest Surrender",Payroll,"Store Requisition","Purchase Requisition","Leave Application","Bank Transfer","Transport Requisition";
        PayPeriod: Record "Payroll PeriodX";
        DocNumber: Text;
        GLEntry: Record "G/L Entry";

    trigger OnOpenPage()
    begin
        IF Status=Status::Released THEN
          CurrPage.EDITABLE:=FALSE
    end;

    trigger OnAfterGetRecord()
    begin
        IF Status=Status::Released THEN
          CurrPage.EDITABLE:=FALSE
    end;

    trigger OnAfterGetCurrRecord()
    begin
        IF Status=Status::Released THEN
          CurrPage.EDITABLE:=FALSE
    end;
}
