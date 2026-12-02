page 65042 "Funding Agency Card"
{
    Caption = 'Funding Agency Card';
    SourceTable = Customer;
    PageType = Card;
    RefreshOnActivate = true;
    PromotedActionCategories = 'New,Process,Report,New Document,Approve,Request Approval,Prices and Discounts,Navigate,Customer';

    layout
    {
        area(Content)
        {
            group(Control1)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    ToolTip = 'Specifies the number of the customer. The field is either filled automatically from a defined number series, or you enter the number manually because you have enabled manual number entry in the number-series setup.';
                    ApplicationArea = All;
                    Importance = Additional;
                    Visible = NoFieldVisible;

                    trigger OnAssistEdit()
                    begin
                        IF AssistEdit(xRec) THEN
                          CurrPage.UPDATE;
                    end;
                }
                field(Name; Name)
                {
                    ToolTip = 'Specifies the customer''s name. This name will appear on all sales documents for the customer. You can enter a maximum of 50 characters, both numbers and letters.';
                    ApplicationArea = All;
                    Importance = Promoted;
                    ShowMandatory = true;
                }
                field("Search Name"; "Search Name")
                {
                    ToolTip = 'Specifies an alternate name that you can use to search for a customer.';
                    ApplicationArea = Advanced;
                    Importance = Additional;
                    Visible = false;
                }
                field("IC Partner Code"; "IC Partner Code")
                {
                    ToolTip = 'Specifies the customer''s intercompany partner code.';
                    ApplicationArea = Intercompany;
                    Importance = Additional;
                }
                field("Balance (LCY)"; "Balance (LCY)")
                {
                    ToolTip = 'Specifies the payment amount that the customer owes for completed sales. This value is also known as the customer''s balance.';
                    ApplicationArea = Basic, Suite;

                    trigger OnDrillDown()
                    begin
                        OpenCustomerLedgerEntries(FALSE);
                    end;
                }
                field("Balance Due (LCY)"; "Balance Due (LCY)")
                {
                    ToolTip = 'Specifies payments from the customer that are overdue per today''s date.';
                    ApplicationArea = Basic, Suite;

                    trigger OnDrillDown()
                    begin
                        OpenCustomerLedgerEntries(TRUE);
                    end;
                }
                field("Credit Limit (LCY)"; "Credit Limit (LCY)")
                {
                    ToolTip = 'Specifies the maximum amount you allow the customer to exceed the payment balance before warnings are issued.';
                    ApplicationArea = Basic, Suite;
                    StyleExpr = StyleTxt;

                    trigger OnValidate()
                    begin
                        StyleTxt := SetStyle;
                    end;
                }
                field(Blocked; Blocked)
                {
                    ToolTip = 'Specifies which transactions with the customer that cannot be blocked, for example, because the customer is insolvent.';
                    ApplicationArea = Basic, Suite;
                }
                field("Privacy Blocked"; "Privacy Blocked")
                {
                    ToolTip = 'Specifies whether to limit access to data for the data subject during daily operations. This is useful, for example, when protecting data from changes while it is under privacy review.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Salesperson Code"; "Salesperson Code")
                {
                    ToolTip = 'Specifies a code for the salesperson who normally handles this customer''s account.';
                    ApplicationArea = Suite;
                    Importance = Additional;
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                    ToolTip = 'Specifies the code for the responsibility center that will administer this customer by default.';
                    ApplicationArea = Suite;
                    Importance = Additional;
                }
                field("Service Zone Code"; "Service Zone Code")
                {
                    ToolTip = 'Specifies the code for the service zone that is assigned to the customer.';
                    ApplicationArea = Service;
                    Importance = Additional;
                }
                field("Document Sending Profile"; "Document Sending Profile")
                {
                    ToolTip = 'Specifies the preferred method of sending documents to this customer, so that you do not have to select a sending option every time that you post and send a document to the customer. Sales documents to this customer will be sent using the specified sending profile and will override the default document sending profile.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field(TotalSales2; GetTotalSales)
                {
                    Caption = 'Total Sales';
                    ToolTip = 'Specifies your total sales turnover with the customer in the current fiscal year. It is calculated from amounts excluding VAT on all completed and open invoices and credit memos.';
                    ApplicationArea = Basic, Suite;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field(Control72; CustSalesLCY - CustProfit - AdjmtCostLCY)
                {
                    Caption = 'Costs (LCY)';
                    ToolTip = 'Specifies how much cost you have incurred from the customer in the current fiscal year.';
                    ApplicationArea = Basic, Suite;
                    AutoFormatType = 1;
                }
                field(AdjCustProfit; AdjCustProfit)
                {
                    Caption = 'Profit (LCY)';
                    ToolTip = 'Specifies how much profit you have made from the customer in the current fiscal year.';
                    ApplicationArea = Basic, Suite;
                    AutoFormatType = 1;
                    Importance = Additional;
                    Editable = false;
                }
                field(AdjProfitPct; AdjProfitPct)
                {
                    Caption = 'Profit %';
                    ToolTip = 'Specifies how much profit you have made from the customer in the current fiscal year, expressed as a percentage of the customer''s total sales.';
                    ApplicationArea = Basic, Suite;
                    DecimalPlaces = 1 : 1;
                    Importance = Additional;
                    Editable = false;
                }
                field("Last Date Modified"; "Last Date Modified")
                {
                    ToolTip = 'Specifies when the customer card was last modified.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
            }
            group(Control1902768601)
            {
                Caption = 'Address & Contact';
                group(AddressDetails)
                {
                    Caption = 'Address';
                    field(Address; Address)
                    {
                        ToolTip = 'Specifies the customer''s address. This address will appear on all sales documents for the customer.';
                        ApplicationArea = Basic, Suite;
                    }
                    field("Address 2"; "Address 2")
                    {
                        ToolTip = 'Specifies additional address information.';
                        ApplicationArea = Basic, Suite;
                    }
                    field(City; City)
                    {
                        ToolTip = 'Specifies the customer''s city.';
                        ApplicationArea = Basic, Suite;
                    }
                    group(Control10)
                    {
                        Visible = IsCountyVisible;
                        field(County; County)
                        {
                            ToolTip = 'Specifies the state, province or county as a part of the address.';
                            ApplicationArea = Basic, Suite;
                        }
                    }
                    field("Post Code"; "Post Code")
                    {
                        ToolTip = 'Specifies the postal code.';
                        ApplicationArea = Basic, Suite;
                        Importance = Promoted;
                    }
                    field("Country/Region Code"; "Country/Region Code")
                    {
                        ToolTip = 'Specifies the country/region of the address.';
                        ApplicationArea = Basic, Suite;

                        trigger OnValidate()
                        begin
                            IsCountyVisible := FormatAddress.UseCounty("Country/Region Code");
                        end;
                    }
                    field(ShowMap; ShowMapLbl)
                    {
                        ToolTip = 'Specifies the customer''s address on your preferred map website.';
                        ApplicationArea = Basic, Suite;
                        Editable = false;
                        Style = StrongAccent;
                        StyleExpr = TRUE;
                        ShowCaption = false;

                        trigger OnDrillDown()
                        begin
                            CurrPage.UPDATE(TRUE);
                            DisplayMap;
                        end;
                    }
                }
                group(ContactDetails)
                {
                    Caption = 'Contact';
                    field("Primary Contact No."; "Primary Contact No.")
                    {
                        Caption = 'Primary Contact Code';
                        ToolTip = 'Specifies the primary contact number for the customer.';
                        ApplicationArea = Basic, Suite;
                    }
                    field(ContactName; Contact)
                    {
                        Caption = 'Contact Name';
                        ToolTip = 'Specifies the name of the person you regularly contact when you do business with this customer.';
                        ApplicationArea = Basic, Suite;
                        Importance = Promoted;
                        Editable = ContactEditable;

                        trigger OnValidate()
                        begin
                            ContactOnAfterValidate;
                        end;
                    }
                    field("Phone No."; "Phone No.")
                    {
                        ToolTip = 'Specifies the customer''s telephone number.';
                        ApplicationArea = Basic, Suite;
                    }
                    field("E-Mail"; "E-Mail")
                    {
                        ExtendedDatatype = EMail;
                        ToolTip = 'Specifies the customer''s email address.';
                        ApplicationArea = Basic, Suite;
                        Importance = Promoted;
                    }
                    field("Fax No."; "Fax No.")
                    {
                        ToolTip = 'Specifies the customer''s fax number.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                    }
                    field("Home Page"; "Home Page")
                    {
                        ToolTip = 'Specifies the customer''s home page address.';
                        ApplicationArea = Basic, Suite;
                    }
                    field("Language Code"; "Language Code")
                    {
                        ToolTip = 'Specifies the language to be used on printouts for this customer.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                    }
                }
            }
            group(Control1905885101)
            {
                Caption = 'Invoicing';
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                    Caption = 'Bill-to Customer';
                    ToolTip = 'Specifies a different customer who will be invoiced for products that you sell to the customer in the Name field on the customer card.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("VAT Registration No."; "VAT Registration No.")
                {
                    ToolTip = 'Specifies the customer''s VAT registration number for customers in EU countries/regions.';
                    ApplicationArea = Basic, Suite;

                    trigger OnDrillDown()
                    var
                        VATRegistrationLogMgt: Codeunit "VAT Registration Log Mgt.";
                    begin
                        VATRegistrationLogMgt.AssistEditCustomerVATReg(Rec);
                    end;
                }
                field(GLN; GLN)
                {
                    ToolTip = 'Specifies the customer in connection with electronic document sending.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Copy Sell-to Addr. to Qte From"; "Copy Sell-to Addr. to Qte From")
                {
                    ToolTip = 'Specifies which customer address is inserted on sales quotes that you create for the customer.';
                    ApplicationArea = Basic, Suite;
                }
                field("Invoice Copies"; "Invoice Copies")
                {
                    ToolTip = 'Specifies how many copies of an invoice for the customer will be printed at a time.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                group(PostingDetails)
                {
                    Caption = 'Posting Details';
                    field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                    {
                        ToolTip = 'Specifies the customer''s trade type to link transactions made for this customer with the appropriate general ledger account according to the general posting setup.';
                        ApplicationArea = Basic, Suite;
                        Importance = Promoted;
                        ShowMandatory = true;
                    }
                    field("VAT Bus. Posting Group"; "VAT Bus. Posting Group")
                    {
                        ToolTip = 'Specifies the customer''s VAT specification to link transactions made for this customer to.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                    }
                    field("Customer Posting Group"; "Customer Posting Group")
                    {
                        ToolTip = 'Specifies the customer''s market type to link business transactions to.';
                        ApplicationArea = Basic, Suite;
                        Importance = Promoted;
                        ShowMandatory = true;
                    }
                }
                group(PricesandDiscounts)
                {
                    Caption = 'Prices and Discounts';
                    field("Currency Code"; "Currency Code")
                    {
                        ToolTip = 'Specifies the default currency for the customer.';
                        ApplicationArea = Suite;
                        Importance = Additional;
                    }
                    field("Customer Price Group"; "Customer Price Group")
                    {
                        ToolTip = 'Specifies the customer price group code, which you can use to set up special sales prices in the Sales Prices window.';
                        ApplicationArea = Basic, Suite;
                        Importance = Promoted;
                    }
                    field("Customer Disc. Group"; "Customer Disc. Group")
                    {
                        ToolTip = 'Specifies the customer discount group code, which you can use as a criterion to set up special discounts in the Sales Line Discounts window.';
                        ApplicationArea = Basic, Suite;
                        Importance = Promoted;
                    }
                    field("Allow Line Disc."; "Allow Line Disc.")
                    {
                        ToolTip = 'Specifies if a sales line discount is calculated when a special sales price is offered according to setup in the Sales Prices window.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                    }
                    field("Invoice Disc. Code"; "Invoice Disc. Code")
                    {
                        ToolTip = 'Specifies a code for the invoice discount terms that you have defined for the customer.';
                        ApplicationArea = Basic, Suite;
                        NotBlank = true;
                        Importance = Additional;
                    }
                    field("Prices Including VAT"; "Prices Including VAT")
                    {
                        ToolTip = 'Specifies if the Unit Price and Line Amount fields on document lines should be shown with or without VAT.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                    }
                }
            }
            group(Control1901677601)
            {
                Caption = 'Payments';
                field("Prepayment %"; "Prepayment %")
                {
                    ToolTip = 'Specifies a prepayment percentage that applies to all orders for this customer, regardless of the items or services on the order lines.';
                    ApplicationArea = Prepayments;
                    Importance = Additional;
                }
                field("Application Method"; "Application Method")
                {
                    ToolTip = 'Specifies how to apply payments to entries for this customer.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Partner Type"; "Partner Type")
                {
                    ToolTip = 'Specifies for direct debit collections if the customer that the payment is collected from is a person or a company.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Payment Terms Code"; "Payment Terms Code")
                {
                    ToolTip = 'Specifies a code that indicates the payment terms that you require of the customer.';
                    ApplicationArea = Basic, Suite;
                    Importance = Promoted;
                    ShowMandatory = true;
                }
                field("Payment Method Code"; "Payment Method Code")
                {
                    ToolTip = 'Specifies how the customer usually submits payment, such as bank transfer or check.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Reminder Terms Code"; "Reminder Terms Code")
                {
                    ToolTip = 'Specifies how reminders about late payments are handled for this customer.';
                    ApplicationArea = Suite;
                    Importance = Additional;
                }
                field("Fin. Charge Terms Code"; "Fin. Charge Terms Code")
                {
                    ToolTip = 'Specifies finance charges are calculated for the customer.';
                    ApplicationArea = Suite;
                    Importance = Additional;
                }
                field("Cash Flow Payment Terms Code"; "Cash Flow Payment Terms Code")
                {
                    ToolTip = 'Specifies a payment term that will be used to calculate cash flow for the customer.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Print Statements"; "Print Statements")
                {
                    ToolTip = 'Specifies whether to include this customer when you print the Statement report.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Last Statement No."; "Last Statement No.")
                {
                    ToolTip = 'Specifies the number of the last statement that was printed for this customer.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Block Payment Tolerance"; "Block Payment Tolerance")
                {
                    ToolTip = 'Specifies that the customer is not allowed a payment tolerance.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Preferred Bank Account Code"; "Preferred Bank Account Code")
                {
                    ToolTip = 'Specifies the customer''s bank account that will be used by default when you process refunds to the customer and direct debit collections.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Customer's Bank"; "Employee's Bank")
                {
                }
                field("Bank Name"; "Bank Name")
                {
                }
                field("Bank Branch"; "Bank Branch")
                {
                }
                field("Bank Branch Name"; "Bank Branch Name")
                {
                }
                field("Bank Account Number"; "Bank Account Number")
                {
                }
            }
            group(Control1906801201)
            {
                Caption = 'Shipping';
                field("Location Code"; "Location Code")
                {
                    ToolTip = 'Specifies from which location sales to this customer will be processed by default.';
                    ApplicationArea = Location;
                    Importance = Promoted;
                }
                field("Combine Shipments"; "Combine Shipments")
                {
                    ToolTip = 'Specifies if several orders delivered to the customer can appear on the same sales invoice.';
                    ApplicationArea = Basic, Suite;
                }
                field(Reserve; Reserve)
                {
                    ToolTip = 'Specifies whether items will never, automatically (Always), or optionally be reserved for this customer.';
                    ApplicationArea = Reservation;
                }
                field("Shipping Advice"; "Shipping Advice")
                {
                    ToolTip = 'Specifies if the customer accepts partial shipment of orders.';
                    ApplicationArea = Basic, Suite;
                    Importance = Promoted;
                }
                group(Control145)
                {
                    Caption = 'Shipment Method';
                    field("Shipment Method Code"; "Shipment Method Code")
                    {
                        Caption = 'Code';
                        ToolTip = 'Specifies which shipment method to use when you ship items to the customer.';
                        ApplicationArea = Basic, Suite;
                        Importance = Promoted;
                    }
                    field("Shipping Agent Code"; "Shipping Agent Code")
                    {
                        Caption = 'Agent';
                        ToolTip = 'Specifies which shipping company is used when you ship items to the customer.';
                        ApplicationArea = Suite;
                        Importance = Additional;
                    }
                    field("Shipping Agent Service Code"; "Shipping Agent Service Code")
                    {
                        Caption = 'Agent Service';
                        ToolTip = 'Specifies the code for the shipping agent service to use for this customer.';
                        ApplicationArea = Suite;
                        Importance = Additional;
                    }
                }
                field("Shipping Time"; "Shipping Time")
                {
                    ToolTip = 'Specifies how long it takes from when the items are shipped from the warehouse to when they are delivered.';
                    ApplicationArea = Suite;
                    Importance = Additional;
                }
                field("Base Calendar Code"; "Base Calendar Code")
                {
                    DrillDown = false;
                    ToolTip = 'Specifies a customizable calendar for shipment planning that holds the customer''s working days and holidays.';
                    ApplicationArea = Basic, Suite;
                }
                // BC29: 'Codeunit Microsoft.Foundation.Calendar."Calendar Management"' does not contain a definition for 'CustomizedCalendarExistText'
                // field("Customized Calendar"; CalendarMgmt.CustomizedCalendarExistText(CustomizedCalendar."Source Type"::Customer,"No.",'',"Base Calendar Code"))
                // {
                    // Caption = 'Customized Calendar';
                    // ToolTip = 'Specifies that you have set up a customized version of a base calendar.';
                    // ApplicationArea = Basic, Suite;
                    // Editable = false;

                    // trigger OnDrillDown()
                    // begin
                        // CurrPage.SAVERECORD;
                        // TESTFIELD("Base Calendar Code");
                        // CalendarMgmt.ShowCustomizedCalendar(CustomizedCalEntry."Source Type"::Customer,"No.",'',"Base Calendar Code");
                    // end;
                // }
            }
            group(Statistics)
            {
                Caption = 'Statistics';
                Visible = FoundationOnly;
                Editable = false;
                group(Balance)
                {
                    Caption = 'Balance';
                    field("Balance (LCY)2"; "Balance (LCY)")
                    {
                        Caption = 'Money Owed - Current';
                        ToolTip = 'Specifies the payment amount that the customer owes for completed sales. This value is also known as the customer''s balance.';
                        ApplicationArea = Basic, Suite;

                        trigger OnDrillDown()
                        begin
                            OpenCustomerLedgerEntries(FALSE);
                        end;
                    }
                    field(GetMoneyOwedExpected; GetMoneyOwedExpected)
                    {
                        Caption = 'Money Owed - Expected';
                        ToolTip = 'Specifies the payment amount that the customer will owe when ongoing sales invoices and credit memos are completed.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;

                        trigger OnDrillDown()
                        begin
                            CustomerMgt.DrillDownMoneyOwedExpected("No.");
                        end;
                    }
                    field(TotalMoneyOwed; "Balance (LCY)" + GetMoneyOwedExpected)
                    {
                        Caption = 'Money Owed - Total';
                        ToolTip = 'Specifies the payment amount that the customer owes for completed sales plus sales that are still ongoing. The value is the sum of the values in the Money Owed - Current and Money Owed - Expected fields.';
                        ApplicationArea = Basic, Suite;
                        Style = Strong;
                        StyleExpr = TRUE;
                    }
                    field(CreditLimit; "Credit Limit (LCY)")
                    {
                        Caption = 'Credit Limit';
                        ToolTip = 'Specifies the maximum amount you allow the customer to exceed the payment balance before warnings are issued.';
                        ApplicationArea = Basic, Suite;
                    }
                    field(CalcCreditLimitLCYExpendedPct; CalcCreditLimitLCYExpendedPct)
                    {
                        ExtendedDatatype = Ratio;
                        Caption = 'Usage Of Credit Limit';
                        ToolTip = 'Specifies how much of the customer''s payment balance consists of credit.';
                        ApplicationArea = Basic, Suite;
                        Style = Attention;
                        StyleExpr = BalanceExhausted;
                    }
                }
                group(Control108)
                {
                    Caption = 'Payments';
                    field("Balance Due"; CalcOverdueBalance)
                    {
                        ToolTip = 'Specifies the sum of outstanding payments from the customer.';
                        ApplicationArea = Basic, Suite;
                        CaptionClass = FORMAT(STRSUBSTNO(OverduePaymentsMsg,FORMAT(WORKDATE)));

                        trigger OnDrillDown()
                        var
                            DtldCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
                            CustLedgEntry: Record "Cust. Ledger Entry";
                        begin
                            DtldCustLedgEntry.SETFILTER("Customer No.","No.");
                            COPYFILTER("Global Dimension 1 Filter",DtldCustLedgEntry."Initial Entry Global Dim. 1");
                            COPYFILTER("Global Dimension 2 Filter",DtldCustLedgEntry."Initial Entry Global Dim. 2");
                            COPYFILTER("Currency Filter",DtldCustLedgEntry."Currency Code");
                            CustLedgEntry.DrillDownOnOverdueEntries(DtldCustLedgEntry);
                        end;
                    }
                    field("Payments (LCY)"; "Payments (LCY)")
                    {
                        Caption = 'Payments This Year';
                        ToolTip = 'Specifies the sum of payments received from the customer in the current fiscal year.';
                        ApplicationArea = Basic, Suite;
                    }
                    field(Control103; CustomerMgt.AvgDaysToPay("No."))
                    {
                        Caption = 'Average Collection Period (Days)';
                        ToolTip = 'Specifies how long the customer typically takes to pay invoices in the current fiscal year.';
                        ApplicationArea = Basic, Suite;
                        DecimalPlaces = 0 : 1;
                        Importance = Additional;
                    }
                    field(DaysPaidPastDueDate; DaysPastDueDate)
                    {
                        Caption = 'Average Late Payments (Days)';
                        ToolTip = 'Specifies the average number of days the customer is late with payments.';
                        ApplicationArea = Basic, Suite;
                        DecimalPlaces = 0 : 1;
                        Importance = Additional;
                        Style = Attention;
                        StyleExpr = AttentionToPaidDay;
                    }
                }
                group(Control100)
                {
                    Caption = 'Sales This Year';
                    field(GetAmountOnPostedInvoices; GetAmountOnPostedInvoices)
                    {
                        ToolTip = 'Specifies your sales to the customer in the current fiscal year based on posted sales invoices. The figure in parenthesis Specifies the number of posted sales invoices.';
                        ApplicationArea = Basic, Suite;
                        CaptionClass = STRSUBSTNO(PostedInvoicesMsg,FORMAT(NoPostedInvoices));

                        trigger OnDrillDown()
                        begin
                            CustomerMgt.DrillDownOnPostedInvoices("No.")
                        end;
                    }
                    field(GetAmountOnCrMemo; GetAmountOnCrMemo)
                    {
                        ToolTip = 'Specifies your expected refunds to the customer in the current fiscal year based on posted sales credit memos. The figure in parenthesis shows the number of posted sales credit memos.';
                        ApplicationArea = Basic, Suite;
                        CaptionClass = STRSUBSTNO(CreditMemosMsg,FORMAT(NoPostedCrMemos));

                        trigger OnDrillDown()
                        begin
                            CustomerMgt.DrillDownOnPostedCrMemo("No.")
                        end;
                    }
                    field(GetAmountOnOutstandingInvoices; GetAmountOnOutstandingInvoices)
                    {
                        ToolTip = 'Specifies your expected sales to the customer in the current fiscal year based on ongoing sales invoices. The figure in parenthesis shows the number of ongoing sales invoices.';
                        ApplicationArea = Basic, Suite;
                        CaptionClass = STRSUBSTNO(OutstandingInvoicesMsg,FORMAT(NoOutstandingInvoices));

                        trigger OnDrillDown()
                        begin
                            CustomerMgt.DrillDownOnUnpostedInvoices("No.")
                        end;
                    }
                    field(GetAmountOnOutstandingCrMemos; GetAmountOnOutstandingCrMemos)
                    {
                        ToolTip = 'Specifies your refunds to the customer in the current fiscal year based on ongoing sales credit memos. The figure in parenthesis shows the number of ongoing sales credit memos.';
                        ApplicationArea = Basic, Suite;
                        CaptionClass = STRSUBSTNO(OutstandingCrMemosMsg,FORMAT(NoOutstandingCrMemos));

                        trigger OnDrillDown()
                        begin
                            CustomerMgt.DrillDownOnUnpostedCrMemos("No.")
                        end;
                    }
                    field(Totals; Totals)
                    {
                        Caption = 'Total Sales';
                        ToolTip = 'Specifies your total sales turnover with the customer in the current fiscal year. It is calculated from amounts excluding VAT on all completed and open invoices and credit memos.';
                        ApplicationArea = Basic, Suite;
                        Style = Strong;
                        StyleExpr = TRUE;
                    }
                    field(CustInvDiscAmountLCY; CustInvDiscAmountLCY)
                    {
                        Caption = 'Invoice Discounts';
                        ToolTip = 'Specifies the total of all invoice discounts that you have granted to the customer in the current fiscal year.';
                        ApplicationArea = Basic, Suite;
                    }
                }
                part(AgedAccReceivableChart; "Aged Acc. Receivable Chart")
                {
                    SubPageLink = "No." = field("No.");
                    ApplicationArea = Basic, Suite;
                    Visible = ShowCharts;
                }
            }
            part(PriceAndLineDisc; "Sales Pr. & Line Disc. Part")
            {
                Caption = 'Special Prices & Discounts';
                ApplicationArea = All;
                Visible = FoundationOnly;
            }
        }
        area(FactBoxes)
        {
            part(Control149; "Customer Picture")
            {
                SubPageLink = "No." = field("No.");
                ApplicationArea = Basic, Suite;
                Visible = NOT IsOfficeAddin;
            }
            part("Attached Documents"; "Doc. Attachment List Factbox")
            {
                SubPageLink = "Table ID" = const(18), "No." = field("No.");
                Caption = 'Attachments';
                ApplicationArea = All;
                Visible = NOT IsOfficeAddin;
            }
            part(Control135; "Office Customer Details")
            {
                SubPageLink = "No." = field("No.");
                Caption = 'Details';
                ApplicationArea = All;
                Visible = IsOfficeAddin;
            }
            part(AgedAccReceivableChart2; "Aged Acc. Receivable Chart")
            {
                SubPageLink = "No." = field("No.");
                ApplicationArea = All;
                Visible = IsOfficeAddin;
            }
            part(Control39; "CRM Statistics FactBox")
            {
                SubPageLink = "No." = field("No.");
                ApplicationArea = All;
                Visible = CRMIsCoupledToRecord;
            }
            // BC29: Page 'Social Listening FactBox' is missing
            // part(Control35; "Social Listening FactBox")
            // {
                // SubPageLink = "Source Type" = const(Customer), "Source No." = field("No.");
                // ApplicationArea = All;
                // Visible = SocialListeningVisible;
            // }
            // BC29: Page 'Social Listening Setup FactBox' is missing
            // part(Control27; "Social Listening Setup FactBox")
            // {
                // SubPageLink = "Source Type" = const(Customer), "Source No." = field("No.");
                // ApplicationArea = All;
                // Visible = SocialListeningSetupVisible;
                // UpdatePropagation = Both;
            // }
            part(SalesHistSelltoFactBox; "Sales Hist. Sell-to FactBox")
            {
                SubPageLink = "No." = field("No."), "Currency Filter" = field("Currency Filter"), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                ApplicationArea = Basic, Suite;
            }
            part(SalesHistBilltoFactBox; "Sales Hist. Bill-to FactBox")
            {
                SubPageLink = "No." = field("No."), "Currency Filter" = field("Currency Filter"), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                ApplicationArea = All;
                Visible = false;
            }
            part(CustomerStatisticsFactBox; "Customer Statistics FactBox")
            {
                SubPageLink = "No." = field("No."), "Currency Filter" = field("Currency Filter"), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                ApplicationArea = Basic, Suite;
            }
            part(Control1905532107; "Dimensions FactBox")
            {
                SubPageLink = "Table ID" = const(18), "No." = field("No.");
                ApplicationArea = Basic, Suite;
            }
            part(Control1907829707; "Service Hist. Sell-to FactBox")
            {
                SubPageLink = "No." = field("No."), "Currency Filter" = field("Currency Filter"), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                ApplicationArea = Basic, Suite;
                Visible = false;
            }
            part(Control1902613707; "Service Hist. Bill-to FactBox")
            {
                SubPageLink = "No." = field("No."), "Currency Filter" = field("Currency Filter"), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                ApplicationArea = Basic, Suite;
                Visible = false;
            }
            part(WorkflowStatus; "Workflow Status FactBox")
            {
                ApplicationArea = Suite;
                Visible = ShowWorkflowStatus;
                Enabled = false;
                Editable = false;
                ShowFilter = false;
            }
            systempart(Control1900383207; Links)
            {
            }
            systempart(Control1905767507; Notes)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action74)
            {
                Caption = '&Customer';
                Image = Customer;
                action(Action84)
                {
                    RunObject = page "Default Dimensions";
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                    ApplicationArea = Dimensions;
                    RunPageLink = "Table ID" = const(18), "No." = field("No.");
                    Image = Dimensions;
                }
                action(Action99)
                {
                    RunObject = page "Customer Bank Account List";
                    Caption = 'Bank Accounts';
                    ToolTip = 'View or set up the customer''s bank accounts. You can set up any number of bank accounts for each customer.';
                    ApplicationArea = Basic, Suite;
                    RunPageLink = "Customer No." = field("No.");
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = BankAccount;
                    PromotedCategory = Category9;
                    PromotedOnly = true;
                }
                action(Contact)
                {
                    AccessByPermission = tabledata Contact = R;
                    Caption = 'C&ontact';
                    ToolTip = 'View or edit detailed information about the contact person at the customer.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = ContactPerson;
                    PromotedCategory = Category9;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin
                        ShowContact;
                    end;
                }
                action(Action78)
                {
                    RunObject = page "Comment Sheet";
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Comments;
                    RunPageLink = "Table Name" = const(Customer), "No." = field("No.");
                    Image = ViewComments;
                }
                action(ApprovalEntries)
                {
                    AccessByPermission = tabledata "Approval Entry" = R;
                    Caption = 'Approvals';
                    ToolTip = 'View a list of the records that are waiting to be approved. For example, you can see who requested the record to be approved, when it was sent, and when it is due to be approved.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Image = Approvals;
                    PromotedCategory = Category6;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin
                        ApprovalsMgmt.OpenApprovalEntriesPage(RECORDID);
                    end;
                }
                action(Attachments)
                {
                    Caption = 'Attachments';
                    ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Attach;
                    PromotedCategory = Category9;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        DocumentAttachmentDetails: Page "Document Attachment Details";
                        RecRef: RecordRef;
                    begin
                        RecRef.GETTABLE(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUNMODAL;
                    end;
                }
            }
            group("[Grants ]")
            {
                Caption = 'Grants ';
                action("Funding Opportunity Announcement")
                {
                    RunObject = page "Funding Opportunity List";
                    RunPageLink = "Grantor No" = field("No.");
                    Promoted = true;
                    Image = Opportunity;
                    PromotedCategory = Category4;
                }
                action("Grant Funding Applications")
                {
                    RunObject = page "Grant Funding Application List";
                    RunPageLink = "Grantor No." = field("No.");
                    Promoted = true;
                    Image = GiroPlus;
                    PromotedCategory = Category4;
                }
            }
            group(Action5)
            {
                Caption = 'History';
                Image = History;
                action(Action80)
                {
                    RunObject = page "Customer Ledger Entries";
                    ShortcutKey = 'Ctrl+F7';
                    Caption = 'Ledger E&ntries';
                    ToolTip = 'View the history of transactions that have been posted for the selected record.';
                    ApplicationArea = Basic, Suite;
                    RunPageView = sorting("Customer No.") order(descending);
                    RunPageLink = "Customer No." = field("No.");
                    Promoted = false;
                    Image = CustomerLedger;
                }
                action(Action76)
                {
                    RunObject = page "Customer Statistics";
                    ShortcutKey = 'F7';
                    Caption = 'Statistics';
                    ToolTip = 'View statistical information, such as the value of posted entries, for the record.';
                    ApplicationArea = Suite;
                    RunPageLink = "No." = field("No."), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                    Image = Statistics;
                }
                action(Action77)
                {
                    RunObject = page "Customer Entry Statistics";
                    Caption = 'Entry Statistics';
                    ToolTip = 'View entry statistics for the record.';
                    ApplicationArea = Suite;
                    RunPageLink = "No." = field("No."), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                    Image = EntryStatistics;
                }
            }
        }
        area(Processing)
        {
            group(Action57)
            {
                Caption = 'Approval';
                Visible = OpenApprovalEntriesExistCurrUser;
                action(Approve)
                {
                    Caption = 'Approve';
                    ToolTip = 'Approve the requested changes.';
                    ApplicationArea = All;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistCurrUser;
                    PromotedIsBig = true;
                    Image = Approve;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.ApproveRecordApprovalRequest(RECORDID);
                    end;
                }
                action(Reject)
                {
                    Caption = 'Reject';
                    ToolTip = 'Reject the approval request.';
                    ApplicationArea = All;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistCurrUser;
                    PromotedIsBig = true;
                    Image = Reject;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.RejectRecordApprovalRequest(RECORDID);
                    end;
                }
                action(Delegate)
                {
                    Caption = 'Delegate';
                    ToolTip = 'Delegate the approval to a substitute approver.';
                    ApplicationArea = All;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistCurrUser;
                    Image = Delegate;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.DelegateRecordApprovalRequest(RECORDID);
                    end;
                }
                action(Comment)
                {
                    Caption = 'Comments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = All;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistCurrUser;
                    Image = ViewComments;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.GetApprovalComment(Rec);
                    end;
                }
            }
            group(Action45)
            {
                Caption = 'Request Approval';
                Image = SendApprovalRequest;
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    ToolTip = 'Request approval to change the record.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Enabled = (NOT OpenApprovalEntriesExist) AND EnabledApprovalWorkflowsExist AND CanRequestApprovalForFlow;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category6;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        IF ApprovalsMgmt.CheckCustomerApprovalsWorkflowEnabled(Rec) THEN
                          ApprovalsMgmt.OnSendCustomerForApproval(Rec);
                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    ToolTip = 'Cancel the approval request.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Enabled = CanCancelApprovalForRecord OR CanCancelApprovalForFlow;
                    Image = CancelApprovalRequest;
                    PromotedCategory = Category6;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        WorkflowWebhookManagement: Codeunit "Workflow Webhook Management";
                    begin
                        ApprovalsMgmt.OnCancelCustomerApprovalRequest(Rec);
                        WorkflowWebhookManagement.FindAndCancel(RECORDID);
                    end;
                }
            }
            group(Action142)
            {
                Caption = 'Workflow';
                action(CreateApprovalWorkflow)
                {
                    Caption = 'Create Approval Workflow';
                    ToolTip = 'Set up an approval workflow for creating or changing customers, by going through a few pages that will guide you.';
                    ApplicationArea = Suite;
                    Enabled = NOT EnabledApprovalWorkflowsExist;
                    Image = CreateWorkflow;

                    trigger OnAction()
                    begin
                        PAGE.RUNMODAL(PAGE::"Cust. Approval WF Setup Wizard");
                    end;
                }
                action(ManageApprovalWorkflows)
                {
                    Caption = 'Manage Approval Workflows';
                    ToolTip = 'View or edit existing approval workflows for creating or changing customers.';
                    ApplicationArea = Suite;
                    Enabled = EnabledApprovalWorkflowsExist;
                    Image = WorkflowSetup;

                    trigger OnAction()
                    var
                        WorkflowManagement: Codeunit "Workflow Management";
                    begin
                        WorkflowManagement.NavigateToWorkflows(DATABASE::Customer,EventFilter);
                    end;
                }
            }
        }
        area(Reporting)
        {
            action("Report Grantor Detailed Aging")
            {
                Caption = 'Grantor Detailed Aging';
                ToolTip = 'View a detailed list of each customer''s total payments due, divided into three time periods. The report can be used to decide when to issue reminders, to evaluate a customer''s creditworthiness, or to prepare liquidity analyses.';
                ApplicationArea = Basic, Suite;
                Promoted = false;
                Image = Report;

                trigger OnAction()
                begin
                    RunReport(REPORT::"Grantors Detailed Aging","No.");
                end;
            }
            action("Report Grantor - Balance to Date")
            {
                Caption = 'Grantor - Balance to Date';
                ToolTip = 'View a list with customers'' payment history up until a certain date. You can use the report to extract your total sales income at the close of an accounting period or fiscal year.';
                ApplicationArea = Basic, Suite;
                Image = Report;

                trigger OnAction()
                begin
                    RunReport(REPORT::"Customer - Balance to Date","No.");
                end;
            }
            action("Report Statement")
            {
                RunObject = codeunit "Customer Layout - Statement";
                Caption = 'Grantor Statement';
                ToolTip = 'View a list of a customer''s transactions for a selected period, for example, to send to the customer at the close of an accounting period. You can choose to have all overdue balances displayed regardless of the period specified, or you can choose to include an aging band.';
                ApplicationArea = Basic, Suite;
                Image = Report;
            }
            action(ReportCustomerSummaryAging)
            {
                RunObject = report "Grantors - Summary Aging";
                Caption = 'Grantors - Summary Aging';
                ToolTip = 'View, print, or save a summary of each customer''s total payments due, divided into three time periods. The report can be used to decide when to issue reminders, to evaluate a customer''s creditworthiness, or to prepare liquidity analyses.';
                ApplicationArea = Suite;
                Image = Report;
            }
        }
    }

    var
        EnvironmentInformationBC29: Codeunit "Environment Information";
        CustomizedCalEntry: Record "Customized Calendar Entry";
        CustomizedCalendar: Record "Customized Calendar Change";
        CalendarMgmt: Codeunit "Calendar Management";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CRMIntegrationManagement: Codeunit "CRM Integration Management";
        CustomerMgt: Codeunit "Customer Mgt.";
        FormatAddress: Codeunit "Format Address";
        StyleTxt: Text;
        ContactEditable: Boolean;
        SocialListeningSetupVisible: Boolean;
        SocialListeningVisible: Boolean;
        ShowCharts: Boolean;
        CRMIntegrationEnabled: Boolean;
        CRMIsCoupledToRecord: Boolean;
        OpenApprovalEntriesExistCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        ShowWorkflowStatus: Boolean;
        NoFieldVisible: Boolean;
        BalanceExhausted: Boolean;
        AttentionToPaidDay: Boolean;
        IsOfficeAddin: Boolean;
        NoPostedInvoices: Integer;
        NoPostedCrMemos: Integer;
        NoOutstandingInvoices: Integer;
        NoOutstandingCrMemos: Integer;
        Totals: Decimal;
        AmountOnPostedInvoices: Decimal;
        AmountOnPostedCrMemos: Decimal;
        AmountOnOutstandingInvoices: Decimal;
        AmountOnOutstandingCrMemos: Decimal;
        AdjmtCostLCY: Decimal;
        AdjCustProfit: Decimal;
        CustProfit: Decimal;
        AdjProfitPct: Decimal;
        CustInvDiscAmountLCY: Decimal;
        CustPaymentsLCY: Decimal;
        CustSalesLCY: Decimal;
        OverduePaymentsMsg: Label 'Overdue Payments as of %1';
        DaysPastDueDate: Decimal;
        PostedInvoicesMsg: Label 'Posted Invoices (%1)';
        CreditMemosMsg: Label 'Posted Credit Memos (%1)';
        OutstandingInvoicesMsg: Label 'Ongoing Invoices (%1)';
        OutstandingCrMemosMsg: Label 'Ongoing Credit Memos (%1)';
        ShowMapLbl: Label 'Show on Map';
        FoundationOnly: Boolean;
        CanCancelApprovalForRecord: Boolean;
        EnabledApprovalWorkflowsExist: Boolean;
        NewMode: Boolean;
        EventFilter: Text;
        CaptionTxt: Text;
        CanRequestApprovalForFlow: Boolean;
        CanCancelApprovalForFlow: Boolean;
        IsSaaS: Boolean;
        IsCountyVisible: Boolean;

    local procedure GetTotalSales(): Decimal
    begin
        NoPostedInvoices := 0;
        NoPostedCrMemos := 0;
        NoOutstandingInvoices := 0;
        NoOutstandingCrMemos := 0;
        Totals := 0;

        AmountOnPostedInvoices := CustomerMgt.CalcAmountsOnPostedInvoices("No.",NoPostedInvoices);
        AmountOnPostedCrMemos := CustomerMgt.CalcAmountsOnPostedCrMemos("No.",NoPostedCrMemos);

        AmountOnOutstandingInvoices := CustomerMgt.CalculateAmountsOnUnpostedInvoices("No.",NoOutstandingInvoices);
        AmountOnOutstandingCrMemos := CustomerMgt.CalculateAmountsOnUnpostedCrMemos("No.",NoOutstandingCrMemos);

        Totals := AmountOnPostedInvoices + AmountOnPostedCrMemos + AmountOnOutstandingInvoices + AmountOnOutstandingCrMemos;

        CustomerMgt.CalculateStatistic(
          Rec,
          AdjmtCostLCY,AdjCustProfit,AdjProfitPct,
          CustInvDiscAmountLCY,CustPaymentsLCY,CustSalesLCY,
          CustProfit);
        EXIT(Totals)
    end;

    local procedure GetAmountOnPostedInvoices(): Decimal
    begin
        EXIT(AmountOnPostedInvoices)
    end;

    local procedure GetAmountOnCrMemo(): Decimal
    begin
        EXIT(AmountOnPostedCrMemos)
    end;

    local procedure GetAmountOnOutstandingInvoices(): Decimal
    begin
        EXIT(AmountOnOutstandingInvoices)
    end;

    local procedure GetAmountOnOutstandingCrMemos(): Decimal
    begin
        EXIT(AmountOnOutstandingCrMemos)
    end;

    local procedure GetMoneyOwedExpected(): Decimal
    begin
        EXIT(CustomerMgt.CalculateAmountsWithVATOnUnpostedDocuments("No."))
    end;

    local procedure GetSalesPricesAndSalesLineDisc()
    begin
        IF "No." <> CurrPage.PriceAndLineDisc.PAGE.GetLoadedCustNo THEN BEGIN
          CurrPage.PriceAndLineDisc.PAGE.LoadCustomer(Rec);
          CurrPage.PriceAndLineDisc.PAGE.UPDATE(FALSE);
        END;
    end;

    local procedure ActivateFields()
    begin
        SetSocialListeningFactboxVisibility;
        ContactEditable := "Primary Contact No." = '';
        IsCountyVisible := FormatAddress.UseCounty("Country/Region Code");
    end;

    local procedure ContactOnAfterValidate()
    begin
        ActivateFields;
    end;

    local procedure SetSocialListeningFactboxVisibility()
    var
        // BC29: Codeunit 'Social Listening Management' is missing
        // SocialListeningMgt: Codeunit "Social Listening Management";
    begin
        // BC29: Social Listening was removed. SocialListeningMgt.GetCustFactboxVisibility(Rec,SocialListeningSetupVisible,SocialListeningVisible);
    end;

    local procedure SetNoFieldVisible()
    var
        DocumentNoVisibility: Codeunit DocumentNoVisibility;
    begin
        NoFieldVisible := DocumentNoVisibility.CustomerNoIsVisible;
    end;

    local procedure SetCustomerNoVisibilityOnFactBoxes()
    begin
        // BC29: BC29 fact box no longer offers hiding of the No. field
        // CurrPage.SalesHistSelltoFactBox.PAGE.SetCustomerNoVisibility(FALSE);
        // BC29: BC29 fact box no longer offers hiding of the No. field
        // CurrPage.SalesHistBilltoFactBox.PAGE.SetCustomerNoVisibility(FALSE);
        // BC29: BC29 fact box no longer offers hiding of the No. field
        // CurrPage.CustomerStatisticsFactBox.PAGE.SetCustomerNoVisibility(FALSE);
    end;

    procedure RunReport(ReportNumber: Integer; CustomerNumber: Code[20])
    var
        Customer: Record Customer;
    begin
        Customer.SETRANGE("No.",CustomerNumber);
        REPORT.RUNMODAL(ReportNumber,TRUE,TRUE,Customer);
    end;

    local procedure CreateCustomerFromTemplate()
    var
        MiniCustomerTemplate: Codeunit "Customer Templ. Mgt.";
        Customer: Record Customer;
        VATRegNoSrvConfig: Record "VAT Reg. No. Srv Config";
        ConfigTemplateHeader: Record "Config. Template Header";
        EUVATRegistrationNoCheck: Page "EU VAT Registration No Check";
        CustomerRecRef: RecordRef;
    begin
        OnBeforeCreateCustomerFromTemplate(NewMode);

        IF NewMode THEN BEGIN
          IF MiniCustomerTemplate.InsertCustomerFromTemplate(Customer) THEN BEGIN
            IF VATRegNoSrvConfig.VATRegNoSrvIsEnabled THEN
              IF Customer."Validate EU Vat Reg. No." THEN BEGIN
                EUVATRegistrationNoCheck.SetRecordRef(Customer);
                COMMIT;
                EUVATRegistrationNoCheck.RUNMODAL;
                EUVATRegistrationNoCheck.GetRecordRef(CustomerRecRef);
                CustomerRecRef.SETTABLE(Customer);
              END;

            COPY(Customer);
            CurrPage.UPDATE;
          END ELSE BEGIN
            ConfigTemplateHeader.SETRANGE("Table ID",DATABASE::Customer);
            ConfigTemplateHeader.SETRANGE(Enabled,TRUE);
            IF NOT ConfigTemplateHeader.ISEMPTY THEN
              CurrPage.CLOSE;
          END;
          NewMode := FALSE;
        END;
    end;

    [IntegrationEvent(false, false)]
    procedure SetCaption(var InText: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateCustomerFromTemplate(var NewMode: Boolean)
    begin
    end;

    trigger OnInit()
    var
        ApplicationAreaMgmtFacade: Codeunit "Application Area Mgmt. Facade";
    begin
        FoundationOnly := ApplicationAreaMgmtFacade.IsFoundationEnabled;

        SetCustomerNoVisibilityOnFactBoxes;

        ContactEditable := TRUE;

        OpenApprovalEntriesExistCurrUser := TRUE;

        CaptionTxt := CurrPage.CAPTION;
        SetCaption(CaptionTxt);
        CurrPage.CAPTION(CaptionTxt);
    end;

    trigger OnOpenPage()
    var
        OfficeManagement: Codeunit "Office Management";
        PermissionManager: Codeunit "Permission Manager";
    begin
        ActivateFields;

        CRMIntegrationEnabled := CRMIntegrationManagement.IsCRMIntegrationEnabled;

        SetNoFieldVisible;
        IsOfficeAddin := OfficeManagement.IsAvailable;
        IsSaaS := EnvironmentInformationBC29.IsSaaS();

        IF FoundationOnly THEN
          CurrPage.PriceAndLineDisc.PAGE.InitPage(FALSE);

        ShowCharts := "No." <> '';

        "Funding Class":="Funding Class"::Grant;
    end;

    trigger OnAfterGetRecord()
    begin
        ActivateFields;
        StyleTxt := SetStyle;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        DocumentNoVisibility: Codeunit DocumentNoVisibility;
    begin
        IF GUIALLOWED THEN
          IF "No." = '' THEN
            IF DocumentNoVisibility.CustomerNoSeriesIsDefault THEN
              NewMode := TRUE;

        "Funding Class":="Funding Class"::Grant;
    end;

    trigger OnAfterGetCurrRecord()
    var
        CRMCouplingManagement: Codeunit "CRM Coupling Management";
        WorkflowManagement: Codeunit "Workflow Management";
        WorkflowEventHandling: Codeunit "Workflow Event Handling";
        WorkflowWebhookManagement: Codeunit "Workflow Webhook Management";
        AgedAccReceivable: Codeunit "Aged Acc. Receivable";
    begin
        CreateCustomerFromTemplate;
        ActivateFields;
        StyleTxt := SetStyle;
        ShowWorkflowStatus := CurrPage.WorkflowStatus.PAGE.SetFilterOnWorkflowRecord(RECORDID);
        IF CRMIntegrationEnabled THEN BEGIN
          CRMIsCoupledToRecord := CRMCouplingManagement.IsRecordCoupledToCRM(RECORDID);
          IF "No." <> xRec."No." THEN
            CRMIntegrationManagement.SendResultNotification(Rec);
        END;
        OpenApprovalEntriesExistCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);

        IF FoundationOnly THEN BEGIN
          GetSalesPricesAndSalesLineDisc;
          BalanceExhausted := 10000 <= CalcCreditLimitLCYExpendedPct;
          DaysPastDueDate := AgedAccReceivable.InvoicePaymentDaysAverage("No.");
          AttentionToPaidDay := DaysPastDueDate > 0;
        END;

        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(RECORDID);

        EventFilter := WorkflowEventHandling.RunWorkflowOnSendCustomerForApprovalCode + '|' +
          WorkflowEventHandling.RunWorkflowOnCustomerChangedCode;

        EnabledApprovalWorkflowsExist := WorkflowManagement.EnabledWorkflowExist(DATABASE::Customer,EventFilter);

        WorkflowWebhookManagement.GetCanRequestAndCanCancel(RECORDID,CanRequestApprovalForFlow,CanCancelApprovalForFlow);

        IF "No." <> '' THEN BEGIN
          IF ShowCharts THEN
            CurrPage.AgedAccReceivableChart.PAGE.UpdateChartForCustomer("No.");
          IF IsOfficeAddin THEN
            CurrPage.AgedAccReceivableChart2.PAGE.UpdateChartForCustomer("No.");
        END;
    end;
}
