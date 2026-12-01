page 57125 "Data Imprest Lines"
{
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
                }
                field("Account Type"; "Account Type")
                {
                }
                field("Account No."; "Account No.")
                {
                }
                field("Account Name"; "Account Name")
                {
                }
                field(Purpose; Purpose)
                {
                }
                field(Amount; Amount)
                {
                    Editable = true;
                }
                field(Project; Project)
                {
                    Editable = false;
                }
                field("Task No."; "Task No.")
                {
                }
                field("Actual Spent"; "Actual Spent")
                {
                }
                field("Receipt No."; "Receipt No.")
                {
                }
                field("Cash Receipt Amount"; "Cash Receipt Amount")
                {
                    Editable = false;
                }
                field("Remaining Amount"; "Remaining Amount")
                {
                    Editable = false;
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
