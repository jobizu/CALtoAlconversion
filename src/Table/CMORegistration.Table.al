table 56044 "CMO Registration"
{

    fields
    {
        field(1; "No."; Code[20])
        {
            Editable = false;
        }
        field(2; "Creation Date"; Date)
        {
            Editable = false;
        }
        field(3; "Creation Time"; Time)
        {
            Editable = false;
        }
        field(4; "Created By"; Code[100])
        {
            Editable = false;
        }
        field(5; "Name of society"; Text[250])
        {
        }
        field(6; "Address of society"; Text[250])
        {
        }
        field(7; "Physical address"; Text[250])
        {
        }
        field(8; "Name of Agent"; Text[250])
        {
        }
        field(9; "Address of agent"; Text[250])
        {
        }
        field(10; "Date of registration"; Date)
        {
        }
        field(11; "Number of registration"; Code[50])
        {
        }
        field(12; "Number of members"; Decimal)
        {
        }
        field(13; Class; Code[20])
        {
            TableRelation = "Copyright Works Categories";

            trigger OnValidate()
            begin
                IF "Works Categories".GET(Class) THEN
                BEGIN
                  "Class of copyright owners" := "Works Categories".Description;
                END;
            end;
        }
        field(14; "Reasons for making the request"; Text[250])
        {
        }
        field(15; "Submission Date"; Date)
        {
            Editable = false;
        }
        field(16; "Submission Time"; Time)
        {
            Editable = false;
        }
        field(17; "Submitted By"; Code[100])
        {
            Editable = false;
        }
        field(18; Type; Option)
        {
            OptionCaption = ' ,Registration,Renewal';
            OptionMembers = " ",Registration,Renewal;
        }
        field(19; "Application number"; Code[20])
        {
        }
        field(20; "Registration number"; Code[50])
        {
        }
        field(21; "Any change which occurred"; Text[250])
        {
        }
        field(22; "Renewal Period"; Code[20])
        {
        }
        field(23; "Year of audited accounts"; Code[10])
        {
        }
        field(24; "Document Date"; Date)
        {
        }
        field(25; "No. Series"; Code[20])
        {
        }
        field(26; Status; Option)
        {
            OptionCaption = 'Open,Released,Pending Approval';
            OptionMembers = Open,Released,"Pending Approval";
        }
        field(27; "Class of copyright owners"; Text[250])
        {
        }
        field(28; "Date of expiry"; Date)
        {
        }
    }
    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    var
        NoSetup: Record "Copyright Setup";
        NoSeriesMgt: Codeunit "No. Series";
        "Works Categories": Record "Copyright Works Categories";

    trigger OnInsert()
    begin

        IF "No." = '' THEN
        BEGIN
          IF Type = Type::Registration THEN
          BEGIN
            NoSetup.GET;
            NoSetup.TESTFIELD(NoSetup."CMO Registration Nos");
            if "No." = '' then begin
                "No. Series" := NoSetup."CMO Registration Nos";
                if NoSeriesMgt.AreRelated(NoSetup."CMO Registration Nos", xRec."No. Series") then
                    "No. Series" := xRec."No. Series";
                "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
            end else
                NoSeriesMgt.TestManual(NoSetup."CMO Registration Nos");
          END ELSE
          IF Type = Type::Renewal THEN
          BEGIN
            NoSetup.GET;
            NoSetup.TESTFIELD(NoSetup."CMO Renewal Nos");
            if "No." = '' then begin
                "No. Series" := NoSetup."CMO Renewal Nos";
                if NoSeriesMgt.AreRelated(NoSetup."CMO Renewal Nos", xRec."No. Series") then
                    "No. Series" := xRec."No. Series";
                "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
            end else
                NoSeriesMgt.TestManual(NoSetup."CMO Renewal Nos");
          END;
        END;

        "Creation Date":=TODAY;
        "Created By":=USERID;
        "Creation Time":=TIME;
        "Document Date":=TODAY;
    end;
}
