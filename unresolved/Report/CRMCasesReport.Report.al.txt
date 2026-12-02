report 69300 "CRM Cases Report"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("HR Job Requirements"; "HR Job Requirements")
        {
            PrintOnlyIfDetail = false;
            RequestFilterFields = "Job Id", "Qualification Code", Field4, Field28, Field21;
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY,0,4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(Company_Name; Company.Name)
            {
            }
            column(Company_Address; Company.Address)
            {
            }
            column(Company_Address_2; Company."Address 2")
            {
            }
            column(Company_Phone_No; Company."Phone No.")
            {
            }
            column(Company_Fax_No; Company."Fax No.")
            {
            }
            column(Company_Picture; Company.Picture)
            {
            }
            column(Company_Email; Company."E-Mail")
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(USERID; USERID)
            {
            }
            column(VarCount; VarCount)
            {
            }
            column(CallerRefferedTo_CasesManagement; "HR Job Requirements"."Caller Reffered To")
            {
            }
            column(CaseNumber_CasesManagement; "HR Job Requirements"."Job Id")
            {
            }
            column(DateofComplaint_CasesManagement; FORMAT("HR Job Requirements"."Qualification Code"))
            {
            }
            column(Typeofcases_CasesManagement; "HR Job Requirements"."Type of cases")
            {
            }
            column(RecommendedAction_CasesManagement; "HR Job Requirements"."Recommended Action")
            {
            }
            column(CaseDescription_CasesManagement; "HR Job Requirements".Priority)
            {
            }
            column(Status_CasesManagement; "HR Job Requirements".Status)
            {
            }
            column(ModeofLodgingtheComplaint_CasesManagement; "HR Job Requirements"."Mode of Lodging the Complaint")
            {
            }
            column(MemberNo_CasesManagement; "HR Job Requirements"."Member No")
            {
            }
            column(MemberName_CasesManagement; "HR Job Requirements"."Member Name")
            {
            }
            column(Description_CasesManagement; "HR Job Requirements".Description)
            {
            }
            column(IDNo_CasesManagement; "HR Job Requirements"."ID No")
            {
            }
            column(Gender_CasesManagement; "HR Job Requirements".Gender)
            {
            }
            column(DateResolved_CasesManagement; FORMAT("HR Job Requirements"."Date Resolved"))
            {
            }
            column(DateofEscalation_CasesManagement; "HR Job Requirements"."Date of Escalation")
            {
            }

            trigger OnAfterGetRecord()
            begin
                VarCount:=VarCount+1;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/CRMCasesReport.rdlc';
        }
    }

    var
        Company: Record "Company Information";
        ClosingBalPreviousDay: Decimal;
        TotalDeposits: Decimal;
        TotalWithdrawals: Decimal;
        ClosingBalToday: Decimal;
        GLAccountNo: Code[20];
        VendorPostingGroups: Record "Vendor Posting Group";
        StartDate: Date;
        PreviousDay: Date;
        CurrDate: Date;
        GLAccounts: Record "G/L Account";
        CurrDateFilter: Text;
        PrevDateFilter: Text;
        GLEntry: Record "G/L Entry";
        ASAT: Date;
        TransactedAccounts: Integer;
        GLEntries: Record "G/L Entry";
        VarDepositLimit: Decimal;
        VarWithdrawalLimit: Decimal;
        VarCurrAccountBal: Decimal;
        VarAccountName: Code[50];
        VarAccountType: Code[20];
        ObjVendor: Record Vendor;
        VarDepositCriteriaTrue: Boolean;
        VarWithdrawalCriteriaTrue: Boolean;
        ObjVendorLedg: Record "Vendor Ledger Entry";
        VarDepCount: Integer;
        VarWithCount: Integer;
        VarCount: Integer;

    trigger OnInitReport()
    begin
        Company.GET();
        Company.CALCFIELDS(Company.Picture);
    end;
}
