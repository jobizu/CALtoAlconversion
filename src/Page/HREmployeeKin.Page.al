page 69267 "HR Employee Kin"
{
    SaveValues = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTable = Employee;
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(Control1102755000)
            {
                Caption = 'Employee Details';
                field("No."; "No.")
                {
                    Importance = Promoted;
                    Enabled = false;
                    Editable = false;
                    StyleExpr = TRUE;
                }
                field(FullName; FullName)
                {
                    Caption = 'Name';
                    Importance = Promoted;
                    Enabled = false;
                    Editable = false;
                    StyleExpr = TRUE;
                }
                field("Job Title"; "Job Title")
                {
                    Importance = Promoted;
                    Enabled = false;
                    Editable = false;
                    StyleExpr = TRUE;
                }
                field("Postal Address"; "Postal Address")
                {
                    Enabled = false;
                    Editable = false;
                    StyleExpr = TRUE;
                }
                field(Gender; Gender)
                {
                    Enabled = false;
                    Editable = false;
                    StyleExpr = TRUE;
                }
                field("Post Code"; "Post Code")
                {
                    Visible = false;
                    Enabled = false;
                    Editable = false;
                    StyleExpr = TRUE;
                }
                field("E-Mail"; "E-Mail")
                {
                    Importance = Promoted;
                    Enabled = false;
                    Editable = false;
                    StyleExpr = TRUE;
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                    Enabled = false;
                    Editable = false;
                    StyleExpr = TRUE;
                }
            }
            part(Control1102755008; "HR Employee Kin SF")
            {
                SubPageLink = "Employee Code" = field("No.");
            }
        }
        area(FactBoxes)
        {
            part(Control1102755004; "HR Employees Factbox")
            {
                SubPageLink = "No." = field("No.");
            }
            systempart(Control1102755002; Outlook)
            {
            }
        }
    }

    var
        D: Date;
        EmpNames: Text[30];
        HREmp: Record Employee;
        Text19032351: Label 'Next Of Kin/Beneficiaries';
}
