page 69091 "Director Deduction"
{
    DeleteAllowed = false;
    SourceTable = "Director Deductions";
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
                field(Type; Type)
                {
                }
                field("Tax deductible"; "Tax deductible")
                {
                }
                field("Start date"; "Start date")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field(Percentage; Percentage)
                {
                }
                field("Calculation Method"; "Calculation Method")
                {
                }
                field("Account Type"; "Account Type")
                {
                }
                field("Account No."; "Account No.")
                {
                }
                field("Flat Amount"; "Flat Amount")
                {
                }
                field("Total Amount"; "Total Amount")
                {
                }
                field("Date Filter"; "Date Filter")
                {
                }
                field("Posting Group Filter"; "Posting Group Filter")
                {
                }
                field(Loan; Loan)
                {
                }
                field("Maximum Amount"; "Maximum Amount")
                {
                }
                field("Pay Period Filter"; "Pay Period Filter")
                {
                }
                field("Pension Scheme"; "Pension Scheme")
                {
                }
                field("Deduction Table"; "Deduction Table")
                {
                }
                field("G/L Account Employer"; "G/L Account Employer")
                {
                }
                field("Percentage Employer"; "Percentage Employer")
                {
                }
                field("Minimum Amount"; "Minimum Amount")
                {
                }
                field("Flat Amount Employer"; "Flat Amount Employer")
                {
                }
                field("Show Balance"; "Show Balance")
                {
                }
                field(CoinageRounding; CoinageRounding)
                {
                }
                field("Director Filter"; "Director Filter")
                {
                }
                field("Opening Balance"; "Opening Balance")
                {
                }
                field("Department Filter"; "Department Filter")
                {
                }
                field("Show on report"; "Show on report")
                {
                }
                field("PAYE Code"; "PAYE Code")
                {
                }
                field("Applies to All"; "Applies to All")
                {
                }
                field("Show on Master Roll"; "Show on Master Roll")
                {
                }
                field("Insurance Code"; "Insurance Code")
                {
                }
                field(Block; Block)
                {
                }
                field("Institution Code"; "Institution Code")
                {
                }
                field("Show on Payslip Information"; "Show on Payslip Information")
                {
                }
                field(Statutory; Statutory)
                {
                }
                field("No of Entries"; "No of Entries")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000042; Outlook)
            {
            }
            systempart(Control1000000043; Notes)
            {
            }
            systempart(Control1000000044; MyNotes)
            {
            }
            systempart(Control1000000045; Links)
            {
            }
        }
    }
}
