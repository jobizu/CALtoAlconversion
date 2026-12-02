table 56201 "Quarterly Appraisal"
{

    fields
    {
        field(1; No; Code[20])
        {
            Editable = false;
        }
        field(2; "Date created"; Date)
        {
            Editable = false;
        }
        field(3; "Time Created"; Time)
        {
            Editable = false;
        }
        field(4; "Created By"; Code[100])
        {
            Editable = false;
        }
        field(5; "Employee No"; Code[20])
        {
            TableRelation = Employee."No.";
        }
        field(6; "Employee Name"; Text[250])
        {
        }
        field(7; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            CaptionClass = '1,1,1';
        }
        field(8; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            CaptionClass = '1,1,2';
        }
        field(9; Quarter; Option)
        {
            OptionCaption = ' ,Quarter 1,Quarter 2,Quarter 3,Quarter 4';
            OptionMembers = " ","Quarter 1","Quarter 2","Quarter 3","Quarter 4";
        }
        field(10; "Financial Year"; Code[20])
        {
            TableRelation = "Appraisal  Period";
        }
        field(11; "Overall Quartely score"; Decimal)
        {
            Editable = false;
        }
        field(12; "Additional Assignment"; Blob)
        {
        }
        field(13; Remarks; Blob)
        {
        }
        field(14; "Supervisor Code"; Code[10])
        {
        }
        field(15; "Supervisor Name"; Text[250])
        {
        }
        field(16; "Supervisor Designation"; Text[250])
        {
        }
        field(17; Status; Option)
        {
            OptionCaption = 'Open,Sent to supervisior,Completed,Rejected';
            OptionMembers = Open,"Sent to supervisior",Completed,Rejected;
        }
        field(18; "No. Series"; Code[20])
        {
            TableRelation = "No. Series";
            Caption = 'No. Series';
            Editable = false;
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
        Employee: Record Employee;
        HumanResSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        Usersetup: Record "User Setup";
        EmployeeRec: Record Employee;
        ApproverUSerID: Code[100];
        EmployeeRec1: Record Employee;

    trigger OnInsert()
    begin
        IF No = '' THEN
        BEGIN
          HumanResSetup.GET();
          HumanResSetup.TESTFIELD("Quarterly Appraisal Nos.");
          if No = '' then begin
              "No. Series" := HumanResSetup."Quarterly Appraisal Nos.";
              if NoSeriesMgt.AreRelated(HumanResSetup."Quarterly Appraisal Nos.", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              No := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(HumanResSetup."Quarterly Appraisal Nos.");
        END;

        "Time Created" := TIME;
        "Date created" := TODAY;
        "Created By" := USERID;

        Usersetup.GET("Created By");
        "Employee No" := Usersetup."User Employee No.";
        "Employee Name" := Usersetup."Employee Name";
        ApproverUSerID := Usersetup."Approver ID";

        EmployeeRec.GET("Employee No");
        "Global Dimension 1 Code" := EmployeeRec."Global Dimension 1 Code";

        EmployeeRec1.RESET;
        EmployeeRec1.SETRANGE("User ID",ApproverUSerID);
        IF EmployeeRec1.FIND('-') THEN
        BEGIN
          "Supervisor Code" := EmployeeRec1."No.";
          "Supervisor Designation" := EmployeeRec1."Job Title";
          "Supervisor Name" := EmployeeRec1.FullName;
        END;
    end;
}
