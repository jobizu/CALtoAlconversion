page 57027 "Imprest Surrender Lines"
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
                    Visible = false;
                }
                field("Account Type"; "Account Type")
                {
                    Editable = false;
                }
                field("Account No."; "Account No.")
                {
                    Editable = true;
                }
                field("Account Name"; "Account Name")
                {
                    Editable = false;
                }
                field("Job No."; "Job No.")
                {
                    Visible = false;
                }
                field("Job Task No."; "Job Task No.")
                {
                    Visible = false;
                }
                field(Purpose; Purpose)
                {
                }
                field(Amount; Amount)
                {
                    Editable = true;
                }
                field("Actual Spent"; "Actual Spent")
                {
                }
                field("Receipt No."; "Receipt No.")
                {
                }
                field("Cash Receipt Amount"; "Cash Receipt Amount")
                {
                    Editable = true;
                }
                field("Remaining Amount"; "Remaining Amount")
                {
                }
            }
        }
    }
}
