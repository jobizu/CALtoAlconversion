page 69014 "Loan Products Setup"
{
    Editable = true;
    SourceTable = "Loan Product Type";
    RefreshOnActivate = true;

    layout
    {
        area(Content)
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
            field("No Series"; "No Series")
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
            field("Calculate Interest"; "Calculate Interest")
            {
            }
            field("Interest Deduction Code"; "Interest Deduction Code")
            {
            }
            field("Deduction Code"; "Deduction Code")
            {
            }
            field("Internal"; "Internal")
            {
            }
        }
    }

    var
        WshShell: Variant /* TODO: Automation not supported in AL: Automation "{F935DC20-1CF0-11D0-ADB9-00C04FD58A0B} 1.0:{72C24DD5-D70A-438B-8A42-98424B88AFB8}:'Windows Script Host Object Model'.WshShell" */;
}
