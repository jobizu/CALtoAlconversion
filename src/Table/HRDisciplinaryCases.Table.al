table 69200 "HR Disciplinary Cases"
{
    // BC29: Page 'Missing Page 39005608' is missing
    // LookupPageId = "Missing Page 39005608";

    fields
    {
        field(1; "Case Number"; Code[20])
        {
        }
        field(3; "Date of Complaint"; Date)
        {
        }
        field(4; "Type of Disciplinary Case"; Code[20])
        {
            TableRelation = "HR Models".Code where(Type = const("Disciplinary Case"));
            NotBlank = true;
        }
        field(5; "Recommended Action"; Code[20])
        {
            TableRelation = "HR Models".Code where(Type = const("Disciplinary Action"));
        }
        field(6; "Case Description"; Text[250])
        {
        }
        field(7; Accuser; Code[10])
        {
            TableRelation = if ("Accuser Is Staff" = const(true)) Employee."No.";
        }
        field(8; "Witness #1"; Code[20])
        {
            TableRelation = if ("Witness#1 Staff" = const(true)) Employee."No.";
        }
        field(9; "Witness #2"; Code[20])
        {
            TableRelation = if ("Witness#2 Staff" = const(true)) Employee."No.";
        }
        field(10; "Action Taken"; Code[20])
        {
            TableRelation = "HR Models".Code where(Type = const("Disciplinary Action"));
        }
        field(11; "Date To Discuss Case"; Date)
        {
        }
        field(12; "Document Link"; Text[200])
        {
        }
        field(13; "Disciplinary Remarks"; Code[50])
        {
        }
        field(14; Comments; Text[250])
        {
        }
        field(15; "Case Discussion"; Boolean)
        {
        }
        field(16; "Body Handling The Complaint"; Code[10])
        {
        }
        field(17; Recomendations; Code[10])
        {
        }
        field(18; "HR/Payroll Implications"; Integer)
        {
        }
        field(19; "Support Documents"; Option)
        {
            OptionMembers = Yes,No;
        }
        field(20; "Policy Guidlines In Effect"; Code[10])
        {
        }
        field(21; Status; Option)
        {
            OptionMembers = Open,Closed;
            Editable = false;
        }
        field(22; "Mode of Lodging the Complaint"; Text[30])
        {
        }
        field(23; "No. Series"; Code[20])
        {
        }
        field(24; "Employee No"; Code[30])
        {
            TableRelation = Employee."No.";
        }
        field(25; Selected; Boolean)
        {
        }
        field(26; "Closed By"; Code[20])
        {
        }
        field(3963; "Responsibility Center"; Code[10])
        {
            TableRelation = "Responsibility Center";
        }
        field(3964; "Accuser Is Staff"; Boolean)
        {
        }
        field(3965; "Witness#1 Staff"; Boolean)
        {
        }
        field(3966; "Witness#2 Staff"; Boolean)
        {
        }
    }
    keys
    {
        key(Key1; "Employee No", "Case Number")
        {
            Clustered = true;
        }
    }

    var
        HRSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";

    trigger OnInsert()
    begin
        //GENERATE NEW NUMBER FOR THE DOCUMENT
        IF "Case Number" = '' THEN BEGIN
          HRSetup.GET;
          HRSetup.TESTFIELD(HRSetup."Disciplinary Cases Nos.");
          if "Case Number" = '' then begin
              "No. Series" := HRSetup."Disciplinary Cases Nos.";
              if NoSeriesMgt.AreRelated(HRSetup."Disciplinary Cases Nos.", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "Case Number" := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(HRSetup."Disciplinary Cases Nos.");
        END;
    end;

    trigger OnModify()
    begin
        IF Status=Status::Closed THEN
        ERROR('You cannot modify a closed case');
    end;
}
