page 57013 "Imprest Lines"
{
    DeleteAllowed = true;
    SourceTable = "Imprest Lines";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Advance Type"; "Advance Type")
                {
                    Visible = false;
                }
                field("Account Type"; "Account Type")
                {
                }
                field("Account No."; "Account No.")
                {
                }
                field("Account Name"; "Account Name")
                {
                    Editable = false;
                }
                field(Purpose; Purpose)
                {
                    Editable = false;
                }
                field("Daily Rate"; "Daily Rate")
                {
                }
                field("No. of Days"; "No. of Days")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                    Editable = false;
                }
                field(Amount; Amount)
                {
                    Editable = false;
                }
                field(Project; Project)
                {
                    Visible = false;
                    Editable = false;
                }
                field("Task No."; "Task No.")
                {
                    Visible = false;
                }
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
