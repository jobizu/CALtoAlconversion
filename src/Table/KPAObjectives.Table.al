table 69153 "KPA Objectives"
{

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            TableRelation = Employee."No.";
            NotBlank = true;
        }
        field(2; Period; Code[20])
        {
            TableRelation = "Appraisal Periods".Period;
            NotBlank = true;
        }
        field(3; "KPA Code"; Code[20])
        {
            TableRelation = "Key Performance Areas".Code;
            NotBlank = true;

            trigger OnValidate()
            begin
                KPAreas.RESET;
                //KPAreas.SETRANGE(KPAreas."Employee No","Employee No");
                //KPAreas.SETRANGE(KPAreas.Period,Period);
                KPAreas.SETRANGE(KPAreas.Code,"KPA Code");
                IF KPAreas.FIND('-') THEN
                "KPA Description":=KPAreas.Description;
            end;
        }
        field(4; "KPA Description"; Text[200])
        {
            Editable = false;
        }
        field(5; Code; Code[20])
        {
            NotBlank = true;
        }
        field(6; Description; Text[200])
        {
        }
        field(7; Comments; Text[200])
        {
        }
    }
    keys
    {
        key(Key1; "Employee No", Period, "KPA Code", Code)
        {
            Clustered = true;
        }
    }

    var
        KPAreas: Record "Key Performance Areas";
}
