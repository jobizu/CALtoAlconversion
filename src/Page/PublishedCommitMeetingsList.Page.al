page 55014 "Published Commit Meetings List"
{
    Caption = 'Published Committee  Meetings List';
    SourceTable = "Board Meetings";
    SourceTableView = where(Published = filter(true));
    PageType = List;
    CardPageId = "Board Meeting Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(No; No)
                {
                }
                field(Title; Title)
                {
                    Caption = 'Meeting Ref. No:';
                    Visible = false;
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
