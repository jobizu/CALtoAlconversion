table 56041 "Document registration"
{

    fields
    {
        field(1; "Entry No"; Code[10])
        {
            Editable = false;

            trigger OnValidate()
            begin
                IF RegistrationType=RegistrationType::Document THEN BEGIN
                IF "Entry No"<> xRec."Entry No" THEN BEGIN
                NoSetup.GET;
                NoSeriesMgt.TestManual(NoSetup."Document Registration Nos");
                "No. Series" := '';
                END;
                END ELSE BEGIN
                IF "Entry No"<> xRec."Entry No" THEN BEGIN
                NoSetup.GET;
                NoSeriesMgt.TestManual(NoSetup."Court Attendance Nos");
                "No. Series" := '';
                END;
                END;
            end;
        }
        field(2; "Document Type"; Code[20])
        {
            TableRelation = "Case Document Types".Code;
        }
        field(3; "Document Sub Type"; Code[20])
        {
            TableRelation = "Case Document Sub Types".Code where("Case Document Type" = field("Document Type"));
        }
        field(4; "Case ID"; Code[20])
        {
            TableRelation = "Case File"."Case ID";

            trigger OnValidate()
            begin
                IF CaseD.GET("Case ID") THEN BEGIN
                  "Case Title":=CaseD."Case Title";
                  "Accused Name":=CaseD."Accused Name";
                 "Assigned Investigator":=CaseD."Main Investigator No";
                 "Court Rank":=CaseD."Court Rank";
                 "Court Station":=CaseD."Court Station";
                END;
            end;
        }
        field(5; "Case Title"; Text[50])
        {
        }
        field(6; "Accused Name"; Text[50])
        {
        }
        field(7; "Document Date"; Date)
        {
        }
        field(8; "Document Description"; Text[60])
        {
        }
        field(9; "Document Origin"; Code[30])
        {
        }
        field(10; "Court Date"; Date)
        {
        }
        field(11; "Assigned Investigator"; Code[30])
        {
        }
        field(12; Status; Option)
        {
            OptionCaption = 'Open,Pending Approval,Approved,Rejected';
            OptionMembers = Open,"Pending Approval",Approved,Rejected;
        }
        field(13; "Created By"; Code[30])
        {
            Editable = false;
        }
        field(14; "Date Created"; Date)
        {
            Editable = false;
        }
        field(15; "Time Created"; Time)
        {
            Editable = false;
        }
        field(16; "No. Series"; Code[20])
        {
        }
        field(17; Blocked; Boolean)
        {
        }
        field(18; "Court Rank"; Code[30])
        {
            Editable = false;
        }
        field(19; "Court Station"; Code[30])
        {
            Editable = false;
        }
        field(20; "Registration Entry No"; Code[20])
        {
            TableRelation = "Document registration"."Entry No" where(RegistrationType = filter(Document));

            trigger OnValidate()
            begin
                IF DocReg.GET("Registration Entry No") THEN BEGIN
                  "Case ID":=DocReg."Case ID";
                  "Accused Name":=DocReg."Accused Name";
                  "Case Title":=DocReg."Case Title";
                  "Court Station":=DocReg."Court Station";
                  "Court Rank":=DocReg."Court Rank";
                END;
            end;
        }
        field(22; "Prosecutor No."; Code[20])
        {
            TableRelation = "Case Investigator"."Employee No" where("Case No" = field("Case ID"));
        }
        field(23; "Next Cause of Action"; Text[60])
        {
        }
        field(24; "Court Attendance Date"; Date)
        {
        }
        field(25; "Start time"; Time)
        {
        }
        field(26; "End Time"; Time)
        {
        }
        field(27; "Before Type"; Option)
        {
            OptionCaption = 'Judge,Magistrate,Arbitrator';
            OptionMembers = Judge,Magistrate,Arbitrator;
        }
        field(28; "Before Name"; Text[30])
        {
        }
        field(29; "Accused Counsel"; Text[50])
        {
        }
        field(30; "Intrested Party Counsel"; Text[50])
        {
        }
        field(31; "Nature Of Application"; Text[50])
        {
        }
        field(32; "Outcome of Proceedings"; Text[50])
        {
        }
        field(33; RegistrationType; Option)
        {
            OptionCaption = 'Document,Return';
            OptionMembers = Document,"Return";
        }
        field(34; "Exhibit produced in court"; Boolean)
        {
        }
    }
    keys
    {
        key(Key1; "Entry No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Entry No", "Case Title")
        {
        }
    }

    var
        CaseD: Record "Case File";
        NoSetup: Record "Copyright Setup";
        NoSeriesMgt: Codeunit "No. Series";
        DocReg: Record "Document registration";

    trigger OnInsert()
    begin
        IF RegistrationType=RegistrationType::Document THEN BEGIN
        IF "Entry No"= '' THEN BEGIN
          NoSetup.GET;
          NoSetup.TESTFIELD(NoSetup."Document Registration Nos");
          if "Entry No" = '' then begin
              "No. Series" := NoSetup."Document Registration Nos";
              if NoSeriesMgt.AreRelated(NoSetup."Document Registration Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "Entry No" := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(NoSetup."Document Registration Nos");
        END;
        END ELSE BEGIN
        IF "Entry No"= '' THEN BEGIN
          NoSetup.GET;
          NoSetup.TESTFIELD(NoSetup."Court Attendance Nos");
          if "Entry No" = '' then begin
              "No. Series" := NoSetup."Court Attendance Nos";
              if NoSeriesMgt.AreRelated(NoSetup."Court Attendance Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "Entry No" := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(NoSetup."Court Attendance Nos");
        END;
          END;

        "Document Date":=TODAY;
        "Created By":=USERID;
        "Date Created":=TODAY;
        "Time Created":=TIME;
    end;
}
