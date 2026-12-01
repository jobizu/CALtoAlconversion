page 56210 "Annual Appraisal Lines"
{
    SourceTable = "Annual  Appraisal Lines";
    SourceTableView = where("Mid Year" = filter(false));
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Performance Objectives"; "Performance Objectives")
                {
                    TableRelation = "Departmental Objectives Lines".Description;
                }
                field("Performance Indicator"; "Performance Indicator")
                {
                    TableRelation = "Performance Indicators".Description;
                }
                field("Performance Target (%)"; "Performance Target (%)")
                {
                }
                field("Actual Achieved"; "Actual Achieved")
                {
                }
                field("Rating Self (%)"; "Rating Self (%)")
                {
                }
                field("Rating Supervisor (%)"; "Rating Supervisor (%)")
                {
                }
                field("Actual of Eighty"; "Actual of Eighty")
                {
                    Visible = false;
                }
            }
        }
    }
}
