page 69108 "Job Specification"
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
                }
                field("Job Description"; "Job Description")
                {
                }
                field("Total Score"; "Total Score")
                {
                }
            }
            part(Control1000000010; "Job Requirement Lines")
            {
                SubPageLink = "Job Id" = field("Job ID");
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
