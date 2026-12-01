page 65130 "Cost Reimbursement Lines"
{
    SourceTable = "Billable Project Lines";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Job No."; "Job No.")
                {
                }
                field("Job Task No."; "Job Task No.")
                {
                }
                field("Original Line Type"; "Original Line Type")
                {
                    Editable = false;
                }
                field("Billing Line Type"; "Billing Line Type")
                {
                    Editable = false;
                }
                field("Original Type"; "Original Type")
                {
                    Editable = false;
                }
                field("Billing Type"; "Billing Type")
                {
                    Editable = false;
                }
                field("No."; "No.")
                {
                }
                field("Original Description"; "Original Description")
                {
                    Editable = false;
                }
                field("Billing Description"; "Billing Description")
                {
                }
                field(Qty; Qty)
                {
                }
                field("Unit Price"; "Unit Price")
                {
                    Editable = false;
                }
                field("Unit Price (LCY)"; "Unit Price (LCY)")
                {
                    Editable = false;
                }
                field("Billing Price"; "Billing Price")
                {
                }
                field("Billing Price(LCY)"; "Billing Price(LCY)")
                {
                }
                field("Job Budget Templates"; "Job Budget Templates")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action19)
            {
                Caption = 'Line';
                group(Milestones)
                {
                    Image = Setup;
                    action(MilestoneLines)
                    {
                        ShortcutKey = 'Shift+Ctrl+P';
                        Caption = 'Milestone & Lines';
                        ToolTip = 'View all planning lines for the job. You use this window to plan what items, resources, and general ledger expenses that you expect to use on a job (budget) or you can specify what you actually agreed with your customer that he should pay for the job (billable).';
                        ApplicationArea = Jobs;
                        Image = JobLines;
                        Scope = Repeater;

                        trigger OnAction()
                        var
                            MilestoneLine: Record "Milestones Lines";
                            MilestoneLines: Page "Milestones Lines";
                        begin
                            TESTFIELD("Job No.");
                              MilestoneLine.FILTERGROUP(2);
                              MilestoneLine.SETRANGE("Project No","Job No.");
                              MilestoneLine.SETRANGE("Task No","Job Task No.");
                              MilestoneLine.FILTERGROUP(0);
                              MilestoneLines.SETTABLEVIEW(MilestoneLine);
                              MilestoneLines.EDITABLE := TRUE;
                             MilestoneLines.RUN;
                        end;
                    }
                }
            }
        }
    }
}
