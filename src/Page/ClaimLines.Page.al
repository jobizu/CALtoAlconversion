page 69274 "Claim Lines"
{
    SourceTable = "Claim Line1";
    PageType = ListPart;
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field("Claim No"; "Claim No")
                {
                    Visible = false;
                }
                field("Employee No"; "Employee No")
                {
                    NotBlank = true;
                    Visible = true;
                }
                field("Employee Name"; "Employee Name")
                {
                    NotBlank = true;
                }
                field("Mobile No."; "Mobile No.")
                {
                }
                field("Visit Date"; "Visit Date")
                {
                    NotBlank = true;
                }
                field("Policy Start Date"; "Policy Start Date")
                {
                }
                field("Patient Name"; "Patient Name")
                {
                    NotBlank = true;
                }
                field(Dependant; Dependant)
                {
                }
                field(Relationship; Relationship)
                {
                }
                field("Hospital/Specialist"; "Hospital/Specialist")
                {
                    NotBlank = true;
                }
                field("Line No"; "Line No")
                {
                    Visible = false;
                }
                field("Claim Type"; "Claim Type")
                {
                }
                field("Invoice Number"; "Invoice Number")
                {
                    Caption = 'Invoice Number/Receipt No';
                    NotBlank = true;
                }
                field(Amount; Amount)
                {
                    NotBlank = true;
                }
                field(Settled; Settled)
                {
                }
                field("Cheque No"; "Cheque No")
                {
                }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Claim Type":="Claim Type"::"Out Patient";
    end;
}
