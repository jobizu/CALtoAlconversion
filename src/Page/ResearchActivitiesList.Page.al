page 65024 "Research Activities List"
{
    Editable = false;
    SourceTable = "Research Output Activities";
    PageType = List;
    CardPageId = "Research Activities Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Research Output ID"; "Research Output ID")
                {
                }
                field("Activity ID"; "Activity ID")
                {
                }
                field(Description; Description)
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field(Status; Status)
                {
                }
                field(Priority; Priority)
                {
                }
            }
        }
    }
}
