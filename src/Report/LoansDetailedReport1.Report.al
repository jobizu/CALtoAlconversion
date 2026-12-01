report 69046 "Loans Detailed Report1"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("For Master Roll"; "For Master Roll")
        {
            RequestFilterFields = "Employee Code", PeriodFilter;
            column(PeriodFilter_ForMasterRoll; "For Master Roll".PeriodFilter)
            {
            }
            column(EmployeeCode_ForMasterRoll; "For Master Roll"."Employee Code")
            {
            }
            column(NormalCoopLoan_ForMasterRoll; "For Master Roll"."Normal Co-op Loan")
            {
            }
            column(EmployeeName_ForMasterRoll; "For Master Roll"."Employee Name")
            {
            }
            column(SubsidiaryLoan_ForMasterRoll; "For Master Roll"."Subsidiary Loan")
            {
            }
            column(SchoolFeesCoopLoan_ForMasterRoll; "For Master Roll"."School Fees Co-op Loan")
            {
            }
            column(EmergencyCoopLoan_ForMasterRoll; "For Master Roll"."Emergency Co-op Loan")
            {
            }
            column(InstantLoan_ForMasterRoll; "For Master Roll"."Instant Loan")
            {
            }
            column(reportmonth2; reportmonth2)
            {
            }
            column(reportyear; reportyear)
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
                monthh:= COPYSTR(filterr,STRPOS(filterr,':')+1);
                //message('%1',monthh);

                EVALUATE(reportdate,monthh);
                //Message('%1',reportdate);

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
                //..........................................
            end;

            trigger OnAfterGetRecord()
            begin

                normalc+="For Master Roll"."Normal Co-op Loan";
                subs+="For Master Roll"."Subsidiary Loan";
                sch+="For Master Roll"."School Fees Co-op Loan";
                emer+="For Master Roll"."Emergency Co-op Loan";
                insta+="For Master Roll"."Instant Loan";
                /*
                IF "For Master Roll"."Normal Co-op Loan"=0 THEN BEGIN a:=TRUE; END;
                IF "For Master Roll"."Emergency Co-op Loan"=0 THEN BEGIN b:=TRUE;  END;
                IF "For Master Roll"."School Fees Co-op Loan"<>0 THEN BEGIN c:=TRUE; END;
                IF "For Master Roll"."Subsidiary Loan"=0 THEN BEGIN d:=TRUE;   END;
                IF "For Master Roll"."Instant Loan"<>0 THEN BEGIN e:=TRUE;   END;

                IF (c=FALSE)  THEN
                CurrReport.SKIP
                 */

                IF ((normalc=0) AND (subs=0) AND (sch=0) AND (emer=0) AND (insta=0)) THEN
                CurrReport.SKIP;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/LoansDetailedReport1.rdlc';
        }
    }

    var
        normalc: Decimal;
        subs: Decimal;
        sch: Decimal;
        emer: Decimal;
        insta: Decimal;
        a: Boolean;
        b: Boolean;
        c: Boolean;
        d: Boolean;
        e: Boolean;
        filterr: Text[100];
        monthh: Text[100];
        reportdate: Date;
        reportmonth: Integer;
        reportmonth2: Text[100];
        reportyear: Integer;
}
