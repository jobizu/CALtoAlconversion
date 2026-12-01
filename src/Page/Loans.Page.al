page 69011 Loans
{
    Editable = false;
    SourceTable = "Loan Product Type";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Interest Rate"; "Interest Rate")
                {
                }
                field("Interest Calculation Method"; "Interest Calculation Method")
                {
                }
                field("No of Instalment"; "No of Instalment")
                {
                }
                field("Loan No Series"; "Loan No Series")
                {
                }
                field(Rounding; Rounding)
                {
                }
                field("Rounding Precision"; "Rounding Precision")
                {
                }
                field("Loan Category"; "Loan Category")
                {
                }
                field("Interest Deduction Code"; "Interest Deduction Code")
                {
                }
                field("Deduction Code"; "Deduction Code")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000014; Outlook)
            {
            }
            systempart(Control1000000015; Notes)
            {
            }
            systempart(Control1000000016; MyNotes)
            {
            }
            systempart(Control1000000017; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Action1000000018)
            {
                RunObject = page "Loan Applications";
                Ellipsis = true;
                Caption = '&Loan Applications';
                RunPageLink = "Loan Product Type" = field(Code);
                Promoted = true;
                Image = Table;
                PromotedCategory = Process;
            }
        }
    }
}
