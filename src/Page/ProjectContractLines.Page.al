page 65064 "Project Contract Lines"
{
    Caption = 'Project Contract Lines';
    SourceTable = "Job Planning Line";
    DataCaptionExpression = Caption;
    PageType = List;
    AutoSplitKey = true;
    PromotedActionCategories = 'New,Process,Report,Outlook';

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("Job No."; "Job No.")
                {
                    ToolTip = 'Specifies the number of the related job.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Job Task No."; "Job Task No.")
                {
                    ToolTip = 'Specifies the number of the related job task.';
                    ApplicationArea = All;
                    Visible = JobTaskNoVisible;
                }
                field("Line Type"; "Line Type")
                {
                    ToolTip = 'Specifies the type of planning line.';
                    ApplicationArea = Jobs;
                }
                field("Usage Link"; "Usage Link")
                {
                    ToolTip = 'Specifies whether the Usage Link field applies to the job planning line. When this check box is selected, usage entries are linked to the job planning line. Selecting this check box creates a link to the job planning line from places where usage has been posted, such as the job journal or a purchase line. You can select this check box only if the line type of the job planning line is Budget or Both Budget and Billable.';
                    ApplicationArea = Jobs;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        UsageLinkOnAfterValidate;
                    end;
                }
                field("Planning Date"; "Planning Date")
                {
                    ToolTip = 'Specifies the date of the planning line. You can use the planning date for filtering the totals of the job, for example, if you want to see the scheduled usage for a specific month of the year.';
                    ApplicationArea = Jobs;
                    Editable = PlanningDateEditable;

                    trigger OnValidate()
                    begin
                        PlanningDateOnAfterValidate;
                    end;
                }
                field("Planned Delivery Date"; "Planned Delivery Date")
                {
                    ToolTip = 'Specifies the date that is planned to deliver the item connected to the job planning line. For a resource, the planned delivery date is the date that the resource performs services with respect to the job.';
                    ApplicationArea = Jobs;
                }
                field("Currency Date"; "Currency Date")
                {
                    ToolTip = 'Specifies the date that will be used to find the exchange rate for the currency in the Currency Date field.';
                    ApplicationArea = Jobs;
                    Visible = false;
                    Editable = CurrencyDateEditable;
                }
                field("Document No."; "Document No.")
                {
                    ToolTip = 'Specifies a document number for the planning line.';
                    ApplicationArea = Jobs;
                    Editable = DocumentNoEditable;
                }
                field("Line No."; "Line No.")
                {
                    ToolTip = 'Specifies the planning line''s entry number.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field(Type; Type)
                {
                    ToolTip = 'Specifies the type of account to which the planning line relates.';
                    ApplicationArea = Jobs;
                    Editable = TypeEditable;

                    trigger OnValidate()
                    begin
                        NoOnAfterValidate;
                    end;
                }
                field("No."; "No.")
                {
                    ToolTip = 'Specifies the number of the account to which the resource, item or general ledger account is posted, depending on your selection in the Type field.';
                    ApplicationArea = Jobs;
                    Editable = NoEditable;

                    trigger OnValidate()
                    begin
                        NoOnAfterValidate;
                    end;
                }
                field(Description; Description)
                {
                    ToolTip = 'Specifies the name of the resource, item, or G/L account to which this entry applies. You can change the description. A maximum of 50 characters, both numbers and letters, are allowed.';
                    ApplicationArea = Jobs;
                    Editable = DescriptionEditable;
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                    ToolTip = 'Specifies the vendor''s or customer''s trade type to link transactions made for this business partner with the appropriate general ledger account according to the general posting setup.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Gen. Prod. Posting Group"; "Gen. Prod. Posting Group")
                {
                    ToolTip = 'Specifies the item''s product type to link transactions made for this item with the appropriate general ledger account according to the general posting setup.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    ToolTip = 'Specifies the variant of the item on the line.';
                    ApplicationArea = Planning;
                    Visible = false;
                    Editable = VariantCodeEditable;

                    trigger OnValidate()
                    begin
                        VariantCodeOnAfterValidate;
                    end;
                }
                field("Location Code"; "Location Code")
                {
                    ToolTip = 'Specifies a location code for an item.';
                    ApplicationArea = Location;
                    Visible = false;
                    Editable = LocationCodeEditable;

                    trigger OnValidate()
                    begin
                        LocationCodeOnAfterValidate;
                    end;
                }
                field("Work Type Code"; "Work Type Code")
                {
                    ToolTip = 'Specifies which work type the resource applies to. Prices are updated based on this entry.';
                    ApplicationArea = Jobs;
                    Visible = false;
                    Editable = WorkTypeCodeEditable;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ToolTip = 'Specifies how each unit of the item or resource is measured, such as in pieces or hours. By default, the value in the Base Unit of Measure field on the item or resource card is inserted.';
                    ApplicationArea = Jobs;
                    Visible = false;
                    Editable = UnitOfMeasureCodeEditable;

                    trigger OnValidate()
                    begin
                        UnitofMeasureCodeOnAfterValida;
                    end;
                }
                field(Reserve; Reserve)
                {
                    ToolTip = 'Specifies whether or not a reservation can be made for items on the current line. The field is not applicable if the Type field is set to Resource, Cost, or G/L Account.';
                    ApplicationArea = Reservation;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        ReserveOnAfterValidate;
                    end;
                }
                field(Quantity; Quantity)
                {
                    ToolTip = 'Specifies the number of units of the resource, item, or general ledger account that should be specified on the planning line. If you later change the No., the quantity you have entered remains on the line.';
                    ApplicationArea = Jobs;

                    trigger OnValidate()
                    begin
                        QuantityOnAfterValidate;
                    end;
                }
                field("Reserved Quantity"; "Reserved Quantity")
                {
                    ToolTip = 'Specifies the quantity of the item that is reserved for the job planning line.';
                    ApplicationArea = Reservation;
                    Visible = false;
                }
                field("Quantity (Base)"; "Quantity (Base)")
                {
                    ToolTip = 'Specifies the quantity expressed in the base units of measure.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Remaining Qty."; "Remaining Qty.")
                {
                    ToolTip = 'Specifies the remaining quantity of the resource, item, or G/L Account that remains to complete a job. The quantity is calculated as the difference between Quantity and Qty. Posted.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Direct Unit Cost (LCY)"; "Direct Unit Cost (LCY)")
                {
                    ToolTip = 'Specifies the cost, in the local currency, of one unit of the selected item or resource.';
                    ApplicationArea = Jobs;
                    Visible = false;
                    Editable = false;
                }
                field("Unit Cost"; "Unit Cost")
                {
                    ToolTip = 'Specifies the cost of one unit of the item or resource on the line.';
                    ApplicationArea = Jobs;
                    Editable = UnitCostEditable;
                }
                field("Unit Cost (LCY)"; "Unit Cost (LCY)")
                {
                    ToolTip = 'Specifies the cost, in LCY, of one unit of the item or resource on the line.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Total Cost"; "Total Cost")
                {
                    ToolTip = 'Specifies the total cost for the planning line. The total cost is in the job currency, which comes from the Currency Code field in the Job Card.';
                    ApplicationArea = Jobs;
                }
                field("Remaining Total Cost"; "Remaining Total Cost")
                {
                    ToolTip = 'Specifies the remaining total cost for the planning line. The total cost is in the job currency, which comes from the Currency Code field in the Job Card.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Total Cost (LCY)"; "Total Cost (LCY)")
                {
                    ToolTip = 'Specifies the total cost for the planning line. The amount is in the local currency.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Remaining Total Cost (LCY)"; "Remaining Total Cost (LCY)")
                {
                    ToolTip = 'Specifies the remaining total cost (LCY) for the planning line. The amount is in the local currency.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Unit Price"; "Unit Price")
                {
                    ToolTip = 'Specifies the price of one unit of the item or resource. You can enter a price manually or have it entered according to the Price/Profit Calculation field on the related card.';
                    ApplicationArea = Jobs;
                    Editable = UnitPriceEditable;
                }
                field("Unit Price (LCY)"; "Unit Price (LCY)")
                {
                    ToolTip = 'Specifies the price, in LCY, of one unit of the item or resource. You can enter a price manually or have it entered according to the Price/Profit Calculation field on the related card.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Line Amount"; "Line Amount")
                {
                    ToolTip = 'Specifies the amount that will be posted to the job ledger.';
                    ApplicationArea = Jobs;
                    Editable = LineAmountEditable;
                }
                field("Remaining Line Amount"; "Remaining Line Amount")
                {
                    ToolTip = 'Specifies the amount that will be posted to the job ledger.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Line Amount (LCY)"; "Line Amount (LCY)")
                {
                    ToolTip = 'Specifies the amount in the local currency that will be posted to the job ledger.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Remaining Line Amount (LCY)"; "Remaining Line Amount (LCY)")
                {
                    ToolTip = 'Specifies the amount in the local currency that will be posted to the job ledger.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Line Discount Amount"; "Line Discount Amount")
                {
                    ToolTip = 'Specifies the discount amount that is granted for the item on the line.';
                    ApplicationArea = Jobs;
                    Visible = false;
                    Editable = LineDiscountAmountEditable;
                }
                field("Line Discount %"; "Line Discount %")
                {
                    ToolTip = 'Specifies the discount percentage that is granted for the item on the line.';
                    ApplicationArea = Jobs;
                    Visible = false;
                    Editable = LineDiscountPctEditable;
                }
                field("Total Price"; "Total Price")
                {
                    ToolTip = 'Specifies the total price in the job currency on the planning line.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Total Price (LCY)"; "Total Price (LCY)")
                {
                    ToolTip = 'Specifies the total price on the planning line. The total price is in the local currency.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Qty. Posted"; "Qty. Posted")
                {
                    ToolTip = 'Specifies the quantity that has been posted to the job ledger, if the Usage Link check box has been selected.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Qty. to Transfer to Journal"; "Qty. to Transfer to Journal")
                {
                    ToolTip = 'Specifies the quantity you want to transfer to the job journal. Its default value is calculated as quantity minus the quantity that has already been posted, if the Apply Usage Link check box has been selected.';
                    ApplicationArea = Jobs;
                }
                field("Posted Total Cost"; "Posted Total Cost")
                {
                    ToolTip = 'Specifies the total cost that has been posted to the job ledger, if the Usage Link check box has been selected.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Posted Total Cost (LCY)"; "Posted Total Cost (LCY)")
                {
                    ToolTip = 'Specifies the total cost (LCY) that has been posted to the job ledger, if the Usage Link check box has been selected.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Posted Line Amount"; "Posted Line Amount")
                {
                    ToolTip = 'Specifies the amount that has been posted to the job ledger. This field is only filled in if the Apply Usage Link check box selected on the job card.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Posted Line Amount (LCY)"; "Posted Line Amount (LCY)")
                {
                    ToolTip = 'Specifies the amount in the local currency that has been posted to the job ledger. This field is only filled in if the Apply Usage Link check box selected on the job card.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Qty. Transferred to Invoice"; "Qty. Transferred to Invoice")
                {
                    ToolTip = 'Specifies the quantity that has been transferred to a sales invoice or credit memo.';
                    ApplicationArea = Jobs;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        DrillDownJobInvoices;
                    end;
                }
                field("Qty. to Transfer to Invoice"; "Qty. to Transfer to Invoice")
                {
                    ToolTip = 'Specifies the quantity you want to transfer to the sales invoice or credit memo. The value in this field is calculated as Quantity - Qty. Transferred to Invoice.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Qty. Invoiced"; "Qty. Invoiced")
                {
                    ToolTip = 'Specifies the quantity that been posted through a sales invoice.';
                    ApplicationArea = Jobs;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        DrillDownJobInvoices;
                    end;
                }
                field("Qty. to Invoice"; "Qty. to Invoice")
                {
                    ToolTip = 'Specifies the quantity that remains to be invoiced. It is calculated as Quantity - Qty. Invoiced.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Invoiced Amount (LCY)"; "Invoiced Amount (LCY)")
                {
                    ToolTip = 'Specifies, in local currency, the sales amount that was invoiced for this planning line.';
                    ApplicationArea = Jobs;

                    trigger OnDrillDown()
                    begin
                        DrillDownJobInvoices;
                    end;
                }
                field("Invoiced Cost Amount (LCY)"; "Invoiced Cost Amount (LCY)")
                {
                    ToolTip = 'Specifies, in the local currency, the cost amount that was invoiced for this planning line.';
                    ApplicationArea = Jobs;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        DrillDownJobInvoices;
                    end;
                }
                field("User ID"; "User ID")
                {
                    ToolTip = 'Specifies the ID of the user who posted the entry, to be used, for example, in the change log.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Serial No."; "Serial No.")
                {
                    ToolTip = 'Specifies the serial number that is applied to the posted item if the planning line was created from the posting of a job journal line.';
                    ApplicationArea = ItemTracking;
                    Visible = false;
                }
                field("Lot No."; "Lot No.")
                {
                    ToolTip = 'Specifies the lot number that is applied to the posted item if the planning line was created from the posting of a job journal line.';
                    ApplicationArea = ItemTracking;
                    Visible = false;
                }
                field("Job Contract Entry No."; "Job Contract Entry No.")
                {
                    ToolTip = 'Specifies the entry number of the job planning line that the sales line is linked to.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Ledger Entry Type"; "Ledger Entry Type")
                {
                    ToolTip = 'Specifies the entry type of the job ledger entry associated with the planning line.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Ledger Entry No."; "Ledger Entry No.")
                {
                    ToolTip = 'Specifies the entry number of the job ledger entry associated with the job planning line.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("System-Created Entry"; "System-Created Entry")
                {
                    ToolTip = 'Specifies that an entry has been created by Business Central and is related to a job ledger entry. The check box is selected automatically.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field(Overdue; Overdue)
                {
                    Caption = 'Overdue';
                    ToolTip = 'Specifies that the job is overdue. ';
                    ApplicationArea = Jobs;
                    Visible = false;
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action127)
            {
                Caption = 'Job Planning &Line';
                Image = Line;
                action(Action129)
                {
                    ShortcutKey = 'Ctrl+F7';
                    Caption = 'Linked Job Ledger E&ntries';
                    ToolTip = 'View job ledger entries related to the job planning line.';
                    ApplicationArea = Suite;
                    Image = JobLedger;

                    trigger OnAction()
                    var
                        JobLedgerEntry: Record "Job Ledger Entry";
                        JobUsageLink: Record "Job Usage Link";
                    begin
                        JobUsageLink.SETRANGE("Job No.","Job No.");
                        JobUsageLink.SETRANGE("Job Task No.","Job Task No.");
                        JobUsageLink.SETRANGE("Line No.","Line No.");

                        IF JobUsageLink.FINDSET THEN
                          REPEAT
                            JobLedgerEntry.GET(JobUsageLink."Entry No.");
                            JobLedgerEntry.MARK := TRUE;
                          UNTIL JobUsageLink.NEXT = 0;

                        JobLedgerEntry.MARKEDONLY(TRUE);
                        PAGE.RUN(PAGE::"Job Ledger Entries",JobLedgerEntry);
                    end;
                }
                action(Action128)
                {
                    AccessByPermission = tabledata Item = R;
                    Caption = '&Reservation Entries';
                    ToolTip = 'View all reservations that are made for the item, either manually or automatically.';
                    ApplicationArea = Reservation;
                    Image = ReservationLedger;

                    trigger OnAction()
                    begin
                        ShowReservationEntries(TRUE);
                    end;
                }
                separator(Action133)
                {
                }
                action(OrderPromising)
                {
                    Caption = 'Order &Promising';
                    ToolTip = 'Calculate the shipment and delivery dates based on the item''s known and expected availability dates, and then promise the dates to the customer.';
                    ApplicationArea = OrderPromising;
                    Image = OrderPromising;

                    trigger OnAction()
                    begin
                        ShowOrderPromisingLine;
                    end;
                }
                action(SendToCalendar)
                {
                    RunObject = codeunit "Job Planning Line - Calendar";
                    AccessByPermission = tabledata "Job Planning Line - Calendar" = RIM;
                    Caption = 'Send to Calendar';
                    ToolTip = 'Create a calendar appointment for the resource on each job planning line.';
                    ApplicationArea = Jobs;
                    RunPageOnRec = true;
                    Promoted = true;
                    Visible = CanSendToCalendar;
                    Image = CalendarChanged;
                    PromotedCategory = Category4;
                }
            }
        }
        area(Processing)
        {
            group(Action91)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(CreateJobJournalLines)
                {
                    Caption = 'Create Job &Journal Lines';
                    ToolTip = 'Use a batch job to help you create sales journal lines for the involved job planning lines.';
                    ApplicationArea = Jobs;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = PostOrder;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        JobPlanningLine: Record "Job Planning Line";
                        JobJnlLine: Record "Job Journal Line";
                        JobTransferLine: Codeunit "Job Transfer Line";
                        JobTransferJobPlanningLine: Page "Job Transfer Job Planning Line";
                    begin
                        IF JobTransferJobPlanningLine.RUNMODAL = ACTION::OK THEN BEGIN
                          JobPlanningLine.COPY(Rec);
                          CurrPage.SETSELECTIONFILTER(JobPlanningLine);

                          IF JobPlanningLine.FINDSET THEN
                            REPEAT
                              JobTransferLine.FromPlanningLineToJnlLine(
                                JobPlanningLine,JobTransferJobPlanningLine.GetPostingDate,JobTransferJobPlanningLine.GetJobJournalTemplateName,
                                JobTransferJobPlanningLine.GetJobJournalBatchName,JobJnlLine);
                            UNTIL JobPlanningLine.NEXT = 0;

                          CurrPage.UPDATE(FALSE);
                          MESSAGE(Text002,JobPlanningLine.TABLECAPTION,JobJnlLine.TABLECAPTION);
                        END;
                    end;
                }
                action(Action14)
                {
                    RunObject = page "Job Journal";
                    Caption = '&Open Job Journal';
                    ToolTip = 'Open the job journal, for example, to post usage for a job.';
                    ApplicationArea = Jobs;
                    RunPageLink = "Job No." = field("Job No."), "Job Task No." = field("Job Task No.");
                    Promoted = true;
                    Image = Journals;
                    PromotedCategory = Process;
                }
                separator(Action16)
                {
                }
                action(Action51)
                {
                    Ellipsis = true;
                    Caption = 'Create &Sales Invoice';
                    ToolTip = 'Use a batch job to help you create sales invoices for the involved job tasks.';
                    ApplicationArea = Jobs;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = JobSalesInvoice;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        CreateSalesInvoice(FALSE);
                    end;
                }
                action(Action60)
                {
                    Ellipsis = true;
                    Caption = 'Create Sales &Credit Memo';
                    ToolTip = 'Create a sales credit memo for the selected job planning line.';
                    ApplicationArea = Jobs;
                    Promoted = true;
                    Image = CreditMemo;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        CreateSalesInvoice(TRUE);
                    end;
                }
                action(Action69)
                {
                    Ellipsis = true;
                    Caption = 'Sales &Invoices/Credit Memos';
                    ToolTip = 'View sales invoices or sales credit memos that are related to the selected job.';
                    ApplicationArea = Jobs;
                    Promoted = true;
                    Image = GetSourceDoc;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        JobCreateInvoice.GetJobPlanningLineInvoices(Rec);
                    end;
                }
                separator(Action123)
                {
                }
                action(Action124)
                {
                    Ellipsis = true;
                    Caption = '&Reserve';
                    ToolTip = 'Reserve one or more units of the item on the job planning line, either from inventory or from incoming supply.';
                    ApplicationArea = Reservation;
                    Image = Reserve;

                    trigger OnAction()
                    begin
                        ShowReservation;
                    end;
                }
                action(Action132)
                {
                    Caption = 'Order &Tracking';
                    ToolTip = 'Tracks the connection of a supply to its corresponding demand. This can help you find the original demand that created a specific production order or purchase order.';
                    ApplicationArea = ItemTracking;
                    Image = OrderTracking;

                    trigger OnAction()
                    begin
                        ShowTracking;
                    end;
                }
                separator(Action130)
                {
                }
                action(DemandOverview)
                {
                    Caption = '&Demand Overview';
                    ToolTip = 'Get an overview of demand planning related to jobs, such as the availability of spare parts or other items that you may use in a job. For example, you can determine whether the item you need is in stock, and if it is not, you can determine when the item will be in stock.';
                    ApplicationArea = Planning;
                    Image = Forecast;

                    trigger OnAction()
                    var
                        DemandOverview: Page "Demand Overview";
                    begin
                        DemandOverview.SetCalculationParameter(TRUE);

                        DemandOverview.Initialize(0D,3,"Job No.",'','');
                        DemandOverview.RUNMODAL;
                    end;
                }
            }
        }
        area(Reporting)
        {
            action(Action1903776506)
            {
                RunObject = report "Job Actual To Budget";
                Caption = 'Job Actual to Budget';
                ToolTip = 'Compare scheduled and usage amounts for selected jobs. All lines of the selected job show quantity, total cost, and line amount.';
                ApplicationArea = Jobs;
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1901542506)
            {
                RunObject = report "Job Analysis";
                Caption = 'Job Analysis';
                ToolTip = 'Analyze the job, such as the scheduled prices, usage prices, and contract prices, and then compares the three sets of prices.';
                ApplicationArea = Jobs;
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1902943106)
            {
                RunObject = report "Job - Planning Lines";
                Caption = 'Job - Planning Lines';
                ToolTip = 'View all planning lines for the job. You use this window to plan what items, resources, and general ledger expenses that you expect to use on a job (Budget) or you can specify what you actually agreed with your customer that he should pay for the job (Billable).';
                ApplicationArea = Jobs;
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1903186006)
            {
                RunObject = report "Job Suggested Billing";
                Caption = 'Job - Suggested Billing';
                ToolTip = 'View a list of all jobs, grouped by customer, how much the customer has already been invoiced, and how much remains to be invoiced, that is, the suggested billing.';
                ApplicationArea = Jobs;
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1905285006)
            {
                RunObject = report "Job - Transaction Detail";
                Caption = 'Jobs - Transaction Detail';
                ToolTip = 'View all postings with entries for a selected job for a selected period, which have been charged to a certain job. At the end of each job list, the amounts are totaled separately for the Sales and Usage entry types.';
                ApplicationArea = Jobs;
                Promoted = false;
                Image = Report;
                PromotedCategory = Report;
            }
        }
    }

    var
        JobCreateInvoice: Codeunit "Job Create-Invoice";
        Text001: Label 'This job planning line was automatically generated. Do you want to continue?';
        JobTaskNoVisible: Boolean;
        PlanningDateEditable: Boolean;
        CurrencyDateEditable: Boolean;
        DocumentNoEditable: Boolean;
        TypeEditable: Boolean;
        NoEditable: Boolean;
        DescriptionEditable: Boolean;
        UnitOfMeasureCodeEditable: Boolean;
        VariantCodeEditable: Boolean;
        LocationCodeEditable: Boolean;
        WorkTypeCodeEditable: Boolean;
        UnitPriceEditable: Boolean;
        LineDiscountAmountEditable: Boolean;
        LineDiscountPctEditable: Boolean;
        LineAmountEditable: Boolean;
        UnitCostEditable: Boolean;
        Text002: Label 'The %1 was successfully transferred to a %2.';
        CanSendToCalendar: Boolean;

    local procedure CreateSalesInvoice(CrMemo: Boolean)
    var
        JobPlanningLine: Record "Job Planning Line";
        JobCreateInvoice: Codeunit "Job Create-Invoice";
    begin
        TESTFIELD("Line No.");
        JobPlanningLine.COPY(Rec);
        CurrPage.SETSELECTIONFILTER(JobPlanningLine);
        JobCreateInvoice.CreateSalesInvoice(JobPlanningLine,CrMemo)
    end;

    local procedure SetEditable(Edit: Boolean)
    begin
        PlanningDateEditable := Edit;
        CurrencyDateEditable := Edit;
        DocumentNoEditable := Edit;
        TypeEditable := Edit;
        NoEditable := Edit;
        DescriptionEditable := Edit;
        UnitOfMeasureCodeEditable := Edit;
        VariantCodeEditable := Edit;
        LocationCodeEditable := Edit;
        WorkTypeCodeEditable := Edit;
        UnitPriceEditable := Edit;
        LineDiscountAmountEditable := Edit;
        LineDiscountPctEditable := Edit;
        LineAmountEditable := Edit;
        UnitCostEditable := Edit;
    end;

    procedure SetJobTaskNoVisible(NewJobTaskNoVisible: Boolean)
    begin
        JobTaskNoVisible := NewJobTaskNoVisible;
    end;

    local procedure PerformAutoReserve()
    begin
        IF (Reserve = Reserve::Always) AND
           ("Remaining Qty. (Base)" <> 0)
        THEN BEGIN
          CurrPage.SAVERECORD;
          AutoReserve;
          CurrPage.UPDATE(FALSE);
        END;
    end;

    local procedure UsageLinkOnAfterValidate()
    begin
        PerformAutoReserve;
    end;

    local procedure PlanningDateOnAfterValidate()
    begin
        IF "Planning Date" <> xRec."Planning Date" THEN
          PerformAutoReserve;
    end;

    local procedure NoOnAfterValidate()
    begin
        IF "No." <> xRec."No." THEN
          PerformAutoReserve;
    end;

    local procedure VariantCodeOnAfterValidate()
    begin
        IF "Variant Code" <> xRec."Variant Code" THEN
          PerformAutoReserve;
    end;

    local procedure LocationCodeOnAfterValidate()
    begin
        IF "Location Code" <> xRec."Location Code" THEN
          PerformAutoReserve;
    end;

    local procedure UnitofMeasureCodeOnAfterValida()
    begin
        PerformAutoReserve;
    end;

    local procedure ReserveOnAfterValidate()
    begin
        PerformAutoReserve;
    end;

    local procedure QuantityOnAfterValidate()
    begin
        PerformAutoReserve;
        IF (Type = Type::Item) AND (Quantity <> xRec.Quantity) THEN
          CurrPage.UPDATE(TRUE);
    end;

    trigger OnInit()
    var
        SMTPMailSetup: Record "Email Account" temporary;
        smtpmailsetupScenario: Codeunit "Email Scenario";
        MailManagement: Codeunit "Mail Management";
    begin
        UnitCostEditable := TRUE;
        LineAmountEditable := TRUE;
        LineDiscountPctEditable := TRUE;
        LineDiscountAmountEditable := TRUE;
        UnitPriceEditable := TRUE;
        WorkTypeCodeEditable := TRUE;
        LocationCodeEditable := TRUE;
        VariantCodeEditable := TRUE;
        UnitOfMeasureCodeEditable := TRUE;
        DescriptionEditable := TRUE;
        NoEditable := TRUE;
        TypeEditable := TRUE;
        DocumentNoEditable := TRUE;
        CurrencyDateEditable := TRUE;
        PlanningDateEditable := TRUE;

        JobTaskNoVisible := TRUE;

        CanSendToCalendar := MailManagement.IsSMTPEnabled AND NOT SMTPMailSetup.ISEMPTY;
    end;

    trigger OnOpenPage()
    var
        Job: Record Job;
    begin
        FILTERGROUP := 2;
        IF Job.GET(GETFILTER("Job No.")) THEN
          CurrPage.EDITABLE(NOT (Job.Blocked = Job.Blocked::All));
        FILTERGROUP := 0;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        SetUpNewLine(xRec);
    end;

    trigger OnModifyRecord(): Boolean
    begin
        IF "System-Created Entry" THEN BEGIN
          IF CONFIRM(Text001,FALSE) THEN
            "System-Created Entry" := FALSE
          ELSE
            ERROR('');
        END;
    end;

    trigger OnAfterGetCurrRecord()
    begin
        SetEditable("Qty. Transferred to Invoice" = 0);
    end;
}
