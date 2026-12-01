page 57139 "Standing Expenses"
{
    SourceTable = "Other Costs";
    PageType = ListPart;
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Type; Type)
                {
                    Visible = false;
                }
                field("Type of Expense"; "Type of Expense")
                {
                    Caption = 'Vote Item';
                }
                field(Description; Description)
                {
                }
                field("No."; "No.")
                {
                }
                field("Line Amount"; "Line Amount")
                {
                    Caption = 'Amount';
                    Editable = true;
                }
            }
        }
    }
}
