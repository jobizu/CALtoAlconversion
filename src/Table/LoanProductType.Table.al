table 69010 "Loan Product Type"
{
    LookupPageId = "Loan Products";
    DrillDownPageId = "Loan Products";

    fields
    {
        field(1; Code; Code[50])
        {

            trigger OnValidate()
            begin
                IF Code <> xRec.Code THEN BEGIN
                  SalesSetup.GET;
                  NoSeriesMgt.TestManual(HRsetup."Loan Product Type Nos.");
                  "No Series":= '';
                END;
            end;
        }
        field(2; Description; Text[80])
        {
        }
        field(3; "Interest Rate"; Decimal)
        {
            DecimalPlaces = 2 : 10;
        }
        field(4; "Interest Calculation Method"; Option)
        {
            OptionMembers = " ","Flat Rate","Reducing Balance";
        }
        field(5; "No Series"; Code[10])
        {
        }
        field(6; "No of Instalment"; Integer)
        {
        }
        field(7; "Loan No Series"; Code[10])
        {
            TableRelation = "No. Series".Code;
        }
        field(8; Rounding; Option)
        {
            OptionCaption = 'Nearest,Down,Up';
            OptionMembers = Nearest,Down,Up;
        }
        field(28; "Rounding Precision"; Decimal)
        {
            InitValue = 1;
            MinValue = 0.01;
            MaxValue = 1;
        }
        field(29; "Loan Category"; Option)
        {
            OptionMembers = " ",Advance,"Sacco Loan","Other Loan";
        }
        field(30; "Calculate Interest"; Boolean)
        {
        }
        field(31; "Interest Deduction Code"; Code[10])
        {
            TableRelation = DeductionsX;
        }
        field(32; "Deduction Code"; Code[50])
        {
            TableRelation = DeductionsX;
        }
        field(33; "Internal"; Boolean)
        {
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
        key(Key2; "Loan Category")
        {
        }
    }

    var
        SalesSetup: Record "Sales & Receivables Setup";
        NoSeriesMgt: Codeunit "No. Series";
        HRsetup: Record "Human Resources Setup";

    trigger OnInsert()
    begin

        IF Code = '' THEN BEGIN
         HRsetup.GET;
         HRsetup.TESTFIELD(HRsetup."Loan Product Type Nos.");
        if Code = '' then begin
            "No Series" := HRsetup."Loan Product Type Nos.";
            if NoSeriesMgt.AreRelated(HRsetup."Loan Product Type Nos.", xRec."No Series") then
                "No Series" := xRec."No Series";
            Code := NoSeriesMgt.GetNextNo("No Series", 0D);
        end else
            NoSeriesMgt.TestManual(HRsetup."Loan Product Type Nos.");
        END;
    end;
}
