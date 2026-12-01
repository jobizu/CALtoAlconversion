page 69049 "Pay Periods List"
{
    Editable = false;
    SourceTable = "Payroll PeriodX";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Starting Date"; "Starting Date")
                {
                }
                field(Name; Name)
                {
                }
                field("New Fiscal Year"; "New Fiscal Year")
                {
                }
                field("Pay Date"; "Pay Date")
                {
                }
                field(Status; Status)
                {
                }
                field(Closed; Closed)
                {
                }
                field("Job Book Lock Date"; "Job Book Lock Date")
                {
                }
                field("Job Book Locked?"; "Job Book Locked?")
                {
                }
                field("Job Book Start Date"; "Job Book Start Date")
                {
                }
                field("Job Book End Date"; "Job Book End Date")
                {
                }
                field("Close Pay"; "Close Pay")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000014; Notes)
            {
            }
            systempart(Control1000000015; MyNotes)
            {
            }
            systempart(Control1000000016; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action1000000023)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(Action1000000024)
                {
                    Caption = 'Payroll Costs Analysis';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Report;
                    PromotedCategory = Report;

                    trigger OnAction()
                    begin

                        PayrollCost.GetDateFilters(Rec."Starting Date",CALCDATE('-1M',Rec."Starting Date"));
                        PayrollCost.RUN;
                    end;
                }
            }
        }
    }

    var
        ClosingFunction: Report "Close Pay period";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        PayrollCost: Report "Payroll Cost Analysis";
}
