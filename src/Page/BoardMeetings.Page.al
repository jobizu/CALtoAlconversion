page 55008 "Board Meetings"
{
    Caption = 'Board Meetings';
    SourceTable = "Board Meetings1";
    SourceTableView = where(Published = filter(false));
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
                    Caption = 'Meeting Ref No.';
                }
                field(Title; Title)
                {
                    Caption = 'Meeting Ref. No:';
                    Visible = false;
                }
                field("Type of Meeting"; "Type of Meeting")
                {
                }
                field("Start date"; "Start date")
                {
                }
                field("End time"; "End time")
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
