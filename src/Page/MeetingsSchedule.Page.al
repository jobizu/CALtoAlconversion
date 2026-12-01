page 69516 "Meetings Schedule"
{
    SourceTable = "Meetings Schedule";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Meeting Date"; "Meeting Date")
                {
                }
                field("Meeting Place"; "Meeting Place")
                {
                }
                field("Meeting Status"; "Meeting Status")
                {
                }
                field("Meeting Outcome(Brief)"; "Meeting Outcome(Brief)")
                {
                }
                field("User to Notify"; "User to Notify")
                {
                }
                field("User Email"; "User Email")
                {
                }
            }
        }
    }
}
