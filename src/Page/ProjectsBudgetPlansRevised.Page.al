page 65120 "Projects Budget Plans-Revised"
{
    Editable = false;
    Caption = 'Projects Budget Plans-Revised';
    ApplicationArea = Jobs;
    SourceTable = "Project Budget Header";
    SourceTableView = where("Budget Type" = const(Revision));
    PageType = List;
    UsageCategory = Lists;
    CardPageId = "Budget Plan Card-Revised";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("Project Budget ID"; "Project Budget ID")
                {
                }
                field("Project ID"; "Project ID")
                {
                }
                field("Budget Type"; "Budget Type")
                {
                }
                field("Financial Year Code"; "Financial Year Code")
                {
                }
                field("Approval Status"; "Approval Status")
                {
                }
            }
        }
    }
}
