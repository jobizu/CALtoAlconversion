report 69015 "New Employees"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Employee; Employee)
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "Pay Period Filter";
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY,0,4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(USERID; USERID)
            {
            }
            column(STRSUBSTNO__PERIOD___1__UPPERCASE_FORMAT_Thismonth_0___month_text___year4_____; STRSUBSTNO('PERIOD: %1',UPPERCASE(FORMAT(Thismonth,0,'<month text> <year4>'))))
            {
            }
            column(Employee__No__; "No.")
            {
            }
            column(First_Name_______Middle_Name________Last_Name_; "First Name"+' '+"Middle Name"+ ' '+"Last Name")
            {
            }
            column(Counter; Counter)
            {
            }
            column(NEW_EMPLOYEESCaption; NEW_EMPLOYEESCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Employee__No__Caption; FIELDCAPTION("No."))
            {
            }
            column(NameCaption; NameCaptionLbl)
            {
            }

            trigger OnAfterGetRecord()
            begin
                /*
                FoundThismonth:=FALSE;
                FoundLastmonth:=FALSE;

                AssignMat.RESET;
                AssignMat.SETRANGE(AssignMat."Employee No",Employee."No.");
                AssignMat.SETRANGE(AssignMat."Payroll Period",Thismonth);
                IF AssignMat.FIND('+') THEN
                FoundThismonth:=TRUE;


                AssignMat.RESET;
                AssignMat.SETRANGE(AssignMat."Employee No",Employee."No.");
                AssignMat.SETRANGE(AssignMat."Payroll Period",LastMonth);
                IF AssignMat.FIND('+') THEN
                FoundLastmonth:=TRUE;

                IF FoundThismonth AND FoundLastmonth THEN
                CurrReport.SKIP;

                IF NOT FoundThismonth AND NOT FoundLastmonth THEN
                CurrReport.SKIP;


                IF FoundLastmonth AND NOT FoundThismonth THEN
                CurrReport.SKIP;
                 */

                Employee.CALCFIELDS(Employee."Total Allowances",Employee."Total Deductions",Employee."Total Allowances1");
                NetPayThisMonth:=Employee."Total Allowances1"+Employee."Total Deductions";
                Employee.RESET;
                Employee.SETRANGE(Employee."Pay Period Filter",LastMonth);
                Employee.CALCFIELDS(Employee."Total Allowances",Employee."Total Deductions",Employee."Total Allowances1");
                NetPayLastMonth:=Employee."Total Allowances1"+Employee."Total Deductions";


                IF ((NetPayThisMonth>0) AND (NetPayLastMonth=0)) THEN
                NetPayThisMonth:=Employee."Total Allowances1"+Employee."Total Deductions"
                ELSE
                CurrReport.SKIP;

                Counter:=Counter+1;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/NewEmployees.rdlc';
        }
    }

    var
        AssignMat: Record "Assignment Matrix-X";
        LastMonth: Date;
        Thismonth: Date;
        FoundThismonth: Boolean;
        FoundLastmonth: Boolean;
        Counter: Integer;
        NetPayThisMonth: Decimal;
        NetPayLastMonth: Decimal;
        NEW_EMPLOYEESCaptionLbl: Label 'NEW EMPLOYEES';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        NameCaptionLbl: Label 'Name';

    trigger OnPreReport()
    begin
        Thismonth:=Employee.GETRANGEMIN(Employee."Pay Period Filter");
        LastMonth:=CALCDATE('-1M',Thismonth);
    end;
}
