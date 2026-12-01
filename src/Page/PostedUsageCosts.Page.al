page 65111 "Posted Usage Costs"
{
    Editable = false;
    Caption = 'Posted Usage Costs';
    ApplicationArea = Jobs;
    SourceTable = "Job Ledger Entry";
    SourceTableView = sorting("Job No.", "Posting Date") order(descending) where("Entry Type" = const(Usage));
    DataCaptionFields = "Job No.";
    PageType = List;
    UsageCategory = History;
    PromotedActionCategories = 'New,Process,Report,Entry';

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("Posting Date"; "Posting Date")
                {
                    ToolTip = 'Specifies the posting date for the entry.';
                    ApplicationArea = Jobs;
                    Editable = false;
                }
                field("Entry Type"; "Entry Type")
                {
                    ToolTip = 'Specifies the type of the entry. There are two types of entries:';
                    ApplicationArea = Jobs;
                    Editable = false;
                }
                field("Document No."; "Document No.")
                {
                    ToolTip = 'Specifies the document number on the job ledger entry.';
                    ApplicationArea = Jobs;
                    Editable = false;
                }
                field("Job No."; "Job No.")
                {
                    ToolTip = 'Specifies the number of the job.';
                    ApplicationArea = Jobs;
                    Editable = false;
                }
                field("Job Task No."; "Job Task No.")
                {
                    ToolTip = 'Specifies the number of the related job task.';
                    ApplicationArea = Jobs;
                }
                field(Type; Type)
                {
                    ToolTip = 'Specifies the type of account to which the job ledger entry is posted.';
                    ApplicationArea = Jobs;
                }
                field("No."; "No.")
                {
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = Jobs;
                }
                field(Description; Description)
                {
                    ToolTip = 'Specifies the description of the job ledger entry.';
                    ApplicationArea = Jobs;
                    Editable = false;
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
                field("Job Posting Group"; "Job Posting Group")
                {
                    ToolTip = 'Specifies the code for the Job posting group that was used when the entry was posted.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    ToolTip = 'Specifies the variant of the item on the line.';
                    ApplicationArea = Planning;
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                    ToolTip = 'Specifies the relevant location code if an item is posted.';
                    ApplicationArea = Location;
                    Editable = false;
                }
                field("Work Type Code"; "Work Type Code")
                {
                    ToolTip = 'Specifies which work type the resource applies to. Prices are updated based on this entry.';
                    ApplicationArea = Jobs;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ToolTip = 'Specifies how each unit of the item or resource is measured, such as in pieces or hours. By default, the value in the Base Unit of Measure field on the item or resource card is inserted.';
                    ApplicationArea = Jobs;
                }
                field(Quantity; Quantity)
                {
                    ToolTip = 'Specifies the quantity that was posted on the entry.';
                    ApplicationArea = Jobs;
                }
                field("Direct Unit Cost (LCY)"; "Direct Unit Cost (LCY)")
                {
                    ToolTip = 'Specifies the cost, in the local currency, of one unit of the selected item or resource.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Unit Cost"; "Unit Cost")
                {
                    ToolTip = 'Specifies the cost of one unit of the item or resource on the line.';
                    ApplicationArea = Jobs;
                    Editable = false;
                }
                field("Unit Cost (LCY)"; "Unit Cost (LCY)")
                {
                    ToolTip = 'Specifies the cost, in LCY, of one unit of the item or resource on the line.';
                    ApplicationArea = Jobs;
                }
                field("Total Cost"; "Total Cost")
                {
                    ToolTip = 'Specifies the total cost for the posted entry, in the currency specified for the job.';
                    ApplicationArea = Jobs;
                    Editable = false;
                }
                field("Total Cost (LCY)"; "Total Cost (LCY)")
                {
                    ToolTip = 'Specifies the total cost of the posted entry in local currency. If you update the job ledger costs for item ledger cost adjustments, this field will be adjusted to include the item cost adjustments.';
                    ApplicationArea = Jobs;
                }
                field("Unit Price"; "Unit Price")
                {
                    ToolTip = 'Specifies the price of one unit of the item or resource. You can enter a price manually or have it entered according to the Price/Profit Calculation field on the related card.';
                    ApplicationArea = Jobs;
                }
                field("Unit Price (LCY)"; "Unit Price (LCY)")
                {
                    ToolTip = 'Specifies the price, in LCY, of one unit of the item or resource. You can enter a price manually or have it entered according to the Price/Profit Calculation field on the related card.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Line Amount"; "Line Amount")
                {
                    ToolTip = 'Specifies the value of products on the entry.';
                    ApplicationArea = Jobs;
                }
                field("Line Discount Amount"; "Line Discount Amount")
                {
                    ToolTip = 'Specifies the line discount amount for the posted entry, in the currency specified for the job.';
                    ApplicationArea = Jobs;
                }
                field("Line Discount %"; "Line Discount %")
                {
                    ToolTip = 'Specifies the line discount percent of the posted entry.';
                    ApplicationArea = Jobs;
                }
                field("Total Price"; "Total Price")
                {
                    ToolTip = 'Specifies the total price for the posted entry, in the currency specified for the job.';
                    ApplicationArea = Jobs;
                    Visible = false;
                    Editable = false;
                }
                field("Total Price (LCY)"; "Total Price (LCY)")
                {
                    ToolTip = 'Specifies the total price (in local currency) of the posted entry.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Line Amount (LCY)"; "Line Amount (LCY)")
                {
                    ToolTip = 'Specifies the value in the local currency of products on the entry.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Amt. to Post to G/L"; "Amt. to Post to G/L")
                {
                    ToolTip = 'Specifies the amount that will be posted to the general ledger.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Amt. Posted to G/L"; "Amt. Posted to G/L")
                {
                    ToolTip = 'Specifies the amount that has been posted to the general ledger.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Original Unit Cost"; "Original Unit Cost")
                {
                    ToolTip = 'Specifies the unit cost for the posted entry at the time of posting, in the currency specified for the job. No item cost adjustments are included.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Original Unit Cost (LCY)"; "Original Unit Cost (LCY)")
                {
                    ToolTip = 'Specifies the unit cost of the posted entry in local currency at the time the entry was posted. It does not include any item cost adjustments.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Original Total Cost"; "Original Total Cost")
                {
                    ToolTip = 'Specifies the total cost for the posted entry at the time of posting, in the currency specified for the job. No item cost adjustments are included.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Original Total Cost (LCY)"; "Original Total Cost (LCY)")
                {
                    ToolTip = 'Specifies the total cost of the posted entry in local currency at the time the entry was posted. It does not include any item cost adjustments.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Original Total Cost (ACY)"; "Original Total Cost (ACY)")
                {
                    ToolTip = 'Specifies the total cost of the posted entry in the additional reporting currency at the time of posting. No item cost adjustments are included.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("User ID"; "User ID")
                {
                    ToolTip = 'Specifies the ID of the user who posted the entry, to be used, for example, in the change log.';
                    ApplicationArea = Jobs;
                    Visible = false;
                    Editable = false;
                }
                field("Source Code"; "Source Code")
                {
                    ToolTip = 'Specifies the source code that specifies where the entry was created.';
                    ApplicationArea = Jobs;
                    Visible = false;
                    Editable = false;
                }
                field("Reason Code"; "Reason Code")
                {
                    ToolTip = 'Specifies the reason code, a supplementary source code that enables you to trace the entry.';
                    ApplicationArea = Jobs;
                    Visible = false;
                    Editable = false;
                }
                field("Serial No."; "Serial No.")
                {
                    ToolTip = 'Specifies the serial number if the job ledger entry Specifies an item usage that was posted with serial number tracking.';
                    ApplicationArea = ItemTracking;
                    Visible = false;
                }
                field("Lot No."; "Lot No.")
                {
                    ToolTip = 'Specifies the lot number if the job ledger entry Specifies an item usage that was posted with lot number tracking.';
                    ApplicationArea = ItemTracking;
                    Visible = false;
                    Editable = false;
                }
                field("Ledger Entry Type"; "Ledger Entry Type")
                {
                    ToolTip = 'Specifies the entry type that the job ledger entry is linked to.';
                    ApplicationArea = Jobs;
                }
                field("Ledger Entry No."; "Ledger Entry No.")
                {
                    ToolTip = 'Specifies the entry number (Resource, Item or G/L) to which the job ledger entry is linked.';
                    ApplicationArea = Jobs;
                }
                field("Entry No."; "Entry No.")
                {
                    ToolTip = 'Specifies the number of the entry, as assigned from the specified number series when the entry was created.';
                    ApplicationArea = Jobs;
                    Editable = false;
                }
                field(Adjusted; Adjusted)
                {
                    ToolTip = 'Specifies whether a job ledger entry has been modified or adjusted. The value in this field is inserted by the Adjust Cost - Item Entries batch job. The Adjusted check box is selected if applicable.';
                    ApplicationArea = Jobs;
                }
                field("DateTime Adjusted"; "DateTime Adjusted")
                {
                    ToolTip = 'Specifies the time stamp of a job ledger entry adjustment or modification.';
                    ApplicationArea = Jobs;
                }
                field("Dimension Set ID"; "Dimension Set ID")
                {
                    ToolTip = 'Specifies a reference to a combination of dimension values. The actual values are stored in the Dimension Set Entry table.';
                    ApplicationArea = Dimensions;
                    Visible = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
                Visible = false;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action71)
            {
                Caption = 'Ent&ry';
                Image = Entry;
                action(Action72)
                {
                    AccessByPermission = tabledata Dimension = R;
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                    ApplicationArea = Dimensions;
                    Promoted = true;
                    Image = Dimensions;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        xRec.ShowDimensions;
                    end;
                }
                action(SetDimensionFilter)
                {
                    Ellipsis = true;
                    Caption = 'Set Dimension Filter';
                    ToolTip = 'Limit the entries according to the dimension filters that you specify. NOTE: If you use a high number of dimension combinations, this function may not work and can result in a message that the SQL server only supports a maximum of 2100 parameters.';
                    ApplicationArea = Dimensions;
                    Promoted = true;
                    Image = Filter;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        SETFILTER("Dimension Set ID",DimensionSetIDFilter.LookupFilter);
                    end;
                }
                action("<Action28>")
                {
                    Caption = 'Show Linked Job Planning Lines';
                    ToolTip = 'View the planning lines that are associated with job journal entries that have been posted to the job ledger. This requires that the Apply Usage Link check box has been selected for the job, or is the default setting for all jobs in your organization.';
                    ApplicationArea = Jobs;
                    Promoted = true;
                    Image = JobLines;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        JobUsageLink: Record "Job Usage Link";
                        JobPlanningLine: Record "Job Planning Line";
                    begin
                        JobUsageLink.SETRANGE("Entry No.","Entry No.");

                        IF JobUsageLink.FINDSET THEN
                          REPEAT
                            JobPlanningLine.GET(JobUsageLink."Job No.",JobUsageLink."Job Task No.",JobUsageLink."Line No.");
                            JobPlanningLine.MARK := TRUE;
                          UNTIL JobUsageLink.NEXT = 0;

                        JobPlanningLine.MARKEDONLY(TRUE);
                        PAGE.RUN(PAGE::"Job Planning Lines",JobPlanningLine);
                    end;
                }
            }
        }
        area(Processing)
        {
            group(Action37)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(Action38)
                {
                    Ellipsis = true;
                    Caption = 'Transfer To Planning Lines';
                    ToolTip = 'Create planning lines from posted job ledger entries. This is useful if you forgot to specify the planning lines that should be created when you posted the job journal lines.';
                    ApplicationArea = Jobs;
                    Promoted = true;
                    Image = TransferToLines;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        JobLedgEntry: Record "Job Ledger Entry";
                        JobTransferToPlanningLine: Report "Job Transfer To Planning Lines";
                    begin
                        JobLedgEntry.COPY(Rec);
                        CurrPage.SETSELECTIONFILTER(JobLedgEntry);
                        CLEAR(JobTransferToPlanningLine);
                        JobTransferToPlanningLine.GetJobLedgEntry(JobLedgEntry);
                        JobTransferToPlanningLine.RUNMODAL;
                        CLEAR(JobTransferToPlanningLine);
                    end;
                }
            }
            action(Action22)
            {
                Caption = '&Navigate';
                ToolTip = 'Find all entries and documents that exist for the document number and posting date on the selected entry or document.';
                ApplicationArea = Jobs;
                Promoted = true;
                Image = Navigate;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    Navigate.SetDoc("Posting Date","Document No.");
                    Navigate.RUN;
                end;
            }
        }
    }

    var
        Navigate: Page Navigate;
        DimensionSetIDFilter: Page "Dimension Set ID Filter";
}
