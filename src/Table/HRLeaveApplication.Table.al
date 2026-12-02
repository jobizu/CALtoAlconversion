table 69205 "HR Leave Application"
{
    LookupPageId = "Leave Applications List";
    DrillDownPageId = "Leave Applications List";

    fields
    {
        field(1; "Application Code"; Code[20])
        {

            trigger OnValidate()
            begin
                //TEST IF MANUAL NOs ARE ALLOWED
                IF "Application Code" <> xRec."Application Code" THEN BEGIN
                  HRSetup.GET;
                  NoSeriesMgt.TestManual(HRSetup."Leave Application Nos.");
                  "No series" := '';
                END;
            end;
        }
        field(3; "Leave Type"; Code[30])
        {
            TableRelation = "HR Leave Types".Code;

            trigger OnValidate()
            var
                CountLeaves: Integer;
                YearofApplication: Integer;
            begin
                //29/05/2019
                objLeaveApps.RESET;
                objLeaveApps.SETRANGE(objLeaveApps."Employee No","Employee No");
                objLeaveApps.SETRANGE(objLeaveApps."Start Date","Start Date");
                //objLeaveApps.SETRANGE();
                IF objLeaveApps.FIND('-') THEN BEGIN
                IF objLeaveApps."Application Code"<>"Application Code" THEN
                ERROR('The Staff has an existing leave application starting on the same date, %1',objLeaveApps."Application Code" );
                END;


                HRLeaveTypes.RESET;
                HRLeaveTypes.SETRANGE(HRLeaveTypes.Code,"Leave Type");
                IF HRLeaveTypes.FIND('-') THEN BEGIN
                 HREmp.RESET;
                 HREmp.SETRANGE(HREmp."No.","Employee No");
                 HREmp.SETRANGE(HREmp.Gender,HRLeaveTypes.Gender);
                  IF HREmp.FIND('-') THEN EXIT
                  ELSE
                   IF HRLeaveTypes.Gender<>HRLeaveTypes.Gender::Both THEN
                    ERROR('This leave type is restricted to the '+ FORMAT(HRLeaveTypes.Gender) +' gender');
                END;


                //Allow maximum of two Maternity Leaves
                YearofApplication:=DATE2DMY(TODAY,3);
                CountLeaves:=0;
                IF "Leave Type"='MATERNITY' THEN BEGIN
                objLeaveApps.RESET;
                objLeaveApps.SETRANGE(objLeaveApps.Status,10);
                objLeaveApps.SETRANGE(objLeaveApps."Employee No","Employee No");
                objLeaveApps.SETRANGE(objLeaveApps."Leave Type","Leave Type");
                  IF objLeaveApps.FINDSET THEN REPEAT
                  MESSAGE(FORMAT(objLeaveApps."Application Code"));
                  IF DATE2DMY(objLeaveApps."Application Date",3) = YearofApplication THEN
                  CountLeaves:=CountLeaves+1;
                  MESSAGE(FORMAT(CountLeaves));
                  UNTIL objLeaveApps.NEXT=0;
                IF CountLeaves > 1 THEN ERROR(TEXT003);
                END;
            end;
        }
        field(4; "Days Applied"; Decimal)
        {
            DecimalPlaces = 0 : 0;

            trigger OnValidate()
            begin

                TESTFIELD("Leave Type");
                //CALCULATE THE END DATE AND RETURN DATE
                IF "Days Applied" < 0 THEN
                ERROR(TEXT002);
                /*
                BEGIN
                IF ("Days Applied" <> 0) AND ("Start Date" <> 0D) THEN
                "Return Date" := DetermineLeaveReturnDate("Start Date","Days Applied");
                "End Date" := DeterminethisLeaveEndDate("Return Date");
                MODIFY;
                END;
                */
            end;
        }
        field(5; "Start Date"; Date)
        {

            trigger OnValidate()
            begin
                   GeneralOptions.GET;
                  HRSetup.GET;
                  IF "Start Date"=0D THEN BEGIN
                     //"Return Date":=0D;
                      EXIT;
                      END ELSE BEGIN
                            IF DetermineIfIsNonWorking("Start Date")= TRUE THEN BEGIN;
                            ERROR('Start date must be a working day');
                            END;
                      END;
                 NoOfWorkingDays:=0;
                 IF "Days Applied"<>0 THEN
                 BEGIN
                 IF "Start Date"<>0D THEN
                 BEGIN
                  NextWorkingDate:="Start Date";

                 REPEAT
                 IF NOT BC14Compatibility.CheckDateStatus(HRSetup."Base Calender Code",NextWorkingDate,Description) THEN
                 NoOfWorkingDays:=NoOfWorkingDays+1;

                 IF LeaveTypes.GET("Leave Type") THEN
                 BEGIN
                 IF LeaveTypes."Inclusive of Holidays" THEN
                 BEGIN
                 BaseCalendar.RESET;
                 BaseCalendar.SETRANGE("Base Calendar Code",HRSetup."Base Calender Code");
                 BaseCalendar.SETRANGE(Date,NextWorkingDate);
                 BaseCalendar.SETRANGE(Nonworking,TRUE);
                 BaseCalendar.SETRANGE("Recurring System",BaseCalendar."Recurring System"::"Annual Recurring");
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
                 "Return Date":=NextWorkingDate;
                 END;
                 END;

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
                          NonWorkingDay:= BC14Compatibility.CheckDateStatus(HumanResSetup."Base Calender Code","Return Date",Dsptn);
                          IF NonWorkingDay THEN
                            BEGIN
                              NonWorkingDay:=FALSE;
                             "Return Date":=CALCDATE('1D',"Return Date");
                            END
                          ELSE
                            BEGIN
                              NonWorkingDay:=TRUE;
                            END;
                        END;
                  END;

                /*

                VALIDATE("Leave Type");

                IF "Leave Type"<>'EMERGENCY' THEN BEGIN
                    Calendar.RESET;
                    Calendar.SETRANGE("Period Type",Calendar."Period Type"::Date);
                    Calendar.SETFILTER("Period Start",'%1..%2',TODAY,"Start Date");
                    empMonths := Calendar.COUNT;
                END ELSE
                     empMonths := 0;

                {IF "Leave Type"<>'EMERGENCY' THEN BEGIN
                 IF empMonths<30 THEN ERROR('You have to apply for leave one month earlier');
                END;}
                */
            end;
        }
        field(6; "Return Date"; Date)
        {
            Caption = 'Return Date';
            Editable = true;
        }
        field(7; "Application Date"; Date)
        {
        }
        field(12; Status; Option)
        {
            OptionCaption = 'Pending Submission,Pending Approval,Rejected,Released';
            OptionMembers = Open,"Pending Approval",Rejected,Released;
            Editable = true;

            trigger OnValidate()
            begin
                IF Status=7 THEN
                 BEGIN
                  intEntryNo:=0;

                  HRLeaveEntries.RESET;
                  HRLeaveEntries.SETRANGE(HRLeaveEntries."Entry No.");
                   IF HRLeaveEntries.FIND('+') THEN intEntryNo:=HRLeaveEntries."Entry No.";

                  intEntryNo:=intEntryNo+1;

                  HRLeaveEntries.INIT;
                  HRLeaveEntries."Entry No.":=intEntryNo;
                  HRLeaveEntries."Staff No.":="Employee No";
                  HRLeaveEntries."Staff Name":= Names;
                  HRLeaveEntries."Posting Date":=TODAY;
                  HRLeaveEntries."Leave Entry Type":=HRLeaveEntries."Leave Entry Type"::Negative;
                  HRLeaveEntries."Leave Approval Date":="Application Date";
                  HRLeaveEntries."Document No.":="Application Code";
                  HRLeaveEntries."External Document No.":="Employee No";
                  HRLeaveEntries."Job ID":="Job Tittle";
                  HRLeaveEntries."No. of days":="Days Applied";
                  HRLeaveEntries."Leave Start Date":="Start Date";
                  HRLeaveEntries."Leave Posting Description":='Leave';
                  HRLeaveEntries."Leave End Date":="End Date";
                  HRLeaveEntries."Leave Return Date":="Return Date";
                  HRLeaveEntries."User ID" :="User ID";
                  HRLeaveEntries."Leave Type":="Leave Type";
                  HRLeaveEntries.INSERT;
                END;
            end;
        }
        field(14; Address; Code[10])
        {
        }
        field(15; "Applicant Comments"; Text[250])
        {
        }
        field(17; "No series"; Code[30])
        {
        }
        field(28; Selected; Boolean)
        {
        }
        field(30; "Alternative Address"; Code[10])
        {
        }
        field(31; "Current Balance"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("HR Leave Ledger Entries"."No. of days" where("Staff No." = field("Employee No"), Closed = const(false)));
        }
        field(480; "Dimension Set ID"; Integer)
        {
            TableRelation = "Dimension Set Entry";
            Caption = 'Dimension Set ID';
            Editable = false;

            trigger OnLookup()
            begin
                ShowDocDim;
            end;
        }
        field(3900; "End Date"; Date)
        {
            Editable = false;

            trigger OnValidate()
            begin
                VALIDATE("End Date");
                VALIDATE("Leave Type");
            end;
        }
        field(3901; "Total Taken"; Decimal)
        {
            DecimalPlaces = 2 : 2;
        }
        field(3921; "E-mail Address"; Text[60])
        {
            ExtendedDatatype = EMail;
            Editable = false;
        }
        field(3924; "Entry No"; Integer)
        {
        }
        field(3929; "Start Date Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(3936; "Cell Phone Number"; Text[50])
        {
            ExtendedDatatype = PhoneNo;
        }
        field(3937; "Request Leave Allowance"; Boolean)
        {
        }
        field(3939; Picture; Blob)
        {
        }
        field(3940; Names; Text[100])
        {
        }
        field(3942; "Leave Allowance Entittlement"; Boolean)
        {
        }
        field(3943; "Leave Allowance Amount"; Decimal)
        {
        }
        field(3945; "Details of Examination"; Text[200])
        {
        }
        field(3947; "Date of Exam"; Date)
        {
        }
        field(3949; Reliever; Code[50])
        {
            TableRelation = Employee."No." where(Status = const(Active));

            trigger OnValidate()
            begin
                                    //DISPLAY RELEIVERS NAME
                                    IF Reliever = "Employee No" THEN
                                    ERROR('Employee cannot relieve him/herself');

                                    IF HREmp.GET(Reliever) THEN BEGIN
                                    "Reliever Name":=HREmp.FullName;
                                     RelieverAddress:=HREmp."Company E-Mail";

                END;
            end;
        }
        field(3950; "Reliever Name"; Text[100])
        {
        }
        field(3952; Description; Text[30])
        {
        }
        field(3955; "Fax Number"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(3956; "Number of Previous Attempts"; Text[200])
        {
        }
        field(3958; "Job Tittle"; Text[250])
        {
        }
        field(3959; "User ID"; Code[50])
        {
        }
        field(3961; "Employee No"; Code[20])
        {

            trigger OnValidate()
            begin
                IF Employees.GET("Employee No") THEN BEGIN
                  "Shortcut Dimension 1 Code":=Employees."Global Dimension 1 Code";
                   VALIDATE("Shortcut Dimension 1 Code");
                   Designation:=Employees."Job Title";

                   "Directorate Code":=Employees."Directorate Code";
                   VALIDATE("Directorate Code");
                   "Department Code":=Employees."Department Code";
                   VALIDATE("Department Code");
                   Division:=Employees.Division;
                   VALIDATE(Division);
                   "Shortcut Dimension 1 Code":=Employees."Global Dimension 1 Code";
                   VALIDATE("Shortcut Dimension 1 Code");
                   "Shortcut Dimension 2 Code":=Employees."Global Dimension 2 Code";
                   VALIDATE("Shortcut Dimension 2 Code");
                   END;

                /*IF Staff.GET("Staff No")THEN BEGIN
                UserName:=Staff."First Name"+' '+Staff."Middle Name"+' '+Staff."Last Name";
                "E-Mail":=Staff."Company E-Mail";
                "Global Dimension 1 Code":=Staff."HR Department Name";
                "Job Tittle":=Staff."Job Title";
                END
                */
            end;
        }
        field(3962; "Mobile Number"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(3969; "Responsibility Center"; Code[30])
        {
            TableRelation = "Responsibility Center".Code;
        }
        field(3970; "Approved days"; Integer)
        {

            trigger OnValidate()
            begin
                 IF "Approved days">"Days Applied" THEN
                 ERROR(TEXT001);

                "Approved days":="Days Applied";
            end;
        }
        field(3971; Attachments; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Documents where("Doc No." = field("Application Code")));
            Editable = false;
        }
        field(3972; Emergency; Boolean)
        {
            Description = 'This is used to ensure one can apply annual leave which is emergency';
        }
        field(3973; "Approver Comments"; Text[200])
        {
        }
        field(3974; RelieverAddress; Text[50])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee."Company E-Mail" where("No." = field(Reliever)));
        }
        field(3975; Grade; Code[10])
        {
        }
        field(3976; Reason; Text[50])
        {
        }
        field(3977; Department; Text[30])
        {
        }
        field(3978; Posted; Boolean)
        {
        }
        field(3979; "Employee Name"; Text[250])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee."Search Name" where("No." = field("Employee No")));
        }
        field(3980; "Resumption Date"; Date)
        {
        }
        field(3981; "Job ID"; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee."Job ID" where("No." = field("Employee No")));
        }
        field(3982; Designation; Text[100])
        {
            Editable = false;

            trigger OnValidate()
            begin
                VALIDATE("Employee No");
            end;
        }
        field(3983; "Shortcut Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            Caption = 'Shortcut Dimension 1 Code';
            CaptionClass = '1,2,1';

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1,"Shortcut Dimension 1 Code");
            end;
        }
        field(3984; "Shortcut Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            Caption = 'Shortcut Dimension 2 Code';
            CaptionClass = '1,2,2';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(2,"Shortcut Dimension 2 Code");
            end;
        }
        field(50014; "Department Name"; Code[250])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Value".Name where(Code = field("Shortcut Dimension 1 Code")));
            Editable = false;
        }
        field(50015; HOD; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee.HOD where("No." = field("Employee No")));
        }
        field(50019; "Requester ID"; Code[50])
        {
            TableRelation = User."User Name";
            ValidateTableRelation = false;
            TestTableRelation = false;
            Editable = true;
        }
        field(70014; "Department Code"; Code[30])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Department), "Direct Reports To" = field("Directorate Code"));
            DataClassification = ToBeClassified;
        }
        field(70018; "Directorate Code"; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Directorate));
            DataClassification = ToBeClassified;
        }
        field(70019; Division; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const("Division/Section"), "Direct Reports To" = field("Department Code"));
            DataClassification = ToBeClassified;
        }
        field(70020; Supervisor; Code[50])
        {
            TableRelation = "User Setup"."User ID";
            DataClassification = ToBeClassified;
            Editable = false;

            trigger OnValidate()
            begin
                IF UserSetup.GET(Supervisor) THEN BEGIN
                  "Supervisor E-mail":=UserSetup."E-Mail";
                  //MESSAGE('Wow');
                  "Supervisor Name":=UserSetup."Employee Name";
                 //"Supervisor Name":=HREmp."First Name" + ' ' + HREmp."Middle Name" + ' ' + HREmp."Last Name";
                END
            end;
        }
        field(70021; "Supervisor Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(70022; "Supervisor E-mail"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Application Code")
        {
            Clustered = true;
        }
    }

    var
        PictureOutStream: OutStream;
        BC14Compatibility: Codeunit "BC14 Compatibility";
        NoSeriesMgt: Codeunit "No. Series";
        HumanResSetup: Record "Human Resources Setup";
        UserSetup: Record "User Setup";
        HREmp: Record Employee;
        varDaysApplied: Integer;
        HRLeaveTypes: Record "HR Leave Types";
        BaseCalendarChange: Record "Base Calendar Change";
        ReturnDateLoop: Boolean;
        mSubject: Text[250];
        dTaken: Decimal;
        cummdays: Decimal;
        ApplicantsEmail: Text[30];
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        LeaveGjline: Record "HR Journal Line";
        AssignMatrixX: Record "Assignment Matrix-X";
        AssignmentMatrixX: Record "Assignment Matrix-X";
        AssignmentMatrixX1: Record "Assignment Matrix-X";
        AllAmount: Decimal;
        BasicAmount: Decimal;
        "LineNo.": Integer;
        ApprovalComments: Record "Approval Comment Line";
        URL: Text[500];
        sDate: Record Date;
        Customized: Record "Base Calendar";
        HREmailParameters: Record "Hr E-Mail Parameters";
        HRLeavePeriods: Record "HR Leave Periods";
        HRJournalBatch: Record "HR Leave Journal Batch";
        TEXT001: Label 'Days Approved cannot be more than applied days';
        HRLeaveEntries: Record "HR Leave Ledger Entries";
        intEntryNo: Integer;
        Calendar: Record Date;
        empMonths: Integer;
        objLeaveApps: Record "HR Leave Application";
        mWeekDay: Integer;
        empGender: Option Female;
        mMinDays: Integer;
        TEXT002: Label 'Days Applied For cannot be negative';
        TEXT003: Label 'You can not apply for more than two Maternity Leaves in one year';
        NoOfWorkingDays: Integer;
        NextWorkingDate: Date;
        CalendarMgmt: Codeunit "Calendar Management";
        BaseCalendar: Record "Base Calendar Change";
        BaseCalender: Record Date;
        NonWorkingDay: Boolean;
        GeneralOptions: Record "Company Information";
        HRSetup: Record "Human Resources Setup";
        LeaveTypes: Record "HR Leave Types";
        Dsptn: Text[50];
        DimMgt: Codeunit DimensionManagement;
        Employees: Record Employee;
        leave: Record "HR Leave Application";
        Text005: Label 'The Leave Application %1 you have created is still open. Kindly reuse it to avoid too many open documents';
        ObjCompany: Record "Company Information";
        Email2: Text;

    procedure DetermineLeaveReturnDate(var fBeginDate: Date; var fDays: Decimal) fReturnDate: Date
    begin
        varDaysApplied := fDays;
        fReturnDate := fBeginDate;
        REPEAT
          IF DetermineIfIncludesNonWorking("Leave Type") =FALSE THEN BEGIN
            fReturnDate := CALCDATE('1D', fReturnDate);
            IF DetermineIfIsNonWorking(fReturnDate) THEN
              varDaysApplied := varDaysApplied + 1
            ELSE
              varDaysApplied := varDaysApplied;
            varDaysApplied := varDaysApplied - 1
          END
          ELSE BEGIN
            fReturnDate := CALCDATE('1D', fReturnDate);
            varDaysApplied := varDaysApplied - 1;
          END;
          //MESSAGE('varDaysApplied,%1,%2',varDaysApplied,fReturnDate);
        UNTIL varDaysApplied = 0;

        //If Date to return is saturday add 2 days to returen on monday
        //IF DetermineIfIncludesNonWorking("Leave Type") =FALSE THEN BEGIN
         mWeekDay := DATE2DWY(fReturnDate, 1);
         IF mWeekDay=6 THEN
          fReturnDate := CALCDATE('+2D', fReturnDate)
         ELSE IF mWeekDay=7 THEN
          fReturnDate := CALCDATE('+1D', fReturnDate);

         EXIT(fReturnDate);
        //END;
    end;

    procedure DetermineIfIncludesNonWorking(var fLeaveCode: Code[10]): Boolean
    begin
        IF HRLeaveTypes.GET(fLeaveCode) THEN BEGIN
        IF HRLeaveTypes."Inclusive of Non Working Days" = TRUE THEN
        EXIT(TRUE);
        END;
    end;

    procedure DetermineIfIsNonWorking(var bcDate: Date) Isnonworking: Boolean
    begin
        HRSetup.FIND('-');
        HRSetup.TESTFIELD(HRSetup."Base Calender Code");
        BaseCalendarChange.SETFILTER(BaseCalendarChange."Base Calendar Code",HRSetup."Base Calendar");
        BaseCalendarChange.SETRANGE(BaseCalendarChange.Date,bcDate);
        IF BaseCalendarChange.FIND('-') THEN BEGIN
        IF BaseCalendarChange.Nonworking = FALSE THEN
        MESSAGE('Start date can only be a Working Day Date');
        EXIT(TRUE);
        END;

        /*
        Customized.RESET;
        Customized.SETRANGE(Customized.Date,bcDate);
        IF Customized.FIND('-') THEN BEGIN
            IF Customized."Non Working" = TRUE THEN
            EXIT(TRUE)
            ELSE
            EXIT(FALSE);
        END;
         */
    end;

    procedure DeterminethisLeaveEndDate(var fDate: Date) fEndDate: Date
    begin
        ReturnDateLoop := TRUE;
        fEndDate := fDate;
        IF fEndDate <> 0D THEN BEGIN
          fEndDate := CALCDATE('-1D', fEndDate);
          WHILE (ReturnDateLoop) DO BEGIN
          IF DetermineIfIsNonWorking(fEndDate) THEN
            fEndDate := CALCDATE('-1D', fEndDate)
           ELSE
            ReturnDateLoop := FALSE;
          END
          END;
        EXIT(fEndDate);
         MESSAGE('fEndDate,%1',fEndDate);
    end;

    procedure CreateLeaveLedgerEntries()
    begin
        IF Posted=TRUE THEN ERROR('Leave Already posted');
        IF "Approved days" = 0 THEN
          "Approved days" := "Days Applied";
        TESTFIELD("Approved days");

        HRSetup.RESET;
        IF HRSetup.FIND('-') THEN BEGIN

        LeaveGjline.RESET;
        LeaveGjline.SETRANGE("Journal Template Name",HRSetup."Leave Template");
        LeaveGjline.SETRANGE("Journal Batch Name",HRSetup."Leave Batch");
        //MESSAGE('template name%1',HRSetup."Leave Template");
        //MESSAGE('template name%1',HRSetup."Leave Batch");
        LeaveGjline.DELETEALL;
          //Dave
        //HRSetup.TESTFIELD(HRSetup."Leave Template");
        //HRSetup.TESTFIELD(HRSetup."Leave Batch");

        HREmp.GET("Employee No");
        HREmp.TESTFIELD(HREmp."Company E-Mail");

        //POPULATE JOURNAL LINES

        "LineNo.":=10000;
        LeaveGjline.INIT;
        LeaveGjline."Journal Template Name":=HRSetup."Leave Template";
        LeaveGjline."Journal Batch Name":=HRSetup."Leave Batch";
        LeaveGjline."Line No.":="LineNo.";
        HRLeavePeriods.RESET;
        HRLeavePeriods.SETRANGE(HRLeavePeriods.Closed,FALSE);
        IF HRLeavePeriods.FIND('-') THEN BEGIN
        LeaveGjline."Leave Period":=FORMAT(HRLeavePeriods.Code);
        END;
        LeaveGjline."Leave Application No.":="Application Code";
        LeaveGjline."Document No.":="Application Code";
        LeaveGjline."Staff No.":="Employee No";
        LeaveGjline.VALIDATE(LeaveGjline."Staff No.");
        LeaveGjline."Posting Date":=TODAY;
        LeaveGjline."Leave Entry Type":=LeaveGjline."Leave Entry Type"::Negative;
        LeaveGjline."Leave Approval Date":=TODAY;
        LeaveGjline.Description:='Leave Taken';
        LeaveGjline."Leave Type":="Leave Type";
        LeaveGjline."Leave Start Date":="Start Date";
        //------------------------------------------------------------
        //HRSetup.RESET;
        //HRSetup.FIND('-');
        HRSetup.TESTFIELD(HRSetup."Leave Posting Period[FROM]");
        HRSetup.TESTFIELD(HRSetup."Leave Posting Period[TO]");
        //------------------------------------------------------------
        LeaveGjline."Leave Period Start Date":=HRSetup."Leave Posting Period[FROM]";
        LeaveGjline."Leave Period End Date":=HRSetup."Leave Posting Period[TO]";
        LeaveGjline."No. of Days":=-"Approved days";
        IF LeaveGjline."No. of Days"<>0 THEN
        LeaveGjline.INSERT(TRUE);
        //Post JournaERROR('tumefika');
        LeaveGjline.RESET;
        LeaveGjline.SETRANGE("Journal Template Name",HRSetup."Leave Template");
        LeaveGjline.SETRANGE("Journal Batch Name",HRSetup."Leave Batch");
        IF LeaveGjline.FIND('-') THEN BEGIN
        CODEUNIT.RUN(CODEUNIT::"HR Leave Jnl.-Post",LeaveGjline);
        END;
        Posted:= TRUE;
        IF HREmp.GET("Employee No") THEN BEGIN
        HREmp."Leave Status":=HREmp."Leave Status"::"On Leave"
        END;
        //
        HRLeaveEntries.RESET;
        HRLeaveEntries.SETRANGE("Document No.","Application Code");
        IF HRLeaveEntries.FIND('-') THEN
          BEGIN
          HRLeaveEntries."Current Period":=TRUE;
          HRLeaveEntries.MODIFY;
          END;
        //
        MODIFY;

        END;
    end;

    procedure NotifyApplicant()
    var
        SMTPMailSetup: Record "Email Account" temporary;
        smtpmailsetupScenario: Codeunit "Email Scenario";
        Header: Text;
        SenderName: Text;
        SenderEmail: Text;
        emp: Record Employee;
        SMTPMail: Codeunit "Email Message";
        smtpmailEmail: Codeunit Email;
    begin
        ObjCompany.GET();
        IF emp.GET("Employee No") THEN BEGIN
        Header:='Approval Notification Overview ';
        IF smtpmailsetupScenario.GetDefaultEmailAccount(SMTPMailSetup) THEN BEGIN
        //SenderEmail:=ObjCompany."HR Email";
        SenderName:= SMTPMailSetup.Name;
        END;
        SenderEmail:=SMTPMailSetup."Email Address";
        END;
        IF emp."E-Mail" <> '' THEN BEGIN
        SMTPMail.Create(emp."E-Mail", Header, '', TRUE);
        SMTPMail.AppendToBody('<br>');
        SMTPMail.AppendToBody('Hello, '+emp."First Name"+',');
        SMTPMail.AppendToBody('<br>');
        SMTPMail.AppendToBody('You are registered to receive notifications related to '+ObjCompany.Name + '. This is a message to notify you that:');
        SMTPMail.AppendToBody('<HR>');
        SMTPMail.AppendToBody('Leave Application ' +'<b>'+"Application Code"+'</b>'+' has been approved.');
        SMTPMail.AppendToBody('<br><br>');
        SMTPMail.AppendToBody('Employee Number: '+'<b>' +"Employee No"+'</b>');
        SMTPMail.AppendToBody('<br>');
        SMTPMail.AppendToBody('Employee Name: '+'<b>' +emp."First Name"+'</b>');
        SMTPMail.AppendToBody('<br>');
        SMTPMail.AppendToBody(' Days Applied: ' +'<b>' + FORMAT("Days Applied")+'</b>');
        SMTPMail.AppendToBody('<br>');
        SMTPMail.AppendToBody(' Start Date: '+ '<b>'+ FORMAT("Start Date")+'</b>');
        SMTPMail.AppendToBody('<br>');
        SMTPMail.AppendToBody(' End Date: '+'<b>' + FORMAT("Return Date")+'</b>');
        SMTPMail.AppendToBody('<br>');
        SMTPMail.AppendToBody(' Return Date: '+'<b>' +FORMAT("Return Date")+'</b>');
        SMTPMail.AppendToBody('<br>');
        SMTPMail.AppendToBody('Leave Type: '+ '<b>'+"Leave Type"+'</b>');
        SMTPMail.AppendToBody('<br>');
        SMTPMail.AppendToBody('<HR>');
        SMTPMail.AppendToBody('This is a system generated mail.');
        SMTPMail.AppendToBody('<br>');
        if not smtpmailEmail.Send(SMTPMail, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        END;
        //End email
        //END;
        //end leave
    end;

    local procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    var
        OldDimSetID: Integer;
    begin
        OldDimSetID := "Dimension Set ID";
        DimMgt.ValidateShortcutDimValues(FieldNumber,ShortcutDimCode,"Dimension Set ID");
        IF "Application Code" <> '' THEN
          MODIFY;
    end;

    procedure ShowDocDim()
    var
        OldDimSetID: Integer;
    begin
        OldDimSetID := "Dimension Set ID";
        "Dimension Set ID" :=
          DimMgt.EditDimensionSet(
            "Dimension Set ID",STRSUBSTNO('%1',"Application Code"),
            "Shortcut Dimension 1 Code","Shortcut Dimension 2 Code");
    end;

    trigger OnInsert()
    var
        UserSetup: Record "User Setup";
    begin


        //---------GENERATE NEW NUMBER FOR THE DOCUMENT
        IF "Application Code" = '' THEN BEGIN
          HRSetup.GET;
          HRSetup.TESTFIELD(HRSetup."Leave Application Nos.");
          if "Application Code" = '' then begin
              "No series" := HRSetup."Leave Application Nos.";
              if NoSeriesMgt.AreRelated(HRSetup."Leave Application Nos.", xRec."No series") then
                  "No series" := xRec."No series";
              "Application Code" := NoSeriesMgt.GetNextNo("No series", 0D);
          end else
              NoSeriesMgt.TestManual(HRSetup."Leave Application Nos.");
        END;
        //GET APPLICANT DETAILS FROM HR EMPLOYEES TABLE AND COPY THEM TO THE LEAVE APPLICATION TABLE
        HREmp.RESET;
        HREmp.SETRANGE(HREmp."User ID",USERID);
        IF HREmp.FIND('-') THEN BEGIN
          "Employee No":=HREmp."No.";
          "Directorate Code":=HREmp."Directorate Code";
          "Department Code":=HREmp."Department Code";
          Division:=HREmp.Division;
          "Shortcut Dimension 1 Code":=HREmp."Global Dimension 1 Code";
          "Shortcut Dimension 2 Code":=HREmp."Global Dimension 2 Code";
          "E-mail Address":=HREmp."Company E-Mail";


         //utilize open leave applications




        /*//---------New staff (Upon completing one year of employment)---------Changed to 3 months--------------------------

        IF (HREmp."Date Of Joining the Company" <> 0D) AND (TODAY > HREmp."Date Of Joining the Company") THEN BEGIN
            Calendar.RESET;
            Calendar.SETRANGE("Period Type",Calendar."Period Type"::Month);
            Calendar.SETRANGE("Period Start",HREmp."Date Of Joining the Company",TODAY);
            empMonths := Calendar.COUNT;
        END ELSE
             empMonths := 0;

        IF empMonths<3 THEN ERROR('You cannot apply for leave until your are over 3 months old in the company');
        //---------END New staff (Upon completing one year of employment)-----------------------------------
        */

        empMonths := 0;
        //START Existing staff (3 months into the leave year)----------------------------------------------------
        objLeaveApps.RESET;
        objLeaveApps.SETRANGE(objLeaveApps."Employee No",HREmp."No.");
        objLeaveApps.SETRANGE(objLeaveApps.Status,7);
        IF objLeaveApps.FIND('+') THEN
         BEGIN
          IF (objLeaveApps."Return Date" <> 0D) AND (TODAY > objLeaveApps."Return Date") THEN
           BEGIN
              Calendar.RESET;
              Calendar.SETRANGE("Period Type",Calendar."Period Type"::Month);
              Calendar.SETRANGE("Period Start",objLeaveApps."Return Date",TODAY);
              empMonths := Calendar.COUNT;
           END;
         END
         ELSE
          empMonths := 4; //Change to 4 months to ensure if one has never applied for a leave he can do it

        //IF empMonths<3 THEN ERROR('You cannot apply for leave until seven months are over since the last leave'); TEmporary for trianing

        //-------------------------------------------------------------------------------------------------


        HREmp.GET(HREmp."No.");
        "Job Tittle":=HREmp."Job Title";
        CLEAR(Picture);
        IF HREmp.Image.HASVALUE THEN BEGIN
          Picture.CREATEOUTSTREAM(PictureOutStream);
          HREmp.Image.EXPORTSTREAM(PictureOutStream);
        END;
        "User ID":=USERID;
        END ELSE BEGIN
        IF UserSetup.GET(USERID) THEN BEGIN
        IF NOT UserSetup."Portal User" THEN BEGIN
        ERROR('User id'+' '+'['+USERID+']'+' has not been assigned to any employee. Please consult the HR officer for assistance')
        END;
        END;
        END;
        //GET LEAVE APPROVER DETAILS FROM USER SETUP TABLE COPY THEM TO THE LEAVE APPLICATION TABLE
         UserSetup.RESET;
         IF UserSetup.GET(USERID)THEN BEGIN
         IF NOT UserSetup."Portal User" THEN BEGIN
          UserSetup.TESTFIELD(UserSetup."Approver ID");
         END;
         Supervisor:=UserSetup."Approver ID";
         VALIDATE(Supervisor);
         UserSetup.RESET;
         UserSetup.SETRANGE("Approver ID",HREmp."User ID");
         IF UserSetup.GET(Supervisor) THEN
         "Supervisor E-mail":=UserSetup."E-Mail";
         "Supervisor Name":=UserSetup."Employee Name";
         END;
        //POPULATE FIELDS
        "Application Date":=TODAY;
        UserSetup.RESET;
        IF UserSetup.GET(USERID) THEN BEGIN
        "Requester ID":=USERID;
         END;
         //commented on 29/05/2019.... //utilize open leave applications
        leave.RESET;
        leave.SETRANGE(leave."Employee No","Employee No");
        leave.SETRANGE(leave.Status,leave.Status::Open);
        //leave.SETRANGE(leave."Document Type","Document Type");

        leave.SETFILTER("Application Code",'<>%1',"Application Code");
        IF leave.FIND('-') THEN
        BEGIN
        ERROR(Text005,leave."Application Code");
        END;
    end;

    trigger OnModify()
    begin
        VALIDATE(Status);
          IF Status=Status::Released THEN BEGIN
        NotifyApplicant;
        END;
        VALIDATE(Supervisor);
    end;

    trigger OnDelete()
    begin
        IF Status<>Status::Open THEN ERROR('You cannot delete this leave application');
    end;
}
