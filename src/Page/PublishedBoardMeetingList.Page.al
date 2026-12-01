page 55004 "Published Board Meeting List"
{
    SourceTable = "Board Meetings1";
    SourceTableView = where(Published = filter(true));
    PageType = List;
    CardPageId = "Board Meeting Card Pub";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(No; No)
                {
                    Caption = 'Meeting Ref. No:';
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
                field("Venue/Location"; "Venue/Location")
                {
                }
                field("Convened by"; "Convened by")
                {
                }
                field("Meeting Type"; "Meeting Type")
                {
                }
                field(Status; Status)
                {
                    Visible = false;
                    Editable = false;
                }
                field("Meeting Status"; "Meeting Status")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control4; Outlook)
            {
            }
            systempart(Control3; Notes)
            {
            }
            systempart(Control2; MyNotes)
            {
            }
            systempart(Control1; Links)
            {
            }
        }
    }
}
