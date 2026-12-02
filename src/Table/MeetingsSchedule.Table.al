table 69506 "Meetings Schedule"
{
    // BC29: Page 'Missing Page 51516563' is missing
    // LookupPageId = "Missing Page 51516563";
    // BC29: Page 'Missing Page 51516563' is missing
    // DrillDownPageId = "Missing Page 51516563";

    fields
    {
        field(1; "Lead No"; Code[20])
        {
        }
        field(2; "Meeting Date"; Date)
        {

            trigger OnValidate()
            begin
                ObjUser.RESET;
                ObjUser.SETRANGE(ObjUser."User Name",USERID);
                IF ObjUser.FINDSET THEN BEGIN
                  "User to Notify":=USERID;
                  "User Email":=ObjUser."Contact Email";
                  END;
            end;
        }
        field(3; "Meeting Place"; Code[30])
        {
        }
        field(4; "Meeting Status"; Option)
        {
            OptionCaption = 'Due,Done,Postphoned';
            OptionMembers = Due,Done,Postphoned;
        }
        field(5; "Meeting Outcome(Brief)"; Text[50])
        {
        }
        field(6; "User to Notify"; Code[50])
        {
        }
        field(7; "User Email"; Text[50])
        {
        }
    }
    keys
    {
        key(Key1; "Lead No", "Meeting Date")
        {
            Clustered = true;
        }
    }

    var
        ObjUser: Record User;
}
