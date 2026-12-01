table 70190 "RFI Responsibility Center"
{

    fields
    {
        field(1; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Invitation For Prequalification,EOI Invitation';
            OptionMembers = " ","Invitation For Prequalification","EOI Invitation";
        }
        field(2; "Document No"; Code[20])
        {
            TableRelation = "Request For Information".Code;
            DataClassification = ToBeClassified;
        }
        field(3; "Responsibility Center ID"; Code[30])
        {
            TableRelation = "Responsibility Center".Code where("Operating Unit Type" = const(Region));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                resp.RESET;
                resp.SETRANGE(Code,"Responsibility Center ID");
                IF resp.FINDSET THEN BEGIN
                  "Operating Unit Type":=resp."Operating Unit Type";
                  Description:=resp.Name;

                END;
            end;
        }
        field(4; "Operating Unit Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Board,Company-Level,Directorate,Department,Section/Team,Region,Branch/Centre';
            OptionMembers = Board,"Company-Level",Directorate,Department,"Section/Team",Region,"Branch/Centre";
            Editable = false;
        }
        field(5; Description; Text[60])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
    }
    keys
    {
        key(Key1; "Document Type")
        {
            Clustered = true;
        }
    }

    var
        resp: Record "Responsibility Center";
}
