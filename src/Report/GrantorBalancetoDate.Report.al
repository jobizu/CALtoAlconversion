report 65007 "Grantor - Balance to Date"
{
    Caption = 'Grantor - Balance to Date';
    ApplicationArea = Basic, Suite;
    UsageCategory = ReportsAndAnalysis;
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Customer; Customer)
        {
            DataItemTableView = sorting("No.");
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.", "Date Filter", Blocked;
            column(TodayFormatted; FORMAT(TODAY,0,4))
            {
            }
            column(TxtCustGeTranmaxDtFilter; STRSUBSTNO(Text000,FORMAT(GETRANGEMAX("Date Filter"))))
            {
            }
            column(CompanyName; COMPANYPROPERTY.DISPLAYNAME)
            {
            }
            column(PrintOnePrPage; PrintOnePrPage)
            {
            }
            column(CustFilter; CustFilter)
            {
            }
            column(PrintAmountInLCY; PrintAmountInLCY)
            {
            }
            column(CustTableCaptCustFilter; TABLECAPTION + ': ' + CustFilter)
            {
            }
            column(No_Customer; "No.")
            {
            }
            column(Name_Customer; Name)
            {
            }
            column(PhoneNo_Customer; "Phone No.")
            {
                IncludeCaption = true;
            }
            column(CustBalancetoDateCaption; CustBalancetoDateCaptionLbl)
            {
            }
            column(CurrReportPageNoCaption; CurrReportPageNoCaptionLbl)
            {
            }
            column(AllamtsareinLCYCaption; AllamtsareinLCYCaptionLbl)
            {
            }
            column(CustLedgEntryPostingDtCaption; CustLedgEntryPostingDtCaptionLbl)
            {
            }
            column(OriginalAmtCaption; OriginalAmtCaptionLbl)
            {
            }
            dataitem(CustLedgEntry3; "Cust. Ledger Entry")
            {
                DataItemTableView = sorting("Entry No.");
                column(PostingDt_CustLedgEntry; FORMAT("Posting Date"))
                {
                    IncludeCaption = false;
                }
                column(DocType_CustLedgEntry; "Document Type")
                {
                    IncludeCaption = true;
                }
                column(DocNo_CustLedgEntry; "Document No.")
                {
                    IncludeCaption = true;
                }
                column(Desc_CustLedgEntry; Description)
                {
                    IncludeCaption = true;
                }
                column(OriginalAmt; OriginalAmt)
                {
                    AutoFormatType = 1;
                    AutoFormatExpression = CurrencyCode;
                }
                column(EntryNo_CustLedgEntry; "Entry No.")
                {
                    IncludeCaption = true;
                }
                column(CurrencyCode; CurrencyCode)
                {
                }
                dataitem("Detailed Cust. Ledg. Entry"; "Detailed Cust. Ledg. Entry")
                {
                    DataItemTableView = sorting("Cust. Ledger Entry No.", "Posting Date") where("Entry Type" = filter(<> "Initial Entry"));
                    DataItemLink = "Cust. Ledger Entry No." = field("Entry No."), "Posting Date" = field("Date Filter");
                    column(EntType_DtldCustLedgEnt; "Entry Type")
                    {
                    }
                    column(postDt_DtldCustLedgEntry; FORMAT("Posting Date"))
                    {
                    }
                    column(DocType_DtldCustLedgEntry; "Document Type")
                    {
                    }
                    column(DocNo_DtldCustLedgEntry; "Document No.")
                    {
                    }
                    column(Amt; Amt)
                    {
                        AutoFormatType = 1;
                        AutoFormatExpression = CurrencyCode;
                    }
                    column(CurrencyCodeDtldCustLedgEntry; CurrencyCode)
                    {
                    }
                    column(EntNo_DtldCustLedgEntry; DtldCustLedgEntryNum)
                    {
                    }
                    column(RemainingAmt; RemainingAmt)
                    {
                        AutoFormatType = 1;
                        AutoFormatExpression = CurrencyCode;
                    }

                    trigger OnPreDataItem()
                    begin
                        DtldCustLedgEntryNum := 0;
                        CustLedgEntry3.COPYFILTER("Posting Date","Posting Date");
                    end;

                    trigger OnAfterGetRecord()
                    begin
                        IF NOT PrintUnappliedEntries THEN
                          IF Unapplied THEN
                            CurrReport.SKIP;

                        IF PrintAmountInLCY THEN BEGIN
                          Amt := "Amount (LCY)";
                          CurrencyCode := '';
                        END ELSE BEGIN
                          Amt := Amount;
                          CurrencyCode := "Currency Code";
                        END;
                        IF Amt = 0 THEN
                          CurrReport.SKIP;

                        DtldCustLedgEntryNum := DtldCustLedgEntryNum + 1;
                    end;
                }

                trigger OnPreDataItem()
                var
                    TempCustLedgerEntry: Record "Cust. Ledger Entry" temporary;
                    ClosedEntryIncluded: Boolean;
                begin
                    RESET;
                    FilterCustLedgerEntry(CustLedgEntry3);
                    IF FINDSET THEN
                      REPEAT
                        IF NOT Open THEN
                          ClosedEntryIncluded := CheckCustEntryIncluded("Entry No.");
                        IF Open OR ClosedEntryIncluded THEN BEGIN
                          MARK(TRUE);
                          TempCustLedgerEntry := CustLedgEntry3;
                          TempCustLedgerEntry.INSERT;
                        END;
                      UNTIL NEXT = 0;

                    SETCURRENTKEY("Entry No.");
                    MARKEDONLY(TRUE);

                    AddCustomerDimensionFilter(CustLedgEntry3);

                    CalcCustomerTotalAmount(TempCustLedgerEntry);
                end;

                trigger OnAfterGetRecord()
                begin
                    IF PrintAmountInLCY THEN BEGIN
                      CALCFIELDS("Original Amt. (LCY)","Remaining Amt. (LCY)");
                      OriginalAmt := "Original Amt. (LCY)";
                      RemainingAmt := "Remaining Amt. (LCY)";
                      CurrencyCode := '';
                    END ELSE BEGIN
                      CALCFIELDS("Original Amount","Remaining Amount");
                      OriginalAmt := "Original Amount";
                      RemainingAmt := "Remaining Amount";
                      CurrencyCode := "Currency Code";
                    END;
                end;
            }
            dataitem(Integer2; Integer)
            {
                DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                column(CustName; Customer.Name)
                {
                }
                column(TtlAmtCurrencyTtlBuff; CurrencyTotalBuffer."Total Amount")
                {
                    AutoFormatType = 1;
                    AutoFormatExpression = CurrencyTotalBuffer."Currency Code";
                }
                column(CurryCode_CurrencyTtBuff; CurrencyTotalBuffer."Currency Code")
                {
                }

                trigger OnPreDataItem()
                begin
                    IF NOT ShowEntriesWithZeroBalance THEN
                      CurrencyTotalBuffer.SETFILTER("Total Amount",'<>0');
                end;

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
                      0,
                      Counter1);
                end;

                trigger OnPostDataItem()
                begin
                    CurrencyTotalBuffer.DELETEALL;
                end;
            }

            trigger OnPreDataItem()
            begin
                CurrReport.NEWPAGEPERRECORD := PrintOnePrPage;
            end;

            trigger OnAfterGetRecord()
            begin
                IF MaxDate = 0D THEN
                  ERROR(BlankMaxDateErr);

                SETRANGE("Date Filter",0D,MaxDate);
                CALCFIELDS("Net Change (LCY)","Net Change");

                IF (PrintAmountInLCY AND ("Net Change (LCY)" = 0) OR
                    (NOT PrintAmountInLCY) AND ("Net Change" = 0)) AND
                   (NOT ShowEntriesWithZeroBalance)
                THEN
                  CurrReport.SKIP;
            end;
        }
        dataitem(Integer3; Integer)
        {
            DataItemTableView = sorting(Number) where(Number = filter(1 ..));
            column(CurryCode_CurrencyTtBuff2; CurrencyTotalBuffer2."Currency Code")
            {
            }
            column(TtlAmtCurrencyTtlBuff2; CurrencyTotalBuffer2."Total Amount")
            {
                AutoFormatType = 1;
                AutoFormatExpression = CurrencyTotalBuffer2."Currency Code";
            }
            column(TotalCaption; TotalCaptionLbl)
            {
            }

            trigger OnPreDataItem()
            begin
                CurrencyTotalBuffer2.SETFILTER("Total Amount",'<>0');
            end;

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
                    field("Ending Date"; MaxDate)
                    {
                        Caption = 'Ending Date';
                        ToolTip = 'Specifies the last date until which information in the report is shown. If left blank, the report shows information until the present time.';
                        ApplicationArea = Suite;
                    }
                    field(PrintAmountInLCY; PrintAmountInLCY)
                    {
                        Caption = 'Show Amounts in LCY';
                        ToolTip = 'Specifies if amounts in the report are displayed in LCY. If you leave the check box blank, amounts are shown in foreign currencies.';
                        ApplicationArea = Suite;
                    }
                    field(PrintOnePrPage; PrintOnePrPage)
                    {
                        Caption = 'New Page per Customer';
                        ToolTip = 'Specifies if each customer balance is printed on a separate page, in case two or more customers are included in the report.';
                        ApplicationArea = Suite;
                    }
                    field(PrintUnappliedEntries; PrintUnappliedEntries)
                    {
                        Caption = 'Include Unapplied Entries';
                        ToolTip = 'Specifies if unapplied entries are included in the report.';
                        ApplicationArea = Suite;
                    }
                    field(ShowEntriesWithZeroBalance; ShowEntriesWithZeroBalance)
                    {
                        Caption = 'Show Entries with Zero Balance';
                        ToolTip = 'Specifies if the report must include entries with a balance of 0. By default, the report only includes entries with a positive or negative balance.';
                        ApplicationArea = Suite;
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
            LayoutFile = './src/Report/Layouts/GrantorBalancetoDate.rdlc';
        }
    }

    var
        FormatDocumentBC29: Codeunit "Format Document";
        Text000: Label 'Balance on %1';
        CurrencyTotalBuffer: Record "Currency Total Buffer" temporary;
        CurrencyTotalBuffer2: Record "Currency Total Buffer" temporary;
        PrintAmountInLCY: Boolean;
        PrintOnePrPage: Boolean;
        ShowEntriesWithZeroBalance: Boolean;
        CustFilter: Text;
        MaxDate: Date;
        OriginalAmt: Decimal;
        Amt: Decimal;
        RemainingAmt: Decimal;
        Counter1: Integer;
        DtldCustLedgEntryNum: Integer;
        OK: Boolean;
        CurrencyCode: Code[10];
        PrintUnappliedEntries: Boolean;
        CustBalancetoDateCaptionLbl: Label 'Customer - Balance to Date';
        CurrReportPageNoCaptionLbl: Label 'Page';
        AllamtsareinLCYCaptionLbl: Label 'All amounts are in LCY.';
        CustLedgEntryPostingDtCaptionLbl: Label 'Posting Date';
        OriginalAmtCaptionLbl: Label 'Amount';
        TotalCaptionLbl: Label 'Total';
        BlankMaxDateErr: Label 'Ending Date must have a value.';

    procedure InitializeRequest(NewPrintAmountInLCY: Boolean; NewPrintOnePrPage: Boolean; NewPrintUnappliedEntries: Boolean; NewEndingDate: Date)
    begin
        PrintAmountInLCY := NewPrintAmountInLCY;
        PrintOnePrPage := NewPrintOnePrPage;
        PrintUnappliedEntries := NewPrintUnappliedEntries;
        MaxDate := NewEndingDate;
    end;

    local procedure FilterCustLedgerEntry(var CustLedgerEntry: Record "Cust. Ledger Entry")
    begin
        WITH CustLedgerEntry DO BEGIN
          SETCURRENTKEY("Customer No.","Posting Date");
          SETRANGE("Customer No.",Customer."No.");
          SETRANGE("Posting Date",0D,MaxDate);
        END;
    end;

    local procedure AddCustomerDimensionFilter(var CustLedgerEntry: Record "Cust. Ledger Entry")
    begin
        WITH CustLedgerEntry DO BEGIN
          IF Customer.GETFILTER("Global Dimension 1 Filter") <> '' THEN
            SETFILTER("Global Dimension 1 Code",Customer.GETFILTER("Global Dimension 1 Filter"));
          IF Customer.GETFILTER("Global Dimension 2 Filter") <> '' THEN
            SETFILTER("Global Dimension 2 Code",Customer.GETFILTER("Global Dimension 2 Filter"));
          IF Customer.GETFILTER("Currency Filter") <> '' THEN
            SETFILTER("Currency Code",Customer.GETFILTER("Currency Filter"));
        END;
    end;

    local procedure CalcCustomerTotalAmount(var TempCustLedgerEntry: Record "Cust. Ledger Entry" temporary)
    begin
        WITH TempCustLedgerEntry DO BEGIN
          SETCURRENTKEY("Entry No.");
          SETRANGE("Date Filter",0D,MaxDate);
          AddCustomerDimensionFilter(TempCustLedgerEntry);
          IF FINDSET THEN
            REPEAT
              IF PrintAmountInLCY THEN BEGIN
                CALCFIELDS("Remaining Amt. (LCY)");
                RemainingAmt := "Remaining Amt. (LCY)";
                CurrencyCode := '';
              END ELSE BEGIN
                CALCFIELDS("Remaining Amount");
                RemainingAmt := "Remaining Amount";
                CurrencyCode := "Currency Code";
              END;
              IF RemainingAmt <> 0 THEN
                CurrencyTotalBuffer.UpdateTotal(
                  CurrencyCode,
                  RemainingAmt,
                  0,
                  Counter1);
            UNTIL NEXT = 0;
        END;
    end;

    local procedure CheckCustEntryIncluded(EntryNo: Integer): Boolean
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
    begin
        IF CustLedgerEntry.GET(EntryNo) AND (CustLedgerEntry."Posting Date" <= MaxDate) THEN BEGIN
          CustLedgerEntry.SETRANGE("Date Filter",0D,MaxDate);
          CustLedgerEntry.CALCFIELDS("Remaining Amount");
          IF CustLedgerEntry."Remaining Amount" <> 0 THEN
            EXIT(TRUE);
          IF PrintUnappliedEntries THEN
            EXIT(CheckUnappliedEntryExists(EntryNo));
        END;
        EXIT(FALSE);
    end;

    local procedure CheckUnappliedEntryExists(EntryNo: Integer): Boolean
    var
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
    begin
        WITH DetailedCustLedgEntry DO BEGIN
          SETCURRENTKEY("Cust. Ledger Entry No.","Entry Type","Posting Date");
          SETRANGE("Cust. Ledger Entry No.",EntryNo);
          SETRANGE("Entry Type","Entry Type"::Application);
          SETFILTER("Posting Date",'>%1',MaxDate);
          SETRANGE(Unapplied,TRUE);
          EXIT(NOT ISEMPTY);
        END;
    end;

    trigger OnPreReport()
    var
        CaptionManagement: Codeunit "Caption Class";
    begin
        CustFilter := FormatDocumentBC29.GetRecordFiltersWithCaptions(Customer);
    end;
}
