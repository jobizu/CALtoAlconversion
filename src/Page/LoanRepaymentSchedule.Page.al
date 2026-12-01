page 69026 "Loan Repayment Schedule"
{
    SourceTable = "Loan Repayment Schedule";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Employee No."; "Employee No.")
                {
                }
                field("Employee Name"; "Employee Name")
                {
                }
                field("Instalment No"; "Instalment No")
                {
                }
                field("Repayment Date"; "Repayment Date")
                {
                }
                field("Loan Amount"; "Loan Amount")
                {
                }
                field("Balance B/F"; "Balance B/F")
                {
                }
                field("Principal Repayment"; "Principal Repayment")
                {
                }
                field("Monthly Interest"; "Monthly Interest")
                {
                }
                field("Monthly Repayment"; "Monthly Repayment")
                {
                }
                field("Balance C/F"; "Balance C/F")
                {
                }
                field("Principal Ded Code"; "Principal Ded Code")
                {
                }
                field("Interest Ded Code"; "Interest Ded Code")
                {
                }
                field("Principal Recovered"; "Principal Recovered")
                {
                }
                field("Interest Recovered"; "Interest Recovered")
                {
                }
                field("Loan Product Type"; "Loan Product Type")
                {
                }
                field("Cash Payment"; "Cash Payment")
                {
                }
                field(Refinanced; Refinanced)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000020; Notes)
            {
            }
            systempart(Control1000000021; Links)
            {
            }
        }
    }
}
