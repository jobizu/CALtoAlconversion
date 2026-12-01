page 59054 "Fund Opportunity Details"
{
    Editable = false;
    SourceTable = "Funding Oportunity";
    PageType = List;
    CardPageId = "Fund Opportunity Detail Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Name; Name)
                {
                }
                field(No; No)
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
                field(Status; Status)
                {
                }
                field("Donor Name"; "Donor Name")
                {
                }
                field("Eligibility Criteria"; "Eligibility Criteria")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control16; Outlook)
            {
            }
            systempart(Control17; Notes)
            {
            }
            systempart(Control18; MyNotes)
            {
            }
            systempart(Control19; Links)
            {
            }
        }
    }
}
