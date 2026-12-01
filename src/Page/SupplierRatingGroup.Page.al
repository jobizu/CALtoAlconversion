page 75164 "Supplier Rating Group"
{
    SourceTable = "Supplier Rating Group";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Appraisal Template ID"; "Appraisal Template ID")
                {
                }
                field("Template Type"; "Template Type")
                {
                }
                field("Criteria Group"; "Criteria Group")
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
