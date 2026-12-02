table 69131 "Holidays_Off Days"
{
    LookupPageId = "Training Needs Card p";

    fields
    {
        field(1; Date; Date)
        {
            NotBlank = true;

            trigger OnValidate()
            begin
                GeneralOptions.GET;

                IF NOT BC14Compatibility.CheckDateStatus(GeneralOptions."Base Calendar Code",Date,Description) THEN
                ERROR('You can only enter a holiday or weekend');
            end;
        }
        field(2; Description; Text[150])
        {
        }
        field(3; "Employee No."; Code[20])
        {
            TableRelation = Employee;

            trigger OnValidate()
            begin
                IF Emp.GET("Employee No.") THEN
                BEGIN
                "Employee Name":=Emp."First Name"+' '+Emp."Middle Name"+' '+Emp."Last Name";
                END;
            end;
        }
        field(4; "Employee Name"; Text[50])
        {
        }
        field(5; "Leave Type"; Code[20])
        {
            TableRelation = "Leave Types";
        }
        field(6; "Maturity Date"; Date)
        {
        }
        field(7; "No. of Days"; Decimal)
        {
        }
        field(8; "Reason for Off"; Text[250])
        {
        }
        field(9; "Approved to Work"; Code[20])
        {
            TableRelation = Employee;
        }
    }
    keys
    {
        key(Key1; "Employee No.", Date)
        {
            Clustered = true;
        }
        key(Key2; "Employee No.", "Leave Type", "Maturity Date")
        {
            SumIndexFields = "No. of Days";
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        Emp: Record Employee;
        FiscalStart: Date;
        Maturitydate: Date;
        CalendarMgmt: Codeunit "Calendar Management";
        GeneralOptions: Record "Company Information";
        HRSetup: Record "Human Resources Setup";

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
        Maturitydate:=CALCDATE('1Y',AccPeriod."Starting Date")-1;
        END;
    end;

    trigger OnInsert()
    begin
         FindMaturityDate;
        "Maturity Date":=Maturitydate;
        "No. of Days":=1;
         HRSetup.GET;
         IF HRSetup."Off Days Code"='' THEN
         ERROR('You must select the off days code on human resource setup');
         "Leave Type":=HRSetup."Off Days Code";
    end;
}
