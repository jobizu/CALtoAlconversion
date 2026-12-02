table 69133 "Employee Off/Holidays"
{

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            TableRelation = Employee;

            trigger OnValidate()
            begin
                IF Emp.GET("Employee No") THEN
                BEGIN
                 "Employee Name":=Emp."First Name"+''+Emp."Middle Name"+''+ Emp."Last Name";
                END;
            end;
        }
        field(3; Date; Date)
        {
        }
        field(4; Approved; Boolean)
        {

            trigger OnValidate()
            begin

                "Leave Types".RESET;
                "Leave Types".SETRANGE("Leave Types"."Off/Holidays Days Leave",TRUE);
                IF "Leave Types".FIND('-') THEN;
                     "Employee Leave".RESET;
                     "Employee Leave".SETRANGE("Employee Leave"."Employee No","Employee No");
                     "Employee Leave".SETRANGE("Employee Leave"."Leave Code","Leave Types".Code);
                     IF "Employee Leave".FIND('-') THEN;
                          IF Approved= TRUE THEN BEGIN;
                          "Employee Leave"."No. Of Days" := "Employee Leave"."No. Of Days" + 1;
                          "Employee Leave".MODIFY;
                          END
                          ELSE BEGIN
                          "Employee Leave"."No. Of Days" := "Employee Leave"."No. Of Days" - 1;
                          "Employee Leave".MODIFY;
                          END;
            end;
        }
        field(5; "Leave Application"; Code[20])
        {
            TableRelation = "Employee Leave Application" where(Status = const(Released));

            trigger OnValidate()
            begin
                GeneralOptions.GET;
                IF LeaveApplication.GET("Leave Application") THEN
                BEGIN
                  NoOfDaysOff:=0;
                    "Leave Ending Date":=LeaveApplication."End Date";
                  IF LeaveApplication."End Date"<>0D THEN
                  BEGIN
                  NextDate:="Recall Date";
                  REPEAT
                  IF NOT BC14Compatibility.CheckDateStatus(GeneralOptions."Base Calendar Code",NextDate,Description) THEN
                  NoOfDaysOff:=NoOfDaysOff+1;

                  NextDate:=CALCDATE('1D',NextDate);
                  UNTIL NextDate=LeaveApplication."End Date";
                  END;

                END;
                 "No. of Off Days":=NoOfDaysOff;
            end;
        }
        field(6; "Recall Date"; Date)
        {

            trigger OnValidate()
            begin
                VALIDATE("Leave Application");
            end;
        }
        field(7; "No. of Off Days"; Decimal)
        {
        }
        field(8; "Leave Ending Date"; Date)
        {
        }
        field(9; "Maturity Date"; Date)
        {
        }
        field(10; "No. Series"; Code[10])
        {
        }
        field(11; "Employee Name"; Text[30])
        {
        }
        field(12; "No."; Code[20])
        {
        }
        field(13; Status; Option)
        {
            OptionMembers = Open,Released,"Pending Approval","Pending Prepayment";
        }
        field(14; "Fiscal Start Date"; Date)
        {
        }
        field(15; "Recalled By"; Code[20])
        {
            TableRelation = Employee;

            trigger OnValidate()
            begin
                IF Emp.GET(Name) THEN
                Name:=Emp."First Name"+''+Emp."Middle Name"+''+ Emp."Last Name";
            end;
        }
        field(16; Name; Text[50])
        {
            Editable = false;
        }
        field(17; "Reason for Recall"; Text[130])
        {
        }
        field(18; "Head Of Department"; Text[100])
        {
            TableRelation = "Dimension Value"."Dimension Code" where("Dimension Code" = const('2'));
        }
        field(20; "Recalled From"; Date)
        {
        }
        field(21; "Recalled To"; Date)
        {
        }
    }
    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Employee No", "Maturity Date")
        {
            SumIndexFields = "No. of Off Days";
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        Holidays: Record "Holidays_Off Days";
        "Employee Leave": Record "Employee Leaves";
        "Leave Types": Record "Leave Types";
        HumanResSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        UserSetup: Record "User Setup";
        FiscalStart: Date;
        MaturityDate: Date;
        Emp: Record Employee;
        LeaveApplication: Record "Employee Leave Application";
        NextDate: Date;
        NoOfDaysOff: Decimal;
        CalendarMgmt: Codeunit "Calendar Management";
        GeneralOptions: Record "Company Information";
        Description: Text[30];
        BaseCalender: Record Date;
        NonWorkingDay: Boolean;

    procedure FindMaturityDate()
    var
        AccPeriod: Record "Payroll PeriodX";
    begin
        AccPeriod.RESET;
        AccPeriod.SETRANGE(AccPeriod."Starting Date",0D,TODAY);
        AccPeriod.SETRANGE(AccPeriod."New Fiscal Year",TRUE);
        IF AccPeriod.FIND('+') THEN
        BEGIN
        FiscalStart:=AccPeriod."Starting Date";
        MaturityDate:=CALCDATE('1Y',AccPeriod."Starting Date")-1;
        END;
    end;

    trigger OnInsert()
    begin
        IF "No." = '' THEN BEGIN
          HumanResSetup.GET;
          HumanResSetup.TESTFIELD(HumanResSetup."Leave Recall Nos");
          if "No." = '' then begin
              "No. Series" := HumanResSetup."Leave Recall Nos";
              if NoSeriesMgt.AreRelated(HumanResSetup."Leave Recall Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(HumanResSetup."Leave Recall Nos");
        END;

        Date:=TODAY;
        "Recall Date":=TODAY;
        //commented by serem
        /*IF UserSetup.GET(USERID) THEN
        BEGIN
         "Employee No":=UserSetup."Employee No.";
         VALIDATE("Employee No");
        END;*/
        FindMaturityDate;
        "Maturity Date":=MaturityDate;
        "Fiscal Start Date":=FiscalStart;
    end;
}
