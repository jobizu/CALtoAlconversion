report 65008 "Grantor Statement"
{
    Caption = 'Standard Statement';
    DefaultRenderingLayout = WordLayout;

    dataset
    {
        dataitem(Customer; Customer)
        {
            DataItemTableView = sorting("No.");
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.", "Search Name", "Print Statements", "Currency Filter";
            column(No_Cust; "No.")
            {
            }
            dataitem(Integer; Integer)
            {
                DataItemTableView = sorting(Number) where(Number = const(1));
                PrintOnlyIfDetail = true;
                column(CompanyPicture; CompanyInfo.Picture)
                {
                }
                column(CompanyInfo1Picture; CompanyInfo1.Picture)
                {
                }
                column(CompanyInfo2Picture; CompanyInfo2.Picture)
                {
                }
                column(CompanyInfo3Picture; CompanyInfo3.Picture)
                {
                }
                column(CustAddr1; CustAddr[1])
                {
                }
                column(CompanyAddr1; CompanyAddr[1])
                {
                }
                column(CustAddr2; CustAddr[2])
                {
                }
                column(CompanyAddr2; CompanyAddr[2])
                {
                }
                column(CustAddr3; CustAddr[3])
                {
                }
                column(CompanyAddr3; CompanyAddr[3])
                {
                }
                column(CustAddr4; CustAddr[4])
                {
                }
                column(CompanyAddr4; CompanyAddr[4])
                {
                }
                column(CustAddr5; CustAddr[5])
                {
                }
                column(CompanyAddr5; CompanyAddr[5])
                {
                }
                column(PhoneNo_CompanyInfo; CompanyInfo."Phone No.")
                {
                }
                column(CustAddr6; CustAddr[6])
                {
                }
                column(CompanyAddr6; CompanyAddr[6])
                {
                }
                column(CompanyInfoEmail; CompanyInfo."E-Mail")
                {
                }
                column(CompanyInfoHomePage; CompanyInfo."Home Page")
                {
                }
                column(VATRegNo_CompanyInfo; CompanyInfo."VAT Registration No.")
                {
                }
                column(GiroNo_CompanyInfo; CompanyInfo."Giro No.")
                {
                }
                column(BankName_CompanyInfo; CompanyInfo."Bank Name")
                {
                }
                column(BankAccNo_CompanyInfo; CompanyInfo."Bank Account No.")
                {
                }
                column(No1_Cust; Customer."No.")
                {
                }
                column(TodayFormatted; FORMAT(TODAY))
                {
                }
                column(StartDate; FORMAT(StartDate))
                {
                }
                column(EndDate; FORMAT(EndDate))
                {
                }
                column(LastStatmntNo_Cust; FORMAT(Customer."Last Statement No."))
                {
                }
                column(CustAddr7; CustAddr[7])
                {
                }
                column(CustAddr8; CustAddr[8])
                {
                }
                column(CompanyAddr7; CompanyAddr[7])
                {
                }
                column(CompanyAddr8; CompanyAddr[8])
                {
                }
                column(StatementCaption; StatementCaptionLbl)
                {
                }
                column(PhoneNo_CompanyInfoCaption; PhoneNo_CompanyInfoCaptionLbl)
                {
                }
                column(VATRegNo_CompanyInfoCaption; VATRegNo_CompanyInfoCaptionLbl)
                {
                }
                column(GiroNo_CompanyInfoCaption; GiroNo_CompanyInfoCaptionLbl)
                {
                }
                column(BankName_CompanyInfoCaption; BankName_CompanyInfoCaptionLbl)
                {
                }
                column(BankAccNo_CompanyInfoCaption; BankAccNo_CompanyInfoCaptionLbl)
                {
                }
                column(No1_CustCaption; No1_CustCaptionLbl)
                {
                }
                column(StartDateCaption; StartDateCaptionLbl)
                {
                }
                column(EndDateCaption; EndDateCaptionLbl)
                {
                }
                column(LastStatmntNo_CustCaption; LastStatmntNo_CustCaptionLbl)
                {
                }
                column(PostDate_DtldCustLedgEntriesCaption; PostDate_DtldCustLedgEntriesCaptionLbl)
                {
                }
                column(DocNo_DtldCustLedgEntriesCaption; DtldCustLedgEntries.FIELDCAPTION("Document No."))
                {
                }
                column(Desc_CustLedgEntry2Caption; CustLedgEntry2.FIELDCAPTION(Description))
                {
                }
                column(DueDate_CustLedgEntry2Caption; DueDate_CustLedgEntry2CaptionLbl)
                {
                }
                column(RemainAmtCustLedgEntry2Caption; CustLedgEntry2.FIELDCAPTION("Remaining Amount"))
                {
                }
                column(CustBalanceCaption; CustBalanceCaptionLbl)
                {
                }
                column(OriginalAmt_CustLedgEntry2Caption; CustLedgEntry2.FIELDCAPTION("Original Amount"))
                {
                }
                column(CompanyInfoHomepageCaption; CompanyInfoHomepageCaptionLbl)
                {
                }
                column(CompanyInfoEmailCaption; CompanyInfoEmailCaptionLbl)
                {
                }
                column(DocDateCaption; DocDateCaptionLbl)
                {
                }
                column(CurrReportPageNoCaption; CurrReportPageNoCaptionLbl)
                {
                }
                column(CompanyLegalOffice; '') // was: column(CompanyLegalOffice; CompanyInfo.GetLegalOffice)
                {
                }
                column(CompanyLegalOffice_Lbl; '') // was: column(CompanyLegalOffice_Lbl; CompanyInfo.GetLegalOfficeLbl)
                {
                }
                dataitem(CurrencyLoop; Integer)
                {
                    DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                    PrintOnlyIfDetail = true;
                    column(Total_Caption2; Total_CaptionLbl)
                    {
                    }
                    dataitem(CustLedgEntryHdr; Integer)
                    {
                        DataItemTableView = sorting(Number) where(Number = const(1));
                        column(Currency2Code_CustLedgEntryHdr; STRSUBSTNO(EntriesLbl,CurrencyCode3))
                        {
                        }
                        column(StartBalance; StartBalance)
                        {
                            AutoFormatType = 1;
                            AutoFormatExpression = TempCurrency2.Code;
                        }
                        column(CurrencyCode3; CurrencyCode3)
                        {
                        }
                        column(CustBalance_CustLedgEntryHdr; CustBalance)
                        {
                        }
                        column(PrintLine; PrintLine)
                        {
                        }
                        column(DtldCustLedgEntryType; FORMAT(DtldCustLedgEntries."Entry Type",0,2))
                        {
                        }
                        column(EntriesExists; EntriesExists)
                        {
                        }
                        column(IsNewCustCurrencyGroup; IsNewCustCurrencyGroup)
                        {
                        }
                        dataitem(DtldCustLedgEntries; "Detailed Cust. Ledg. Entry")
                        {
                            DataItemTableView = sorting("Customer No.", "Posting Date", "Entry Type", "Currency Code");
                            column(PostDate_DtldCustLedgEntries; FORMAT("Posting Date"))
                            {
                            }
                            column(DocNo_DtldCustLedgEntries; "Document No.")
                            {
                            }
                            column(Description; Description)
                            {
                            }
                            column(DueDate_DtldCustLedgEntries; FORMAT(DueDate))
                            {
                            }
                            column(CurrCode_DtldCustLedgEntries; "Currency Code")
                            {
                            }
                            column(Amt_DtldCustLedgEntries; Amount)
                            {
                                AutoFormatType = 1;
                                AutoFormatExpression = "Currency Code";
                            }
                            column(RemainAmt_DtldCustLedgEntries; RemainingAmount)
                            {
                                AutoFormatType = 1;
                                AutoFormatExpression = "Currency Code";
                            }
                            column(CustBalance; CustBalance)
                            {
                                AutoFormatType = 1;
                                AutoFormatExpression = "Currency Code";
                            }
                            column(Currency2Code; TempCurrency2.Code)
                            {
                            }

                            trigger OnPreDataItem()
                            begin
                                SETRANGE("Customer No.",Customer."No.");
                                SETRANGE("Posting Date",StartDate,EndDate);
                                SETRANGE("Currency Code",TempCurrency2.Code);

                                IF TempCurrency2.Code = '' THEN BEGIN
                                  GLSetup.TESTFIELD("LCY Code");
                                  CurrencyCode3 := GLSetup."LCY Code"
                                END ELSE
                                  CurrencyCode3 := TempCurrency2.Code;

                                IsFirstPrintLine := TRUE;
                            end;

                            trigger OnAfterGetRecord()
                            begin
                                IF SkipReversedUnapplied(DtldCustLedgEntries) OR (Amount = 0) THEN
                                  CurrReport.SKIP;
                                RemainingAmount := 0;
                                PrintLine := TRUE;
                                CASE "Entry Type" OF
                                  "Entry Type"::"Initial Entry":
                                    BEGIN
                                      CustLedgerEntry.GET("Cust. Ledger Entry No.");
                                      Description := CustLedgerEntry.Description;
                                      DueDate := CustLedgerEntry."Due Date";
                                      CustLedgerEntry.SETRANGE("Date Filter",0D,EndDate);
                                      CustLedgerEntry.CALCFIELDS("Remaining Amount");
                                      RemainingAmount := CustLedgerEntry."Remaining Amount";
                                      CustLedgerEntry.SETRANGE("Date Filter");
                                    END;
                                  "Entry Type"::Application:
                                    BEGIN
                                      DetailedCustLedgEntry2.SETCURRENTKEY("Customer No.","Posting Date","Entry Type");
                                      DetailedCustLedgEntry2.SETRANGE("Customer No.","Customer No.");
                                      DetailedCustLedgEntry2.SETRANGE("Posting Date","Posting Date");
                                      DetailedCustLedgEntry2.SETRANGE("Entry Type","Entry Type"::Application);
                                      DetailedCustLedgEntry2.SETRANGE("Transaction No.","Transaction No.");
                                      DetailedCustLedgEntry2.SETFILTER("Currency Code",'<>%1',"Currency Code");
                                      IF NOT DetailedCustLedgEntry2.ISEMPTY THEN BEGIN
                                        Description := MulticurrencyAppLbl;
                                        DueDate := 0D;
                                      END ELSE
                                        CurrReport.SKIP;
                                    END;
                                  "Entry Type"::"Payment Discount",
                                  "Entry Type"::"Payment Discount (VAT Excl.)",
                                  "Entry Type"::"Payment Discount (VAT Adjustment)",
                                  "Entry Type"::"Payment Discount Tolerance",
                                  "Entry Type"::"Payment Discount Tolerance (VAT Excl.)",
                                  "Entry Type"::"Payment Discount Tolerance (VAT Adjustment)":
                                    BEGIN
                                      Description := PaymentDiscountLbl;
                                      DueDate := 0D;
                                    END;
                                  "Entry Type"::"Payment Tolerance",
                                  "Entry Type"::"Payment Tolerance (VAT Excl.)",
                                  "Entry Type"::"Payment Tolerance (VAT Adjustment)":
                                    BEGIN
                                      Description := WriteoffsLbl;
                                      DueDate := 0D;
                                    END;
                                  "Entry Type"::"Appln. Rounding",
                                  "Entry Type"::"Correction of Remaining Amount":
                                    BEGIN
                                      Description := RoundingLbl;
                                      DueDate := 0D;
                                    END;
                                END;

                                CustBalance := CustBalance + Amount;
                                IsNewCustCurrencyGroup := IsFirstPrintLine;
                                IsFirstPrintLine := FALSE;
                            end;
                        }
                    }
                    dataitem(CustLedgEntryFooter; Integer)
                    {
                        DataItemTableView = sorting(Number) where(Number = const(1));
                        column(CurrencyCode3_CustLedgEntryFooter; CurrencyCode3)
                        {
                        }
                        column(Total_Caption; Total_CaptionLbl)
                        {
                        }
                        column(CustBalance_CustLedgEntryHdrFooter; CustBalance)
                        {
                            AutoFormatType = 1;
                            AutoFormatExpression = TempCurrency2.Code;
                        }
                        column(EntriesExistsl_CustLedgEntryFooterCaption; EntriesExists)
                        {
                        }
                    }
                    dataitem(OverdueVisible; Integer)
                    {
                        DataItemTableView = sorting(Number) where(Number = const(1));
                        column(Total_Caption3; Total_CaptionLbl)
                        {
                        }
                        column(PostDate_DtldCustLedgEntriesCaption2; PostDate_DtldCustLedgEntriesCaptionLbl)
                        {
                        }
                        column(DocNo_DtldCustLedgEntriesCaption2; DtldCustLedgEntries.FIELDCAPTION("Document No."))
                        {
                        }
                        column(Desc_CustLedgEntry2Caption2; CustLedgEntry2.FIELDCAPTION(Description))
                        {
                        }
                        column(DueDate_CustLedgEntry2Caption2; DueDate_CustLedgEntry2CaptionLbl)
                        {
                        }
                        column(RemainAmtCustLedgEntry2Caption2; CustLedgEntry2.FIELDCAPTION("Remaining Amount"))
                        {
                        }
                        column(OriginalAmt_CustLedgEntry2Caption2; CustLedgEntry2.FIELDCAPTION("Original Amount"))
                        {
                        }
                        dataitem(CustLedgEntry2; "Cust. Ledger Entry")
                        {
                            DataItemTableView = sorting("Customer No.", Open, Positive, "Due Date");
                            DataItemLinkReference = Customer;
                            DataItemLink = "Customer No." = field("No.");
                            column(OverDueEntries; STRSUBSTNO(OverdueEntriesLbl,TempCurrency2.Code))
                            {
                            }
                            column(RemainAmt_CustLedgEntry2; "Remaining Amount")
                            {
                                AutoFormatType = 1;
                                AutoFormatExpression = "Currency Code";
                            }
                            column(PostDate_CustLedgEntry2; FORMAT("Posting Date"))
                            {
                            }
                            column(DocNo_CustLedgEntry2; "Document No.")
                            {
                            }
                            column(Desc_CustLedgEntry2; Description)
                            {
                            }
                            column(DueDate_CustLedgEntry2; FORMAT("Due Date"))
                            {
                            }
                            column(OriginalAmt_CustLedgEntry2; "Original Amount")
                            {
                                AutoFormatExpression = "Currency Code";
                            }
                            column(CurrCode_CustLedgEntry2; "Currency Code")
                            {
                            }
                            column(PrintEntriesDue; PrintEntriesDue)
                            {
                            }
                            column(Currency2Code_CustLedgEntry2; TempCurrency2.Code)
                            {
                            }
                            column(CurrencyCode3_CustLedgEntry2; CurrencyCode3)
                            {
                            }
                            column(CustNo_CustLedgEntry2; "Customer No.")
                            {
                            }

                            trigger OnPreDataItem()
                            begin
                                IF NOT IncludeAgingBand THEN
                                  SETRANGE("Due Date",0D,EndDate - 1);
                                SETRANGE("Currency Code",TempCurrency2.Code);
                                IF (NOT PrintEntriesDue) AND (NOT IncludeAgingBand) THEN
                                  CurrReport.BREAK;
                            end;

                            trigger OnAfterGetRecord()
                            var
                                CustLedgEntry: Record "Cust. Ledger Entry";
                            begin
                                IF IncludeAgingBand THEN
                                  IF ("Posting Date" > EndDate) AND ("Due Date" >= EndDate) THEN
                                    CurrReport.SKIP;
                                CustLedgEntry := CustLedgEntry2;
                                CustLedgEntry.SETRANGE("Date Filter",0D,EndDate);
                                CustLedgEntry.CALCFIELDS("Remaining Amount");
                                "Remaining Amount" := CustLedgEntry."Remaining Amount";
                                IF CustLedgEntry."Remaining Amount" = 0 THEN
                                  CurrReport.SKIP;

                                IF "Due Date" >= EndDate THEN
                                  CurrReport.SKIP;

                                CustBalance2 := CustBalance2 + CustLedgEntry."Remaining Amount";
                            end;
                        }
                        dataitem(OverdueEntryFooder; Integer)
                        {
                            DataItemTableView = sorting(Number) where(Number = const(1));
                            column(OverdueBalance; CustBalance2)
                            {
                            }
                        }

                        trigger OnPreDataItem()
                        begin
                            IF NOT PrintEntriesDue THEN
                              CurrReport.BREAK;
                        end;
                    }

                    trigger OnPreDataItem()
                    begin
                        Customer.COPYFILTER("Currency Filter",TempCurrency2.Code);
                    end;

                    trigger OnAfterGetRecord()
                    begin
                        IF Number = 1 THEN
                          TempCurrency2.FINDFIRST;

                        REPEAT
                          IF NOT IsFirstLoop THEN
                            IsFirstLoop := TRUE
                          ELSE
                            IF TempCurrency2.NEXT = 0 THEN
                              CurrReport.BREAK;
                          CustLedgerEntry.SETCURRENTKEY("Customer No.","Posting Date","Currency Code");
                          CustLedgerEntry.SETRANGE("Customer No.",Customer."No.");
                          CustLedgerEntry.SETRANGE("Posting Date",0D,EndDate);
                          CustLedgerEntry.SETRANGE("Currency Code",TempCurrency2.Code);
                          EntriesExists := NOT CustLedgerEntry.ISEMPTY;
                        UNTIL EntriesExists;
                        Cust2 := Customer;
                        Cust2.SETRANGE("Date Filter",0D,StartDate - 1);
                        Cust2.SETRANGE("Currency Filter",TempCurrency2.Code);
                        Cust2.CALCFIELDS("Net Change");
                        StartBalance := Cust2."Net Change";
                        CustBalance := Cust2."Net Change";
                        CustBalance2 := 0;
                    end;
                }
                dataitem(AgingBandVisible; Integer)
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));
                    dataitem(AgingCustLedgEntry; "Cust. Ledger Entry")
                    {
                        DataItemTableView = sorting("Customer No.", Open, Positive, "Due Date");
                        DataItemLinkReference = Customer;
                        DataItemLink = "Customer No." = field("No.");

                        trigger OnPreDataItem()
                        begin
                            Customer.COPYFILTER("Currency Filter","Currency Code");
                            SETCURRENTKEY("Customer No.","Posting Date","Currency Code");
                            SETRANGE("Customer No.",Customer."No.");
                            SETRANGE("Posting Date",0D,EndDate);
                        end;

                        trigger OnAfterGetRecord()
                        var
                            CustLedgEntry: Record "Cust. Ledger Entry";
                        begin
                            IF ("Posting Date" > EndDate) AND ("Due Date" >= EndDate) THEN
                              CurrReport.SKIP;
                            IF DateChoice = DateChoice::"Due Date" THEN
                              IF "Due Date" >= EndDate THEN
                                CurrReport.SKIP;
                            CustLedgEntry := AgingCustLedgEntry;
                            CustLedgEntry.SETRANGE("Date Filter",0D,EndDate);
                            CustLedgEntry.CALCFIELDS("Remaining Amount");
                            "Remaining Amount" := CustLedgEntry."Remaining Amount";
                            IF CustLedgEntry."Remaining Amount" = 0 THEN
                              CurrReport.SKIP;

                            IF "Posting Date" <= EndDate THEN
                              UpdateBuffer("Currency Code",GetDate("Posting Date","Due Date"),"Remaining Amount");
                        end;
                    }
                    dataitem(AgingBandLoop; Integer)
                    {
                        DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                        column(AgingDate1; FORMAT(AgingDate[1] + 1))
                        {
                        }
                        column(AgingDate2; FORMAT(AgingDate[2]))
                        {
                        }
                        column(AgingDate21; FORMAT(AgingDate[2] + 1))
                        {
                        }
                        column(AgingDate3; FORMAT(AgingDate[3]))
                        {
                        }
                        column(AgingDate31; FORMAT(AgingDate[3] + 1))
                        {
                        }
                        column(AgingDate4; FORMAT(AgingDate[4]))
                        {
                        }
                        column(AgingBandEndingDate; STRSUBSTNO(AgedSummaryLbl,AgingBandEndingDate,PeriodLength,SELECTSTR(DateChoice + 1,DuePostingDateLbl)))
                        {
                        }
                        column(AgingDate41; FORMAT(AgingDate[4] + 1))
                        {
                        }
                        column(AgingDate5; FORMAT(AgingDate[5]))
                        {
                        }
                        column(AgingBandBufCol1Amt; TempAgingBandBuf."Column 1 Amt.")
                        {
                            AutoFormatType = 1;
                            AutoFormatExpression = TempAgingBandBuf."Currency Code";
                        }
                        column(AgingBandBufCol2Amt; TempAgingBandBuf."Column 2 Amt.")
                        {
                            AutoFormatType = 1;
                            AutoFormatExpression = TempAgingBandBuf."Currency Code";
                        }
                        column(AgingBandBufCol3Amt; TempAgingBandBuf."Column 3 Amt.")
                        {
                            AutoFormatType = 1;
                            AutoFormatExpression = TempAgingBandBuf."Currency Code";
                        }
                        column(AgingBandBufCol4Amt; TempAgingBandBuf."Column 4 Amt.")
                        {
                            AutoFormatType = 1;
                            AutoFormatExpression = TempAgingBandBuf."Currency Code";
                        }
                        column(AgingBandBufCol5Amt; TempAgingBandBuf."Column 5 Amt.")
                        {
                            AutoFormatType = 1;
                            AutoFormatExpression = TempAgingBandBuf."Currency Code";
                        }
                        column(AgingBandCurrencyCode; AgingBandCurrencyCode)
                        {
                        }
                        column(beforeCaption; beforeCaptionLbl)
                        {
                        }
                        column(AgingDateHeader1; AgingDateHeader1)
                        {
                        }
                        column(AgingDateHeader2; AgingDateHeader2)
                        {
                        }
                        column(AgingDateHeader3; AgingDateHeader3)
                        {
                        }
                        column(AgingDateHeader4; AgingDateHeader4)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            IF Number = 1 THEN BEGIN
                              IF NOT TempAgingBandBuf.FIND('-') THEN
                                CurrReport.BREAK;
                            END ELSE
                              IF TempAgingBandBuf.NEXT = 0 THEN
                                CurrReport.BREAK;
                            AgingBandCurrencyCode := TempAgingBandBuf."Currency Code";
                            IF AgingBandCurrencyCode = '' THEN
                              AgingBandCurrencyCode := GLSetup."LCY Code";
                        end;
                    }

                    trigger OnPreDataItem()
                    begin
                        IF NOT IncludeAgingBand THEN
                          CurrReport.BREAK
                    end;
                }
            }
            dataitem(LetterText; Integer)
            {
                DataItemTableView = sorting(Number) where(Number = const(1));
                column(GreetingText; GreetingLbl)
                {
                }
                column(BodyText; BodyLbl)
                {
                }
                column(ClosingText; ClosingLbl)
                {
                }
            }

            trigger OnPreDataItem()
            begin
                VerifyDates;
                AgingBandEndingDate := EndDate;
                CalcAgingBandDates;

                CompanyInfo.GET;
                FormatAddr.Company(CompanyAddr,CompanyInfo);
                CompanyInfo.CALCFIELDS(Picture);

                TempCurrency2.Code := '';
                TempCurrency2.INSERT;
                COPYFILTER("Currency Filter",Currency.Code);
                IF Currency.FIND('-') THEN
                  REPEAT
                    TempCurrency2 := Currency;
                    TempCurrency2.INSERT;
                  UNTIL Currency.NEXT = 0;
            end;

            trigger OnAfterGetRecord()
            begin
                TempAgingBandBuf.DELETEALL;
                CurrReport.LANGUAGE := LanguageVar.GetLanguageIdOrDefault("Language Code");
                PrintLine := FALSE;
                Cust2 := Customer;
                COPYFILTER("Currency Filter",TempCurrency2.Code);
                IF PrintAllHavingBal THEN BEGIN
                  IF TempCurrency2.FIND('-') THEN
                    REPEAT
                      Cust2.SETRANGE("Date Filter",0D,EndDate);
                      Cust2.SETRANGE("Currency Filter",TempCurrency2.Code);
                      Cust2.CALCFIELDS("Net Change");
                      PrintLine := Cust2."Net Change" <> 0;
                    UNTIL (TempCurrency2.NEXT = 0) OR PrintLine;
                END;
                IF (NOT PrintLine) AND PrintAllHavingEntry THEN BEGIN
                  CustLedgerEntry.RESET;
                  CustLedgerEntry.SETCURRENTKEY("Customer No.","Posting Date");
                  CustLedgerEntry.SETRANGE("Customer No.","No.");
                  CustLedgerEntry.SETRANGE("Posting Date",StartDate,EndDate);
                  COPYFILTER("Currency Filter",CustLedgerEntry."Currency Code");
                  PrintLine := NOT CustLedgerEntry.ISEMPTY;
                END;
                IF NOT PrintLine THEN
                  CurrReport.SKIP;

                FormatAddr.Customer(CustAddr,Customer);
                CurrReport.PAGENO := 1;

                IF NOT IsReportInPreviewMode THEN BEGIN
                  LOCKTABLE;
                  FIND;
                  "Last Statement No." := "Last Statement No." + 1;
                  MODIFY;
                  COMMIT;
                END ELSE
                  "Last Statement No." := "Last Statement No." + 1;

                IsFirstLoop := FALSE;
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
                group(Control5)
                {
                    Caption = 'Options';
                    field("Start Date"; StartDate)
                    {
                        Caption = 'Start Date';
                        ToolTip = 'Specifies the date from which the report or batch job processes information.';
                        ApplicationArea = Basic, Suite;
                    }
                    field("End Date"; EndDate)
                    {
                        Caption = 'End Date';
                        ToolTip = 'Specifies the date to which the report or batch job processes information.';
                        ApplicationArea = Basic, Suite;
                    }
                    field(ShowOverdueEntries; PrintEntriesDue)
                    {
                        Caption = 'Show Overdue Entries';
                        ToolTip = 'Specifies if you want overdue entries to be shown separately for each currency.';
                        ApplicationArea = Basic, Suite;
                    }
                    group(Include)
                    {
                        Caption = 'Include';
                        field(IncludeAllCustomerswithLE; PrintAllHavingEntry)
                        {
                            Caption = 'Include All Customers with Ledger Entries';
                            ToolTip = 'Specifies if you want entries displayed for customers that have ledger entries at the end of the selected period.';
                            ApplicationArea = Basic, Suite;
                            MultiLine = true;

                            trigger OnValidate()
                            begin
                                IF NOT PrintAllHavingEntry THEN
                                  PrintAllHavingBal := TRUE;
                            end;
                        }
                        field(IncludeAllCustomerswithBalance; PrintAllHavingBal)
                        {
                            Caption = 'Include All Customers with a Balance';
                            ToolTip = 'Specifies if you want entries displayed for customers that have a balance at the end of the selected period.';
                            ApplicationArea = Basic, Suite;
                            MultiLine = true;

                            trigger OnValidate()
                            begin
                                IF NOT PrintAllHavingBal THEN
                                  PrintAllHavingEntry := TRUE;
                            end;
                        }
                        field(IncludeReversedEntries; PrintReversedEntries)
                        {
                            Caption = 'Include Reversed Entries';
                            ToolTip = 'Specifies if you want to include reversed entries in the report.';
                            ApplicationArea = Basic, Suite;
                        }
                        field(IncludeUnappliedEntries; PrintUnappliedEntries)
                        {
                            Caption = 'Include Unapplied Entries';
                            ToolTip = 'Specifies if you want to include unapplied entries in the report.';
                            ApplicationArea = Basic, Suite;
                        }
                    }
                    group(Control15)
                    {
                        Caption = 'Aging Band';
                        field(IncludeAgingBand; IncludeAgingBand)
                        {
                            Caption = 'Include Aging Band';
                            ToolTip = 'Specifies if you want an aging band to be included in the document. If you place a check mark here, you must also fill in the Aging Band Period Length and Aging Band by fields.';
                            ApplicationArea = Basic, Suite;
                        }
                        field(AgingBandPeriodLengt; PeriodLength)
                        {
                            Caption = 'Aging Band Period Length';
                            ToolTip = 'Specifies the length of each of the four periods in the aging band, for example, enter "1M" for one month. The most recent period will end on the last day of the period in the Date Filter field.';
                            ApplicationArea = Basic, Suite;
                        }
                        field(AgingBandby; DateChoice)
                        {
                            Caption = 'Aging Band by';
                            ToolTip = 'Specifies if the aging band will be calculated from the due date or from the posting date.';
                            OptionCaption = 'Due Date,Posting Date';
                            ApplicationArea = Basic, Suite;
                        }
                    }
                    field(LogInteraction; LogInteraction)
                    {
                        Caption = 'Log Interaction';
                        ToolTip = 'Specifies if you want the program to log this interaction.';
                        ApplicationArea = Basic, Suite;
                        Enabled = LogInteractionEnable;
                    }
                }
                group("Output Options")
                {
                    Caption = 'Output Options';
                    field(ReportOutput; SupportedOutputMethod)
                    {
                        Caption = 'Report Output';
                        ToolTip = 'Specifies the output of the scheduled report, such as PDF or Word.';
                        OptionCaption = 'Print,Preview,Word,PDF,Email,XML - RDLC layouts only';
                        ApplicationArea = Basic, Suite;

                        trigger OnValidate()
                        var
                            CustomLayoutReporting: Codeunit "Custom Layout Reporting";
                        begin
                            ShowPrintRemaining := (SupportedOutputMethod = SupportedOutputMethod::Email);

                            CASE SupportedOutputMethod OF
                              SupportedOutputMethod::Print:
                                ChosenOutputMethod := CustomLayoutReporting.GetPrintOption;
                              SupportedOutputMethod::Preview:
                                ChosenOutputMethod := CustomLayoutReporting.GetPreviewOption;
                              SupportedOutputMethod::Word:
                                ChosenOutputMethod := CustomLayoutReporting.GetWordOption;
                              SupportedOutputMethod::PDF:
                                ChosenOutputMethod := CustomLayoutReporting.GetPDFOption;
                              SupportedOutputMethod::Email:
                                ChosenOutputMethod := CustomLayoutReporting.GetEmailOption;
                              SupportedOutputMethod::XML:
                                ChosenOutputMethod := CustomLayoutReporting.GetXMLOption;
                            END;
                        end;
                    }
                    field(ChosenOutput; ChosenOutputMethod)
                    {
                        ApplicationArea = Basic, Suite;
                        Visible = false;
                    }
                    group(EmailOptions)
                    {
                        Caption = 'Email Options';
                        Visible = ShowPrintRemaining;
                        field(PrintMissingAddresses; PrintRemaining)
                        {
                            Caption = 'Print remaining statements';
                            ToolTip = 'Specifies that amounts remaining to be paid will be included.';
                            ApplicationArea = Basic, Suite;
                        }
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            InitRequestPageDataInternal;
        end;
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/GrantorStatement.rdlc';
        }
        layout(WordLayout)
        {
            Type = Word;
            LayoutFile = './src/Report/Layouts/GrantorStatement.docx';
        }
    }

    var
        EntriesLbl: Label 'Entries %1';
        OverdueEntriesLbl: Label 'Overdue Entries %1';
        StatementLbl: Label 'Statement ';
        GLSetup: Record "General Ledger Setup";
        SalesSetup: Record "Sales & Receivables Setup";
        CompanyInfo: Record "Company Information";
        CompanyInfo1: Record "Company Information";
        CompanyInfo2: Record "Company Information";
        CompanyInfo3: Record "Company Information";
        Cust2: Record Customer;
        Currency: Record Currency;
        TempCurrency2: Record Currency temporary;
        LanguageVar: Codeunit Language;
        CustLedgerEntry: Record "Cust. Ledger Entry";
        DetailedCustLedgEntry2: Record "Detailed Cust. Ledg. Entry";
        TempAgingBandBuf: Record "Aging Band Buffer" temporary;
        FormatAddr: Codeunit "Format Address";
        SegManagement: Codeunit SegManagement;
        PrintAllHavingEntry: Boolean;
        PrintAllHavingBal: Boolean;
        PrintEntriesDue: Boolean;
        PrintUnappliedEntries: Boolean;
        PrintReversedEntries: Boolean;
        PrintLine: Boolean;
        LogInteraction: Boolean;
        EntriesExists: Boolean;
        StartDate: Date;
        EndDate: Date;
        DueDate: Date;
        CustAddr: array[8] of Text[90];
        CompanyAddr: array[8] of Text[90];
        Description: Text[50];
        StartBalance: Decimal;
        CustBalance: Decimal;
        RemainingAmount: Decimal;
        CurrencyCode3: Code[10];
        MulticurrencyAppLbl: Label 'Multicurrency Application';
        PaymentDiscountLbl: Label 'Payment Discount';
        RoundingLbl: Label 'Rounding';
        PeriodLength: DateFormula;
        PeriodLength2: DateFormula;
        DateChoice: Option "Due Date","Posting Date";
        AgingDate: array[5] of Date;
        AgingBandPeriodErr: Label 'You must specify the Aging Band Period Length.';
        AgingBandEndingDate: Date;
        AgingBandEndErr: Label 'You must specify Aging Band Ending Date.';
        AgedSummaryLbl: Label 'Aged Summary by %1 (%2 by %3)';
        IncludeAgingBand: Boolean;
        PeriodLengthErr: Label 'Period Length is out of range.';
        AgingBandCurrencyCode: Code[20];
        DuePostingDateLbl: Label 'Due Date,Posting Date';
        WriteoffsLbl: Label 'Application Writeoffs';
        LogInteractionEnable: Boolean;
        PeriodSeparatorLbl: Label '-%1';
        StatementCaptionLbl: Label 'Statement';
        PhoneNo_CompanyInfoCaptionLbl: Label 'Phone No.';
        VATRegNo_CompanyInfoCaptionLbl: Label 'VAT Registration No.';
        GiroNo_CompanyInfoCaptionLbl: Label 'Giro No.';
        BankName_CompanyInfoCaptionLbl: Label 'Bank';
        BankAccNo_CompanyInfoCaptionLbl: Label 'Account No.';
        No1_CustCaptionLbl: Label 'Customer No.';
        StartDateCaptionLbl: Label 'Starting Date';
        EndDateCaptionLbl: Label 'Ending Date';
        LastStatmntNo_CustCaptionLbl: Label 'Statement No.';
        PostDate_DtldCustLedgEntriesCaptionLbl: Label 'Posting Date';
        DueDate_CustLedgEntry2CaptionLbl: Label 'Due Date';
        CustBalanceCaptionLbl: Label 'Balance';
        beforeCaptionLbl: Label '..before';
        isInitialized: Boolean;
        CompanyInfoHomepageCaptionLbl: Label 'Home Page';
        CompanyInfoEmailCaptionLbl: Label 'Email';
        DocDateCaptionLbl: Label 'Document Date';
        Total_CaptionLbl: Label 'Total';
        BlankStartDateErr: Label 'Start Date must have a value.';
        BlankEndDateErr: Label 'End Date must have a value.';
        StartDateLaterTheEndDateErr: Label 'Start date must be earlier than End date.';
        IsFirstLoop: Boolean;
        CurrReportPageNoCaptionLbl: Label 'Page';
        IsFirstPrintLine: Boolean;
        IsNewCustCurrencyGroup: Boolean;
        AgingDateHeader1: Text;
        AgingDateHeader2: Text;
        AgingDateHeader3: Text;
        AgingDateHeader4: Text;
        SupportedOutputMethod: Option Print,Preview,Word,PDF,Email,XML;
        ChosenOutputMethod: Integer;
        PrintRemaining: Boolean;
        ShowPrintRemaining: Boolean;
        CustBalance2: Decimal;
        GreetingLbl: Label 'Hello';
        ClosingLbl: Label 'Sincerely';
        BodyLbl: Label 'Thank you for your business. Your statement is attached to this message.';

    local procedure GetDate(PostingDate: Date; DueDate: Date): Date
    begin
        IF DateChoice = DateChoice::"Posting Date" THEN
          EXIT(PostingDate);

        EXIT(DueDate);
    end;

    local procedure CalcAgingBandDates()
    begin
        IF NOT IncludeAgingBand THEN
          EXIT;
        IF AgingBandEndingDate = 0D THEN
          ERROR(AgingBandEndErr);
        IF FORMAT(PeriodLength) = '' THEN
          ERROR(AgingBandPeriodErr);
        EVALUATE(PeriodLength2,STRSUBSTNO(PeriodSeparatorLbl,PeriodLength));
        AgingDate[5] := AgingBandEndingDate;
        AgingDate[4] := CALCDATE(PeriodLength2,AgingDate[5]);
        AgingDate[3] := CALCDATE(PeriodLength2,AgingDate[4]);
        AgingDate[2] := CALCDATE(PeriodLength2,AgingDate[3]);
        AgingDate[1] := CALCDATE(PeriodLength2,AgingDate[2]);
        IF AgingDate[2] <= AgingDate[1] THEN
          ERROR(PeriodLengthErr);

        AgingDateHeader1 := FORMAT(AgingDate[1]) + ' - ' + FORMAT(AgingDate[2]);
        AgingDateHeader2 := FORMAT(AgingDate[2] + 1) + ' - ' + FORMAT(AgingDate[3]);
        AgingDateHeader3 := FORMAT(AgingDate[3] + 1) + ' - ' + FORMAT(AgingDate[4]);
        AgingDateHeader4 := FORMAT(AgingDate[4] + 1);
    end;

    local procedure UpdateBuffer(CurrencyCode: Code[10]; Date: Date; Amount: Decimal)
    var
        I: Integer;
        GoOn: Boolean;
    begin
        TempAgingBandBuf.INIT;
        TempAgingBandBuf."Currency Code" := CurrencyCode;
        IF NOT TempAgingBandBuf.FIND THEN
          TempAgingBandBuf.INSERT;
        I := 1;
        GoOn := TRUE;
        WHILE (I <= 5) AND GoOn DO BEGIN
          IF Date <= AgingDate[I] THEN
            IF I = 1 THEN BEGIN
              TempAgingBandBuf."Column 1 Amt." := TempAgingBandBuf."Column 1 Amt." + Amount;
              GoOn := FALSE;
            END;
          IF Date <= AgingDate[I] THEN
            IF I = 2 THEN BEGIN
              TempAgingBandBuf."Column 2 Amt." := TempAgingBandBuf."Column 2 Amt." + Amount;
              GoOn := FALSE;
            END;
          IF Date <= AgingDate[I] THEN
            IF I = 3 THEN BEGIN
              TempAgingBandBuf."Column 3 Amt." := TempAgingBandBuf."Column 3 Amt." + Amount;
              GoOn := FALSE;
            END;
          IF Date <= AgingDate[I] THEN
            IF I = 4 THEN BEGIN
              TempAgingBandBuf."Column 4 Amt." := TempAgingBandBuf."Column 4 Amt." + Amount;
              GoOn := FALSE;
            END;
          IF Date <= AgingDate[I] THEN
            IF I = 5 THEN BEGIN
              TempAgingBandBuf."Column 5 Amt." := TempAgingBandBuf."Column 5 Amt." + Amount;
              GoOn := FALSE;
            END;
          I := I + 1;
        END;
        TempAgingBandBuf.MODIFY;
    end;

    procedure SkipReversedUnapplied(var DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry"): Boolean
    var
        CustLedgEntry: Record "Cust. Ledger Entry";
    begin
        IF PrintReversedEntries AND PrintUnappliedEntries THEN
          EXIT(FALSE);
        IF NOT PrintUnappliedEntries THEN
          IF DetailedCustLedgEntry.Unapplied THEN
            EXIT(TRUE);
        IF NOT PrintReversedEntries THEN BEGIN
          CustLedgEntry.GET(DetailedCustLedgEntry."Cust. Ledger Entry No.");
          IF CustLedgEntry.Reversed THEN
            EXIT(TRUE);
        END;
        EXIT(FALSE);
    end;

    procedure InitializeRequest(NewPrintEntriesDue: Boolean; NewPrintAllHavingEntry: Boolean; NewPrintAllHavingBal: Boolean; NewPrintReversedEntries: Boolean; NewPrintUnappliedEntries: Boolean; NewIncludeAgingBand: Boolean; NewPeriodLength: Text[30]; NewDateChoice: Option "Due Date","Posting Date"; NewLogInteraction: Boolean; NewStartDate: Date; NewEndDate: Date)
    begin
        InitRequestPageDataInternal;

        PrintEntriesDue := NewPrintEntriesDue;
        PrintAllHavingEntry := NewPrintAllHavingEntry;
        PrintAllHavingBal := NewPrintAllHavingBal;
        PrintReversedEntries := NewPrintReversedEntries;
        PrintUnappliedEntries := NewPrintUnappliedEntries;
        IncludeAgingBand := NewIncludeAgingBand;
        EVALUATE(PeriodLength,NewPeriodLength);
        DateChoice := NewDateChoice;
        LogInteraction := NewLogInteraction;
        StartDate := NewStartDate;
        EndDate := NewEndDate;
    end;

    local procedure IsReportInPreviewMode(): Boolean
    var
        MailManagement: Codeunit "Mail Management";
    begin
        EXIT(CurrReport.PREVIEW OR MailManagement.IsHandlingGetEmailBody);
    end;

    procedure InitRequestPageDataInternal()
    begin
        IF isInitialized THEN
          EXIT;

        isInitialized := TRUE;

        IF (NOT PrintAllHavingEntry) AND (NOT PrintAllHavingBal) THEN
          PrintAllHavingBal := TRUE;

        LogInteraction := SegManagement.FindInteractionTemplateCode("Interaction Log Entry Document Type"::"Sales Stmnt.") <> '';
        LogInteractionEnable := LogInteraction;

        IF FORMAT(PeriodLength) = '' THEN
          EVALUATE(PeriodLength,'<1M+CM>');

        ShowPrintRemaining := (SupportedOutputMethod = SupportedOutputMethod::Email);
    end;

    local procedure VerifyDates()
    begin
        IF StartDate = 0D THEN
          ERROR(BlankStartDateErr);
        IF EndDate = 0D THEN
          ERROR(BlankEndDateErr);
        IF StartDate > EndDate THEN
          ERROR(StartDateLaterTheEndDateErr);
    end;

    trigger OnInitReport()
    begin
        GLSetup.GET;
        SalesSetup.GET;

        CASE SalesSetup."Logo Position on Documents" OF
          SalesSetup."Logo Position on Documents"::"No Logo":
            ;
          SalesSetup."Logo Position on Documents"::Left:
            BEGIN
              CompanyInfo1.GET;
              CompanyInfo1.CALCFIELDS(Picture);
            END;
          SalesSetup."Logo Position on Documents"::Center:
            BEGIN
              CompanyInfo2.GET;
              CompanyInfo2.CALCFIELDS(Picture);
            END;
          SalesSetup."Logo Position on Documents"::Right:
            BEGIN
              CompanyInfo3.GET;
              CompanyInfo3.CALCFIELDS(Picture);
            END;
        END;

        LogInteractionEnable := TRUE;
    end;

    trigger OnPreReport()
    begin
        InitRequestPageDataInternal;
    end;

    trigger OnPostReport()
    begin
        IF LogInteraction AND NOT IsReportInPreviewMode THEN
          IF Customer.FINDSET THEN
            REPEAT
              SegManagement.LogDocument(
                7,FORMAT(Customer."Last Statement No."),0,0,DATABASE::Customer,Customer."No.",Customer."Salesperson Code",'',
                StatementLbl + FORMAT(Customer."Last Statement No."),'');
            UNTIL Customer.NEXT = 0;
    end;
}
