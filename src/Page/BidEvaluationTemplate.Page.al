page 75051 "Bid Evaluation Template"
{
    Editable = false;
    SourceTable = "Bid Scoring Template";
    PageType = List;
    CardPageId = "Bid Evaluation Template Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field("Template type"; "Template type")
                {
                }
                field(Description; Description)
                {
                }
                field("Default Procurement Type"; "Default Procurement Type")
                {
                }
                field("Total Preliminary Checks Score"; "Total Preliminary Checks Score")
                {
                }
                field("Total Technical Evaluation %"; "Total Technical Evaluation %")
                {
                }
                field("Total Financial Evaluation"; "Total Financial Evaluation")
                {
                }
                field("Total Assigned Score/Weight %"; "Total Assigned Score/Weight %")
                {
                }
                field("Default YES Bid Rating Score %"; "Default YES Bid Rating Score %")
                {
                }
                field("NO Bid Rating Response Value"; "NO Bid Rating Response Value")
                {
                }
                field("Default NO Bid Rating Score %"; "Default NO Bid Rating Score %")
                {
                }
                field("1-POOR Option Text Bid Score %"; "1-POOR Option Text Bid Score %")
                {
                }
                field("2-FAIR Option Text Bid Score %"; "2-FAIR Option Text Bid Score %")
                {
                }
                field("3-GOOD Option Text Bid Score %"; "3-GOOD Option Text Bid Score %")
                {
                }
                field("4-VERY GOOD  Text Bid Score %"; "4-VERY GOOD  Text Bid Score %")
                {
                }
                field("5-EXCELLENT Text Bid Score %"; "5-EXCELLENT Text Bid Score %")
                {
                }
                field(Blocked; Blocked)
                {
                }
                field("No. Series"; "No. Series")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Created Date"; "Created Date")
                {
                }
                field("Created Time"; "Created Time")
                {
                }
                field("Solicitation Type"; "Solicitation Type")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control11; Outlook)
            {
            }
            systempart(Control12; Notes)
            {
            }
            systempart(Control13; MyNotes)
            {
            }
            systempart(Control14; Links)
            {
            }
            // TODO: chart part not supported in AL: Q5402-01
        }
    }
}
