page 69092 "Director Ledger Entries"
{
    SourceTable = "Director Ledger Entry";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Director No"; "Director No")
                {
                }
                field(Type; Type)
                {
                }
                field(Code; Code)
                {
                }
                field("Payroll Period"; "Payroll Period")
                {
                }
                field("Date of Meeting"; "Date of Meeting")
                {
                    ShowMandatory = true;
                }
                field(Description; Description)
                {
                }
                field("No of Days"; "No of Days")
                {
                }
                field(Amount; Amount)
                {
                }
                field(Closed; Closed)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000028; Outlook)
            {
            }
            systempart(Control1000000029; Notes)
            {
            }
            systempart(Control1000000030; MyNotes)
            {
            }
            systempart(Control1000000031; Links)
            {
            }
        }
    }
}
