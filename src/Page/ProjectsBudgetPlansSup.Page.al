page 65117 "Projects Budget Plans-Sup"
{
    Editable = false;
    Caption = 'Projects Budget Plans-Sup';
    ApplicationArea = Jobs;
    SourceTable = "Project Budget Header";
    SourceTableView = where("Budget Type" = const(Suplementary));
    PageType = List;
    UsageCategory = Lists;
    CardPageId = "Budget Plan Card-Sup";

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
