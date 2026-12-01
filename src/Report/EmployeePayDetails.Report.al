report 89030 "Employee Pay Details"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Employee; Employee)
        {
            RequestFilterFields = "No.", "Pay Period Filter";
            CalcFields = "Total Allowances", "Total Deductions", "Bank Name", "Bank Branch Name";
            column(No_Employee; Employee."No.")
            {
            }
            column(Name_Employee; Employee."First Name"+' '+Employee."Middle Name"+' '+Employee."Last Name")
            {
            }
            column(EmployeesBank_Employee; Employee."Employee's Bank")
            {
            }
            column(BankBranch_Employee; Employee."Bank Branch")
            {
            }
            column(BankName_Employee; Employee."Bank Name")
            {
            }
            column(BankBranchName_Employee; Employee."Bank Branch Name")
            {
            }
            column(BankAccountNumber_Employee; Employee."Bank Account Number")
            {
            }
            column(NetPay; ABS(Employee."Total Allowances")-ABS(Employee."Total Deductions"))
            {
            }
            column(CompanyInfoName; CompInfo.Name)
            {
            }
            column(CompanyInfoPicture; CompInfo.Picture)
            {
            }
            column(DateSpecified; DateSpecified)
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
            dataitem("Company Information"; "Company Information")
            {
                column(BankName_CompanyInformation; "Company Information"."Bank Name")
                {
                }
                column(BankBranchNo_CompanyInformation; "Company Information"."Bank Branch No.")
                {
                }
                column(BankAccountNo_CompanyInformation; "Company Information"."Bank Account No.")
                {
                }
                column(Int; Int)
                {
                }
                column(Counter; Counter)
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                CALCFIELDS("Total Allowances","Total Deductions");
                IF ABS("Total Allowances")-ABS("Total Deductions")=0 THEN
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

                  Counter:=Counter+1;
                 IF Counter >1 THEN
                  CLEAR(CompInfo.Picture);
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/EmployeePayDetails.rdlc';
        }
    }

    labels
    {
        ReportName = 'STAFF SALARY PAY DETAIL';
    }

    var
        CompInfo: Record "Company Information";
        DateSpecified: Date;
        Counter: Integer;
        ApprovalEntries: Record "Approval Entry";
        Approver: array[10] of Code[20];
        ApproverDate: array[10] of DateTime;
        UserSetup: Record "User Setup";
        UserSetup1: Record "User Setup";
        UserSetup2: Record "User Setup";
        UserSetup3: Record "User Setup";
        i: Integer;
        UserSetup4: Record "User Setup";
        Int: Integer;

    trigger OnInitReport()
    begin
        Counter:=0;
    end;

    trigger OnPreReport()
    begin
        DateSpecified:=Employee.GETRANGEMIN("Pay Period Filter");
        CompInfo.GET;
        CompInfo.CALCFIELDS(Picture);
        Counter:=0;
    end;
}
