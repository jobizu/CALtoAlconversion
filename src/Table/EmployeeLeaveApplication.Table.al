table 69132 "Employee Leave Application"
{
    LookupPageId = "Completed Training Planing";
    DrillDownPageId = "Completed Training Planing";

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            TableRelation = Employee."No.";
            NotBlank = false;

            trigger OnValidate()
            begin
                IF emp.GET("Employee No") THEN
                BEGIN
                "Employee Name":=FORMAT(emp.Title)+' '+emp."First Name"+' '+emp."Middle Name"+''+emp."Last Name";
                "Date of Joining Company":=EmpRec."Date Of Join";
                "Balance brought forward":=EmpLeave."Balance Brought Forward";
                END;
            end;
        }
        field(2; "Application No"; Code[20])
        {
            NotBlank = false;

            trigger OnValidate()
            begin
                "Application Date" := TODAY;
                IF "Application No" <>xRec."Application No" THEN BEGIN
                  HumanResSetup.GET;
                  NoSeriesMgt.TestManual(HumanResSetup."Leave Application Nos.");
                  "No. series" := '';
                END;
            end;
        }
        field(3; "Leave Code"; Code[20])
        {
            TableRelation = "Leave Types";

            trigger OnValidate()
            begin
                IF xRec.Status<>Status::Open THEN
                ERROR('You cannot change a document an approved document');


                emp.GET("Employee No");
                IF LeaveTypes.GET("Leave Code") THEN
                BEGIN
                IF LeaveTypes.Gender=LeaveTypes.Gender::Female THEN
                IF emp.Gender1=emp.Gender1::Male THEN
                ERROR('%1 can only be assigned to %2 employees',LeaveTypes.Description,LeaveTypes.Gender);

                IF LeaveTypes.Gender=LeaveTypes.Gender::Male THEN
                IF emp.Gender1=emp.Gender1::Female THEN
                ERROR('%1 can only be assigned to %2 employees',LeaveTypes.Description,LeaveTypes.Gender);
                "Leave Entitlment":=LeaveTypes.Days;

                 CALCFIELDS("Total Leave Days Taken","Recalled Days","Off Days");
                 "Leave balance":="Leave Entitlment"+"Recalled Days"+"Off Days"-"Total Leave Days Taken";
                 //serem
                 /*IF "Days Applied">"Leave balance" THEN
                 ERROR('The days applied for are more than your leave balance');   */


                END;


                IF EmpLeave.GET("Employee No","Leave Code","Maturity Date") THEN
                BEGIN
                IF "Leave Earned to Date"=0 THEN

                "Leave Entitlment":=EmpLeave."Entitlement"+EmpLeave."Balance Brought Forward"
                ELSE
                "Leave Entitlment":="Leave Earned to Date";





                 CALCFIELDS("Total Leave Days Taken","Recalled Days","Off Days");
                 "Leave balance":="Leave Entitlment"+"Recalled Days"+"Off Days"-"Total Leave Days Taken";
                 IF "Days Applied">"Leave balance" THEN
                 ERROR('The days applied for are more than your leave balance');
                "Balance brought forward":=EmpLeave."Balance Brought Forward";
                END;




                "Date of Joining Company":=emp."Date Of Join";
                "Annual Leave Entitlement Bal":="Leave balance"-"Days Applied";
            end;
        }
        field(4; "Days Applied"; Decimal)
        {

            trigger OnValidate()
            begin
                IF xRec.Status<>Status::Open THEN
                ERROR('You cannot change a document an approved document');

                VALIDATE("Start Date");
                VALIDATE("Leave Code");



                /*
                "Approved Days":="Days Applied";

                IF "Start Date" <> 0D THEN BEGIN;
                "Approved Start Date":="Start Date";

                IF "Days Applied" > 0 THEN BEGIN
                LeaveTypes.RESET;
                LeaveTypes.SETFILTER(LeaveTypes.Code,"Leave Code");
                CurDate:="Start Date";
                DayApp:="Days Applied";
                REPEAT
                DayApp := DayApp - 1;
                {
                IF LeaveTypes."Inclusive of Holidays" = FALSE THEN BEGIN
                GeneralOptions.FIND('-');
                BaseCalender.RESET;
                BaseCalender.SETFILTER(BaseCalender."Base Calendar Code",GeneralOptions."Base Calender");
                BaseCalender.SETRANGE(BaseCalender.Date,CurDate);
                IF BaseCalender.FIND('-') THEN BEGIN
                  IF BaseCalender.Nonworking = FALSE THEN BEGIN
                     CurDate := CALCDATE('1D',CurDate);
                  END
                  ELSE BEGIN
                     CurDate := CurDate;
                  END;


                END
                ELSE BEGIN
                  CurDate := CALCDATE('1D',CurDate);
                END;

                END;
                }
                 CurDate := CALCDATE('1D',CurDate);
                UNTIL DayApp = 0;

                END;

                "End Date":=CurDate;

                END;
                         */
            end;
        }
        field(5; "Start Date"; Date)
        {

            trigger OnValidate()
            begin
                IF xRec.Status<>Status::Open THEN
                ERROR('You cannot change a document an approved document');

                  GeneralOptions.GET;
                 NoOfWorkingDays:=0;
                 IF "Days Applied"<>0 THEN
                 BEGIN
                 IF "Start Date"<>0D THEN
                 BEGIN
                  NextWorkingDate:="Start Date";

                 REPEAT
                 IF NOT BC14Compatibility.CheckDateStatus(GeneralOptions."Base Calendar Code",NextWorkingDate,Description) THEN
                 NoOfWorkingDays:=NoOfWorkingDays+1;

                 IF LeaveTypes.GET("Leave Code") THEN
                 BEGIN
                 IF LeaveTypes."Inclusive of Holidays" THEN
                 BEGIN
                 BaseCalendar.RESET;
                 BaseCalendar.SETRANGE(BaseCalendar."Base Calendar Code",GeneralOptions."Base Calendar Code");
                 BaseCalendar.SETRANGE(BaseCalendar.Date,NextWorkingDate);
                 BaseCalendar.SETRANGE(BaseCalendar.Nonworking,TRUE);
                 BaseCalendar.SETRANGE(BaseCalendar."Recurring System",BaseCalendar."Recurring System"::"Annual Recurring");
                  IF BaseCalendar.FIND('-') THEN BEGIN
                   NoOfWorkingDays:=NoOfWorkingDays+1;
                  // MESSAGE('Holiday =%1 Day of week %2',BaseCalendar.Date,BaseCalendar.Description);
                  END;

                 END;

                 IF LeaveTypes."Inclusive of Saturday" THEN
                 BEGIN
                 BaseCalender.RESET;
                 BaseCalender.SETRANGE(BaseCalender."Period Type",BaseCalender."Period Type"::Date);
                 BaseCalender.SETRANGE(BaseCalender."Period Start",NextWorkingDate);
                 BaseCalender.SETRANGE(BaseCalender."Period No.",6);

                 IF BaseCalender.FIND('-') THEN BEGIN
                   NoOfWorkingDays:=NoOfWorkingDays+1;
                   // MESSAGE('SATURDAY =%1 Day of week %2',BaseCalender."Period Start",BaseCalender."Period Name");
                  END;
                  END;


                 IF LeaveTypes."Inclusive of Sunday" THEN
                 BEGIN
                 BaseCalender.RESET;
                 BaseCalender.SETRANGE(BaseCalender."Period Type",BaseCalender."Period Type"::Date);
                 BaseCalender.SETRANGE(BaseCalender."Period Start",NextWorkingDate);
                 BaseCalender.SETRANGE(BaseCalender."Period No.",7);
                 IF  BaseCalender.FIND('-') THEN BEGIN
                   NoOfWorkingDays:=NoOfWorkingDays+1;
                 //  MESSAGE('Sunday =%1 Day of week %2',BaseCalender."Period Start",BaseCalender."Period Name");
                  END;
                  END;


                 IF LeaveTypes."Off/Holidays Days Leave" THEN
                 ;

                 END;

                 NextWorkingDate:=CALCDATE('1D',NextWorkingDate);
                 UNTIL  NoOfWorkingDays="Days Applied";
                 "End Date":=NextWorkingDate-1;
                 "Resumption Date":=NextWorkingDate;
                 END;
                 END;
                 //serem
                //check if the date that the person is supposed to report back is a working day or not
                //get base calendar to use
                HumanResSetup.RESET();
                HumanResSetup.GET();
                HumanResSetup.TESTFIELD(HumanResSetup."Base Calender Code");
                NonWorkingDay:=FALSE;
                IF "Start Date"<>0D THEN
                  BEGIN
                    WHILE NonWorkingDay=FALSE
                      DO
                        BEGIN
                          NonWorkingDay:= BC14Compatibility.CheckDateStatus(HumanResSetup."Base Calender Code","Resumption Date",Dsptn);
                          IF NonWorkingDay THEN
                            BEGIN
                              NonWorkingDay:=FALSE;
                             "Resumption Date":=CALCDATE('1D',"Resumption Date");
                            END
                          ELSE
                            BEGIN
                              NonWorkingDay:=TRUE;
                            END;
                        END;
                  END;




                //New Joining Employees

                IF "Date of Joining Company">"Fiscal Start Date" THEN
                BEGIN

                IF "Date of Joining Company"<>0D THEN
                BEGIN
                NoofMonthsWorked:=0;
                Nextmonth:="Date of Joining Company";
                REPEAT

                Nextmonth:=CALCDATE('1M',Nextmonth);
                NoofMonthsWorked:=NoofMonthsWorked+1;
                UNTIL Nextmonth>="Start Date";
                NoofMonthsWorked:=NoofMonthsWorked-1;
                "No. of Months Worked":=NoofMonthsWorked;

                IF LeaveTypes.GET("Leave Code") THEN
                "Leave Earned to Date":=ROUND(((LeaveTypes.Days/12)*NoofMonthsWorked),1);
                "Leave Entitlment":="Leave Earned to Date";
                VALIDATE("Leave Code");
                END;
                END;
            end;
        }
        field(6; "End Date"; Date)
        {

            trigger OnValidate()
            begin
                //"Approved To Date":="To Date";
                IF xRec.Status<>Status::Open THEN
                ERROR('You cannot change a document an approved document');

                VALIDATE("Start Date");
                VALIDATE("Leave Code");
            end;
        }
        field(7; "Application Date"; Date)
        {
        }
        field(8; "Approved Days"; Decimal)
        {

            trigger OnValidate()
            begin
                days:="Approved Days" ;
            end;
        }
        field(9; "Approved Start Date"; Date)
        {
        }
        field(10; "Verified By Manager"; Boolean)
        {

            trigger OnValidate()
            begin
                "Verification Date":=TODAY;
            end;
        }
        field(11; "Verification Date"; Date)
        {
        }
        field(12; "Leave Status"; Option)
        {
            OptionCaption = 'Being Processed,Approved,Rejected,Canceled';
            OptionMembers = "Being Processed",Approved,Rejected,Canceled;

            trigger OnValidate()
            begin

                IF ("Leave Status" = "Leave Status"::Approved) AND (xRec."Leave Status" <> "Leave Status"::Approved) THEN BEGIN;
                "Approval Date" := TODAY;
                "Employee Leaves".RESET;
                "Employee Leaves".SETRANGE("Employee Leaves"."Employee No","Employee No");
                "Employee Leaves".SETRANGE("Employee Leaves"."Leave Code","Leave Code");
                IF "Employee Leaves".FIND('-') THEN;
                "Employee Leaves"."No. Of Days":="Employee Leaves"."No. Of Days" - "Approved Days";
                "Leave balance":="Employee Leaves"."No. Of Days";
                "Balance brought forward":=EmpLeave."Balance Brought Forward";

                //MESSAGE('%1 %2',"Employee Leaves".Balance,"Approved Days");
                 "Employee Leaves".VALIDATE("Employee Leaves"."No. Of Days");
                "Employee Leaves".MODIFY;
                /*
                SETRANGE("Leave Allowance Payable",TRUE);
                IF FIND('-') THEN  BEGIN
                emp.SETRANGE(emp."No.","Employee No");
                IF emp.FIND('-') THEN
                BEGIN
                earn.SETRANGE(earn."Leave Allowance",TRUE);
                  IF earn.FIND('-') THEN
                    BEGIN
                    ecode:=earn.Code;
                    assmatrix.RESET;
                    assmatrix.SETRANGE(assmatrix."Employee No","Employee No");
                    assmatrix.SETRANGE(assmatrix.Closed,FALSE);
                      IF assmatrix.FIND('-') THEN
                        BEGIN
                        assmatrix."Employee No":="Employee No";
                        assmatrix.VALIDATE("Employee No");
                        assmatrix.Code:=ecode;
                        assmatrix.VALIDATE(Code);
                        assmatrix.INSERT;
                      END;
                   END;
                END;
                END;
                */
                END
                ELSE IF ("Leave Status" <> "Leave Status"::Approved) AND (xRec."Leave Status" = "Leave Status"::Approved) THEN BEGIN
                "Approval Date" := TODAY;
                "Employee Leaves".RESET;
                "Employee Leaves".SETRANGE("Employee Leaves"."Employee No","Employee No");
                "Employee Leaves".SETRANGE("Employee Leaves"."Leave Code","Leave Code");
                IF "Employee Leaves".FIND('-') THEN;
                "Employee Leaves"."No. Of Days":="Employee Leaves"."No. Of Days" + "Approved Days";
                 "Employee Leaves".VALIDATE("Employee Leaves"."No. Of Days");

                "Employee Leaves".MODIFY;
                /*
                SETRANGE("Leave Allowance Payable",TRUE);
                IF FIND('-') THEN  BEGIN

                emp.SETRANGE(emp."No.","Employee No");
                IF emp.FIND('-') THEN
                BEGIN
                earn.SETRANGE(earn."Leave Allowance",TRUE);
                  IF earn.FIND('-') THEN
                    BEGIN
                    ecode:=earn.Code;
                    assmatrix.RESET;
                    assmatrix.SETRANGE(assmatrix."Employee No","Employee No");
                    assmatrix.SETRANGE(assmatrix.Closed,FALSE);
                      IF assmatrix.FIND('-') THEN
                        BEGIN
                        assmatrix."Employee No":="Employee No";
                        assmatrix.VALIDATE("Employee No");
                        assmatrix.Code:=ecode;
                        assmatrix.VALIDATE(Code);
                        assmatrix.INSERT;
                      END;
                   END;
                   */
                END;
                //END;





                //END;
            end;
        }
        field(13; "Approved End Date"; Date)
        {
        }
        field(14; "Approval Date"; Date)
        {
        }
        field(15; Comments; Text[250])
        {
        }
        field(16; Taken; Boolean)
        {
        }
        field(17; "Acrued Days"; Decimal)
        {
        }
        field(18; "Over used Days"; Decimal)
        {
        }
        field(19; "Leave Allowance Payable"; Option)
        {
            OptionMembers = " ",Yes,No;

            trigger OnValidate()
            begin
                HumanResSetup.GET;
                IF "Leave Allowance Payable"="Leave Allowance Payable"::Yes THEN
                IF "Days Applied"<HumanResSetup."Qualification Days (Leave)" THEN
                ERROR('You can only be paid leave allowance if you take %1 or more Days',HumanResSetup."Qualification Days (Leave)" );
            end;
        }
        field(20; Post; Boolean)
        {
        }
        field(21; days; Decimal)
        {
        }
        field(23; "No. series"; Code[10])
        {
        }
        field(24; "Leave balance"; Decimal)
        {
        }
        field(25; "Resumption Date"; Date)
        {
        }
        field(26; "Employee Name"; Text[50])
        {
        }
        field(27; Status; Option)
        {
            OptionMembers = Open,Released,"Pending Approval","Pending Prepayment",Rejected;
            Editable = false;
        }
        field(28; "Leave Entitlment"; Decimal)
        {
        }
        field(29; "Total Leave Days Taken"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Employee Leave Application"."Days Applied" where(Status = const(Released), "Employee No" = field("Employee No"), "Leave Code" = field("Leave Code"), "Maturity Date" = field("Maturity Date")));
        }
        field(30; "Duties Taken Over By"; Code[20])
        {
            TableRelation = Employee where("Global Dimension 1 Code" = field("Department Code"), "No." = filter('APPLICATION NO'));

            trigger OnValidate()
            begin
                IF xRec.Status<>Status::Open THEN
                ERROR('You cannot change a document an approved document');

                 IF emp.GET("Duties Taken Over By") THEN
                 Name:=emp."First Name"+''+emp."Middle Name"+''+emp."Last Name";
            end;
        }
        field(31; Name; Text[50])
        {
        }
        field(32; "Mobile No"; Code[20])
        {
        }
        field(33; "Balance brought forward"; Decimal)
        {
        }
        field(34; "Leave Earned to Date"; Decimal)
        {
        }
        field(35; "Maturity Date"; Date)
        {
        }
        field(36; "Date of Joining Company"; Date)
        {
        }
        field(37; "Fiscal Start Date"; Date)
        {
        }
        field(38; "No. of Months Worked"; Decimal)
        {
        }
        field(39; "Annual Leave Entitlement Bal"; Decimal)
        {
        }
        field(40; "Recalled Days"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Employee Off/Holidays"."No. of Off Days" where("Employee No" = field("Employee No"), "Maturity Date" = field("Maturity Date")));
        }
        field(41; "Off Days"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Holidays_Off Days"."No. of Days" where("Employee No." = field("Employee No"), "Leave Type" = field("Leave Code"), "Maturity Date" = field("Maturity Date")));
        }
        field(42; "Department Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code;
        }
        field(43; "User ID"; Code[20])
        {
        }
        field(44; "No of Approvals"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Approval Entry" where("Table ID" = const(69132), "Document No." = field("Application No")));
        }
    }
    keys
    {
        key(Key1; "Application No")
        {
            SumIndexFields = days;
            Clustered = true;
        }
        key(Key2; "Employee No", Status, "Leave Code", "Maturity Date")
        {
            SumIndexFields = "Days Applied", "Approved Days";
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        "Employee Leaves": Record "Employee Leaves";
        BaseCalender: Record Date;
        CurDate: Date;
        LeaveTypes: Record "Leave Types";
        DayApp: Decimal;
        Dayofweek: Integer;
        i: Integer;
        textholder: Text[30];
        emp: Record Employee;
        leaveapp: Record "Employee Leave Application";
        GeneralOptions: Record "Company Information";
        NoOfDays: Integer;
        BaseCalendar: Record "Base Calendar Change";
        yearend: Date;
        d: Date;
        d2: Integer;
        d3: Integer;
        d4: Integer;
        d1: Integer;
        HumanResSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        earn: Record EarningsX;
        assmatrix: Record "Assignment Matrix-X";
        ecode: Code[10];
        ldated: Date;
        UserSertup: Record "User Setup";
        CalendarMgmt: Codeunit "Calendar Management";
        NextWorkingDate: Date;
        Description: Text[30];
        NoOfWorkingDays: Integer;
        LeaveAllowancePaid: Boolean;
        PayrollPeriod: Record "Payroll PeriodX";
        PayPeriodStart: Date;
        EmpRec: Record Employee;
        MaturityDate: Date;
        EmpLeave: Record "Employee Leaves";
        NoofMonthsWorked: Integer;
        FiscalStart: Date;
        Nextmonth: Date;
        DimVal: Record "Dimension Value";
        NonWorkingDay: Boolean;
        Dsptn: Text[30];

    procedure CreateLeaveAllowance(var LeaveApp: Record "Employee Leave Application")
    var
        HRSetup: Record "Human Resources Setup";
        AccPeriod: Record "Payroll PeriodX";
        FiscalStart: Date;
        FiscalEnd: Date;
        ScaleBenefits: Record "Scale Benefits";
    begin
        IF LeaveApp."Leave Allowance Payable"=LeaveApp."Leave Allowance Payable"::Yes THEN
        BEGIN
        AccPeriod.RESET;
        AccPeriod.SETRANGE(AccPeriod."Starting Date",0D,TODAY);
        AccPeriod.SETRANGE(AccPeriod."New Fiscal Year",TRUE);
        IF AccPeriod.FIND('+') THEN
        FiscalStart:=AccPeriod."Starting Date";
        //MESSAGE('%1',FiscalStart);

        FiscalEnd:=CALCDATE('1Y',FiscalStart)-1;
        //MESSAGE('%1',FiscalEnd);


        assmatrix.RESET;
        assmatrix.SETRANGE(assmatrix."Payroll Period",FiscalStart,FiscalEnd);
        assmatrix.SETRANGE(assmatrix.Type,assmatrix.Type::Payment);
        assmatrix.SETRANGE(assmatrix.Code,HRSetup."Leave Allowance Code");
        IF assmatrix.FIND('-') THEN
        BEGIN
        LeaveAllowancePaid:=TRUE;
        MESSAGE('Leave allowance paid on %1',assmatrix."Payroll Period");
        END;


        IF NOT LeaveAllowancePaid THEN
        BEGIN



        IF HRSetup.GET THEN
        BEGIN
        IF "Days Applied">=HRSetup."Qualification Days (Leave)" THEN
        BEGIN
          IF emp.GET("Employee No") THEN
          BEGIN
            ScaleBenefits.RESET;
            ScaleBenefits.SETRANGE(ScaleBenefits."Salary Scale",emp."Salary Scale");
            ScaleBenefits.SETRANGE(ScaleBenefits."Salary Pointer",emp.Present);
            ScaleBenefits.SETRANGE(ScaleBenefits."ED Code",HRSetup."Leave Allowance Code");
            IF ScaleBenefits.FIND('-') THEN
            BEGIN
               PayrollPeriod.RESET;
               PayrollPeriod.SETRANGE(PayrollPeriod."Close Pay",FALSE);
               IF PayrollPeriod.FIND('-') THEN
               PayPeriodStart:=PayrollPeriod."Starting Date";

              assmatrix.INIT;
              assmatrix."Employee No":="Employee No";
              assmatrix.Type:=assmatrix.Type::Payment;
              assmatrix.Code:=HRSetup."Leave Allowance Code";
              assmatrix.VALIDATE(assmatrix.Code);
              assmatrix."Payroll Period":=PayPeriodStart;
              assmatrix.Amount:=ScaleBenefits.Amount;

              IF NOT assmatrix.GET(assmatrix."Employee No",assmatrix.Type,assmatrix.Code,assmatrix."Payroll Period") THEN
               assmatrix.INSERT;
          END;
          END;

        END;




        END;
        END;
        END;
    end;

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



        IF "Application No" = '' THEN BEGIN
          HumanResSetup.GET;
          HumanResSetup.TESTFIELD("Leave Application Nos.");
          if "Application No" = '' then begin
              "No. series" := HumanResSetup."Leave Application Nos.";
              if NoSeriesMgt.AreRelated(HumanResSetup."Leave Application Nos.", xRec."No. series") then
                  "No. series" := xRec."No. series";
              "Application No" := NoSeriesMgt.GetNextNo("No. series", 0D);
          end else
              NoSeriesMgt.TestManual(HumanResSetup."Leave Application Nos.");
        END;

        "Application Date":=TODAY;
        IF UserSertup.GET(USERID) THEN
        BEGIN
        // "Employee No":=UserSertup."Open Service Contract";
         VALIDATE("Employee No");
         "User ID":=USERID;
         IF EmpRec.GET("Employee No") THEN
         "Department Code":=EmpRec."Global Dimension 1 Code";
          "Mobile No":=EmpRec."Cellular Phone Number";

        END;
        FindMaturityDate;
        "Maturity Date":=MaturityDate;
        "Fiscal Start Date":=FiscalStart;
    end;

    trigger OnModify()
    begin
        //IF Post=TRUE THEN
        // ERROR('You cannot Modify the Record');
    end;

    trigger OnDelete()
    begin

         //IF Post=TRUE THEN
        // ERROR('You cannot Delete the Record');
    end;

    trigger OnRename()
    begin
        IF Post=TRUE THEN
        ERROR('You cannot Rename the Record');
    end;
}
