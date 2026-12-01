page 70004 "Procurement Plans List"
{
    Caption = 'G/L Budget Names';
    DeleteAllowed = false;
    SourceTable = "Procurement Header";
    SourceTableView = where("Archive Document" = const(false));
    PageType = List;
    CardPageId = "Procurement Plan Header";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field(No; No)
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field(Description; Description)
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Date Created"; "Date Created")
                {
                }
                field("Time Created"; "Time Created")
                {
                }
                field(Status; Status)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(Processing)
        {
        }
    }
}
