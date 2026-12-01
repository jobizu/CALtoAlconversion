page 55021 "Board Meeting Replies"
{
    SourceTable = "Board Meeting Comments";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(EntryNo; EntryNo)
                {
                    Editable = false;
                }
                field("Meeting Code"; "Meeting Code")
                {
                    Editable = false;
                }
                field("Member No"; "Member No")
                {
                    Editable = false;
                }
                field(Comment; Comment)
                {
                }
                field("Date Created"; "Date Created")
                {
                }
                field("Time Created"; "Time Created")
                {
                }
                field("Comment Reply"; "Comment Reply")
                {
                }
            }
        }
    }
}
