table 57014 "Receipts and Payment Types1"
{
    LookupPageId = "Advance Types";
    DrillDownPageId = "Advance Types";

    fields
    {
        field(1; Code; Code[50])
        {
            NotBlank = true;
        }
        field(2; Description; Text[250])
        {
        }
        field(3; "Account Type"; Option)
        {
            Caption = 'Account Type';
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner,Staff,None';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Staff,None;

            trigger OnValidate()
            begin
                IF "Account Type"="Account Type"::"G/L Account" THEN
                  "Direct Expense":=TRUE
                 ELSE
                    "Direct Expense":=FALSE;
            end;
        }
        field(4; Type; Option)
        {
            OptionMembers = " ",Receipt,Payment,Imprest;
            NotBlank = true;
        }
        field(5; "VAT Chargeable"; Option)
        {
            OptionMembers = No,Yes;
        }
        field(6; "Withholding Tax Chargeable"; Option)
        {
            OptionMembers = No,Yes;
        }
        field(7; "VAT Code"; Code[20])
        {
            TableRelation = "Tariff Codes1";
        }
        field(8; "Withholding Tax Code"; Code[20])
        {
            TableRelation = "Tariff Codes1";
        }
        field(9; "Default Grouping"; Code[20])
        {
            TableRelation = if ("Account Type" = const(Customer)) "Customer Posting Group" else if ("Account Type" = const(Vendor)) "Vendor Posting Group" else if ("Account Type" = const("Bank Account")) "Bank Account Posting Group" else if ("Account Type" = const("Fixed Asset")) "FA Posting Group" else if ("Account Type" = const("IC Partner")) "IC Partner";
        }
        field(10; "G/L Account"; Code[20])
        {
            TableRelation = if ("Account Type" = const("G/L Account")) "G/L Account"."No.";

            trigger OnValidate()
            begin
                GLAcc.RESET;
                IF GLAcc.GET("G/L Account") THEN
                BEGIN
                IF Type=Type::Payment THEN
                   GLAcc.TESTFIELD(GLAcc."Budget Controlled",TRUE);
                IF GLAcc."Direct Posting"=FALSE THEN
                  BEGIN
                    ERROR('Direct Posting must be True');
                  END;
                END;
            end;
        }
        field(11; "Pending Voucher"; Boolean)
        {
        }
        field(13; "Transation Remarks"; Text[250])
        {
            NotBlank = true;
        }
        field(14; "Payment Reference"; Option)
        {
            OptionMembers = Normal,"Farmer Purchase";
        }
        field(15; "Customer Payment On Account"; Boolean)
        {
        }
        field(16; "Direct Expense"; Boolean)
        {
            Editable = false;
        }
        field(17; "Calculate Retention"; Option)
        {
            OptionMembers = No,Yes;
        }
        field(18; "Retention Code"; Code[20])
        {
            TableRelation = "Tariff Codes1";
        }
        field(19; "Subsistence?"; Boolean)
        {
        }
        field(20; "VAT Withheld Code"; Code[20])
        {
            TableRelation = "Tariff Codes1";
        }
        field(57000; "Appear on Imprest?"; Boolean)
        {
            Description = '//Ushindi...Determine Types to appear on Imprest Req on go-live';
        }
        field(57001; "Account no"; Code[20])
        {
            TableRelation = Vendor."No.";
        }
        field(57002; "Appear on sclaims"; Boolean)
        {
        }
        field(57003; Subject; Text[250])
        {
        }
        field(57004; "Purchase Requisition"; Boolean)
        {
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }

    var
        GLAcc: Record "G/L Account";

    /*
    //
    */
}
