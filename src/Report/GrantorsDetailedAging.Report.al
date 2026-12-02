report 65004 "Grantors Detailed Aging"
{
    Caption = 'Grantors Detailed Aging';
    ApplicationArea = Basic, Suite;
    EnableHyperlinks = true;
    UsageCategory = ReportsAndAnalysis;
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Customer; Customer)
        {
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.", "Customer Posting Group", "Currency Filter", "Payment Terms Code";
            column(STRSUBSTNO_Text000_FORMAT_EndDate_; STRSUBSTNO(Text000,FORMAT(EndDate)))
            {
            }
            column(COMPANYNAME; COMPANYPROPERTY.DISPLAYNAME)
            {
            }
            column(Customer_TABLECAPTION_CustFilter; TABLECAPTION + ': ' + CustFilter)
            {
            }
            column(CustFilter; CustFilter)
            {
            }
            column(Customer_No_; "No.")
            {
            }
            column(Customer_Name; Name)
            {
            }
            column(Customer_Phone_No_; "Phone No.")
            {
            }
            column(CustomerContact; Contact)
            {
            }
            column(EMail; "E-Mail")
            {
            }
            column(Customer_Detailed_AgingCaption; Customer_Detailed_AgingCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Cust_Ledger_Entry_Posting_Date_Caption; Cust_Ledger_Entry_Posting_Date_CaptionLbl)
            {
            }
            column(Cust_Ledger_Entry_Document_No_Caption; "Cust. Ledger Entry".FIELDCAPTION("Document No."))
            {
            }
            column(Cust_Ledger_Entry_DescriptionCaption; "Cust. Ledger Entry".FIELDCAPTION(Description))
            {
            }
            column(Cust_Ledger_Entry_Due_Date_Caption; Cust_Ledger_Entry_Due_Date_CaptionLbl)
            {
            }
            column(OverDueMonthsCaption; OverDueMonthsCaptionLbl)
            {
            }
            column(Cust_Ledger_Entry_Remaining_Amount_Caption; "Cust. Ledger Entry".FIELDCAPTION("Remaining Amount"))
            {
            }
            column(Cust_Ledger_Entry_Currency_Code_Caption; "Cust. Ledger Entry".FIELDCAPTION("Currency Code"))
            {
            }
            column(Cust_Ledger_Entry_Remaining_Amt_LCY_Caption; "Cust. Ledger Entry".FIELDCAPTION("Remaining Amt. (LCY)"))
            {
            }
            column(Customer_Phone_No_Caption; FIELDCAPTION("Phone No."))
            {
            }
            dataitem("Cust. Ledger Entry"; "Cust. Ledger Entry")
            {
                DataItemTableView = sorting("Customer No.", "Posting Date", "Currency Code");
                DataItemLink = "Customer No." = field("No."), "Global Dimension 2 Code" = field("Global Dimension 2 Filter"), "Global Dimension 1 Code" = field("Global Dimension 1 Filter"), "Currency Code" = field("Currency Filter"), "Date Filter" = field("Date Filter");
                column(Cust_Ledger_Entry_Posting_Date_; FORMAT("Posting Date"))
                {
                }
                column(Cust_Ledger_Entry_Document_No_; "Document No.")
                {
                }
                column(Cust_Ledger_Entry_Description; Description)
                {
                }
                column(Cust_Ledger_Entry_Due_Date_; FORMAT("Due Date"))
                {
                }
                column(OverDueMonths; OverDueMonths)
                {
                    AutoFormatType = 1;
                    AutoFormatExpression = "Currency Code";
                }
                column(Cust_Ledger_Entry_Remaining_Amount_; "Remaining Amount")
                {
                    AutoFormatType = 1;
                    AutoFormatExpression = "Currency Code";
                }
                column(Cust_Ledger_Entry_Currency_Code_; "Currency Code")
                {
                }
                column(Cust_Ledger_Entry_Remaining_Amt_LCY_; "Remaining Amt. (LCY)")
                {
                    AutoFormatType = 1;
                }

                trigger OnPreDataItem()
                begin
                    IF OnlyOpen THEN BEGIN
                      SETRANGE(Open,TRUE);
                      SETRANGE("Due Date",0D,EndDate);
                    END ELSE
                      SETRANGE("Due Date",0D,EndDate);
                    Counter := 0;
                end;

                trigger OnAfterGetRecord()
                begin
                    IF "Due Date" = 0D THEN
                      OverDueMonths := 0
                    ELSE BEGIN
                      OverDueMonths :=
                        (DATE2DMY(EndDate,3) - DATE2DMY("Due Date",3)) * 12 +
                        DATE2DMY(EndDate,2) - DATE2DMY("Due Date",2);
                      IF DATE2DMY(EndDate,1) < DATE2DMY("Due Date",1) THEN
                        OverDueMonths := OverDueMonths - 1;
                    END;
                    SETRANGE("Date Filter",0D,EndDate);
                    CALCFIELDS("Remaining Amount","Remaining Amt. (LCY)");
                    IF "Remaining Amount" = 0 THEN
                      CurrReport.SKIP;
                    CurrencyTotalBuffer.UpdateTotal(
                      "Currency Code","Remaining Amount","Remaining Amt. (LCY)",Counter);
                end;
            }
            dataitem(Integer; Integer)
            {
                DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                column(CurrencyTotalBuffer_Total_Amount_; CurrencyTotalBuffer."Total Amount")
                {
                    AutoFormatType = 1;
                    AutoFormatExpression = CurrencyTotalBuffer."Currency Code";
                }
                column(CurrencyTotalBuffer_Currency_Code_; CurrencyTotalBuffer."Currency Code")
                {
                }
                column(CurrencyTotalBuffer_Total_Amount_LCY_; CurrencyTotalBuffer."Total Amount (LCY)")
                {
                    AutoFormatType = 1;
                }

                trigger OnAfterGetRecord()
                begin
                    IF Number = 1 THEN
                      OK := CurrencyTotalBuffer.FIND('-')
                    ELSE
                      OK := CurrencyTotalBuffer.NEXT <> 0;
                    IF NOT OK THEN
                      CurrReport.BREAK;
                    CurrencyTotalBuffer2.UpdateTotal(
                      CurrencyTotalBuffer."Currency Code",
                      CurrencyTotalBuffer."Total Amount",
                      CurrencyTotalBuffer."Total Amount (LCY)",Counter1);
                end;

                trigger OnPostDataItem()
                begin
                    CurrencyTotalBuffer.DELETEALL;
                end;
            }
        }
        dataitem(Integer2; Integer)
        {
            DataItemTableView = sorting(Number) where(Number = filter(1 ..));
            column(CurrencyTotalBuffer2_Currency_Code_; CurrencyTotalBuffer2."Currency Code")
            {
            }
            column(CurrencyTotalBuffer2_Total_Amount_; CurrencyTotalBuffer2."Total Amount")
            {
                AutoFormatType = 1;
                AutoFormatExpression = CurrencyTotalBuffer."Currency Code";
            }
            column(CurrencyTotalBuffer2_Total_Amount_LCY_; CurrencyTotalBuffer2."Total Amount (LCY)")
            {
                AutoFormatType = 1;
            }
            column(TotalCaption; TotalCaptionLbl)
            {
            }

            trigger OnAfterGetRecord()
            begin
                IF Number = 1 THEN
                  OK := CurrencyTotalBuffer2.FIND('-')
                ELSE
                  OK := CurrencyTotalBuffer2.NEXT <> 0;
                IF NOT OK THEN
                  CurrReport.BREAK;
            end;

            trigger OnPostDataItem()
            begin
                CurrencyTotalBuffer2.DELETEALL;
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(Content)
            {
                group(Control1900000002)
                {
                    Caption = 'Options';
                    field("Ending Date"; EndDate)
                    {
                        Caption = 'Ending Date';
                        ToolTip = 'Specifies the end of the period covered by the report (for example, 12/31/17).';
                        ApplicationArea = Basic, Suite;
                    }
                    field(ShowOpenEntriesOnly; OnlyOpen)
                    {
                        Caption = 'Show Open Entries Only';
                        ToolTip = 'Specifies that you want to only show open entries relating to the list of the customers'' balances that are due.';
                        ApplicationArea = Basic, Suite;
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            IF EndDate = 0D THEN
              EndDate := WORKDATE;
        end;
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/GrantorsDetailedAging.rdlc';
        }
    }

    labels
    {
        CustomerContactCaption = 'Contact';
    }

    var
        FormatDocumentBC29: Codeunit "Format Document";
        Text000: Label 'As of %1';
        CurrencyTotalBuffer: Record "Currency Total Buffer" temporary;
        CurrencyTotalBuffer2: Record "Currency Total Buffer" temporary;
        EndDate: Date;
        CustFilter: Text;
        OverDueMonths: Integer;
        OK: Boolean;
        Counter: Integer;
        Counter1: Integer;
        OnlyOpen: Boolean;
        Customer_Detailed_AgingCaptionLbl: Label 'Customer Detailed Aging';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Cust_Ledger_Entry_Posting_Date_CaptionLbl: Label 'Posting Date';
        Cust_Ledger_Entry_Due_Date_CaptionLbl: Label 'Due Date';
        OverDueMonthsCaptionLbl: Label 'Months Due';
        TotalCaptionLbl: Label 'Total';

    procedure InitializeRequest(SetEndDate: Date; SetOnlyOpen: Boolean)
    begin
        EndDate := SetEndDate;
        OnlyOpen := SetOnlyOpen;
    end;

    trigger OnPreReport()
    var
        CaptionManagement: Codeunit "Caption Class";
    begin
        CustFilter := FormatDocumentBC29.GetRecordFiltersWithCaptions(Customer);
    end;
}
