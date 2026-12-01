page 69170 "Posted Leave Days"
{
    Editable = false;
    SourceTable = "Employee Leaves";
    SourceTableView = sorting("Employee No", "Leave Code", "Posting  Date") order(ascending) where(Posted = const(true));
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Employee No"; "Employee No")
                {
                }
                field("First Name"; "First Name")
                {
                }
                field("Last Name"; "Last Name")
                {
                }
                field("Leave Code"; "Leave Code")
                {
                }
                field("Posting  Date"; "Posting  Date")
                {
                }
                field("Adjustment Type"; "Adjustment Type")
                {
                }
                field("No. Of Days"; "No. Of Days")
                {
                }
                field(Description; Description)
                {
                }
                field("From Date"; "From Date")
                {
                }
                field("To Date"; "To Date")
                {
                }
                field(Posted; Posted)
                {
                }
                field("Document No."; "Document No.")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000015; Notes)
            {
            }
            systempart(Control1000000016; MyNotes)
            {
            }
            systempart(Control1000000017; Links)
            {
            }
        }
    }

    /*
    //
    */
}
