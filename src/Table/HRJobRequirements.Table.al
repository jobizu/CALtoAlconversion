table 69230 "HR Job Requirements"
{

    fields
    {
        field(1; "Job Id"; Code[50])
        {
            TableRelation = "Company Jobs"."Job ID";
            NotBlank = true;
        }
        field(2; "Qualification Type"; Code[20])
        {
            TableRelation = "HR Lookup Values".Code where(Type = filter("Qualification Type"));
            NotBlank = false;
        }
        field(3; "Qualification Code"; Code[30])
        {
            TableRelation = "HR Job Qualifications".Code where("Qualification Type" = field("Qualification Type"));
            NotBlank = true;
            Editable = true;

            trigger OnValidate()
            begin
                /*.SETFILTER(Requirments."Qualification Type","Qualification Type");
                Requirments.SETFILTER(Requirments.Code,"Qualification Code");
                IF Requirments.FIND('-') THEN
                 Qualification := Requirments.Description; */


                IF HRQualifications.GET("Qualification Type","Qualification Code") THEN
                "Qualification Description":=HRQualifications.Description;
            end;
        }
        field(6; Priority; Option)
        {
            OptionMembers = " ",High,Medium,Low;
        }
        field(8; "Score ID"; Decimal)
        {
        }
        field(9; "Need code"; Code[10])
        {
            // BC29: Table 'Missing Table 0' is missing
            // TableRelation = "Missing Table 0";
        }
        field(10; "Stage Code"; Code[10])
        {
            TableRelation = "HR Lookup Values".Code where(Type = const(Scores));
        }
        field(11; Mandatory; Boolean)
        {
        }
        field(12; "Desired Score"; Decimal)
        {
        }
        field(13; "Total (Stage)Desired Score"; Decimal)
        {
        }
        field(14; "Qualification Description"; Text[100])
        {
        }
    }
    keys
    {
        key(Key1; "Job Id", "Qualification Type", "Qualification Code")
        {
            SumIndexFields = "Score ID";
            Clustered = true;
        }
    }

    var
        HRQualifications: Record "HR Job Qualifications";
}
