page 75046 "RFI Prequalification Category"
{
    SourceTable = "RFI Prequalification Category";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Document No"; "Document No")
                {
                }
                field("Prequalification Category ID"; "Prequalification Category ID")
                {
                }
                field(Description; Description)
                {
                }
                field("Procurement Type"; "Procurement Type")
                {
                }
                field(Amount; Amount)
                {
                }
                field("Period Start Date"; "Period Start Date")
                {
                }
                field("Period End Date"; "Period End Date")
                {
                }
                field("Submission Start Date"; "Submission Start Date")
                {
                }
                field("Submission Start Time"; "Submission Start Time")
                {
                }
                field("Submission End Date"; "Submission End Date")
                {
                }
                field("Submission End Time"; "Submission End Time")
                {
                }
                field("Applicable Location"; "Applicable Location")
                {
                }
                field("Restricted RC"; "Restricted RC")
                {
                }
                field("Restricted RC Type"; "Restricted RC Type")
                {
                    Visible = false;
                }
                field("Restricted RC Code"; "Restricted RC Code")
                {
                }
                field("No. of Submissions"; "No. of Submissions")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action20)
            {
                Caption = 'Line';
                action("[RFI Category Requirement ]")
                {
                    RunObject = page "RFI Category Requirement";
                    Caption = 'Specific Requirement';
                    RunPageLink = "Category ID" = field("Prequalification Category ID");
                    Promoted = true;
                    Image = Category;
                }
                action("RFI Restricted Vendor Category")
                {
                    RunObject = page "RFI Restricted Vendor Category";
                    RunPageLink = "Prequalification Category ID" = field("Prequalification Category ID"), "Document No" = field("Document No");
                    Promoted = true;
                    Image = Comment;
                }
            }
        }
    }
}
