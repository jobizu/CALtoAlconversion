table 55012 "Board Meetings1"
{

    fields
    {
        field(1; No; Code[20])
        {

            trigger OnValidate()
            begin

                IF No<>xRec.No THEN
                NoSeriesMgt.TestManual(CashMgt."Meeting Nos.");
            end;
        }
        field(2; Title; Text[250])
        {
        }
        field(3; "Start date"; Date)
        {
        }
        field(4; "Start time"; Time)
        {
        }
        field(5; "End Date"; Date)
        {
        }
        field(6; "End time"; Time)
        {
        }
        field(7; "Venue/Location"; Option)
        {
            OptionCaption = ' ,NACOSTI PLAZA,OTHER';
            OptionMembers = " ","NACOSTI PLAZA",OTHER;
        }
        field(8; "Convened by"; Code[20])
        {
            TableRelation = "User Setup";
            Editable = false;

            trigger OnValidate()
            begin
                "Convened by":=USERID;
            end;
        }
        field(9; "Contact Tel. No"; Code[50])
        {
        }
        field(10; "Contact Email"; Text[100])
        {
        }
        field(11; Description; Text[250])
        {
            TableRelation = "Board Committees";
        }
        field(12; Status; Option)
        {
            OptionCaption = 'Pending,Upcoming,In progress,Completed,Cancelled';
            OptionMembers = Pending,Upcoming,"In progress",Completed,Cancelled;
        }
        field(13; Published; Boolean)
        {
        }
        field(14; "Meeting group Code"; Code[20])
        {
            TableRelation = "Board Committees1";

            trigger OnValidate()
            begin
                Committees1.GET("Meeting group Code");
                "Meeting group" := Committees1.Description;

                COMMIT;

                //add the attendees of the meeting 06/09/2019
                Members.RESET;
                Members.SETRANGE(Committee,"Meeting group Code");
                IF Members.FINDSET THEN
                BEGIN
                  REPEAT
                    Atendance.INIT;
                     Atendance."Meeting Code" := No;
                     Atendance."Meeting Name" := Title;
                     Atendance."Member No" := Members.Code;
                     Atendance."Member Name" := Members.Names;
                     Atendance."Commitee No" := "Meeting group Code";
                     Atendance."Meeting Date" := "Start date";
                     //Atendance.Venue:= "Venue/Location";
                    Atendance.INSERT(TRUE);
                  UNTIL Members.NEXT=0;
                END;
            end;
        }
        field(15; "Meeting group"; Text[100])
        {
            Editable = false;
        }
        field(16; "Conference Venue"; Text[100])
        {
        }
        field(17; "Parking Arrangement"; Option)
        {
            OptionCaption = 'Transport Provided, Taxi Reimbursement, Mileage Claim, Both Transport provided and Taxi Reimbursement';
            OptionMembers = "Transport Provided"," Taxi Reimbursement"," Mileage Claim"," Both Transport provided and Taxi Reimbursement";
        }
        field(18; "Access requirement"; Text[100])
        {
        }
        field(19; "No. Series"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(20; "Board Meeting Category Code"; Code[20])
        {
            TableRelation = "Board Committees1";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Committees1.GET("Board Meeting Category Code");
                "Board Meeting Category" := Committees1.Description;
            end;
        }
        field(21; "Board Meeting Category"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(22; "Meeting Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Scheduled,Rescheduled,Confirmed,Adjourned,Continuation';
            OptionMembers = " ",Scheduled,Rescheduled,Confirmed,Adjourned,Continuation;
        }
        field(23; "Published By"; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(24; "Date Published"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(25; "Time Published"; Time)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(26; "Cancelled By"; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(27; "Date Cancelled"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(28; "Time Cancelled"; Time)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(29; "Completed By"; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(30; "Date Completed"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(31; "Time Completed"; Time)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(32; "Meeting Type"; Option)
        {
            FieldClass = Normal;
            OptionCaption = 'Special Committee Meeting,Scheduled Committee Meeting';
            OptionMembers = "Special Committee Meeting","Scheduled Committee Meeting";
        }
        field(33; Agenda; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(34; Comments; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(35; "Type of Meeting"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Full Board,Special Full Board';
            OptionMembers = " ","Full Board","Special Full Board";
        }
        field(36; "Upload Approval"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; No)
        {
            Clustered = true;
        }
        key(Key2; Title)
        {
        }
    }

    var
        Committees: Record "Board Committees";
        NoSeriesMgt: Codeunit "No. Series";
        CashMgt: Record "Cash Management Setup";
        EMP: Record Employee;
        Committees1: Record "Board Committees1";
        Members: Record "Committee Board Members";
        Atendance: Record "Board Meeting Attendance";

    trigger OnInsert()
    begin
        //No. series
        IF No = '' THEN BEGIN
          CashMgt.GET;
          CashMgt.TESTFIELD(CashMgt."Meeting Nos.");
          if No = '' then begin
              "No. Series" := CashMgt."Meeting Nos.";
              if NoSeriesMgt.AreRelated(CashMgt."Meeting Nos.", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              No := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(CashMgt."Meeting Nos.");
        END;
        "Convened by":=USERID;
        EMP.RESET;
        EMP.SETRANGE("User ID",USERID);
        IF EMP.FINDSET THEN BEGIN
          "Contact Email":=EMP."Company E-Mail";
        //MESSAGE('%1 %2',"Convened by",EMP."Company E-Mail");
        END;
    end;
}
