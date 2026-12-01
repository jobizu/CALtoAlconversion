page 69212 "HR Leave Types"
{
    SourceTable = "HR Leave Types";
    PageType = List;
    CardPageId = "HR Leave Types Card";

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                Editable = false;
                field(Code; Code)
                {
                    Style = StandardAccent;
                    StyleExpr = TRUE;
                }
                field(Description; Description)
                {
                }
                field(Days; Days)
                {
                }
                field(Gender; Gender)
                {
                }
                field("Inclusive of Holidays"; "Inclusive of Holidays")
                {
                }
                field("Inclusive of Saturday"; "Inclusive of Saturday")
                {
                }
                field(Annual; Annual)
                {
                }
                field("Inclusive of Sunday"; "Inclusive of Sunday")
                {
                }
                field("Max Carry Forward Days"; "Max Carry Forward Days")
                {
                }
                field("Inclusive of Non Working Days"; "Inclusive of Non Working Days")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1102755003; Outlook)
            {
            }
            systempart(Control1102755004; Notes)
            {
            }
        }
    }

    trigger OnInit()
    begin
        CurrPage.LOOKUPMODE := TRUE;
    end;
}
