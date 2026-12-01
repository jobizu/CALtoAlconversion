page 69106 "Jobs Supervised"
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
            part(Control1000000010; "Position Supervised")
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
