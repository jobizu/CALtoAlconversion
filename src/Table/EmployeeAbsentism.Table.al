table 69164 "Employee Absentism"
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
                IF "Employee No"='' THEN
                DELETE;
            end;
        }
        field(3; "Absent From"; Date)
        {
        }
        field(4; Approved; Boolean)
        {

            trigger OnValidate()
            begin

                /* "Leave Types".RESET;
                 "Leave Types".SETRANGE("Leave Types"."Off/Holidays Days Leave",TRUE);
                 IF "Leave Types".FIND('-') THEN;
                      "Employee Leave".RESET;
                      "Employee Leave".SETRANGE("Employee Leave"."Employee No","Employee No");
                      "Employee Leave".SETRANGE("Employee Leave"."Leave Code","Leave Types".Code);
                      IF "Employee Leave".FIND('-') THEN;
                           IF Approved= TRUE THEN BEGIN;
                           "Employee Leave".Balance := "Employee Leave".Balance + 1;
                           "Employee Leave".MODIFY;
                           END
                           ELSE BEGIN
                           "Employee Leave".Balance := "Employee Leave".Balance - 1;
                           "Employee Leave".MODIFY;
                           END;
                           */
            end;
        }
        field(5; "Absentism code"; Code[20])
        {
            TableRelation = "Employee Leave Application" where(Status = const(Released));

            trigger OnValidate()
            begin
                 GeneralOptions.GET;
                /* IF LeaveApplication.GET("Leave Application") THEN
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

                 END;  */
                  "No. of  Days Absent":=NoOfDaysOff;
            end;
        }
        field(6; "Absent To"; Date)
        {

            trigger OnValidate()
            begin
                /* VALIDATE("Leave Application");   */
            end;
        }
        field(7; "No. of  Days Absent"; Decimal)
        {

            trigger OnValidate()
            begin
                IF "No. of  Days Absent"<0 THEN
                MESSAGE('Invalid entry, Enter a positive value');
                EXIT;
                //get base calendar to use
                HumanResSetup.RESET();
                HumanResSetup.GET();
                HumanResSetup.TESTFIELD(HumanResSetup."Base Calender Code");
                NonWorkingDay:=FALSE;
                IF "Absent From"<>0D THEN
                  BEGIN
                   IF "Absent From"<"Absent To"  THEN  BEGIN
                      WHILE       "Absent From"<>"Absent To"
                            DO
                        BEGIN
                          NonWorkingDay:= BC14Compatibility.CheckDateStatus(HumanResSetup."Base Calender Code", "Absent From",Dsptn);
                          IF NonWorkingDay THEN
                            BEGIN
                              NonWorkingDay:=FALSE;
                              Days:=+1;
                              "Absent From":=CALCDATE('1D',"Absent From");
                            END
                          ELSE
                            BEGIN
                             NonWorkingDay:=TRUE;
                            END;
                        END;
                    END;
                  END;
                 // MESSAGE('');
                // dEDUCT THE NUMBER OF DAYS FROM LEAVE ENTITLE

                IF "No. of  Days Absent"=0 THEN
                DELETE;
                LeaveApplication.SETRANGE("Employee No",xRec."Employee No");

                         LeaveApplication."Leave Entitlment":=LeaveApplication."Leave Entitlment"-"No. of  Days Absent";
                //MESSAGE(FORMAT("No. of  Days Absent"));
            end;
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
        field(12; "Absent No."; Code[20])
        {
        }
        field(13; Status; Option)
        {
            OptionMembers = Open,Released,"Pending Approval","Pending Prepayment";
        }
        field(14; "Fiscal Start Date"; Date)
        {
        }
        field(15; "Reported  By"; Code[20])
        {
            TableRelation = Employee;

            trigger OnValidate()
            begin
                IF Emp.GET("Reported  By") THEN
                Name:=Emp."First Name"+''+Emp."Middle Name"+''+ Emp."Last Name";
            end;
        }
        field(16; Name; Text[50])
        {
            Editable = false;
        }
        field(17; "Reason for Absentism"; Text[130])
        {
        }
        field(18; Penalty; Option)
        {
            OptionCaption = ' ,Leave,Salary';
            OptionMembers = " ",Leave,Salary;
        }
    }
    keys
    {
        key(Key1; "Absent No.")
        {
            Clustered = true;
        }
        key(Key2; "Employee No", "Maturity Date")
        {
            SumIndexFields = "No. of  Days Absent";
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
        NonWorkingDay: Boolean;
        Dsptn: Text[30];
        Days: Integer;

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
        IF "Absent No." = '' THEN BEGIN
          HumanResSetup.GET;
          HumanResSetup.TESTFIELD(HumanResSetup."Employee Absentism");
          if "Absent No." = '' then begin
              "No. Series" := HumanResSetup."Employee Absentism";
              if NoSeriesMgt.AreRelated(HumanResSetup."Employee Absentism", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "Absent No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(HumanResSetup."Employee Absentism");
        END;

        //"Absent From":=TODAY;

        /*IF UserSetup.GET(USERID) THEN
        BEGIN
         "Employee No":=UserSetup."Employee No.";
          VALIDATE("Employee No");
        END;
        FindMaturityDate;
        "Maturity Date":=MaturityDate;
        "Fiscal Start Date":=FiscalStart;*/
    end;
}
