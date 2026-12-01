table 69021 "Employee PGroups"
{

    fields
    {
        field(1; "Posting Group"; Code[10])
        {
            TableRelation = "Employee Posting GroupX";
        }
        field(2; Code; Code[10])
        {
            TableRelation = if (Type = const(Earning)) EarningsX else if (Type = const(Deduction)) DeductionsX;

            trigger OnValidate()
            begin
                IF Type=Type::Earning THEN
                BEGIN
                IF EarningRec.GET(Code) THEN
                BEGIN
                Description:=EarningRec.Description;
                END;
                END;

                IF Type=Type::Deduction THEN
                BEGIN
                IF Deduction.GET(Code) THEN
                BEGIN
                Description:=Deduction.Description;
                END;
                END;
            end;
        }
        field(3; "G/L Account"; Code[20])
        {
            TableRelation = if ("Account Type" = const("G/L Account")) "G/L Account" else if ("Account Type" = const("Fixed Asset")) "Fixed Asset" else if ("Account Type" = const(Customer)) Customer else if ("Account Type" = const("Bank Account")) "Bank Account Ledger Entry" else if ("Account Type" = const(Vendor)) Vendor;
        }
        field(4; Description; Text[50])
        {
        }
        field(5; Type; Option)
        {
            OptionMembers = Earning,Deduction;
        }
        field(6; "GL Account Employer"; Code[10])
        {
            TableRelation = "G/L Account";
        }
        field(7; "Account Type"; Option)
        {
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset";
            Editable = true;
        }
        field(8; "Account No."; Code[20])
        {
            TableRelation = if ("Account Type" = const("G/L Account")) "G/L Account" else if ("Account Type" = const("Fixed Asset")) "Fixed Asset" else if ("Account Type" = const(Customer)) Customer else if ("Account Type" = const("Bank Account")) "Bank Account Ledger Entry" else if ("Account Type" = const(Vendor)) Vendor;

            trigger OnValidate()
            begin

                // CASE "Account Type" OF
                //  "Account Type":::
                //    BEGIN
                //     IF Customer.GET("Account No.") THEN
                //       BEGIN
                //         "Account Name":=Customer.Name;
                //         Payee:=Customer.Name;
                //         END;
                //    END;
                // END;
            end;
        }
        field(9; "Vote Item"; Code[30])
        {
            TableRelation = "G/L Account";
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Posting Group", Code, Type)
        {
            Clustered = true;
        }
    }

    var
        EarningRec: Record EarningsX;
        Deduction: Record DeductionsX;
}
