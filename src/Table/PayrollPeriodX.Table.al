table 69000 "Payroll PeriodX"
{
    LookupPageId = "Pay Periods";
    DrillDownPageId = "Pay Periods";

    fields
    {
        field(1; "Starting Date"; Date)
        {
            NotBlank = true;

            trigger OnValidate()
            begin
                Name := FORMAT("Starting Date",0,'<Month Text>');
            end;
        }
        field(2; Name; Text[10])
        {
        }
        field(3; "New Fiscal Year"; Boolean)
        {

            trigger OnValidate()
            begin
                //TESTFIELD("Date Locked",FALSE);
            end;
        }
        field(4; Closed; Boolean)
        {
        }
        field(5; "Date Locked"; Boolean)
        {
            Editable = true;
        }
        field(19; Status; Option)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Payroll Header".Status where("Payroll Period" = field("Starting Date")));
            OptionCaption = 'Open,Pending Approval,Pending Prepayment,Released,Rejected';
            OptionMembers = Open,"Pending Approval","Pending Prepayment",Released,Rejected;
            Editable = true;
        }
        field(50000; "Pay Date"; Date)
        {
        }
        field(50001; "Close Pay"; Boolean)
        {

            trigger OnValidate()
            begin
                //TESTFIELD("Close Pay",FALSE);
            end;
        }
        field(50002; "P.A.Y.E"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Payroll Period" = field("Starting Date"), Paye = const(true)));
        }
        field(50003; "Basic Pay"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Employee Ledger EntryX"."Basic Pay" where("Payroll Period" = field("Starting Date")));
        }
        field(50004; "Market Interest Rate %"; Decimal)
        {
        }
        field(50005; "CMS Starting Date"; Date)
        {
        }
        field(50006; "CMS End Date"; Date)
        {
        }
        field(50007; "Job Book Lock Date"; Date)
        {
        }
        field(50008; "Job Book Locked?"; Boolean)
        {

            trigger OnValidate()
            begin
                TESTFIELD("Job Book Lock Date");
                 TESTFIELD("Job Book Start Date");
                   TESTFIELD("Job Book End Date");
            end;
        }
        field(50009; "Job Book Start Date"; Date)
        {
        }
        field(50010; "Job Book End Date"; Date)
        {
        }
        field(50011; "P9 Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50012; "P9 End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Starting Date")
        {
            Clustered = true;
        }
        key(Key2; "New Fiscal Year", "Date Locked")
        {
        }
        key(Key3; Closed)
        {
        }
    }

    var
        AccountingPeriod2: Record "Payroll PeriodX";

    procedure CreateLeaveEntitlment(var PayrollPeriod: Record "Payroll PeriodX")
    var
        AccPeriod: Record "Accounting Period";
        NextDate: Date;
        EndOfYear: Boolean;
        MaturityDate: Date;
        NextMaturityDate: Date;
        Emp: Record Employee;
        CarryForwardDays: Decimal;
    begin
        /*
        EndOfYear:=FALSE;
        NextDate:=CALCDATE('1M',"Starting Date");
        IF AccPeriod.GET(NextDate) THEN
        IF AccPeriod."New Fiscal Year" THEN
        EndOfYear:=TRUE;

        IF EndOfYear THEN
        BEGIN

        MaturityDate:=CALCDATE('1M',PayrollPeriod."Starting Date")-1;
        NextMaturityDate:=CALCDATE('1Y',MaturityDate);

        LeaveType.RESET;
        LeaveType.SETRANGE(LeaveType."Annual Leave",TRUE);
        IF LeaveType.FIND('-') THEN
        BEGIN

        Emp.RESET;
        Emp.SETRANGE(Emp.Status,Emp.Status::Active);
        IF Emp.FIND('-') THEN
        REPEAT
          IF EmpleaveCpy.GET(Emp."No.",LeaveType.Code,MaturityDate) THEN
          BEGIN
          EmpleaveCpy.CALCFIELDS(EmpleaveCpy."Total Days Taken");
          CarryForwardDays:=EmpleaveCpy.Entitlement-EmpleaveCpy."Total Days Taken";
          IF CarryForwardDays>LeaveType."Max Carry Forward Days" THEN
          CarryForwardDays:=LeaveType."Max Carry Forward Days";
          END;

          Empleave.INIT;
          Empleave."Employee No":=Emp."No.";
          Empleave."Leave Code":=LeaveType.Code;
          Empleave."Maturity Date":=NextMaturityDate;
          Empleave.Entitlement:=LeaveType.Days;
          Empleave."Balance Brought Forward":=CarryForwardDays;
          IF NOT Empleave.GET(Empleave."Employee No", Empleave."Leave Code",Empleave."Maturity Date") THEN
          Empleave.INSERT;

        UNTIL Emp.NEXT=0;


        END
        ELSE
        ERROR('You must select one leave type as annual on the leave setup');

        END;
        */
    end;

    trigger OnInsert()
    begin

        AccountingPeriod2 := Rec;
        IF AccountingPeriod2.FIND('>') THEN
          AccountingPeriod2.TESTFIELD("Date Locked",FALSE);
    end;

    trigger OnDelete()
    begin
        //TESTFIELD("Date Locked",FALSE);
    end;

    trigger OnRename()
    begin

        TESTFIELD("Date Locked",FALSE);
        AccountingPeriod2 := Rec;
        IF AccountingPeriod2.FIND('>') THEN
         AccountingPeriod2.TESTFIELD("Date Locked",FALSE);
    end;
}
