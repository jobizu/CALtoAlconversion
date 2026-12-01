page 56200 "Customer Feedback List"
{
    Editable = false;
    SourceTable = "Customer FeedbackS";
    PageType = List;
    CardPageId = "Customer Feedback Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(No; No)
                {
                }
                field("Feedback Date"; "Feedback Date")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Date created"; "Date created")
                {
                }
                field("Time created"; "Time created")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control12; Notes)
            {
            }
        }
    }
}
