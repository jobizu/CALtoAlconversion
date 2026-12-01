page 59050 "Fund Opportunity List"
{
    Editable = false;
    SourceTable = "Funding Oportunity";
    PageType = List;
    CardPageId = "Fund Opportunity Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(No; No)
                {
                }
                field(Name; Name)
                {
                }
                field("Donor Type"; "Donor Type")
                {
                }
                field("Donor No"; "Donor No")
                {
                }
                field(Amount; Amount)
                {
                }
                field("Date Awarded"; "Date Awarded")
                {
                }
                field("Total Amount Applied"; "Total Amount Applied")
                {
                }
                field(Closed; Closed)
                {
                }
                field(Open; Open)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control14; Outlook)
            {
            }
            systempart(Control15; Notes)
            {
            }
            systempart(Control16; MyNotes)
            {
            }
            systempart(Control17; Links)
            {
            }
        }
    }
}
