report 57013 "Bank Schedule Report"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Payments; Payments)
        {
            RequestFilterFields = "No.";
            column(ChequeNo; Payments."Cheque No")
            {
            }
            column(ChequeDate; Payments."Cheque Date")
            {
            }
            column(CompName2; CompName2)
            {
            }
            dataitem("Imprest Voucher Lines"; "Imprest Voucher Lines")
            {
                DataItemTableView = where("Account Type" = const(Employee), Status = const(Released));
                DataItemLink = No = field("No.");
                column(AccountNo_ImprestVoucherLines; "Imprest Voucher Lines"."Account No.")
                {
                }
                column(AccountName_ImprestVoucherLines; "Imprest Voucher Lines"."Account Name")
                {
                }
                column(Amount_ImprestVoucherLines; "Imprest Voucher Lines".Amount)
                {
                }
                column(No_ImprestVoucherLines; "Imprest Voucher Lines".No)
                {
                }
                column(LineNo_ImprestVoucherLines; "Imprest Voucher Lines"."Line No")
                {
                }
                column(BankAccountNo; BankAccountNo)
                {
                }
                column(BankName; BankName)
                {
                }
                column(BankBranch; BankBranch)
                {
                }
                column(BankBranchCode; BankBranchCode)
                {
                }
                column(Addressee; Addressee)
                {
                }
                column(Bank; Bank)
                {
                }
                column(Loc; Loc)
                {
                }
                column(City; City)
                {
                }
                column(RefTo; RefTo)
                {
                }
                column(Body1; Body1)
                {
                }
                column(Body2; Body2)
                {
                }
                column(Body3; Body3)
                {
                }
                column(DGAppName; DGAppName)
                {
                }
                column(DGAppDesig; DGAppDesig)
                {
                }
                column(FinanceAppName; FinanceAppName)
                {
                }
                column(FinanceAppDesig; FinanceAppDesig)
                {
                }
                column(FileNo; FileNo)
                {
                }
                column(Currency; Currency)
                {
                }
                column(AmountInWords; AmountInWords)
                {
                }
                dataitem(Employee; Employee)
                {
                    DataItemLink = "No." = field("Account No.");
                    column(BankName_Employee; Employee."Bank Name")
                    {
                    }
                    column(BankBranch_Employee; Employee."Bank Branch Name")
                    {
                    }
                    column(BankAccNumber_Employee; Employee."Bank Account Number")
                    {
                    }
                    column(BranchCode_Employee; Employee."Bank Branch")
                    {
                    }
                }

                trigger OnAfterGetRecord()
                begin
                    CompInfo.GET;
                    CompName2:=CompInfo."Name 2";


                    ReportSetup.GET(1);
                    Addressee:= ReportSetup.Addressee;
                    Bank:=ReportSetup."Bank Name";
                    Loc:=ReportSetup.Location;
                    City:=ReportSetup.City;
                    RefTo:=ReportSetup."Reference To";
                    Body1:=ReportSetup."Body Msg 1";
                    Body2:=ReportSetup."Body Msg 2";
                    Body3:=ReportSetup."Body Msg 3";
                    DGAppName:=ReportSetup."DG Approver Name";
                    DGAppDesig:=ReportSetup."DG  Approver Designation";
                    FinanceAppName:=ReportSetup."Finance Approver Name";
                    FinanceAppDesig:=ReportSetup."Finance Approver Designation";
                    FileNo:=ReportSetup."File No";
                    Currency:=ReportSetup.Currency;


                    ////Getting Amount in Words
                    ImpVLines.RESET;
                    ImpVLines.SETRANGE( "Account No.","Imprest Voucher Lines"."Account No.");
                    IF ImpVLines.FINDSET THEN BEGIN
                      ImpVLines.CALCSUMS(Amount);
                      SumAmount:=+ImpVLines.Amount;
                      END;
                      SumAmount2:= ROUND(SumAmount,1,'=');
                      RepCheck.InitTextVariable;
                      RepCheck.FormatNoText(NoText,SumAmount2,ImpVLines."Currency Code");
                      AmountInWords:=NoText[1];
                end;
            }
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/BankScheduleReport.rdlc';
        }
    }

    labels
    {
        Namelb = 'Name';
        AccNolb = 'Account Number';
        Banklb = 'Bank';
        Branchlb = 'Branch';
        Amountlb = 'Amount';
        BranchCodelb = 'Branch Code';
        Referencelb = 'Reference';
    }

    var
        ImpVLines: Record "Imprest Voucher Lines";
        BankAccountNo: Code[100];
        BankName: Text[80];
        BankBranch: Text[80];
        BankBranchCode: Code[100];
        CompInfo: Record "Company Information";
        CompName2: Text[79];
        ReportSetup: Record "Bank Schedule Setup";
        Addressee: Text[100];
        Bank: Text[100];
        Loc: Text[100];
        City: Text[100];
        RefTo: Text[100];
        Body1: Text[100];
        Body2: Text[100];
        Body3: Text[100];
        DGAppName: Text[100];
        DGAppDesig: Text[100];
        FinanceAppName: Text[100];
        FinanceAppDesig: Text[100];
        FileNo: Code[100];
        Currency: Text[10];
        RepCheck: Report Check;
        NoText: array[2] of Text;
        AmountInWords: Text[250];
        Amnt: Decimal;
        SumAmount: Decimal;
        SumAmount2: Decimal;
}
