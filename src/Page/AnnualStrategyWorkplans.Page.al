page 80033 "Annual Strategy Workplans"
{
    Editable = false;
    SourceTable = "Annual Strategy Workplan";
    PageType = List;
    CardPageId = "Annual Strategy Workplan Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(No; No)
                {
                }
                field(Description; Description)
                {
                }
                field("Strategy Plan ID"; "Strategy Plan ID")
                {
                }
                field("Year Reporting Code"; "Year Reporting Code")
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
            }
        }
    }
}
