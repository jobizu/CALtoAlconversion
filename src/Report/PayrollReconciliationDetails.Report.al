report 69082 "Payroll Reconciliation Details"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(EarningsX; EarningsX)
        {
            PrintOnlyIfDetail = true;
            RequestFilterFields = "Pay Period Filter", "Posting Group Filter";
            column(EarningsX_Code; Code)
            {
            }
            column(EarningsX_Description; Description)
            {
            }
            dataitem(Employee; Employee)
            {
                column(EmployeeNo; Employee."No.")
                {
                }
                column(ThisMonthVal; ThisMonthVal)
                {
                }
                column(EmpName; EmpName)
                {
                }
                column(LastMonthVal; LastMonthVal)
                {
                }
                column(Difference; Difference)
                {
                }
                column(ThisMonth; Thismonth)
                {
                }
                column(LastMonth; Lastmonth)
                {
                }
                column(SerialNo1; SerialNo)
                {
                }

                trigger OnAfterGetRecord()
                begin
                     CompanyInfo.GET;
                    CompanyInfo.CALCFIELDS(Picture);
                      // IF Emp.GET("Assignment Matrix-X"."Employee No") THEN
                      // BEGIN
                       EmpName:=Employee."First Name"+' '+Employee."Middle Name"+' '+Employee."Last Name";

                      // END;
                    ThisMonthVal:=0;
                    LastMonthVal:=0;
                    Difference:=0;

                       Assignmat.RESET;
                       Assignmat.SETRANGE(Assignmat."Employee No",Employee."No.");
                       Assignmat.SETRANGE(Assignmat.Type,Assignmat.Type::Payment);
                       Assignmat.SETRANGE(Assignmat.Code,EarningsX.Code);
                       Assignmat.SETRANGE(Assignmat."Payroll Period",Thismonth);
                       IF PostingGrp<>'' THEN
                       Assignmat.SETRANGE(Assignmat."Posting Group Filter",PostingGrp);
                       IF Assignmat.FINDFIRST THEN
                       ThisMonthVal:=Assignmat.Amount;
                    /*

                       ELSE
                       BEGIN
                       Assignmat.RESET;
                       Assignmat.SETRANGE(Assignmat."Employee No","Assignment Matrix-X"."Employee No");
                       Assignmat.SETRANGE(Assignmat.Type,"Assignment Matrix-X".Type);
                       Assignmat.SETRANGE(Assignmat.Code,"Assignment Matrix-X".Code);
                       Assignmat.SETRANGE(Assignmat."Payroll Period",Lastmonth);
                       IF Assignmat.FIND('+') THEN
                       LastMonthVal:=Assignmat.Amount;

                       END;

                    */
                       Assignmat.RESET;
                       Assignmat.SETRANGE(Assignmat."Employee No",Employee."No.");
                       Assignmat.SETRANGE(Assignmat.Type,Assignmat.Type::Payment);
                       Assignmat.SETRANGE(Assignmat.Code,EarningsX.Code);
                       Assignmat.SETRANGE(Assignmat."Payroll Period",Lastmonth);
                       IF PostingGrp<>'' THEN
                       Assignmat.SETRANGE(Assignmat."Posting Group Filter",PostingGrp);
                       IF Assignmat.FINDFIRST  THEN
                       LastMonthVal:=Assignmat.Amount;

                    Difference:=ThisMonthVal-LastMonthVal;
                    IF  Difference=0 THEN
                    CurrReport.SKIP;
                    SerialNo:=SerialNo+1;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                SerialNo:=0;
            end;
        }
        dataitem(DeductionsX; DeductionsX)
        {
            PrintOnlyIfDetail = true;
            column(DeductionsX_Code; Code)
            {
            }
            column(DeductionsX_Description; Description)
            {
            }
            dataitem(Employee1; Employee)
            {
                column(EmployeeNo1; Employee1."No.")
                {
                }
                column(ThisMonthVal1; ThisMonthVal)
                {
                }
                column(EmpName1; EmpName)
                {
                }
                column(LastMonthVal1; LastMonthVal)
                {
                }
                column(Difference1; Difference)
                {
                }
                column(ThisMonth1; Thismonth)
                {
                }
                column(LastMonth1; Lastmonth)
                {
                }
                column(SerialNo2; SerialNo2)
                {
                }

                trigger OnAfterGetRecord()
                begin

                       EmpName:=Employee1."First Name"+' '+Employee1."Middle Name"+' '+Employee1."Last Name";

                      // END;
                    ThisMonthVal:=0;
                    LastMonthVal:=0;
                    Difference:=0;

                       Assignmat.RESET;
                       Assignmat.SETRANGE(Assignmat."Employee No",Employee1."No.");
                       Assignmat.SETRANGE(Assignmat.Type,Assignmat.Type::Deduction);
                       Assignmat.SETRANGE(Assignmat.Code,DeductionsX.Code);
                       Assignmat.SETRANGE(Assignmat."Payroll Period",Thismonth);
                       IF PostingGrp<>'' THEN
                       Assignmat.SETRANGE(Assignmat."Posting Group Filter",PostingGrp);
                       IF Assignmat.FIND('-') THEN
                       ThisMonthVal:=Assignmat.Amount;
                    /*

                       ELSE
                       BEGIN
                       Assignmat.RESET;
                       Assignmat.SETRANGE(Assignmat."Employee No","Assignment Matrix-X"."Employee No");
                       Assignmat.SETRANGE(Assignmat.Type,"Assignment Matrix-X".Type);
                       Assignmat.SETRANGE(Assignmat.Code,"Assignment Matrix-X".Code);
                       Assignmat.SETRANGE(Assignmat."Payroll Period",Lastmonth);
                       IF Assignmat.FIND('+') THEN
                       LastMonthVal:=Assignmat.Amount;

                       END;

                    */
                       Assignmat.RESET;
                       Assignmat.SETRANGE(Assignmat."Employee No",Employee1."No.");
                       Assignmat.SETRANGE(Assignmat.Type,Assignmat.Type::Deduction);
                       Assignmat.SETRANGE(Assignmat.Code,DeductionsX.Code);
                       Assignmat.SETRANGE(Assignmat."Payroll Period",Lastmonth);
                       IF PostingGrp<>'' THEN
                       Assignmat.SETRANGE(Assignmat."Posting Group Filter",PostingGrp);
                       IF Assignmat.FIND('-') THEN
                       LastMonthVal:=Assignmat.Amount;

                    Difference:=ThisMonthVal-LastMonthVal;

                    IF  Difference=0 THEN
                    CurrReport.SKIP;
                    SerialNo2:=SerialNo2+1;
                end;
            }

            trigger OnPreDataItem()
            begin
                //SerialNo:=0;
            end;

            trigger OnAfterGetRecord()
            begin
                SerialNo2:=0;
            end;

            trigger OnPostDataItem()
            begin
                //SerialNo:=0;
            end;
        }
        dataitem(Employee2; Employee)
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "Pay Period Filter", "No.", "Posting Group", Status;
            column(EmployeeNo2; Employee2."No.")
            {
            }
            column(NetPayThisMonth; NetPayThisMonth)
            {
            }
            column(EmpName2; EmpName)
            {
            }
            column(NetPayLastMonth; NetPayLastMonth)
            {
            }
            column(Difference2; Difference)
            {
            }
            column(ThisMonth2; Thismonth)
            {
            }
            column(LastMonth2; Lastmonth)
            {
            }
            column(SerialNo3; SerialNo3)
            {
            }
            dataitem(PageLoop; Integer)
            {
                DataItemTableView = sorting(Number) where(Number = const(1));
                column(CompanyInfoName; CompanyInfo.Name)
                {
                }
                column(CompanyInfoAddress; CompanyInfo.Address)
                {
                }
                column(CompanyInfoPicture; CompanyInfo.Picture)
                {
                }
                column(CompanyInfoAddress2; CompanyInfo."Address 2")
                {
                }
                column(CompanyInfoPhoneNo; CompanyInfo."Phone No.")
                {
                }
                column(CompanyInfoFaxNo; CompanyInfo."Fax No.")
                {
                }
                column(CompanyInfoVATRegNo; CompanyInfo."VAT Registration No.")
                {
                }
                column(CompanyInfoGiroNo; CompanyInfo."Giro No.")
                {
                }
                column(CompanyInfoBankName; CompanyInfo."Bank Name")
                {
                }
                column(CompanyInfoBankAccNo; CompanyInfo."Bank Account No.")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                 EmpName:=Employee2."First Name"+' '+Employee2."Middle Name"+' '+Employee2."Last Name";

                NetPayThisMonth:=0;
                NetPayLastMonth:=0;
                Difference:=0;

                Employee2.SETRANGE(Employee2."Pay Period Filter",Thismonth);
                Employee2.CALCFIELDS(Employee2."Total Allowances1",Employee2."Total Deductions",Employee2."Total Statutory");

                NetPayThisMonth:=Employee2."Total Allowances1"+Employee2."Total Deductions";


                Employee2.SETRANGE(Employee2."Pay Period Filter",Lastmonth);
                Employee2.CALCFIELDS(Employee2."Total Allowances1",Employee2."Total Deductions",Employee2."Total Statutory");

                NetPayLastMonth:=Employee2."Total Allowances1"+Employee2."Total Deductions";

                Difference:=NetPayThisMonth-NetPayLastMonth;

                IF  Difference=0 THEN
                CurrReport.SKIP;
                 SerialNo3:=SerialNo3+1;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/PayrollReconciliationDetails.rdlc';
        }
    }

    var
        EmpName: Text[230];
        Emp: Record Employee;
        Assignmat: Record "Assignment Matrix-X";
        Thismonth: Date;
        Lastmonth: Date;
        LastMonthVal: Decimal;
        Difference: Decimal;
        PostingGrp: Code[100];
        ThisMonthVal: Decimal;
        Thismonth1: Date;
        Lastmonth1: Date;
        LastMonthVal1: Decimal;
        Difference1: Decimal;
        ThisMonthVal1: Decimal;
        EmpName1: Text;
        NetPayThisMonth: Decimal;
        NetPayLastMonth: Decimal;
        CompanyInfo: Record "Company Information";
        SerialNo: Integer;
        SerialNo2: Integer;
        SerialNo3: Integer;

    trigger OnPreReport()
    begin

         Thismonth:=EarningsX.GETRANGEMIN(EarningsX."Pay Period Filter");
         Lastmonth:=CALCDATE('-1M',Thismonth);
         CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(Picture);
    end;
}
