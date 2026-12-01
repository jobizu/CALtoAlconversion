page 75165 "Supplier Rating Requirement"
{
    SourceTable = "Supplier Rating Requirement";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Appraisal Template ID"; "Appraisal Template ID")
                {
                }
                field("Template Type"; "Template Type")
                {
                }
                field("Criteria Group"; "Criteria Group")
                {
                }
                field("Checklist ID"; "Checklist ID")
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
            group(Action14)
            {
                Caption = 'Line';
                action("Score Guide")
                {
                    RunObject = page "Supplier Rating Score Guide";
                    RunPageLink = "Appraisal Template ID" = field("Appraisal Template ID"), "Template Type" = field("Template Type"), "Criteria Group" = field("Criteria Group");
                    Image = CreditMemo;
                }
            }
        }
    }
}
