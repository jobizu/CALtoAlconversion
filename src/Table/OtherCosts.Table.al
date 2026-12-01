table 57012 "Other Costs"
{

    fields
    {
        field(1; "Imprest Memo No."; Code[20])
        {
            TableRelation = "Imprest Memo";
        }
        field(2; "Line No."; Integer)
        {
        }
        field(3; Description; Text[150])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Receipts and Payment Types1".Description where(Code = field("Type of Expense")));
        }
        field(4; "Quantity Required"; Decimal)
        {

            trigger OnValidate()
            begin

                CASE Type OF
                  Type::Item:
                    BEGIN
                      IF ItemRec.GET("No.") THEN;
                      "Unit Cost":=ItemRec."Unit Cost";
                      "Line Amount":="Quantity Required"*"Unit Cost";
                    END;
                  ELSE
                    "Line Amount":="Quantity Required"*"Unit Cost"*"No. of Days";
                END;
            end;
        }
        field(5; "Unit Cost"; Decimal)
        {

            trigger OnValidate()
            begin
                "Line Amount":="Quantity Required"*"Unit Cost"*"No. of Days";
                ///"Line Amount":="Quantity Required"*"Unit Cost";
            end;
        }
        field(6; "Required For"; Text[250])
        {
        }
        field(7; "Line Amount"; Decimal)
        {
            Editable = false;
        }
        field(8; "Work Type"; Code[20])
        {
            TableRelation = "Work Type";
        }
        field(9; "No."; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Receipts and Payment Types1"."G/L Account" where(Code = field("Type of Expense"), "Appear on Imprest?" = filter(true)));

            trigger OnValidate()
            begin
                CASE Type OF
                  Type::"G/L Account":
                    BEGIN
                      IF GLAccount.GET("No.") THEN;
                      Description:=GLAccount.Name;
                    END;
                  Type::"Fixed Asset":
                    BEGIN
                      IF FA.GET("No.") THEN;
                      Description:=FA.Description;
                    END;
                  Type::Item:
                    BEGIN
                     IF ItemRec.GET("No.") THEN;
                     Description:=ItemRec.Description;
                    END;
                  Type::"Charge (Item)":
                    BEGIN
                     IF ItemCharge.GET("No.") THEN;
                     Description:=ItemCharge.Description;
                    END;
                END;
                //Ushindi
                CALCFIELDS(Project);
                //Ushindi
            end;
        }
        field(10; Posted; Boolean)
        {
        }
        field(11; Linked; Boolean)
        {
        }
        field(12; Type; Option)
        {
            OptionCaption = ' ,G/L Account,Item,,Fixed Asset,Charge (Item)';
            OptionMembers = " ","G/L Account",Item,"  ","Fixed Asset","Charge (Item)";
        }
        field(13; "Employee No."; Code[30])
        {
            TableRelation = Resource;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                Employee2: Record Employee;
            begin

                IF Employee2.GET("Employee No.") THEN BEGIN
                "Employee Name":=Employee2."First Name"+' '+Employee2."Middle Name"+' '+Employee2."Last Name";
                END;
            end;
        }
        field(14; "Employee Name"; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(24; Project; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Imprest Memo".Project where("No." = field("Imprest Memo No.")));
        }
        field(25; "Task No."; Code[20])
        {
            TableRelation = "Job Task"."Job Task No." where("Job Task Type" = const(Posting), "Job No." = field(Project));

            trigger OnValidate()
            begin
                CALCFIELDS(Project);
                IF TaskRec.GET(Project,"Task No.") THEN;
                "Job Task Description":=TaskRec.Description;
            end;
        }
        field(26; "Actual Unit Cost"; Decimal)
        {

            trigger OnValidate()
            begin
                "Actual Line Amount":="Quantity Used"*"Actual Unit Cost";
            end;
        }
        field(27; "Actual Line Amount"; Decimal)
        {
            Editable = false;

            trigger OnValidate()
            begin

                "Actual Line Amount":="Quantity Used"*"Actual Unit Cost";
            end;
        }
        field(28; Surrendered; Boolean)
        {
        }
        field(29; "No. of Days"; Decimal)
        {
        }
        field(50020; "Vote Item"; Code[20])
        {
            TableRelation = "G/L Account"."No.";
            Editable = false;
        }
        field(50021; "Vote Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("G/L Budget Entry".Amount where("G/L Account No." = field("Vote Item")));
            Editable = false;
        }
        field(50022; "Actual to Date"; Decimal)
        {
            Editable = false;
        }
        field(50023; Commitments; Decimal)
        {
            Editable = false;
        }
        field(50024; "Vote Item Desc."; Text[200])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("G/L Account".Name where("No." = field("Vote Item")));
            Editable = false;
        }
        field(50025; "Available Funds"; Decimal)
        {
            Editable = false;
        }
        field(57000; "Job Task Description"; Text[50])
        {
            Caption = 'Job Task Description';
            Editable = false;
        }
        field(57001; "Quantity Used"; Decimal)
        {

            trigger OnValidate()
            begin
                CASE Type OF
                  Type::Item:
                    BEGIN
                      IF ItemRec.GET("No.") THEN;
                      "Unit Cost":=ItemRec."Unit Cost";
                      "Line Amount":="Quantity Required"*"Unit Cost";
                     "Actual Line Amount":="Quantity Used"*"Actual Unit Cost";
                    END;
                  ELSE
                   "Actual Line Amount":="Quantity Used"*"Actual Unit Cost";
                END;
            end;
        }
        field(57002; "Actual Unit Costs"; Decimal)
        {

            trigger OnValidate()
            begin
                "Actual Line Amount":="Quantity Used"*"Actual Line Amount";
            end;
        }
        field(57003; "Type of Expense"; Code[50])
        {
            TableRelation = "Receipts and Payment Types1" where("Appear on Imprest?" = filter(true));
        }
        field(57007; "Currency Code"; Code[20])
        {
            TableRelation = Currency;
        }
    }
    keys
    {
        key(Key1; "Imprest Memo No.", "Line No.")
        {
            Clustered = true;
        }
    }

    var
        GLAccount: Record "G/L Account";
        FA: Record "Fixed Asset";
        ItemRec: Record Item;
        ItemCharge: Record "Item Charge";
        TaskRec: Record "Job Task";
        Employee: Record Resource;
}
