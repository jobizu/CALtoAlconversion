report 69099 "Accrue Leave"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Employee; Employee)
        {
            DataItemTableView = sorting("No.") order(ascending) where(Status = const(Active));
            RequestFilterFields = "No.";
            column(No_Employee; Employee."No.")
            {
            }
            column(FirstName_Employee; Employee."First Name")
            {
            }
            column(MiddleName_Employee; Employee."Middle Name")
            {
            }
            column(LastName_Employee; Employee."Last Name")
            {
            }

            trigger OnAfterGetRecord()
            begin


                PayrollPeriod.GET(StartDate);
                StartDate2:=CALCDATE('CD+1M',PayrollPeriod."Starting Date");
                //MESSAGE('%1',StartDate2);
                EndDate:=CALCDATE('CD-1D',StartDate2);
                //MESSAGE('%1',EndDate);

                //IF Employee."Employment Date"<>0D THEN BEGIN

                //YearsOfService:=(EndDate-Employee."Employment Date")/365;
                //MESSAGE('%1',YearsOfService);
                YR:=DATE2DMY(PayrollPeriod."Starting Date",3);
                //if
                HRSETUP.GET;
                //Emp.RESET;
                //Emp.SETRANGE(Emp.Status,Emp.Status::Active);
                //Emp.SETRANGE(Emp.Rank,Emp.Rank::ADMIN);
                //IF Emp.FIND('-') THEN BEGIN
                //REPEAT
                EmpLeave.INIT;
                EmpLeave."Employee No":=Employee."No.";
                EmpLeave.VALIDATE("Employee No");
                EmpLeave."Leave Code":='ANNUAL';
                EmpLeave."Posting  Date":=EndDate;
                /*
                IF YearsOfService<10 THEN
                EmpLeave."No. Of Days":=HRSETUP."HR E-mail Address"/12;
                IF ((YearsOfService>=10) AND (YearsOfService<15)) THEN
                EmpLeave."No. Of Days":=HRSETUP."Annual Leave Days 10Y To 14Y"/12;
                IF YearsOfService>=15 THEN
                */

                EmpLeave."No. Of Days":=HRSETUP."Annual Leave Days"/12;



                EmpLeave.Description:='Accrued leave '+PayrollPeriod.Name+' '+FORMAT(YR);
                EmpLeave."Adjustment Type":=EmpLeave."Adjustment Type"::"Positive Adjustment";
                EmpLeave.INSERT;
                //UNTIL Emp.NEXT=0;
                //END;


                //END;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group(Control1000000001)
                {
                    Caption = 'Options';
                    field("Month Start Date"; StartDate)
                    {
                        Caption = 'Month Start Date';
                        TableRelation = "Payroll PeriodX"."Starting Date";
                    }
                }
            }
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/AccrueLeave.rdlc';
        }
    }

    var
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        EndDate: Date;
        StartDate2: Date;
        Emp: Record Employee;
        EmpLeave: Record "Employee Leaves";
        HRSETUP: Record "Human Resources Setup";
        StartDate: Date;
        PayrollPeriod: Record "Payroll PeriodX";
        YearsOfService: Decimal;
        YR: Integer;
}
