page 55002 "Board Meetings List"
{
    Caption = 'Committee Meetings';
    SourceTable = "Board Meetings";
    SourceTableView = where(Status = filter(Pending));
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
                field(Description; Description)
                {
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
