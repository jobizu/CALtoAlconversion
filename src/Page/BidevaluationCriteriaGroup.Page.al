page 75269 "Bid evaluation Criteria Group"
{
    SourceTable = "Bid Evaluation Criteria Group";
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
                field("No of Scored Criteria Groups"; "No of Scored Criteria Groups")
                {
                }
                field("No of Criteria Croups"; "No of Criteria Croups")
                {
                }
            }
        }
    }
}
