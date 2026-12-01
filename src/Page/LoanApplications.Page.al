page 69013 "Loan Applications"
{
    Editable = false;
    SourceTable = "Loan Application";
    PageType = List;
    CardPageId = "Loan Applications Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Loan No"; "Loan No")
                {
                }
                field(Employee2; Employee2)
                {
                }
                field("Employee Name."; "Employee Name.")
                {
                }
                field("Description."; "Description.")
                {
                }
                field("Application Date"; "Application Date")
                {
                }
                field("Loan Product Type"; "Loan Product Type")
                {
                }
                field("Amount Requested"; "Amount Requested")
                {
                }
                field("Approved Amount"; "Approved Amount")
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
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000043; Notes)
            {
            }
            systempart(Control1000000044; Links)
            {
            }
            systempart(Control1000000045; MyNotes)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Action1000000007)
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
            action(Action1000000016)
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
            action(Action1000000017)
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
            action(Action1000000018)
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

    procedure GetPayPeriod()
    begin
        PayPeriod.SETRANGE(PayPeriod."Close Pay",FALSE);
        IF PayPeriod.FIND('-') THEN
        BEGIN
         PayPeriodtext:=PayPeriod.Name;
         BeginDate:=PayPeriod."Starting Date";
        END;
    end;
}
