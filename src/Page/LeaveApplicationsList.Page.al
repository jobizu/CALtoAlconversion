page 69206 "Leave Applications List"
{
    Caption = 'Leave Applications ';
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "HR Leave Application";
    SourceTableView = where(Status = filter(Open | "Pending Approval"));
    PageType = List;
    CardPageId = "Leave Application Card";

    layout
    {
        area(Content)
        {
            repeater(Control1102755000)
            {
                Editable = false;
                field("Application Code"; "Application Code")
                {
                    Caption = 'Application No';
                    StyleExpr = TRUE;
                }
                field("Employee No"; "Employee No")
                {
                }
                field("Leave Type"; "Leave Type")
                {
                    Editable = false;
                }
                field("Days Applied"; "Days Applied")
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("Return Date"; "Return Date")
                {
                }
                field(Supervisor; Supervisor)
                {
                }
                field("End Date"; "End Date")
                {
                }
                field("Reliever Name"; "Reliever Name")
                {
                    Visible = false;
                }
                field("Employee Name"; "Employee Name")
                {
                }
                field(Status; Status)
                {
                    Style = StrongAccent;
                    StyleExpr = TRUE;
                }
            }
        }
        area(FactBoxes)
        {
            part(Control1102755006; "HR Leave Applications Factbox")
            {
                SubPageLink = "No." = field("Employee No");
            }
            systempart(Control1102755004; Outlook)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1000000011)
            {
                Caption = '&Show';
                action(Action1000000010)
                {
                    Caption = 'Comments';
                    Promoted = true;
                    Image = Comment;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,"Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Bank Slip",Grant,"Grant Surrender","Employee Requisition","Leave Application","Training Application","Transport Requisition";
                    begin
                        DocumentType:=DocumentType::"Leave Application";
                        /*
                        ApprovalComments.Setfilters(DATABASE::"HR Leave Application",DocumentType,"Application Code");
                        ApprovalComments.SetUpLine(DATABASE::"HR Leave Application",DocumentType,"Application Code");
                        ApprovalComments.RUN;
                        */
                    end;
                }
            }
            group(Action1000000009)
            {
                Caption = 'F&unctions';
                action(Action1000000008)
                {
                    Caption = '&Approvals';
                    Promoted = true;
                    Image = Approvals;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        DocumentType:=DocumentType::"Leave Application";
                        ApprovalEntries.SetRecordFilters(DATABASE::"HR Leave Application",BC14Compatibility.ApprovalDocumentType(DocumentType),"Application Code");
                        ApprovalEntries.RUN;
                    end;
                }
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    Promoted = true;
                    Enabled = NOT OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    PromotedCategory = New;

                    trigger OnAction()
                    begin
                        /*IF CustomApprovalsMgmt.CheckLeaveAppApprovalsWorkflowEnabled(Rec) THEN
                          CustomApprovalsMgmt.OnSendLeaveAppForApproval(Rec);*/
                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    Promoted = true;
                    Enabled = OpenApprovalEntriesExist;
                    Image = Cancel;
                    PromotedCategory = New;

                    trigger OnAction()
                    begin
                        CustomApprovalsMgmt.OnCancelLeaveAppApprovalRequest(Rec);
                    end;
                }
                action(Action1000000005)
                {
                    Caption = 'Re-Open';
                    Promoted = true;
                    Image = ReopenCancelled;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        Status:=Status::Open;
                        MODIFY;
                    end;
                }
                action(Action1000000004)
                {
                    Caption = 'Print';
                    Promoted = true;
                    Image = PrintForm;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        HRLeaveApp.RESET;
                        HRLeaveApp.SETRANGE(HRLeaveApp."Application Code","Application Code");
                        IF HRLeaveApp.FIND('-') THEN
                        REPORT.RUN(69115,TRUE,TRUE,HRLeaveApp);
                    end;
                }
                action(Action1000000002)
                {
                    Caption = 'Create Leave Ledger Entries';
                    Promoted = true;
                    Visible = false;
                    Image = CreateLinesFromJob;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        CreateLeaveLedgerEntries;
                        RESET;
                    end;
                }
            }
        }
        area(Reporting)
        {
            // BC29: Report 'Missing Report 39005587' is missing
            // action(Action1102755008)
            // {
                // RunObject = report "Missing Report 39005587";
                // Caption = 'Leave Application';
                // Promoted = true;
                // Image = Report;
                // PromotedCategory = Report;
            // }
            // BC29: Report 'Missing Report 39005601' is missing
            // action(Action1102755010)
            // {
                // RunObject = report "Missing Report 39005601";
                // Caption = 'Leave Reimbursements';
                // Promoted = true;
                // Image = Report;
                // PromotedCategory = Report;
            // }
            // BC29: Report 'Missing Report 39005604' is missing
            // action(Action1102755011)
            // {
                // RunObject = report "Missing Report 39005604";
                // Caption = 'Leave Applications List';
                // Promoted = true;
                // Image = Report;
                // PromotedCategory = Report;
            // }
            // BC29: Report 'Missing Report 39005599' is missing
            // action(Action1102755012)
            // {
                // RunObject = report "Missing Report 39005599";
                // Caption = 'Leave Statement';
                // Promoted = true;
                // Image = Report;
                // PromotedCategory = Report;
            // }
            action(Action4)
            {
                RunObject = report "HR Leave Statistics";
                Caption = 'Leave Statistics';
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;

                trigger OnAction()
                begin
                    HREmp.RESET;
                      HREmp.SETRANGE(HREmp."User ID",USERID);
                end;
            }
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        ApprovalEntries: Page "Approval Entries";
        ApprovalComments: Page "Approval Comments";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,"Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Bank Slip",Grant,"Grant Surrender","Employee Requisition","Leave Application";
        HRLeaveApp: Record "HR Leave Application";
        HREmp: Record Employee;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
        OpenApprovalEntriesExist: Boolean;

    procedure TESTFIELDS()
    begin
          TESTFIELD("Leave Type");
          TESTFIELD("Days Applied");
          TESTFIELD("Start Date");
          TESTFIELD(Reliever);
        //`  TESTFIELD(Tests);
    end;

    procedure TestLeaveFamily()
    var
        LeaveFamily: Record "HR Leave Family Groups";
        LeaveFamilyEmployees: Record "HR Leave Family Employees";
        Employees: Record Employee;
    begin
        LeaveFamilyEmployees.SETRANGE(LeaveFamilyEmployees."Employee No","Employee No");
        IF LeaveFamilyEmployees.FINDSET THEN //find the leave family employee is associated with
        REPEAT
          LeaveFamily.SETRANGE(LeaveFamily.Code,LeaveFamilyEmployees.Family);
          LeaveFamily.SETFILTER(LeaveFamily."Max Employees On Leave",'>0');
          IF LeaveFamily.FINDSET THEN //find the status other employees on the same leave family
            BEGIN
              Employees.SETRANGE(Employees."No.",LeaveFamilyEmployees."Employee No");
              Employees.SETRANGE(Employees."Leave Status",Employees."Leave Status"::" ");
              IF Employees.COUNT>LeaveFamily."Max Employees On Leave" THEN
              ERROR('The Maximum number of employees on leave for this family has been exceeded, Contact th HR manager for more information');
            END
        UNTIL LeaveFamilyEmployees.NEXT = 0;
    end;

    trigger OnOpenPage()
    begin

        SETRANGE("Requester ID",USERID);
    end;
}
