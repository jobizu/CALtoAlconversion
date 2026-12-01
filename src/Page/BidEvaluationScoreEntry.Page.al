page 75161 "Bid Evaluation Score Entry"
{
    SourceTable = "Bid Evaluation Score Entry";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Requirement ID"; "Requirement ID")
                {
                }
                field("Evaluation Requirement"; "Evaluation Requirement")
                {
                }
                field("Criteria Group"; "Criteria Group")
                {
                }
                field("Rating Type"; "Rating Type")
                {
                }
                field("Response Value"; "Response Value")
                {
                }
                field("Bid Response Actual Qty"; "Bid Response Actual Qty")
                {
                }
                field("Target Value/KPI"; "Target Value/KPI")
                {
                }
                field("Target Qty"; "Target Qty")
                {
                }
                field("Score %"; "Score %")
                {
                }
                field("Assigned Weight %"; "Assigned Weight %")
                {
                }
                field("Weighted Line Score"; "Weighted Line Score")
                {
                }
                field("Evaluation Results"; "Evaluation Results")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action5)
            {
                Caption = 'Line';
                action("Bid Evaluation Score Guide")
                {
                    RunObject = page "Bid Evaluation Score Guide";
                    RunPageLink = "Template ID" = field("Bid Scoring Document No."), "Criteria Group ID" = field("Criteria Group"), "Requirement ID" = field("Requirement ID");
                    Promoted = true;
                    Image = AllLines;
                }
            }
        }
    }
}
