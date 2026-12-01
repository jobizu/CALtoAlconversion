page 75053 "Bid Evaluation Requirement"
{
    SourceTable = "Bid Score Requirement";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Evaluation Type"; "Evaluation Type")
                {
                }
                field("Template ID"; "Template ID")
                {
                }
                field("Criteria Group ID"; "Criteria Group ID")
                {
                }
                field("Requirement ID"; "Requirement ID")
                {
                }
                field("Evaluation Requirement"; "Evaluation Requirement")
                {
                }
                field("Rating Type"; "Rating Type")
                {
                }
                field("Assigned Weight %"; "Assigned Weight %")
                {
                }
                field("Target Qty"; "Target Qty")
                {
                }
                field("Desired Perfomance Direction"; "Desired Perfomance Direction")
                {
                }
                field("Target Value"; "Target Value")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action13)
            {
                Caption = 'Line';
                action("Score Guide")
                {
                    Image = CreditMemo;

                    trigger OnAction()
                    var
                        BidscoreGuide: Record "Bid Score Guide";
                        BidscoreGuides: Page "Bid Score Guide";
                    begin
                        TESTFIELD("Template ID");

                        BidscoreGuide.FILTERGROUP(2);
                        BidscoreGuide.SETRANGE("Template ID","Template ID");
                        BidscoreGuide.SETRANGE("Criteria Group ID","Criteria Group ID");
                        BidscoreGuide.SETRANGE("Requirement ID","Requirement ID");
                        BidscoreGuide.FILTERGROUP(0);
                        BidscoreGuides.SETTABLEVIEW(BidscoreGuide);
                        BidscoreGuides.EDITABLE :=TRUE;
                        BidscoreGuides.RUN;
                    end;
                }
            }
        }
    }
}
