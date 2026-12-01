page 69002 Deductions
{
    SourceTable = DeductionsX;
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
                field(Statutory; Statutory)
                {
                }
                field("Balance Type"; "Balance Type")
                {
                }
                field("Show on Payslip Information"; "Show on Payslip Information")
                {
                }
                field("Account Type"; "Account Type")
                {
                }
                field("Account No."; "Account No.")
                {
                }
                field("G/L Account"; "G/L Account")
                {
                }
                field("Institution Code"; "Institution Code")
                {
                }
                field("Insurance Code"; "Insurance Code")
                {
                }
                field(Block; Block)
                {
                }
                field(Reference; Reference)
                {
                }
                field("Pension Limit Percentage"; "Pension Limit Percentage")
                {
                }
                field("Pension Limit Amount"; "Pension Limit Amount")
                {
                }
                field("Applies to All"; "Applies to All")
                {
                }
                field("Show on Master Roll"; "Show on Master Roll")
                {
                }
                field(Type; Type)
                {
                }
                field("Calculation Method"; "Calculation Method")
                {
                }
                field("Flat Amount"; "Flat Amount")
                {
                }
                field("Flat Amount Employer"; "Flat Amount Employer")
                {
                }
                field("PAYE Code"; "PAYE Code")
                {
                }
                field("Maximum Amount"; "Maximum Amount")
                {
                }
                field("Total Amount"; "Total Amount")
                {
                }
                field("Total Amount Employer"; "Total Amount Employer")
                {
                }
                field("Pension Scheme"; "Pension Scheme")
                {
                }
                field(Percentage; Percentage)
                {
                }
                field("Percentage Employer"; "Percentage Employer")
                {
                }
                field("Voluntary Percentage"; "Voluntary Percentage")
                {
                }
                field("Tax deductible"; "Tax deductible")
                {
                }
                field("Deduction Table"; "Deduction Table")
                {
                }
                field("Show Balance"; "Show Balance")
                {
                }
                field(Shares; Shares)
                {
                }
                field("Show on report"; "Show on report")
                {
                }
                field("Co-operative"; "Co-operative")
                {
                }
                field("Deduct From Pension"; "Deduct From Pension")
                {
                }
                field("Calculate Excess Pension"; "Calculate Excess Pension")
                {
                }
                field("Both Signs"; "Both Signs")
                {
                }
                field(SACCO; SACCO)
                {
                }
                field("Pay Period Filter"; "Pay Period Filter")
                {
                }
                field("Posting Group Filter"; "Posting Group Filter")
                {
                    Visible = true;
                }
                field("Payroll Grouping Filter"; "Payroll Grouping Filter")
                {
                    Visible = true;
                }
                field("Branch Filter"; "Branch Filter")
                {
                    Visible = true;
                }
                field("ProfitCtr Filter"; "ProfitCtr Filter")
                {
                    Visible = true;
                }
                field("Department Filter"; "Department Filter")
                {
                    Visible = true;
                }
                field("OP Deduction"; "OP Deduction")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000034; Notes)
            {
            }
            systempart(Control1000000035; MyNotes)
            {
            }
            systempart(Control1000000036; Links)
            {
            }
        }
    }

    trigger OnDeleteRecord(): Boolean
    begin
        TESTFIELD("Total Amount",0);
    end;
}
