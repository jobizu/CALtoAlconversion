page 57037 "Other Costs"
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
                field("Employee No."; "Employee No.")
                {
                }
                field("Employee Name"; "Employee Name")
                {
                    Editable = false;
                }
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
                field("Task No."; "Task No.")
                {
                    Visible = false;
                }
                field("Required For"; "Required For")
                {
                }
                field("Quantity Required"; "Quantity Required")
                {
                }
                field("No. of Days"; "No. of Days")
                {
                    Visible = true;
                }
                field("Unit Cost"; "Unit Cost")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.UPDATE;
                    end;
                }
                field("Line Amount"; "Line Amount")
                {
                }
                field("Line No."; "Line No.")
                {
                    Visible = false;
                }
            }
        }
    }
}
