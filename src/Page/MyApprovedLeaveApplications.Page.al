page 69072 "My Approved Leave Applications"
{
    Editable = false;
    Caption = 'My Approved Leave Applications';
    SourceTable = "HR Leave Application";
    SourceTableView = where(Status = const(Released));
    PageType = List;
    CardPageId = "Leave Application Card";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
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
                field("End Date"; "End Date")
                {
                }
                field("Reliever Name"; "Reliever Name")
                {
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
                    PromotedIsBig = false;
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
                    PromotedIsBig = false;
                    Image = Approvals;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                    begin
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
        }
    }

    var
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

        SETRANGE("Requester ID",USERID);
    end;
}
