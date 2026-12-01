page 69122 "Employment History"
{
    SourceTable = "Employment History";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Company Name"; "Company Name")
                {
                }
                field(From; From)
                {
                }
                field("To"; "To")
                {
                }
                field("Job Title"; "Job Title")
                {
                }
                field("Key Experience"; "Key Experience")
                {
                }
                field("Salary On Leaving"; "Salary On Leaving")
                {
                }
                field("Reason For Leaving"; "Reason For Leaving")
                {
                }
                field(Comment; Comment)
                {
                }
                field("Postal Address"; "Postal Address")
                {
                }
                field("Address 2"; "Address 2")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000013; Notes)
            {
            }
            systempart(Control1000000014; MyNotes)
            {
            }
            systempart(Control1000000015; Links)
            {
            }
        }
    }
}
