table 55009 "Board Meeting Attendance"
{

    fields
    {
        field(2; "Meeting Code"; Code[20])
        {
            TableRelation = "Board Meetings1";
        }
        field(3; "Member No"; Code[20])
        {
            TableRelation = "Board Of Directors".Code;

            trigger OnValidate()
            begin
                Memb.RESET;
                Memb.SETRANGE(Code,"Member No");
                IF Memb.FINDFIRST THEN BEGIN
                  "Member Name":=Memb.Surname;
                  Email:=Memb.Email;
                  END;
                // IF Memb.GET("Member No") THEN BEGIN
                //   "Member Name":=Memb.Names;
                //  Rec.MODIFY;
                //  END;

            end;
        }
        field(4; "Commitee No"; Code[20])
        {
            TableRelation = "Board Of Directors".Code;
            Editable = false;
        }
        field(5; "Meeting Name"; Text[250])
        {
            Editable = false;
        }
        field(6; "Member Name"; Text[30])
        {
            Editable = false;
        }
        field(7; "Committee  Name"; Text[30])
        {
        }
        field(8; "Meeting Date"; Date)
        {
            Editable = false;
        }
        field(9; Venue; Text[30])
        {
            Editable = false;
        }
        field(10; Attendance; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Present,Apology,Absent';
            OptionMembers = " ",Present,Apology,Absent;
        }
        field(11; "Attendance Confirmation"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Not confirmed,Confirmed,Apologetic Decline';
            OptionMembers = "Not confirmed",Confirmed,"Apologetic Decline";
        }
        field(12; Email; Text[30])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Meeting Code", "Member No")
        {
            Clustered = true;
        }
    }

    var
        Memb: Record "Board Of Directors";
        Meeting: Record "Board Meetings";
        Committe: Record "Board Committees";

    trigger OnInsert()
    begin
        IF Meeting.GET("Meeting Code") THEN BEGIN
          "Meeting Name":=Meeting.Description;
          "Meeting Date":=Meeting."Start date";
          "Commitee No":=Meeting."Meeting group Code";
          "Committee  Name":=Meeting."Meeting group";
          Venue:=Meeting."Venue/Location";
        END;
    end;
}
