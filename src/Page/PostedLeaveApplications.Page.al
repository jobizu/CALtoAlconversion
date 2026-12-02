page 69073 "Posted Leave Applications"
{
    Editable = false;
    Caption = 'Posted Leave Applications';
    SourceTable = "HR Leave Application";
    SourceTableView = where(Status = filter(Released));
    PageType = List;
    CardPageId = "Posted Leave Applications";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("Application Code"; "Application Code")
                {
                }
                field("Leave Type"; "Leave Type")
                {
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
                field("Application Date"; "Application Date")
                {
                }
                field(Status; Status)
                {
                }
                field(Selected; Selected)
                {
                }
                field("Current Balance"; "Current Balance")
                {
                }
                field("Dimension Set ID"; "Dimension Set ID")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field("Total Taken"; "Total Taken")
                {
                }
                field("E-mail Address"; "E-mail Address")
                {
                }
                field("Entry No"; "Entry No")
                {
                }
                field("Start Date Filter"; "Start Date Filter")
                {
                }
                field("Cell Phone Number"; "Cell Phone Number")
                {
                }
                field("Request Leave Allowance"; "Request Leave Allowance")
                {
                }
                field("Leave Allowance Entittlement"; "Leave Allowance Entittlement")
                {
                }
                field("Leave Allowance Amount"; "Leave Allowance Amount")
                {
                }
                field("Details of Examination"; "Details of Examination")
                {
                }
                field("Date of Exam"; "Date of Exam")
                {
                }
                field(Reliever; Reliever)
                {
                }
                field("Reliever Name"; "Reliever Name")
                {
                }
                field(Description; Description)
                {
                    Visible = false;
                }
                field("Fax Number"; "Fax Number")
                {
                    Visible = false;
                }
                field("Number of Previous Attempts"; "Number of Previous Attempts")
                {
                    Visible = false;
                }
                field("Job Tittle"; "Job Tittle")
                {
                    Visible = false;
                }
                field("User ID"; "User ID")
                {
                }
                field("Employee No"; "Employee No")
                {
                }
                field("Mobile Number"; "Mobile Number")
                {
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                    Visible = false;
                }
                field("Approved days"; "Approved days")
                {
                }
                field(RelieverAddress; RelieverAddress)
                {
                }
                field(Grade; Grade)
                {
                }
                field(Reason; Reason)
                {
                }
                field(Department; Department)
                {
                    Visible = false;
                }
                field(Posted; Posted)
                {
                }
                field("Employee Name"; "Employee Name")
                {
                }
                field("Resumption Date"; "Resumption Date")
                {
                }
                field("Job ID"; "Job ID")
                {
                }
                field(Designation; Designation)
                {
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Visible = false;
                }
                field("Department Name"; "Department Name")
                {
                }
                field(HOD; HOD)
                {
                }
                field("Requester ID"; "Requester ID")
                {
                }
                field("Department Code"; "Department Code")
                {
                }
                field("Directorate Code"; "Directorate Code")
                {
                }
                field(Division; Division)
                {
                }
            }
        }
        area(FactBoxes)
        {
            part(WorkflowStatus; "Workflow Status FactBox")
            {
                Visible = ShowWorkflowStatus;
                Enabled = false;
                Editable = false;
                ShowFilter = false;
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1102601026)
            {
                Caption = 'O&rder';
                Image = Order;
                action(Action1102601035)
                {
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    Promoted = false;
                    Image = Dimensions;

                    trigger OnAction()
                    begin
                        ShowDocDim;
                    end;
                }
                action(Action1102601036)
                {
                    Caption = 'Approvals';
                    Promoted = false;
                    Image = Approvals;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                    begin
                        ///ApprovalEntries.SetRecordFilters(DATABASE::"Purchase Header",BC14Compatibility.ApprovalDocumentType("Document Type"),"No.");
                        /*ApprovalEntries.SetRecordFilters(DATABASE::"Purchase Header","Approval Document Type"::"Purchase Requisition","No.");
                        ApprovalEntries.RUN;*/
                    end;
                }
                action(Action1102601030)
                {
                    RunObject = page "Purch. Comment Sheet";
                    Caption = 'Co&mments';
                    Image = ViewComments;
                }
            }
        }
        area(Processing)
        {
            group(Action9)
            {
                Caption = 'General';
                Image = Print;
                action(Action55)
                {
                    RunObject = report "HR Leave Applications List";
                    Ellipsis = true;
                    Caption = '&Print';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Print;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //DocPrint.PrintPurchHeader(Rec);
                    end;
                }
            }
            group(Action10)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                action(Action1102601021)
                {
                    ShortcutKey = 'Ctrl+F9';
                    Caption = 'Re&lease';
                    Enabled = false;
                    Image = ReleaseDoc;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                        //ReleasePurchDoc.PerformManualRelease(Rec);
                    end;
                }
                action(Action1102601022)
                {
                    Caption = 'Re&open';
                    Enabled = false;
                    Image = ReOpen;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                        //ReleasePurchDoc.PerformManualReopen(Rec);
                    end;
                }
                separator(Action1102601023)
                {
                }
            }
            group(Action1000000016)
            {
                Caption = 'Request Approval';
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    Promoted = true;
                    Enabled = false;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        /*IF ApprovalsMgmt.CheckPurchaseApprovalPossible(Rec) THEN
                          ApprovalsMgmt.OnSendPurchaseDocForApproval(Rec);*/
                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    Promoted = true;
                    Enabled = OpenApprovalEntriesExist;
                    Image = Cancel;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        //ApprovalsMgmt.OnCancelPurchaseApprovalRequest(Rec);
                    end;
                }
            }
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        DimMgt: Codeunit DimensionManagement;
        ReportPrint: Codeunit "Test Report-Print";
        DocPrint: Codeunit "Document-Print";
        JobQueueActive: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        ShowWorkflowStatus: Boolean;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        //JobQueueVisible := "Job Queue Status" = "Job Queue Status"::"Scheduled for Posting";
        //HasIncomingDocument := "Incoming Document Entry No." <> 0;
        //SetExtDocNoMandatoryCondition;
        /*OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);*/
    end;

    trigger OnInit()
    begin
        //
    end;

    trigger OnOpenPage()
    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
    begin
        //SetSecurityFilterOnRespCenter;

        JobQueueActive := PurchasesPayablesSetup.JobQueueActive;

        //SETRANGE("Requester ID",USERID);
    end;
}
