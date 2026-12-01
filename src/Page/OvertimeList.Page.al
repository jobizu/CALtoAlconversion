page 69132 "Overtime List"
{
    SourceTable = "Overtime Header";
    PageType = List;
    CardPageId = "Overtime Header Page";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("EMp No."; "EMp No.")
                {
                }
                field(Name; Name)
                {
                }
                field("Convert to pay"; "Convert to pay")
                {
                }
                field("Convert to Leave"; "Convert to Leave")
                {
                }
                field("Application Code"; "Application Code")
                {
                }
                field(Status; Status)
                {
                }
            }
        }
    }
}
