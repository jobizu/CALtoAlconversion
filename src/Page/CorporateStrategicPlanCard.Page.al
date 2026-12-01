page 80012 "Corporate Strategic Plan Card"
{
    SourceTable = "Corporate Strategic Plans";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(Code; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Primary Theme"; "Primary Theme")
                {
                }
                field("Strategy Framework"; "Strategy Framework")
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field("Duration (Years)"; "Duration (Years)")
                {
                }
                field("Implementation Status"; "Implementation Status")
                {
                }
                field("Approval Status"; "Approval Status")
                {
                }
            }
            group("Vision & Mission")
            {
                field("Vision Statement"; "Vision Statement")
                {
                }
                field("Mission Statement"; "Mission Statement")
                {
                }
            }
            group(Activities)
            {
            }
            part(Control14; "Strategic Initiatives")
            {
                SubPageLink = "Strategic Plan ID" = field(Code);
            }
        }
    }

    actions
    {
        area(Creation)
        {
            group(Action21)
            {
                Caption = 'Strategy Formulation';
                action("SWOT Matrix")
                {
                }
                action("Risk Matrix")
                {
                }
                action("Stakeholder Matrix")
                {
                }
            }
            group("Strategy Elements")
            {
                action("Core Values")
                {
                    RunObject = page "Strategy Core Value";
                    RunPageLink = "Strategic Plan ID" = field(Code);
                    Promoted = true;
                    Image = ValueLedger;
                    PromotedCategory = Process;
                }
                action("Strategic Theme")
                {
                    RunObject = page "Strategic Theme";
                    RunPageLink = "Strategic Plan ID" = field(Code);
                    Promoted = true;
                    Image = Planning;
                    PromotedCategory = Category4;
                }
                action("Strategic Objectives")
                {
                    RunObject = page "Strategic Objectives";
                    RunPageLink = "Strategic Plan ID" = field(Code);
                    Promoted = true;
                    Image = Route;
                    PromotedCategory = Category4;
                }
                action(Strategies)
                {
                    RunObject = page Strategies;
                    RunPageLink = "Strategic Plan ID" = field(Code);
                    Promoted = true;
                    Image = Planning;
                    PromotedCategory = Category4;
                }
                action("Annual Implementation Plans")
                {
                    RunObject = page "Annual Strategy Workplans";
                    RunPageLink = "Strategy Plan ID" = field(Code);
                    Promoted = true;
                    Image = CalculatePlan;
                    PromotedCategory = Process;
                }
            }
            group(Action28)
            {
                Caption = 'Performance Contracts';
                action("Directorate Per. Contracts")
                {
                }
                action("Department Per. Contracts")
                {
                }
                action("Individual Per. Contracts")
                {
                }
                action("Print Strategic Plan")
                {
                    Promoted = true;
                    Image = Print;
                    PromotedCategory = Category6;

                    trigger OnAction()
                    begin
                        SETRANGE(Code,Code);
                        REPORT.RUN(80001,TRUE,TRUE,Rec)
                    end;
                }
            }
        }
    }
}
