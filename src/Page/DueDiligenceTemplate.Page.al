page 75297 "Due Diligence Template"
{
    SourceTable = "Supplier Rating Template";
    SourceTableView = where("Template Type" = const("Vendor Due Diligence"));
    PageType = List;
    CardPageId = "Supplier Rating Template Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field("Template Type"; "Template Type")
                {
                }
                field(Description; Description)
                {
                }
                field("Effective Date"; "Effective Date")
                {
                }
                field(Blocked; Blocked)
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
            }
        }
    }
}
