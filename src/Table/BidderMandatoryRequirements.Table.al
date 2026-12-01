table 70021 "Bidder Mandatory Requirements"
{

    fields
    {
        field(1; "Tender No"; Code[20])
        {
        }
        field(2; "Company Name"; Text[50])
        {
        }
        field(3; Specification; Text[250])
        {
        }
        field(4; Complied; Boolean)
        {
        }
        field(5; Type; Option)
        {
            OptionCaption = ' ,Non Stock Item,Item,,Fixed Asset';
            OptionMembers = " ","Non Stock Item",Item,"  ","Fixed Asset";
        }
        field(6; No; Code[30])
        {
            TableRelation = if (Type = const("Non Stock Item")) "G/L Account" else if (Type = const(Item)) Item else if (Type = const("Fixed Asset")) "Fixed Asset";
        }
        field(7; Description; Text[100])
        {
        }
        field(8; Remarks; Text[250])
        {
        }
        field(9; "Evaluater User Id"; Code[80])
        {
            TableRelation = "User Setup";
            DataClassification = ToBeClassified;
        }
        field(10; Technical; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Technical name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Technical score"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF "Technical score">"Technical Maximum Score" THEN BEGIN
                    ERROR('Score MUST not Exceed Maximum Score of %1',"Technical Maximum Score");
                END;
                IF "Technical score"<0 THEN BEGIN
                    ERROR('Score MUST be between 0 and %1',"Technical Maximum Score");
                END;

                procrec.RESET;
                procrec.GET("Tender No");
                "System Score":=ROUND((("Technical score"/"Technical Maximum Score")*procrec."Technical Score"),0.01);
            end;
        }
        field(13; "Technical Maximum Score"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(14; Finacial; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Financial name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Financial Score"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Technical Remarks"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(18; Entryno; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(19; "Quoted Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(20; "System Score"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Tender No", "Company Name", Specification)
        {
            Clustered = true;
        }
    }

    var
        procrec: Record "Procurement Request";
}
