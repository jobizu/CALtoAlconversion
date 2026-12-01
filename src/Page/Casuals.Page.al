page 57036 Casuals
{
    SourceTable = Casuals;
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Type; Type)
                {
                }
                field("Resource No."; "Resource No.")
                {
                }
                field("Work Type"; "Work Type")
                {
                }
                field("Task No."; "Task No.")
                {
                    Visible = false;
                }
                field(Activity; Activity)
                {
                }
                field(Rate; Rate)
                {
                    Editable = true;
                }
                field("No. Required"; "No. Required")
                {
                }
                field("No. of Days"; "No. of Days")
                {
                }
                field(Amount; Amount)
                {

                    trigger OnValidate()
                    begin
                        CurrPage.UPDATE;
                    end;
                }
            }
        }
    }
}
