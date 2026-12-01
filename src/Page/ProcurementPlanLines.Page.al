page 75011 "Procurement Plan Lines"
{
    SourceTable = "Procurement Plan Lines";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Planning Category"; "Planning Category")
                {
                }
                field(Description; Description)
                {
                }
                field("Procurement Type"; "Procurement Type")
                {
                }
                field("Solicitation Type"; "Solicitation Type")
                {
                }
                field("Procurement Method"; "Procurement Method")
                {
                }
                field("Primary Source of Funds"; "Primary Source of Funds")
                {
                }
                field("Total Quantity"; "Total Quantity")
                {
                }
                field("Total Budgeted Cost"; "Total Budgeted Cost")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action12)
            {
                Caption = 'Procurement Task';
                Image = Task;
                action(ProcurementPlanningEntries)
                {
                    ShortcutKey = 'Shift+Ctrl+P';
                    Caption = 'Procurement Planning Entries';
                    ToolTip = 'View all planning lines for the job. You use this window to plan what items, resources, and general ledger expenses that you expect to use on a job (budget) or you can specify what you actually agreed with your customer that they should pay for the job (billable).';
                    ApplicationArea = Jobs;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = JobLines;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ProcurementPlanEntries: Record "Procurement Plan Entry";
                        ProcurementPlanEntry: Page "Procurement Plan Entry";
                    begin

                        TESTFIELD("Procurement Plan ID");
                        TESTFIELD("Planning Category");
                        ProcurementPlanEntries.SETRANGE("Procurement Plan ID","Procurement Plan ID");
                        ProcurementPlanEntries.SETRANGE("Planning Category","Planning Category");
                        //JobPlanningLines.SetJobNoVisible(FALSE);
                        ProcurementPlanEntry.SetProcuremntLineNoVisible(FALSE);
                        ProcurementPlanEntry.SetProcurementNoVisible(FALSE);
                        ProcurementPlanEntry.SetProcurementNo("Procurement Plan ID");
                        //ProcurementPlanEntry."Solicitation Type""Solicitation Type";

                        ProcurementPlanEntry.SETTABLEVIEW(ProcurementPlanEntries);
                        ProcurementPlanEntry.RUN;
                    end;
                }
                action(PurchaseActivityPlan)
                {
                    ShortcutKey = 'Shift+Ctrl+P';
                    Caption = 'Purchase Activity Plan';
                    ToolTip = 'View all planning lines for the job. You use this window to plan what items, resources, and general ledger expenses that you expect to use on a job (budget) or you can specify what you actually agreed with your customer that they should pay for the job (billable).';
                    ApplicationArea = Jobs;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = LineReserve;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        PurchaseActivityPlanEntries: Record "PP Purchase Activity Schedule";
                        PurchaseActivityPlanEntry: Page "PP Purchase Activity Schedule";
                    begin

                        TESTFIELD("Procurement Plan ID");
                        TESTFIELD("Planning Category");
                        PurchaseActivityPlanEntries.SETRANGE("Procurement Plan ID","Procurement Plan ID");
                        PurchaseActivityPlanEntries.SETRANGE("Planning Category","Planning Category");
                        //JobPlanningLines.SetJobNoVisible(FALSE);
                        PurchaseActivityPlanEntry.SetPurchaseActivityLineNoVisible(FALSE);
                        PurchaseActivityPlanEntry.SetPurchaseActivityNo("Procurement Plan ID");
                        PurchaseActivityPlanEntry.SETTABLEVIEW(PurchaseActivityPlanEntries);
                        PurchaseActivityPlanEntry.RUN;
                    end;
                }
            }
        }
    }
}
