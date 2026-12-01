page 69240 "HR Job Responsiblities Lines"
{
    SourceTable = "HR Job Responsiblities";
    PageType = List;
    CardPageId = "hr job responsibilities card";

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field("Responsibility Code"; "Responsibility Code")
                {
                    Editable = false;
                }
                field("Responsibility Description"; "Responsibility Description")
                {
                    Enabled = false;
                }
                field(Remarks; Remarks)
                {
                    Editable = false;
                }
            }
        }
    }
}
