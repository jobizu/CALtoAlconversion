page 56204 "Appraisal Period"
{
    SourceTable = "Appraisal  Period";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Period; Period)
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Date Created"; "Date Created")
                {
                }
                field("Time created"; "Time created")
                {
                }
                field(Comments; Comments)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control6; Notes)
            {
            }
        }
    }
}
