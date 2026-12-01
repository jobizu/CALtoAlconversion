page 80031 "Corporate Perfomance Criteria"
{
    SourceTable = "Corporate Perfomance Criteria";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field("Perfomance Criteria Category"; "Perfomance Criteria Category")
                {
                }
                field("Weight (%)"; "Weight (%)")
                {
                }
            }
        }
    }
}
