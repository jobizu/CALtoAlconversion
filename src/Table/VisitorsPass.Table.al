table 56045 "Visitors Pass"
{

    fields
    {
        field(1; No; Code[20])
        {
            Editable = false;
        }
        field(2; "Document Date"; Date)
        {
            Editable = false;
        }
        field(3; "Created By"; Code[100])
        {
        }
        field(4; "Date Created"; Date)
        {
        }
        field(5; "Time Created"; Time)
        {
        }
        field(6; "Date of visit"; Date)
        {
        }
        field(7; "Time of visit"; Time)
        {
        }
        field(8; "Visitor Name"; Text[250])
        {
        }
        field(9; "ID No"; Code[50])
        {
        }
        field(10; "Mobile No."; Code[50])
        {
        }
        field(11; From; Text[250])
        {
        }
        field(12; "Officer to see No"; Code[20])
        {
            TableRelation = Employee;

            trigger OnValidate()
            begin
                IF Empl.GET("Officer to see No") THEN
                BEGIN
                    "Officer to see Name" := Empl."First Name" +' '+ Empl."Middle Name" +' '+ Empl."Last Name";
                     "Officers User ID":=Empl."User ID";
                END;
            end;
        }
        field(13; "Officer to see Name"; Text[250])
        {
        }
        field(14; Reason; Text[250])
        {
        }
        field(15; "No. Series"; Code[20])
        {
        }
        field(16; Status; Option)
        {
            OptionCaption = 'Open,Released,Pending Approval';
            OptionMembers = Open,Released,"Pending Approval";
        }
        field(17; "Customer From"; Text[100])
        {
        }
        field(18; "Officers Comment"; Text[100])
        {
        }
        field(19; "Last Modified By User ID"; Code[50])
        {
            TableRelation = User."User Name";
            TestTableRelation = false;
            Caption = 'Last Modified By User ID';
        }
        field(20; "Officers User ID"; Code[20])
        {
        }
    }
    keys
    {
        key(Key1; No)
        {
            Clustered = true;
        }
    }

    var
        Empl: Record Employee;
        NoSetup: Record "Copyright Setup";
        NoSeriesMgt: Codeunit "No. Series";
        UserMgt: Codeunit "User Management";
        UserSetup: Record "User Setup";

    trigger OnInsert()
    begin
        UserSetup.GET(USERID);
        UserSetup.TESTFIELD(Receiptionist,TRUE);
        IF No = '' THEN
        BEGIN
          NoSetup.GET;
          NoSetup.TESTFIELD(NoSetup."Visitor Pass Nos");
          if No = '' then begin
              "No. Series" := NoSetup."Visitor Pass Nos";
              if NoSeriesMgt.AreRelated(NoSetup."Visitor Pass Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              No := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(NoSetup."Visitor Pass Nos");
        END;

        "Document Date" := TODAY;
    end;

    trigger OnModify()
    begin
        "Last Modified By User ID":=USERID;
    end;
}
