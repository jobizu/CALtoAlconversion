report 69047 "Loan Balances"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("For Master Roll"; "For Master Roll")
        {
            DataItemTableView = where(BdInterest = filter(<> 0));
            RequestFilterFields = "Employee Code", "Loan Code", PeriodFilter;
            column(PeriodFilter_ForMasterRoll; "For Master Roll".PeriodFilter)
            {
            }
            column(EmployeeCode_ForMasterRoll; "For Master Roll"."Employee Code")
            {
            }
            column(EmployeeName_ForMasterRoll; "For Master Roll"."Employee Name")
            {
            }
            column(BalCf_ForMasterRoll; "For Master Roll"."Bal Cf")
            {
            }
            column(Balbf_ForMasterRoll; "For Master Roll"."Bal bf")
            {
            }
            column(BalBf; BalBf)
            {
            }
            column(Recovery; Recovery)
            {
            }
            column(Balcf; Balcf)
            {
            }
            column(BdInterest_ForMasterRoll; "For Master Roll".BdInterest)
            {
            }
            column(totaldeducted; totaldeducted)
            {
            }
            column(reportmonth2; reportmonth2)
            {
            }
            column(reportyear; reportyear)
            {
            }
            column(LoanCode; LoanCode)
            {
            }
            column(LoanName; LoanName)
            {
            }
            dataitem("Company Information"; "Company Information")
            {
                column(Name_CompanyInformation; "Company Information".Name)
                {
                }
                column(Picture_CompanyInformation; "Company Information".Picture)
                {
                }

                trigger OnPreDataItem()
                begin
                    //MESSAGE('%1',getfilters);
                end;
            }

            trigger OnPreDataItem()
            begin

                filterr:="For Master Roll".GETFILTERS;
                LoanCode:=COPYSTR(filterr,STRPOS(filterr,':')+23,35);
                Monthh:= COPYSTR(filterr,STRPOS(filterr,':')+2,8);
                //MESSAGE('%1\%2',Monthh,LoanCode);
                EVALUATE(reportdate,Monthh);
                //Message('%1',monthh);
                reportmonth:=DATE2DMY(reportdate,2);
                reportyear:=DATE2DMY(reportdate,3);
                //...........................................
                CASE reportmonth OF
                1: reportmonth2:='January'; 2: reportmonth2:='February'; 3: reportmonth2:='March';
                4: reportmonth2:='April';  5: reportmonth2:='May'; 6: reportmonth2:='June';
                7: reportmonth2:='July';    8: reportmonth2:='August'; 9: reportmonth2:='September';
                10: reportmonth2:='October'; 11: reportmonth2:='November'; 12: reportmonth2:='December';
                ELSE ERROR('The Date you Entered is wrong.\Please Enter a Correct Date.');
                END;
                //...........................................
                //MESSAGE('%1',LoanCode);
                deductionTB.SETFILTER(deductionTB.Code,LoanCode);
                IF deductionTB.FINDFIRST THEN BEGIN
                LoanName:=deductionTB.Description;
                END;
                //...........................................
                //MESSAGE(LoanName);
            end;

            trigger OnAfterGetRecord()
            begin

                 Recovery:="For Master Roll"."Bal bf"-"For Master Roll"."Bal Cf";
                 Balcf:="For Master Roll"."Bal Cf";
                 BalBf:="For Master Roll"."Bal bf";
                 Intr+="For Master Roll".BdInterest;
                 Dedu+=Recovery;
                 totaldeducted:=Recovery-BdInterest;
                 //MESSAGE('%1',totaldeducted);
                // MESSAGE('');
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/LoanBalances.rdlc';
        }
    }

    var
        Recovery: Decimal;
        Balcf: Decimal;
        BalBf: Decimal;
        Intr: Decimal;
        Dedu: Decimal;
        LoanCode: Text[100];
        LoanName: Text[100];
        Monthh: Text[100];
        filterr: Text[100];
        reportdate: Date;
        reportmonth: Integer;
        reportmonth2: Text[50];
        reportyear: Integer;
        deductionTB: Record DeductionsX;
        totaldeducted: Decimal;
}
