page 65114 "Projects Budget Plans-Original"
{
    Editable = false;
    Caption = 'Projects Budget Plans';
    ApplicationArea = Jobs;
    SourceTable = "Project Budget Header";
    SourceTableView = where("Budget Type" = const(Original));
    PageType = List;
    UsageCategory = Lists;
    CardPageId = "Budget Plan Card-Original";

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
