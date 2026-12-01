page 75054 "Bid Score Criteria Group"
{
    SourceTable = "Bid Score Criteria Group";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Template ID"; "Template ID")
                {
                }
                field("Criteria Group ID"; "Criteria Group ID")
                {
                }
                field("Evaluation Type"; "Evaluation Type")
                {
                }
                field(Description; Description)
                {
                }
                field("Total Weight %"; "Total Weight %")
                {
                }
            }
        }
    }
}
