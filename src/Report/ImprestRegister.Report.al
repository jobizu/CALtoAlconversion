report 57017 "Imprest Register"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Payments; Payments)
        {
            DataItemTableView = where("Payment Type" = const(Surrender), Posted = const(true), "Archive Document" = const(false));
            RequestFilterFields = Date;
            column(CIName; CompanyInformation.Name)
            {
            }
            column(CIAddress; CompanyInformation.Address)
            {
            }
            column(CIAddress2; CompanyInformation."Address 2")
            {
            }
            column(CIPic; CompanyInformation.Picture)
            {
            }
            column(No_Payments; Payments."No.")
            {
            }
            column(Date_Payments; FORMAT(Payments.Date))
            {
            }
            column(Payee_Payments; Payments.Payee)
            {
            }
            column(Onbehalfof_Payments; Payments."On behalf of")
            {
            }
            column(TotalAmount_Payments; Payments."Total Amount")
            {
            }
            column(PaymentType_Payments; Payments."Payment Type")
            {
            }
            column(AccountNo_Payments; Payments."Account No.")
            {
            }
            column(AccountName_Payments; Payments."Account Name")
            {
            }
            column(ImprestAmount_Payments; Payments."Imprest Amount")
            {
            }
            column(AppliesToDocNo_Payments; Payments."Applies- To Doc No.")
            {
            }
            column(SurrenderStatus_Payments; Payments."Surrender Status")
            {
            }
            column(PaymentNarration_Payments; Payments."Payment Narration")
            {
            }
            column(ActualAmountSpent_Payments; Payments."Actual Amount Spent")
            {
            }
            column(ImprestMemoNo_Payments; Payments."Imprest Memo No")
            {
            }
            column(CurrencyCode_Payments; Payments."Currency Code")
            {
            }
            column(RemainingAmount_Payments; Payments."Remaining Amount")
            {
            }
            column(DeptName; DeptName)
            {
            }
            column(NoOfDaysOutstanding; NoOfDaysOutstanding)
            {
            }
            column(ImprestDueDate; FORMAT(ImprestDueDate))
            {
            }
            column(SNumber; SNumber)
            {
            }
            column(WarrantVoucherNo; WarrantVoucherNo)
            {
            }
            column(WarrantVoucherDate; FORMAT(WarrantVoucherDate))
            {
            }
            column(PostedDate_Payments; FORMAT(Payments."Posted Date"))
            {
            }
            column(CurrencyCode; CurrencyCode)
            {
            }
            column(ImprestSurrenderNo; ImprestSurrenderNo)
            {
            }
            column(SurrenderSentforapp; SurrenderSentforapp)
            {
            }

            trigger OnAfterGetRecord()
            begin
                SNumber:=0;
                Payments.CALCFIELDS("Cash Receipt Amount");

                Employee.RESET;
                Employee.SETRANGE(Employee."No.",Payments."Account No.");
                IF Employee.FINDSET THEN BEGIN
                  Employee.CALCFIELDS("Department Name");
                  DeptName:=Employee."Department Name";
                  END;

                /*Payments.RESET;
                Payments.SETRANGE(Payments."No.",Payments."No.");
                //Payments.SETRANGE(Payments."Payment Type",Payments."Payment Type"::Surrender);
                //Payments.SETRANGE(Payments.Posted,TRUE);
                IF Payments.FINDSET THEN BEGIN
                  SNumber:=SNumber;
                  END;
                  SNumber:=SNumber+1;*/



                ImprestMemo.RESET;
                ImprestMemo.SETRANGE(ImprestMemo."Archive Document",FALSE);
                ImprestMemo.SETRANGE(ImprestMemo.Posted,TRUE);
                ImprestMemo.SETRANGE(ImprestMemo."No.",Payments."Imprest Memo No");
                //IF ImprestMemo."Return Date"<>0D THEN BEGIN
                IF ImprestMemo.FINDSET THEN BEGIN
                //Warrant Voucher No
                PaymentsHeader.RESET;
                PaymentsHeader.SETRANGE(PaymentsHeader."Payment Type",PaymentsHeader."Payment Type"::"Warrant Voucher");
                PaymentsHeader.SETRANGE(PaymentsHeader."Archive Document",FALSE);
                PaymentsHeader.SETRANGE(PaymentsHeader."Imprest Memo No",ImprestMemo."No.");
                IF PaymentsHeader.FINDSET THEN BEGIN
                //MESSAGE('%1',PaymentsHeader."No.");
                  WarrantVoucherNo:=PaymentsHeader."No.";
                  WarrantVoucherDate:=PaymentsHeader."Cheque Date";
                  END;

                //Imprest Surrender No
                PaymentsHeader.RESET;
                PaymentsHeader.SETRANGE(PaymentsHeader."Payment Type",PaymentsHeader."Payment Type"::Surrender);
                //PaymentsHeader.SETRANGE(PaymentsHeader."Archive Document",FALSE);
                PaymentsHeader.SETRANGE(PaymentsHeader."Account No.",Payments."Account No.");
                PaymentsHeader.SETRANGE(PaymentsHeader."Imprest Memo No",ImprestMemo."No.");
                IF PaymentsHeader.FINDSET THEN BEGIN

                  ImprestSurrenderNo:=PaymentsHeader."No.";
                  ApprovalEntry.RESET;
                  ApprovalEntry.SETRANGE("Document No.",PaymentsHeader."No.");
                  IF ApprovalEntry.FINDFIRST THEN BEGIN
                 SurrenderSentforapp:=ApprovalEntry."Date-Time Sent for Approval";
                  END;
                  END;
                //END;
                //MESSAGE('%1',WarrantVoucherDate);
                IF WarrantVoucherDate<>0D THEN
                  ImprestDueDate:=CALCDATE('7D',WarrantVoucherDate);
                  NoOfDaysOutstanding:=ImprestDueDate - Payments."Posted Date";
                  IF ImprestMemo."Currency Code"='' THEN
                  CurrencyCode:='KES'
                  ELSE
                  CurrencyCode:=ImprestMemo."Currency Code";

                END;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/ImprestRegister.rdlc';
        }
    }

    var
        CompanyInformation: Record "Company Information";
        PaymentsHeader: Record Payments;
        Employee: Record Employee;
        ResponsibilityCenter: Record "Responsibility Center";
        DeptName: Text[100];
        NoOfDaysOutstanding: Integer;
        ImprestDueDate: Date;
        SNumber: Integer;
        WarrantVoucherNo: Code[20];
        PVHeader: Record Payments;
        ImprestMemo: Record "Imprest Memo";
        WarrantVoucherDate: Date;
        CurrencyCode: Code[100];
        ImprestSurrenderNo: Code[50];
        ApprovalEntry: Record "Approval Entry";
        SurrenderSentforapp: DateTime;

    trigger OnInitReport()
    begin
        CompanyInformation.GET;
        CompanyInformation.CALCFIELDS(Picture);
    end;
}
