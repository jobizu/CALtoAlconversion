page 69012 "Loan Applications Card"
{
    Editable = true;
    SourceTable = "Loan Application";

    layout
    {
        area(Content)
        {
            field("Loan No"; "Loan No")
            {
            }
            field("Description."; "Description.")
            {
            }
            field("Employee No"; "Employee No")
            {
            }
            field("Employee Name"; "Employee Name")
            {
            }
            field("Application Date"; "Application Date")
            {
            }
            field("Amount Requested"; "Amount Requested")
            {
            }
            field("Approved Amount"; "Approved Amount")
            {
            }
            field("Loan Status"; "Loan Status")
            {
            }
            field("Issued Date"; "Issued Date")
            {
            }
            field(Instalment; Instalment)
            {
            }
            field(Repayment; Repayment)
            {
            }
            field("Flat Rate Principal"; "Flat Rate Principal")
            {
            }
            field("Flat Rate Interest"; "Flat Rate Interest")
            {
            }
            field("Interest Rate"; "Interest Rate")
            {
            }
            field("Interest Calculation Method"; "Interest Calculation Method")
            {
            }
            field("Payroll Group"; "Payroll Group")
            {
            }
            field("Opening Loan"; "Opening Loan")
            {
            }
            field("Total Repayment"; "Total Repayment")
            {
            }
            field("Period Repayment"; "Period Repayment")
            {
            }
            field("Interest Amount"; "Interest Amount")
            {
            }
            field("External Document No"; "External Document No")
            {
            }
            field(Receipts; Receipts)
            {
            }
            field("HELB No."; "HELB No.")
            {
            }
            field("University Name"; "University Name")
            {
            }
            field("Stop Loan"; "Stop Loan")
            {
            }
            field("Deduction Code"; "Deduction Code")
            {
            }
            field("Refinanced From Loan:"; "Refinanced From Loan:")
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Action1000000021)
            {
                Caption = 'Create Schedule';
                Promoted = true;
                Image = CreateDocument;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    LM.GenerateRepaymentSchedule(Rec);
                end;
            }
            action(Action1000000018)
            {
                RunObject = page "Loan Repayment Schedule";
                Caption = 'Preview Schedule';
                RunPageView = sorting("Loan No.", "Instalment No", "Employee No.") order(ascending);
                RunPageLink = "Loan No." = field("Loan No"), "Employee No." = field("Employee No");
                Promoted = true;
                Image = Timesheet;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    //   LM.GenerateRepaymentSchedule(Rec);
                end;
            }
            action(Action1000000013)
            {
                Caption = 'Issue Loan';
                Promoted = true;
                Image = IssueFinanceCharge;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    //   LM.GenerateRepaymentSchedule(Rec);


                    IF "Loan Status"="Loan Status"::Issued THEN
                     ERROR('Loan Already Issued');

                    IF "Issued Date"=0D THEN
                    ERROR('You must specify the issue date before issuing the loan');

                    IF "Approved Amount"=0 THEN
                    ERROR('You must specify the Approved amount before issuing the loan');



                    IF "Opening Loan"=FALSE THEN BEGIN
                    /*Schedule.RESET;
                    Schedule.SETRANGE("Loan No","Loan No");
                    Schedule.SETRANGE(Schedule."Employee No","Employee No");
                    IF NOT Schedule.FIND('-') THEN
                      ERROR('No schedule created yet'); */
                    Emp.GET("Employee No");
                    AssMatrix.INIT;
                    AssMatrix."Employee No":="Employee No";
                    AssMatrix.Type:=AssMatrix.Type::Deduction;
                    AssMatrix."Reference No":="Loan No";
                    IF "Deduction Code"='' THEN
                    ERROR('Loan %1 must be associated with a deduction',"Loan Product Type")
                    ELSE
                    AssMatrix.Code:="Deduction Code";
                    AssMatrix."Payroll Period":="Issued Date";

                    AssMatrix.Description:=Description;
                    AssMatrix."Payroll Group":=Emp."Posting Group";
                    AssMatrix."Department Code":=Emp."Global Dimension 1 Code";
                    AssMatrix.Amount:=Repayment;
                    AssMatrix."Next Period Entry":=TRUE;
                    AssMatrix.VALIDATE(AssMatrix.Amount);
                    AssMatrix.INSERT;

                    "Loan Status":="Loan Status"::Issued;
                     MODIFY;
                     MESSAGE('Loan Issued');
                     END ELSE BEGIN

                    Emp.GET("Employee No");
                    AssMatrix.INIT;
                    AssMatrix."Employee No":="Employee No";
                    AssMatrix.Type:=AssMatrix.Type::Deduction;
                    AssMatrix.Code:="Deduction Code";
                    AssMatrix."Payroll Period":="Issued Date";
                    AssMatrix."Reference No":="Loan No";
                    AssMatrix.Description:=Description;
                    AssMatrix."Payroll Group":=Emp."Posting Group";
                    AssMatrix."Department Code":=Emp."Global Dimension 1 Code";
                    AssMatrix.Amount:=Repayment;
                    AssMatrix.VALIDATE(AssMatrix.Amount);
                    AssMatrix."Next Period Entry":=TRUE;
                    AssMatrix.INSERT;

                    "Loan Status":="Loan Status"::Issued;
                     MODIFY;
                     MESSAGE('Loan Issued');

                     END;
                end;
            }
            action(Action1000000003)
            {
                Caption = 'Delete Schedule';
                Promoted = true;
                Image = Delete;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    // LM.GenerateRepaymentSchedule(Rec);
                     LM.DeleteRepaymentSchedule(Rec);
                end;
            }
        }
    }

    var
        LoanProduct: Record "Loan Product Type";
        EmpRec: Record Employee;
        PreviewShedule: Record "Repayment Schedule";
        RunningDate: Date;
        AssMatrix: Record "Assignment Matrix-X";
        Schedule: Record "Repayment Schedule";
        Emp: Record Employee;
        LM: Codeunit LoansManagement;
        GroupCode: Code[20];
        CUser: Code[20];
        PayPeriod: Record "Payroll PeriodX";
        PayPeriodtext: Text[30];
        BeginDate: Date;
        EmpRec2: Record Employee;
}
