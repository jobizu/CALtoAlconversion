page 57088 "Other Costs Surrender"
{
    SourceTable = "Other Costs";
    PageType = ListPart;
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Type; Type)
                {
                }
                field("No."; "No.")
                {
                }
                field("Task No."; "Task No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Quantity Required"; "Quantity Required")
                {
                    Editable = false;
                }
                field("Unit Cost"; "Unit Cost")
                {
                    Editable = false;
                }
                field("Line Amount"; "Line Amount")
                {
                }
                field("Required For"; "Required For")
                {
                }
                field("Quantity Used"; "Quantity Used")
                {
                }
                field("Actual Unit Cost"; "Actual Unit Cost")
                {
                }
                field("Actual Line Amount"; "Actual Line Amount")
                {
                }
            }
        }
    }
}
