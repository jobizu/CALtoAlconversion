page 65129 "Cost Reimbursement Card"
{
    SourceTable = "Project Billable Header";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Project Billable ID"; "Project Billable ID")
                {
                    Editable = false;
                }
                field("Project Type"; "Project Type")
                {
                    Editable = false;
                }
                field("Project ID"; "Project ID")
                {
                }
                field("Financial Year Code"; "Financial Year Code")
                {
                }
                field("Approval Status"; "Approval Status")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("External Document No."; "External Document No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Created By"; "Created By")
                {
                    Editable = false;
                }
                field("Created On"; "Created On")
                {
                    Editable = false;
                }
                field("Total billable Amount"; "Total billable Amount")
                {
                    Editable = false;
                }
                field("Total billable Amount(LCY)"; "Total billable Amount(LCY)")
                {
                    Editable = false;
                }
            }
            part(Control15; "Cost Reimbursement Lines")
            {
                SubPageLink = "Project Billable ID" = field("Project Billable ID"), "Project Type" = field("Project Type"), "Job No." = field("Project ID");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action20)
            {
                Caption = '&Job';
                Image = Job;
                action(Approvals)
                {
                    Promoted = true;
                    Image = Approval;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        ApprovalsMgmt.OpenApprovalEntriesPage(RECORDID);
                    end;
                }
                action("Send Approval Request")
                {
                    Promoted = true;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        ApprovalMgt: Codeunit "Approvals Mgmt.";
                    begin
                        TESTFIELD("Approval Status","Approval Status"::Open);//status must be open.
                        /*TESTFIELD("Created By",USERID); //control so that only the initiator of the document can send for approval
                         IF CustomApprovalsMgmt.CheckGFAApprovalsWorkflowEnabled(Rec) THEN
                          CustomApprovalsMgmt.OnSendGFAForApproval(Rec);*/
                    end;
                }
                action("Cancel Approval Request")
                {
                    Promoted = true;
                    Image = CancelApprovalRequest;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        TESTFIELD("Approval Status","Approval Status"::"Pending Approval");//status must be open.
                        /*TESTFIELD("Created By",USERID); //control so that only the initiator of the document can send for approval
                        CustomApprovalsMgmt.OnCancelGFAApprovalRequest(Rec);*/
                    end;
                }
                separator(Action7)
                {
                }
                action("Suggest Billing Lines")
                {
                    Promoted = true;
                    Image = SuggestLines;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        JobLedgerEntry.RESET;
                        JobLedgerEntry.SETRANGE("Job No.","Project ID");
                        JobLedgerEntry.SETRANGE("Entry Type",JobLedgerEntry."Entry Type"::Usage);
                        IF JobLedgerEntry.FIND('-') THEN BEGIN
                          REPEAT
                             BillableLines.INIT;
                             BillableLines."Project Billable ID":="Project Billable ID";
                             BillableLines."Line Number":=FnGetLastLineNo()+1;
                             BillableLines."Job No.":=JobLedgerEntry."Job No.";
                             BillableLines."Job Task No.":=JobLedgerEntry."Job Task No.";
                             BillableLines."Project Type":=BillableLines."Project Type"::"Time & Material";
                             BillableLines."Original Line Type":= BillableLines."Original Line Type"::Budget;
                             BillableLines."Original Type":=BillableLines."Original Type"::Resource;
                             BillableLines."Billing Line Type":=BillableLines."Billing Line Type"::Billable;
                             BillableLines."Billing Type":= BillableLines."Billing Type"::"G/L Account";
                             BillableLines.Qty:=JobLedgerEntry.Quantity;
                             BillableLines."Unit Price":=JobLedgerEntry."Total Cost";
                             BillableLines."Unit Price (LCY)":=JobLedgerEntry."Total Cost (LCY)";
                             BillableLines."Billing Price":=JobLedgerEntry."Total Cost";
                             BillableLines."Billing Price(LCY)":=JobLedgerEntry."Total Cost (LCY)";
                             BillableLines."Original Description":=JobLedgerEntry.Description;
                             BillableLines.INSERT(TRUE);
                            UNTIL JobLedgerEntry.NEXT=0;
                          END;
                         MESSAGE('Billing lines populated successfully');
                    end;
                }
                action("Post Billable")
                {
                    Caption = 'Post Billable';
                    Promoted = true;
                    Image = Post;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin

                        LineN:=0;
                        BillableLines.RESET;
                        BillableLines.SETRANGE("Project Billable ID","Project Billable ID");
                        BillableLines.SETRANGE("Job No.","Project ID");
                        //BillableLines.SETRANGE(Transferred,FALSE);
                        IF BillableLines.FIND('-') THEN BEGIN
                          REPEAT
                            BillableLines.TESTFIELD(Qty);
                            BillableLines.TESTFIELD("No.");
                            BillableLines.TESTFIELD("Billing Price");
                            BillableLines.TESTFIELD("Billing Price(LCY)");

                            JobPlanningLines.INIT;
                            JobPlanningLines."Line No.":=FnGetLastjbLineNo()+1;
                            JobPlanningLines."Job No.":=BillableLines."Job No.";
                            JobPlanningLines."Job Task No.":=BillableLines."Job Task No.";
                            JobPlanningLines.Type:=BillableLines."Billing Type";
                            JobPlanningLines."No.":=BillableLines."No.";
                            JobPlanningLines.VALIDATE( JobPlanningLines."No.");
                            JobPlanningLines."Document No.":="Project Billable ID";
                            JobPlanningLines.Quantity:=BillableLines.Qty;
                            JobPlanningLines.VALIDATE( JobPlanningLines.Quantity);
                            JobPlanningLines."Line Type":=JobPlanningLines."Line Type"::Billable;
                            JobPlanningLines."Unit Price":=BillableLines."Billing Price";
                            JobPlanningLines."Unit Price (LCY)":=BillableLines."Billing Price(LCY)";
                            JobPlanningLines."Job Budget Templates":=BillableLines."Job Budget Templates";
                            JobPlanningLines.Description:=BillableLines."Billing Description";
                            JobPlanningLines.INSERT(TRUE);
                            //BillableLines.Transferred:=TRUE;
                          UNTIL BillableLines.NEXT=0;
                          END;

                          MESSAGE('Billing Posted Successfully');
                    end;
                }
            }
            group(Action25)
            {
                Caption = '&Job';
                Image = Job;
            }
            group("Research Project")
            {
                action(MilestonesLines)
                {
                    ShortcutKey = 'Shift+Ctrl+P';
                    Caption = 'Milestone Lines';
                    ToolTip = 'View all planning lines for the job. You use this window to plan what items, resources, and general ledger expenses that you expect to use on a job (Budget) or you can specify what you actually agreed with your customer that he should pay for the job (Billable).';
                    ApplicationArea = Jobs;
                    Promoted = true;
                    Image = JobLines;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        MilestoneLine: Record "Milestones Lines";
                        MilestoneLines: Page "Milestones Lines";
                    begin
                        TESTFIELD("Project ID");
                        MilestoneLine.FILTERGROUP(2);
                        MilestoneLine.SETRANGE("Project No","Project ID");
                        MilestoneLine.FILTERGROUP(0);
                        //MilestoneLines.SetJobTaskNoVisible(TRUE);
                        MilestoneLines.SETTABLEVIEW(MilestoneLine);
                        MilestoneLines.EDITABLE := TRUE;
                        MilestoneLines.RUN;
                    end;
                }
            }
        }
    }

    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
        LineN: Integer;
        BillableLines: Record "Billable Project Lines";
        JobPlanningLines: Record "Job Planning Line";
        JobLedgerEntry: Record "Job Ledger Entry";

    local procedure FnGetLastLineNo() LineNumber: Integer
    var
        Billable: Record "Billable Project Lines";
    begin
        Billable.RESET;
        IF Billable.FIND('+') THEN
        LineNumber:=Billable."Line Number"
        ELSE
         LineNumber:=1;
        EXIT(LineNumber);
    end;

    local procedure FnGetLastjbLineNo() LineN: Integer
    var
        JBBillable: Record "Job Planning Line";
    begin
        JBBillable.RESET;
        IF JBBillable.FIND('+') THEN
        LineN:=JBBillable."Line No."
        ELSE
         LineN:=1;
        EXIT(LineN);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Project Type":="Project Type"::"Time & Material";
    end;
}
