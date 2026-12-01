page 69238 "HR Job Requirement Lines"
{
    SourceTable = "HR Job Requirements";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater(Control1102755000)
            {
                field("Qualification Type"; "Qualification Type")
                {
                    Importance = Promoted;
                }
                field("Qualification Code"; "Qualification Code")
                {
                    Importance = Promoted;
                }
                field("Qualification Description"; "Qualification Description")
                {
                    Importance = Promoted;
                    Editable = false;
                }
                field(Priority; Priority)
                {
                }
                field("Desired Score"; "Desired Score")
                {
                }
                field("Total (Stage)Desired Score"; "Total (Stage)Desired Score")
                {
                    Visible = false;
                }
                field(Mandatory; Mandatory)
                {
                }
            }
        }
    }
}
