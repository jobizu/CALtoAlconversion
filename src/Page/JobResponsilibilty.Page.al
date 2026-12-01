page 69110 "Job Responsilibilty"
{
    SourceTable = "Company Jobs";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Job ID"; "Job ID")
                {
                    Editable = false;
                }
                field("Job Description"; "Job Description")
                {
                    Editable = false;
                }
            }
            part(Control1000000010; "Job Responsibilites")
            {
                SubPageLink = "Job ID" = field("Job ID");
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000006; Links)
            {
            }
            systempart(Control1000000007; MyNotes)
            {
            }
            systempart(Control1000000008; Notes)
            {
            }
            systempart(Control1000000009; Outlook)
            {
            }
        }
    }
}
