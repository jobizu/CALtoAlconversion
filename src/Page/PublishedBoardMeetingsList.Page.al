page 55013 "Published Board Meetings List"
{
    Caption = 'Board Meetings';
    SourceTable = "Board Meetings1";
    SourceTableView = where(Published = filter(true));
    PageType = List;
    CardPageId = "Board Meeting Card1";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(No; No)
                {
                    Visible = false;
                }
                field(Title; Title)
                {
                    Caption = 'Meeting Ref. No:';
                }
                field("Start date"; "Start date")
                {
                }
                field("End time"; "End time")
                {
                }
                field("Meeting group"; "Meeting group")
                {
                }
                field(Description; Description)
                {
                    Visible = false;
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Meeting Status"; "Meeting Status")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control10; Outlook)
            {
            }
            systempart(Control11; Notes)
            {
            }
            systempart(Control12; MyNotes)
            {
            }
            systempart(Control13; Links)
            {
            }
        }
    }
}
