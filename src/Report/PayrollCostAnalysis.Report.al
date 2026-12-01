report 69056 "Payroll Cost Analysis"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(EarningsX; EarningsX)
        {
            DataItemTableView = sorting(Code) where("Non-Cash Benefit" = const(false));
            column(CompName; CompInfo.Name)
            {
            }
            column(Address; CompInfo.Address)
            {
            }
            column(Address2; CompInfo."Address 2")
            {
            }
            column(City; CompInfo.City)
            {
            }
            column(PhoneNum; CompInfo."Phone No.")
            {
            }
            column(Logo; CompInfo.Picture)
            {
            }
            column(Code_EarningsX; EarningsX.Code)
            {
            }
            column(Description_EarningsX; EarningsX.Description)
            {
            }
            column(DateSpecified; DateSpecified)
            {
            }
            column(DateSpecified2; DateSpecified2)
            {
            }
            column(CompanyInfoName; CompInfo.Name)
            {
            }
            column(CompanyInfoPicture; CompInfo.Picture)
            {
            }
            column(EarningsX_TotalAmount; EarningsX."Total Amount")
            {
            }
            column(EarningsRec_TotalAmount; EarningsRec."Total Amount")
            {
            }
            column(NoofEntries_EarningsX; EarningsX."No of Entries")
            {
            }
            column(NoofEntries_EarningsRec; EarningsRec."No of Entries")
            {
            }
            column(BasicSalaryCode_EarningsX; EarningsX."Basic Salary Code")
            {
            }
            column(PreparedBy; Approver[1])
            {
            }
            column(DatePrepared; ApproverDate[1])
            {
            }
            column(PreparedBy_Signature; UserSetup1.Picture)
            {
            }
            column(CheckedBy; Approver[2])
            {
            }
            column(DateChecked; ApproverDate[2])
            {
            }
            column(CheckedBy_Signature; UserSetup2.Picture)
            {
            }
            column(AuthorizedBy; Approver[3])
            {
            }
            column(DateAuthorized; ApproverDate[3])
            {
            }
            column(AuthorizedBy_Signature; UserSetup2.Picture)
            {
            }
            column(AuditedBy; Approver[4])
            {
            }
            column(DateAudited; ApproverDate[4])
            {
            }
            column(AuditedBy_Signature; UserSetup3.Picture)
            {
            }
            column(ApprovedBy; Approver[5])
            {
            }
            column(DateApproved; ApproverDate[5])
            {
            }
            column(ApprovedBy_Signature; UserSetup4.Picture)
            {
            }

            trigger OnAfterGetRecord()
            begin
                EarningsRec.COPY(EarningsX);
                EarningsRec.SETRANGE("Pay Period Filter",DateSpecified2);
                EarningsRec.CALCFIELDS("Total Amount","No of Entries");
                EarningsX.SETRANGE("Pay Period Filter",DateSpecified);
                EarningsX.CALCFIELDS("Total Amount","No of Entries");

                IF (EarningsRec."Total Amount"=0) AND (EarningsX."Total Amount"=0) THEN
                  CurrReport.SKIP;

                //Approvals
                ApprovalEntries.RESET;
                ApprovalEntries.SETRANGE("Table ID",69000);
                ApprovalEntries.SETRANGE("Document No.",FORMAT(DateSpecified));
                ApprovalEntries.SETRANGE(Status,ApprovalEntries.Status::Approved);
                IF ApprovalEntries.FIND('-') THEN BEGIN
                   i:=0;
                 REPEAT
                 i:=i+1;
                IF i=1 THEN BEGIN
                Approver[1]:=ApprovalEntries."Sender ID";
                ApproverDate[1]:=ApprovalEntries."Date-Time Sent for Approval";
                 IF UserSetup.GET(Approver[1]) THEN
                    UserSetup.CALCFIELDS(Picture);

                Approver[2]:=ApprovalEntries."Approver ID";
                ApproverDate[2]:=ApprovalEntries."Last Date-Time Modified";
                 IF UserSetup1.GET(Approver[2]) THEN
                    UserSetup1.CALCFIELDS(Picture);
                END;
                IF i=2 THEN
                BEGIN
                Approver[3]:=ApprovalEntries."Approver ID";
                ApproverDate[3]:=ApprovalEntries."Last Date-Time Modified";
                 IF UserSetup2.GET(Approver[3]) THEN
                    UserSetup2.CALCFIELDS(Picture);
                END;
                IF i=3 THEN
                BEGIN
                Approver[4]:=ApprovalEntries."Approver ID";
                ApproverDate[4]:=ApprovalEntries."Last Date-Time Modified";
                 IF UserSetup3.GET(Approver[4]) THEN
                    UserSetup3.CALCFIELDS(Picture);
                END;
                IF i=4 THEN
                BEGIN
                Approver[5]:=ApprovalEntries."Approver ID";
                ApproverDate[5]:=ApprovalEntries."Last Date-Time Modified";
                 IF UserSetup4.GET(Approver[5]) THEN
                    UserSetup4.CALCFIELDS(Picture);
                END;
                UNTIL
                ApprovalEntries.NEXT=0;

                END;
            end;
        }
        dataitem(DeductionsX; DeductionsX)
        {
            DataItemTableView = sorting(Code);
            column(Code_DeductionsX; DeductionsX.Code)
            {
            }
            column(Description_DeductionsX; DeductionsX.Description)
            {
            }
            column(TotalAmount_DeductionsX; DeductionsX."Total Amount")
            {
            }
            column(TotalAmount_DeductionsRec; DeductionsRec."Total Amount")
            {
            }
            column(NoofEntries_DeductionsX; DeductionsX."No of Entries")
            {
            }
            column(NoofEntries_DeductionsRec; DeductionsRec."No of Entries")
            {
            }
            column(PensionScheme_DeductionsX; DeductionsX."Pension Scheme")
            {
            }
            column(TotalAmountEmployer_DeductionsX; ABS(DeductionsX."Total Amount Employer"))
            {
            }
            column(TotalAmountEmployer_DeductionsRec; ABS(DeductionsRec."Total Amount Employer"))
            {
            }
            column(Statutory_DeductionsX; DeductionsX.Statutory)
            {
            }

            trigger OnAfterGetRecord()
            begin
                DeductionsRec.COPY(DeductionsX);
                DeductionsRec.SETRANGE("Pay Period Filter",DateSpecified2);
                DeductionsRec.CALCFIELDS("Total Amount","No of Entries","Total Amount Employer");
                DeductionsX.SETRANGE("Pay Period Filter",DateSpecified);
                DeductionsX.CALCFIELDS("Total Amount","No of Entries","Total Amount Employer");

                IF (DeductionsRec."Total Amount"=0) AND (DeductionsX."Total Amount"=0) THEN
                  CurrReport.SKIP;
            end;
        }
        dataitem(Employee; Employee)
        {
            column(NetPay; TotalNetPay[1])
            {
            }
            column(NetPay2; TotalNetPay[2])
            {
            }
            column(TotalEmployees; TotalEmployees[1])
            {
            }
            column(TotalEmployees2; TotalEmployees[2])
            {
            }

            trigger OnPreDataItem()
            begin
                CLEAR(TotalEmployees);
            end;

            trigger OnAfterGetRecord()
            begin
                CLEAR(NetPay);
                EmpRec.COPY(Employee);
                Employee.SETRANGE("Pay Period Filter",DateSpecified);
                Employee.CALCFIELDS("Total Allowances","Total Deductions");
                EmpRec.SETRANGE("Pay Period Filter",DateSpecified2);
                EmpRec.CALCFIELDS("Total Allowances","Total Deductions");
                NetPay[1]:=Employee."Total Allowances"+Employee."Total Deductions";
                NetPay[2]:=EmpRec."Total Allowances"+EmpRec."Total Deductions";
                IF NetPay[1]<>0 THEN
                 TotalEmployees[1]:=TotalEmployees[1]+1;
                IF NetPay[2]<>0 THEN
                 TotalEmployees[2]:=TotalEmployees[2]+1;
                TotalNetPay[1]:=TotalNetPay[1]+NetPay[1];
                TotalNetPay[2]:=TotalNetPay[2]+NetPay[2];
            end;
        }
        dataitem("Payroll Pay Mode"; "Payroll Pay Mode")
        {
            column(Code_PayrollPayMode; "Payroll Pay Mode".Code)
            {
            }
            column(Description_PayrollPayMode; "Payroll Pay Mode".Description)
            {
            }
            column(NetPay_PayrollPayMode; "Payroll Pay Mode"."Total Earnings"-"Payroll Pay Mode"."Total Deductions")
            {
            }
            column(NetPay_PayrollPayRec; PayModeRec."Total Earnings"-PayModeRec."Total Deductions")
            {
            }
            column(TotalDeductions_PayrollPayMode; "Payroll Pay Mode"."Total Deductions")
            {
            }
            column(TotalDeductions_PayModeRec; PayModeRec."Total Deductions")
            {
            }
            column(Counter; Counter)
            {
            }
            column(Counter2; Counter2)
            {
            }

            trigger OnAfterGetRecord()
            begin
                PayModeRec.COPY("Payroll Pay Mode");
                "Payroll Pay Mode".SETRANGE("Pay Period Filter",DateSpecified);
                "Payroll Pay Mode".CALCFIELDS("Total Earnings","Total Deductions");
                PayModeRec.SETRANGE("Pay Period Filter",DateSpecified2);
                PayModeRec.CALCFIELDS("Total Earnings","Total Deductions");

                Counter:=0;
                EarningRec.RESET;
                EarningRec.SETRANGE("Pay Mode Filter","Payroll Pay Mode".Code);
                EarningRec.SETRANGE("Pay Period Filter",DateSpecified);
                 IF EarningRec.FIND('-') THEN
                   REPEAT
                    EarningRec.CALCFIELDS("No of Entries");
                    IF EarningRec."No of Entries"<>0 THEN
                      BEGIN
                       IF EarningRec."No of Entries">Counter THEN
                          Counter:=EarningRec."No of Entries";
                      END;
                   UNTIL
                    EarningRec.NEXT=0;

                Counter2:=0;
                EarningRec.RESET;
                EarningRec.SETRANGE("Pay Mode Filter","Payroll Pay Mode".Code);
                EarningRec.SETRANGE("Pay Period Filter",DateSpecified2);
                 IF EarningRec.FIND('-') THEN
                   REPEAT
                    EarningRec.CALCFIELDS("No of Entries");
                    IF EarningRec."No of Entries"<>0 THEN
                     BEGIN
                      IF EarningRec."No of Entries">Counter2 THEN
                          Counter2:=EarningRec."No of Entries";
                     END;
                   UNTIL
                    EarningRec.NEXT=0;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group(Control1000000000)
                {
                    field("Period 1"; DateSpecified)
                    {
                        TableRelation = "Payroll PeriodX";
                    }
                    field("Period 2"; DateSpecified2)
                    {
                        TableRelation = "Payroll PeriodX";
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
            LayoutFile = './src/Report/Layouts/PayrollCostAnalysis.rdlc';
        }
    }

    labels
    {
        PayrollAnalysis = 'Employee Payroll Analysis';
    }

    var
        CompInfo: Record "Company Information";
        DateSpecified: Date;
        DateSpecified2: Date;
        EarningsRec: Record EarningsX;
        DeductionsRec: Record DeductionsX;
        PayModeRec: Record "Payroll Pay Mode";
        EmpRec: Record Employee;
        Counter: Integer;
        Counter2: Integer;
        EarningRec: Record EarningsX;
        ApprovalEntries: Record "Approval Entry";
        Approver: array[10] of Code[20];
        ApproverDate: array[10] of DateTime;
        UserSetup: Record "User Setup";
        UserSetup1: Record "User Setup";
        UserSetup2: Record "User Setup";
        UserSetup3: Record "User Setup";
        i: Integer;
        UserSetup4: Record "User Setup";
        NetPay: array[2] of Decimal;
        TotalEmployees: array[2] of Integer;
        TotalNetPay: array[2] of Decimal;

    procedure GetDateFilters(StartDate: Date; EndDate: Date)
    begin
        DateSpecified:=StartDate;
        DateSpecified2:=EndDate;
    end;

    trigger OnPreReport()
    begin
        CompInfo.GET;
        CompInfo.CALCFIELDS(Picture);
    end;
}
