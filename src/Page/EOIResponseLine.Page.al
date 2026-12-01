page 75220 "EOI Response Line"
{
    SourceTable = "IFP Response Line";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Procurement Category"; "Procurement Category")
                {
                }
                field("Document No."; "Document No.")
                {
                }
                field("Category Description"; "Category Description")
                {
                }
                field("RFI Document No."; "RFI Document No.")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Special Group Reservation"; "Special Group Reservation")
                {
                }
                field("Unique Category Requirements"; "Unique Category Requirements")
                {
                }
                field("Global RC Prequalification"; "Global RC Prequalification")
                {
                }
                field("Restricted Responsbility Cente"; "Restricted Responsbility Cente")
                {
                }
                field("Restricted RC ID"; "Restricted RC ID")
                {
                }
                field("Prequalification Start Date"; "Prequalification Start Date")
                {
                }
                field("Prequalification End Date"; "Prequalification End Date")
                {
                }
                field("Evaluation Decision"; "Evaluation Decision")
                {
                }
                field("Evaluation Score %"; "Evaluation Score %")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action19)
            {
                Caption = 'Line';
                action("[RFI Category Requirement ]")
                {
                    RunObject = page "RFI Category Requirement";
                    Caption = 'Specific Requirement';
                    RunPageLink = "Requirement Code" = field("Procurement Category");
                    Promoted = true;
                    Image = Category;
                }
                action("Prequalified Responsibility Centers")
                {
                    RunObject = page "IFP Response Line RC";
                    Caption = 'Prequalified Responsibility Centers';
                    RunPageLink = "Document No." = field("Document No."), "Document Type" = field("Document Type");
                    Promoted = true;
                    Image = Comment;
                }
            }
        }
    }
}
