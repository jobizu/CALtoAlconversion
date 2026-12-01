page 57081 AdvanceType
{
    Caption = 'AdvanceType';
    SourceTable = "Receipts and Payment Types1";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(Code; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Account Type"; "Account Type")
                {
                }
                field(Type; Type)
                {
                }
                field("VAT Chargeable"; "VAT Chargeable")
                {
                }
                field("Withholding Tax Chargeable"; "Withholding Tax Chargeable")
                {
                }
                field("VAT Code"; "VAT Code")
                {
                }
                field("Withholding Tax Code"; "Withholding Tax Code")
                {
                }
                field("Default Grouping"; "Default Grouping")
                {
                }
                field("G/L Account"; "G/L Account")
                {
                }
                field("Pending Voucher"; "Pending Voucher")
                {
                }
                field("Transation Remarks"; "Transation Remarks")
                {
                }
                field("Payment Reference"; "Payment Reference")
                {
                }
                field("Customer Payment On Account"; "Customer Payment On Account")
                {
                }
                field("Direct Expense"; "Direct Expense")
                {
                }
                field("Calculate Retention"; "Calculate Retention")
                {
                }
                field("Retention Code"; "Retention Code")
                {
                }
                field("Subsistence?"; "Subsistence?")
                {
                }
                field("VAT Withheld Code"; "VAT Withheld Code")
                {
                }
                field("Appear on Imprest?"; "Appear on Imprest?")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000024; Links)
            {
            }
            systempart(Control1000000025; Notes)
            {
            }
        }
    }
}
