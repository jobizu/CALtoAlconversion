page 50087 "IEC Materials"
{
    Editable = false;
    Caption = 'Item List';
    SourceTable = Item;
    SourceTableView = where("IEC Materials" = const(true));
    PageType = List;
    CardPageId = "IEC Material";
    PromotedActionCategories = 'New,Process,Report,Item,History,Special Prices & Discounts,Request Approval,Periodic Activities,Inventory,Attributes';

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                Caption = 'Item';
                field("No."; "No.")
                {
                    ToolTip = 'Specifies the number of the item.';
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ToolTip = 'Specifies a description of the item.';
                    ApplicationArea = All;
                }
                field(Type; Type)
                {
                    ToolTip = 'Specifies if the item card represents a physical item (Inventory) or a service (Service).';
                    ApplicationArea = Basic, Suite;
                }
                field(Inventory; Inventory)
                {
                    ToolTip = 'Specifies how many units, such as pieces, boxes, or cans, of the item are in inventory.';
                    ApplicationArea = Basic, Suite;
                    HideValue = IsService;
                }
                field("Costing Method"; "Costing Method")
                {
                    Visible = false;
                }
                field("Standard Cost"; "Standard Cost")
                {
                    Visible = false;
                }
                field("Unit Cost"; "Unit Cost")
                {
                    ToolTip = 'Specifies the cost per unit of the item.';
                    ApplicationArea = Basic, Suite;
                }
                field("Inventory Value Zero"; "Inventory Value Zero")
                {
                }
            }
        }
        area(FactBoxes)
        {
            part(Control3; "Social Listening FactBox")
            {
                SubPageLink = "Source Type" = const(Item), "Source No." = field("No.");
                ApplicationArea = All;
                Visible = SocialListeningVisible;
            }
            part(Control26; "Social Listening Setup FactBox")
            {
                SubPageLink = "Source Type" = const(Item), "Source No." = field("No.");
                ApplicationArea = All;
                Visible = SocialListeningSetupVisible;
                UpdatePropagation = Both;
            }
            part(Control1901314507; "Item Invoicing FactBox")
            {
                SubPageLink = "No." = field("No."), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Location Filter" = field("Location Filter"), "Drop Shipment Filter" = field("Drop Shipment Filter"), "Bin Filter" = field("Bin Filter"), "Variant Filter" = field("Variant Filter"), "Lot No. Filter" = field("Lot No. Filter"), "Serial No. Filter" = field("Serial No. Filter");
            }
            part(Control1903326807; "Item Replenishment FactBox")
            {
                SubPageLink = "No." = field("No."), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Location Filter" = field("Location Filter"), "Drop Shipment Filter" = field("Drop Shipment Filter"), "Bin Filter" = field("Bin Filter"), "Variant Filter" = field("Variant Filter"), "Lot No. Filter" = field("Lot No. Filter"), "Serial No. Filter" = field("Serial No. Filter");
                Visible = false;
            }
            part(Control1906840407; "Item Planning FactBox")
            {
                SubPageLink = "No." = field("No."), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Location Filter" = field("Location Filter"), "Drop Shipment Filter" = field("Drop Shipment Filter"), "Bin Filter" = field("Bin Filter"), "Variant Filter" = field("Variant Filter"), "Lot No. Filter" = field("Lot No. Filter"), "Serial No. Filter" = field("Serial No. Filter");
            }
            part(Control1901796907; "Item Warehouse FactBox")
            {
                SubPageLink = "No." = field("No."), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Location Filter" = field("Location Filter"), "Drop Shipment Filter" = field("Drop Shipment Filter"), "Bin Filter" = field("Bin Filter"), "Variant Filter" = field("Variant Filter"), "Lot No. Filter" = field("Lot No. Filter"), "Serial No. Filter" = field("Serial No. Filter");
                Visible = false;
            }
            part(ItemAttributesFactBox; "Item Attributes Factbox")
            {
                ApplicationArea = Basic, Suite;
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
        area(Processing)
        {
            group(Action64)
            {
                Caption = 'Item';
                Image = DataEntry;
                action(Action25)
                {
                    RunObject = page "Item Units of Measure";
                    Caption = '&Units of Measure';
                    ToolTip = 'Set up the different units that the selected item can be traded in, such as piece, box, or hour.';
                    RunPageLink = "Item No." = field("No.");
                    Image = UnitOfMeasure;
                    PromotedCategory = Category4;
                    Scope = Repeater;
                }
                action(Attributes)
                {
                    AccessByPermission = tabledata "Item Attribute" = R;
                    Caption = 'Attributes';
                    ToolTip = 'View or edit the item''s attributes, such as color, size, or other characteristics that help to describe the item.';
                    Image = Category;
                    PromotedCategory = Category4;
                    Scope = Repeater;

                    trigger OnAction()
                    begin
                        PAGE.RUNMODAL(PAGE::"Item Attribute Value Editor",Rec);
                        CurrPage.SAVERECORD;
                        CurrPage.ItemAttributesFactBox.PAGE.LoadItemAttributesData("No.");
                    end;
                }
                action(FilterByAttributes)
                {
                    AccessByPermission = tabledata "Item Attribute" = R;
                    Caption = 'Filter by Attributes';
                    ToolTip = 'Find items that match specific attributes.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = EditFilter;
                    PromotedCategory = Category10;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ItemAttributeManagement: Codeunit "Item Attribute Management";
                        CloseAction: Action;
                        FilterText: Text;
                        FilterPageID: Integer;
                    begin
                        FilterPageID := PAGE::"Filter Items by Attribute";
                        IF CURRENTCLIENTTYPE = CLIENTTYPE::Phone THEN
                          FilterPageID := PAGE::"Filter Items by Att. Phone";

                        CloseAction := PAGE.RUNMODAL(FilterPageID,TempFilterItemAttributesBuffer);
                        IF (CURRENTCLIENTTYPE <> CLIENTTYPE::Phone) AND (CloseAction <> ACTION::LookupOK) THEN
                          EXIT;

                        FILTERGROUP(0);
                        FilterText := ItemAttributeManagement.FindItemsByAttribute(TempFilterItemAttributesBuffer);
                        SETFILTER("No.",FilterText);
                    end;
                }
                action(ClearAttributes)
                {
                    AccessByPermission = tabledata "Item Attribute" = R;
                    Caption = 'Clear Attributes Filter';
                    ToolTip = 'Remove the filter for specific item attributes.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = RemoveFilterLines;
                    PromotedCategory = Category10;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin
                        TempFilterItemAttributesBuffer.RESET;
                        TempFilterItemAttributesBuffer.DELETEALL;
                        FILTERGROUP(0);
                        SETRANGE("No.");
                    end;
                }
                action(Action82)
                {
                    RunObject = page "Item Cross Reference Entries";
                    Caption = 'Cross Re&ferences';
                    ToolTip = 'Set up a customer''s or vendor''s own identification of the selected item. Cross-references to the customer''s item number means that the item number is automatically shown on sales documents instead of the number that you use.';
                    ApplicationArea = Basic, Suite;
                    RunPageLink = "Item No." = field("No.");
                    Promoted = true;
                    Image = Change;
                    PromotedCategory = Category4;
                    PromotedOnly = true;
                    Scope = Repeater;
                }
                action(Action28)
                {
                    RunObject = page "Extended Text List";
                    Caption = 'E&xtended Texts';
                    ToolTip = 'Set up additional text for the description of the selected item. Extended text can be inserted under the Description field on document lines for the item.';
                    RunPageView = sorting("Table Name", "No.", "Language Code", "All Language Codes", "Starting Date", "Ending Date");
                    RunPageLink = "Table Name" = const(Item), "No." = field("No.");
                    Image = Text;
                    Scope = Repeater;
                }
                action(Action27)
                {
                    RunObject = page "Item Translations";
                    Caption = 'Translations';
                    ToolTip = 'Set up translated item descriptions for the selected item. Translated item descriptions are automatically inserted on documents according to the language code.';
                    RunPageLink = "Item No." = field("No."), "Variant Code" = const('');
                    Image = Translations;
                    PromotedCategory = Category4;
                    Scope = Repeater;
                }
                group(Action145)
                {
                    Visible = false;
                    action(AdjustInventory)
                    {
                        Caption = 'Adjust Inventory';
                        ToolTip = 'Increase or decrease the item''s inventory quantity manually by entering a new quantity. Adjusting the inventory quantity manually may be relevant after a physical count or if you do not record purchased quantities.';
                        ApplicationArea = Basic, Suite;
                        Promoted = true;
                        Visible = IsFoundationEnabled;
                        Enabled = InventoryItemEditable;
                        Image = InventoryCalculation;
                        PromotedCategory = Category4;
                        PromotedOnly = true;
                        Scope = Repeater;

                        trigger OnAction()
                        begin
                            COMMIT;
                            PAGE.RUNMODAL(PAGE::"Adjust Inventory",Rec)
                        end;
                    }
                }
                group(Action94)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    action(Action184)
                    {
                        RunObject = page "Default Dimensions";
                        ShortcutKey = 'Shift+Ctrl+D';
                        Caption = 'Dimensions-Single';
                        RunPageLink = "Table ID" = const(27), "No." = field("No.");
                        Image = Dimensions;
                        Scope = Repeater;
                    }
                    action(Action93)
                    {
                        AccessByPermission = tabledata Dimension = R;
                        Caption = 'Dimensions-&Multiple';
                        Image = DimensionSets;

                        trigger OnAction()
                        var
                            Item: Record Item;
                            DefaultDimMultiple: Page "Default Dimensions-Multiple";
                        begin
                            CurrPage.SETSELECTIONFILTER(Item);
                            DefaultDimMultiple.SetMultiItem(Item);
                            DefaultDimMultiple.RUNMODAL;
                        end;
                    }
                }
            }
            group(Action56)
            {
                Caption = 'History';
                Image = History;
                group(Action84)
                {
                    Caption = 'E&ntries';
                    Image = Entries;
                    action(Action14)
                    {
                        RunObject = page "Item Ledger Entries";
                        ShortcutKey = 'Ctrl+F7';
                        Caption = 'Ledger E&ntries';
                        ToolTip = 'View the history of positive and negative inventory changes that reflect transactions with the selected item.';
                        RunPageView = sorting("Item No.") order(descending);
                        RunPageLink = "Item No." = field("No.");
                        Image = ItemLedger;
                        PromotedCategory = Category5;
                        Scope = Repeater;
                    }
                    action(Action23)
                    {
                        RunObject = page "Phys. Inventory Ledger Entries";
                        Caption = '&Phys. Inventory Ledger Entries';
                        RunPageView = sorting("Item No.");
                        RunPageLink = "Item No." = field("No.");
                        Image = PhysicalInventoryLedger;
                        PromotedCategory = Category5;
                        Scope = Repeater;
                    }
                }
            }
            group(PricesandDiscounts)
            {
                Caption = 'Prices and Discounts';
                action(Prices_Prices)
                {
                    RunObject = page "Sales Prices";
                    Caption = 'Special Prices';
                    ToolTip = 'Set up different prices for the selected item. An item price is automatically used on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';
                    RunPageView = sorting("Item No.");
                    RunPageLink = "Item No." = field("No.");
                    Image = Price;
                    PromotedCategory = Category6;
                    Scope = Repeater;
                }
                action(Prices_LineDiscounts)
                {
                    RunObject = page "Sales Line Discounts";
                    Caption = 'Special Discounts';
                    ToolTip = 'Set up different discounts for the selected item. An item discount is automatically granted on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';
                    RunPageView = sorting(Type, Code);
                    RunPageLink = Type = const(Item), Code = field("No.");
                    Image = LineDiscount;
                    PromotedCategory = Category6;
                    Scope = Repeater;
                }
                action(PricesDiscountsOverview)
                {
                    Caption = 'Special Prices & Discounts Overview';
                    Image = PriceWorksheet;
                    PromotedCategory = Category6;

                    trigger OnAction()
                    var
                        SalesPriceAndLineDiscounts: Page "Sales Price and Line Discounts";
                    begin
                        SalesPriceAndLineDiscounts.InitPage(TRUE);
                        SalesPriceAndLineDiscounts.LoadItem(Rec);
                        SalesPriceAndLineDiscounts.RUNMODAL;
                    end;
                }
                action(Action92)
                {
                    RunObject = page "Sales Price Worksheet";
                    Caption = 'Sales Price Worksheet';
                    Image = PriceWorksheet;
                    PromotedCategory = Category6;
                }
            }
            group(Action117)
            {
                Caption = 'Periodic Activities';
                action(Action1907108104)
                {
                    RunObject = report "Adjust Cost - Item Entries";
                    Caption = 'Adjust Cost - Item Entries';
                    ToolTip = 'Adjust inventory values in value entries so that you use the correct adjusted cost for updating the general ledger and so that sales and profit statistics are up to date.';
                    ApplicationArea = Basic, Suite;
                    Image = AdjustEntries;
                    PromotedCategory = Category8;
                }
                action(Action96)
                {
                    RunObject = report "Post Inventory Cost to G/L";
                    Caption = 'Post Inventory Cost to G/L';
                    ToolTip = 'Post the quantity and value changes to the inventory in the item ledger entries and the value entries when you post inventory transactions, such as sales shipments or purchase receipts.';
                    ApplicationArea = Basic, Suite;
                    Image = PostInventoryToGL;
                    PromotedCategory = Category8;
                }
                action(Action98)
                {
                    RunObject = page "Phys. Inventory Journal";
                    Caption = 'Physical Inventory Journal';
                    ToolTip = 'Select how you want to maintain an up-to-date record of your inventory at different locations.';
                    ApplicationArea = Basic, Suite;
                    Image = PhysicalInventory;
                    PromotedCategory = Category8;
                }
                action(Action119)
                {
                    RunObject = page "Revaluation Journal";
                    Caption = 'Revaluation Journal';
                    ToolTip = 'View or edit the inventory value of items, which you can change, such as after doing a physical inventory.';
                    ApplicationArea = Basic, Suite;
                    Image = Journal;
                    PromotedCategory = Category8;
                }
            }
            group(Action88)
            {
                Caption = 'Request Approval';
                Image = SendApprovalRequest;
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    ToolTip = 'Send an approval request.';
                    Promoted = true;
                    Enabled = (NOT OpenApprovalEntriesExist) AND EnabledApprovalWorkflowsExist;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category7;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        IF ApprovalsMgmt.CheckItemApprovalsWorkflowEnabled(Rec) THEN
                          ApprovalsMgmt.OnSendItemForApproval(Rec);
                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    ToolTip = 'Cancel the approval request.';
                    Promoted = true;
                    Enabled = CanCancelApprovalForRecord;
                    Image = CancelApprovalRequest;
                    PromotedCategory = Category7;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.OnCancelItemApprovalRequest(Rec);
                    end;
                }
            }
            group(Action135)
            {
                Caption = 'Workflow';
                action(CreateApprovalWorkflow)
                {
                    Caption = 'Create Approval Workflow';
                    ToolTip = 'Set up an approval workflow for creating or changing items, by going through a few pages that will guide you.';
                    ApplicationArea = Suite;
                    Enabled = NOT EnabledApprovalWorkflowsExist;
                    Image = CreateWorkflow;

                    trigger OnAction()
                    begin
                        PAGE.RUNMODAL(PAGE::"Item Approval WF Setup Wizard");
                        SetWorkflowManagementEnabledState;
                    end;
                }
                action(ManageApprovalWorkflow)
                {
                    Caption = 'Manage Approval Workflow';
                    ToolTip = 'View or edit existing approval workflows for creating or changing items.';
                    ApplicationArea = Suite;
                    Enabled = EnabledApprovalWorkflowsExist;
                    Image = WorkflowSetup;

                    trigger OnAction()
                    var
                        WorkflowManagement: Codeunit "Workflow Management";
                    begin
                        WorkflowManagement.NavigateToWorkflows(DATABASE::Item,EventFilter);
                        SetWorkflowManagementEnabledState;
                    end;
                }
            }
            group(Action110)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(Action111)
                {
                    AccessByPermission = tabledata "Stockkeeping Unit" = R;
                    Caption = '&Create Stockkeeping Unit';
                    Image = CreateSKU;

                    trigger OnAction()
                    var
                        Item: Record Item;
                    begin
                        Item.SETRANGE("No.","No.");
                        REPORT.RUNMODAL(REPORT::"Create Stockkeeping Unit",TRUE,FALSE,Item);
                    end;
                }
                action(Action7380)
                {
                    AccessByPermission = tabledata "Phys. Invt. Item Selection" = R;
                    Caption = 'C&alculate Counting Period';
                    Image = CalculateCalendar;

                    trigger OnAction()
                    var
                        Item: Record Item;
                        PhysInvtCountMgt: Codeunit "Phys. Invt. Count.-Management";
                    begin
                        CurrPage.SETSELECTIONFILTER(Item);
                        PhysInvtCountMgt.UpdateItemPhysInvtCount(Item);
                    end;
                }
            }
            action(Action1905370404)
            {
                RunObject = page "Req. Worksheet";
                Caption = 'Requisition Worksheet';
                Image = Worksheet;
            }
            action(Action1904344904)
            {
                RunObject = page "Item Journal";
                Caption = 'Item Journal';
                Promoted = true;
                Image = Journals;
                PromotedCategory = Process;
            }
            action(Action1906716204)
            {
                RunObject = page "Item Reclass. Journal";
                Caption = 'Item Reclassification Journal';
                Promoted = true;
                Image = Journals;
                PromotedCategory = Process;
            }
            action(Action1902532604)
            {
                RunObject = page "Item Tracing";
                Caption = 'Item Tracing';
                Image = ItemTracing;
            }
            action(Action1900805004)
            {
                RunObject = report "Adjust Item Costs/Prices";
                Caption = 'Adjust Item Cost/Price';
                Image = AdjustItemCost;
            }
        }
        area(Reporting)
        {
            group(Action127)
            {
                Caption = 'Assembly/Production';
                action(Action18)
                {
                    RunObject = report "Assemble to Order - Sales";
                    Caption = 'Assemble to Order - Sales';
                    Image = Report;
                }
                action(Action1902353206)
                {
                    RunObject = report "Where-Used (Top Level)";
                    Caption = 'Where-Used (Top Level)';
                    Image = Report;
                }
                action(Action1907778006)
                {
                    RunObject = report "Quantity Explosion of BOM";
                    Caption = 'Quantity Explosion of BOM';
                    Image = Report;
                }
                group(Action132)
                {
                    Caption = 'Costing';
                    Image = ItemCosts;
                    action(Action1907928706)
                    {
                        RunObject = report "Inventory Valuation - WIP";
                        Caption = 'Inventory Valuation - WIP';
                        Image = Report;
                    }
                    action(Action1905889606)
                    {
                        RunObject = report "Cost Shares Breakdown";
                        Caption = 'Cost Shares Breakdown';
                        Image = Report;
                    }
                    action(Action1901374406)
                    {
                        RunObject = report "Detailed Calculation";
                        Caption = 'Detailed Calculation';
                        Image = Report;
                    }
                    action(Action1900812706)
                    {
                        RunObject = report "Rolled-up Cost Shares";
                        Caption = 'Rolled-up Cost Shares';
                        Image = Report;
                    }
                    action(Action1901316306)
                    {
                        RunObject = report "Single-level Cost Shares";
                        Caption = 'Single-Level Cost Shares';
                        Image = Report;
                    }
                }
            }
            group(Action128)
            {
                Caption = 'Inventory';
                action(Action1900907306)
                {
                    RunObject = report "Inventory - List";
                    Caption = 'Inventory - List';
                    Image = Report;
                }
                action(Action1906212206)
                {
                    RunObject = report "Inventory - Availability Plan";
                    Caption = 'Inventory - Availability Plan';
                    Image = ItemAvailability;
                }
                action(Action1900430206)
                {
                    RunObject = report "Item/Vendor Catalog";
                    Caption = 'Item/Vendor Catalog';
                    Image = Report;
                }
                action(Action1907644006)
                {
                    RunObject = report "Phys. Inventory List";
                    Caption = 'Phys. Inventory List';
                    Image = Report;
                }
                action(Action1907253406)
                {
                    RunObject = report "Catalog Item Sales";
                    Caption = 'Nonstock Item Sales';
                    Image = Report;
                }
                action(Action1905753506)
                {
                    RunObject = report "Item Substitutions";
                    Caption = 'Item Substitutions';
                    ToolTip = 'View or edit any substitute items that are set up to be traded instead of the item in case it is not available.';
                    ApplicationArea = Suite;
                    Image = Report;
                }
                action(Action1905572506)
                {
                    RunObject = report "Price List";
                    Caption = 'Price List';
                    ToolTip = 'View, print, or save a list of your items and their prices, for example, to send to customers. You can create the list for specific customers, campaigns, currencies, or other criteria.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = Report;
                    PromotedCategory = Category9;
                }
                action(Action1900128906)
                {
                    RunObject = report "Inventory Cost and Price List";
                    Caption = 'Inventory Cost and Price List';
                    ToolTip = 'View, print, or save a list of your items and their price and cost information. The report specifies direct unit cost, last direct cost, unit price, profit percentage, and profit.';
                    Image = Report;
                }
                action(Action1901091106)
                {
                    RunObject = report "Inventory Availability";
                    Caption = 'Inventory Availability';
                    ToolTip = 'View, print, or save a summary of historical inventory transactions with selected items, for example, to decide when to purchase the items. The report specifies quantity on sales order, quantity on purchase order, back orders from vendors, minimum inventory, and whether there are reorders.';
                    Image = Report;
                }
                group(Action131)
                {
                    Caption = 'Item Register';
                    Image = ItemRegisters;
                    action(Action1907629906)
                    {
                        RunObject = report "Item Register - Quantity";
                        Caption = 'Item Register - Quantity';
                        Image = Report;
                    }
                    action(Action1902962906)
                    {
                        RunObject = report "Item Register - Value";
                        Caption = 'Item Register - Value';
                        Image = Report;
                    }
                }
                group(Action130)
                {
                    Caption = 'Costing';
                    Image = ItemCosts;
                    action(Action1900730006)
                    {
                        RunObject = report "Inventory - Cost Variance";
                        Caption = 'Inventory - Cost Variance';
                        Image = ItemCosts;
                    }
                    action(Action1904299906)
                    {
                        RunObject = report "Invt. Valuation - Cost Spec.";
                        Caption = 'Invt. Valuation - Cost Spec.';
                        Image = Report;
                    }
                    action(Action1907846806)
                    {
                        RunObject = report "Compare List";
                        Caption = 'Compare List';
                        Image = Report;
                    }
                }
                group(Action100)
                {
                    Caption = 'Inventory Details';
                    Image = Report;
                    action(Action1904068306)
                    {
                        RunObject = report "Inventory - Transaction Detail";
                        Caption = 'Inventory - Transaction Detail';
                        Image = Report;
                    }
                    action(Action1900461506)
                    {
                        RunObject = report "Item Charges - Specification";
                        Caption = 'Item Charges - Specification';
                        Image = Report;
                    }
                    action(Action1900111206)
                    {
                        RunObject = report "Item Age Composition - Qty.";
                        Caption = 'Item Age Composition - Qty.';
                        ToolTip = 'View, print, or save an overview of the current age composition of selected items in your inventory.';
                        ApplicationArea = Basic, Suite;
                        Image = Report;
                    }
                    action(Action1906747006)
                    {
                        RunObject = report "Item Expiration - Quantity";
                        Caption = 'Item Expiration - Quantity';
                        Image = Report;
                    }
                }
                group(Reports)
                {
                    Caption = 'Inventory Statistics';
                    Image = Report;
                    action(Action1900762706)
                    {
                        RunObject = report "Inventory - Sales Statistics";
                        Caption = 'Inventory - Sales Statistics';
                        ToolTip = 'View, print, or save a summary of selected items'' sales per customer, for example, to analyze the profit on individual items or trends in revenues and profit. The report specifies direct unit cost, unit price, sales quantity, sales in LCY, profit percentage, and profit.';
                        ApplicationArea = Suite;
                        Image = Report;
                    }
                    action(Action1904034006)
                    {
                        RunObject = report "Inventory - Customer Sales";
                        Caption = 'Inventory - Customer Sales';
                        ToolTip = 'View, print, or save a list of customers that have purchased selected items within a selected period, for example, to analyze customers'' purchasing patterns. The report specifies quantity, amount, discount, profit percentage, and profit.';
                        ApplicationArea = Suite;
                        Image = Report;
                    }
                    action(Action1907930606)
                    {
                        RunObject = report "Inventory - Top 10 List";
                        Caption = 'Inventory - Top 10 List';
                        ToolTip = 'View, print, or save a list of the top items by sales, quantity on hand, or inventory value. The report includes a bar graph to show you how the items rank.';
                        ApplicationArea = Basic, Suite;
                        Image = Report;
                    }
                }
                group(Action104)
                {
                    Caption = 'Finance Reports';
                    Image = Report;
                    action(Action1906316306)
                    {
                        RunObject = report "Inventory Valuation";
                        Caption = 'Inventory Valuation';
                        ToolTip = 'View, print, or save a list of the values of the on-hand quantity of each inventory item.';
                        ApplicationArea = Basic, Suite;
                        Image = Report;
                    }
                    action(Action1901254106)
                    {
                        RunObject = report Status;
                        Caption = 'Status';
                        ToolTip = 'View, print, or save the status of partially filled or unfilled orders so you can determine what effect filling these orders may have on your inventory.';
                        ApplicationArea = Basic, Suite;
                        Image = Report;
                    }
                    action(Action1903496006)
                    {
                        RunObject = report "Item Age Composition - Value";
                        Caption = 'Item Age Composition - Value';
                        ToolTip = 'View, print, or save an overview of the current age composition of selected items in your inventory.';
                        Image = Report;
                    }
                }
            }
            group(Action129)
            {
                Caption = 'Orders';
                action(Action1903262806)
                {
                    RunObject = report "Inventory Order Details";
                    Caption = 'Inventory Order Details';
                    Image = Report;
                }
                action(Action1904739806)
                {
                    RunObject = report "Inventory Purchase Orders";
                    Caption = 'Inventory Purchase Orders';
                    Image = Report;
                }
                action(Action1906231806)
                {
                    RunObject = report "Inventory - Vendor Purchases";
                    Caption = 'Inventory - Vendor Purchases';
                    Image = Report;
                }
                action(Action1906101206)
                {
                    RunObject = report "Inventory - Reorders";
                    Caption = 'Inventory - Reorders';
                    Promoted = true;
                    Image = Report;
                    PromotedCategory = Report;
                }
                action(Action1900210306)
                {
                    RunObject = report "Inventory - Sales Back Orders";
                    Caption = 'Inventory - Sales Back Orders';
                    Promoted = true;
                    Image = Report;
                    PromotedCategory = Report;
                }
            }
        }
        area(Navigation)
        {
            group(Action126)
            {
                Caption = 'Item';
                action(ApprovalEntries)
                {
                    AccessByPermission = tabledata "Approval Entry" = R;
                    Caption = 'Approvals';
                    ToolTip = 'View a list of the records that are waiting to be approved. For example, you can see who requested the record to be approved, when it was sent, and when it is due to be approved.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Image = Approvals;
                    PromotedCategory = Category4;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin
                        ApprovalsMgmt.OpenApprovalEntriesPage(RECORDID);
                    end;
                }
            }
            group(Action10)
            {
                Caption = 'Availability';
                Image = Item;
                action(Action73)
                {
                    AccessByPermission = tabledata Location = R;
                    Caption = 'Items b&y Location';
                    ToolTip = 'Show a list of items grouped by location.';
                    Image = ItemAvailbyLoc;

                    trigger OnAction()
                    begin
                        PAGE.RUN(PAGE::"Items by Location",Rec);
                    end;
                }
                group(Action79)
                {
                    Caption = '&Item Availability by';
                    Image = ItemAvailability;
                    action("<Action5>")
                    {
                        Caption = 'Event';
                        Image = Event;

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt.ShowItemAvailFromItem(Rec,ItemAvailFormsMgt.ByEvent);
                        end;
                    }
                    action(Action21)
                    {
                        RunObject = page "Item Availability by Periods";
                        Caption = 'Period';
                        RunPageLink = "No." = field("No."), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Location Filter" = field("Location Filter"), "Drop Shipment Filter" = field("Drop Shipment Filter"), "Variant Filter" = field("Variant Filter");
                        Image = Period;
                    }
                    action(Action80)
                    {
                        RunObject = page "Item Availability by Variant";
                        Caption = 'Variant';
                        RunPageLink = "No." = field("No."), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Location Filter" = field("Location Filter"), "Drop Shipment Filter" = field("Drop Shipment Filter"), "Variant Filter" = field("Variant Filter");
                        Image = ItemVariant;
                    }
                    action(Action78)
                    {
                        RunObject = page "Item Availability by Location";
                        Caption = 'Location';
                        RunPageLink = "No." = field("No."), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Location Filter" = field("Location Filter"), "Drop Shipment Filter" = field("Drop Shipment Filter"), "Variant Filter" = field("Variant Filter");
                        Image = Warehouse;
                    }
                    action(Action13)
                    {
                        Caption = 'BOM Level';
                        Image = BOMLevel;

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt.ShowItemAvailFromItem(Rec,ItemAvailFormsMgt.ByBOM);
                        end;
                    }
                    action(Action19)
                    {
                        Caption = 'Timeline';
                        Image = Timeline;

                        trigger OnAction()
                        begin
                            ShowTimelineFromItem(Rec);
                        end;
                    }
                }
            }
            group(ActionGroupCRM)
            {
                Caption = 'Dynamics CRM';
                Visible = CRMIntegrationEnabled;
                action(CRMGoToProduct)
                {
                    Caption = 'Product';
                    ToolTip = 'Open the coupled Microsoft Dynamics CRM product.';
                    ApplicationArea = All;
                    Image = CoupledItem;

                    trigger OnAction()
                    var
                        CRMIntegrationManagement: Codeunit "CRM Integration Management";
                    begin
                        CRMIntegrationManagement.ShowCRMEntityFromRecordID(RECORDID);
                    end;
                }
                action(CRMSynchronizeNow)
                {
                    AccessByPermission = tabledata "CRM Integration Record" = IM;
                    Caption = 'Synchronize Now';
                    ToolTip = 'Send updated data to Microsoft Dynamics CRM.';
                    ApplicationArea = All;
                    Image = Refresh;

                    trigger OnAction()
                    var
                        Item: Record Item;
                        CRMIntegrationManagement: Codeunit "CRM Integration Management";
                        ItemRecordRef: RecordRef;
                    begin
                        CurrPage.SETSELECTIONFILTER(Item);
                        Item.NEXT;

                        IF Item.COUNT = 1 THEN
                          CRMIntegrationManagement.UpdateOneNow(Item.RECORDID)
                        ELSE BEGIN
                          ItemRecordRef.GETTABLE(Item);
                          CRMIntegrationManagement.UpdateMultipleNow(ItemRecordRef);
                        END
                    end;
                }
                group(Coupling)
                {
                    Caption = 'Coupling';
                    ToolTip = 'Create, change, or delete a coupling between the Microsoft Dynamics NAV record and a Microsoft Dynamics CRM record.';
                    Image = LinkAccount;
                    action(ManageCRMCoupling)
                    {
                        AccessByPermission = tabledata "CRM Integration Record" = IM;
                        Caption = 'Set Up Coupling';
                        ToolTip = 'Create or modify the coupling to a Microsoft Dynamics CRM product.';
                        ApplicationArea = All;
                        Image = LinkAccount;

                        trigger OnAction()
                        var
                            CRMIntegrationManagement: Codeunit "CRM Integration Management";
                        begin
                            CRMIntegrationManagement.DefineCoupling(RECORDID);
                        end;
                    }
                    action(DeleteCRMCoupling)
                    {
                        AccessByPermission = tabledata "CRM Integration Record" = IM;
                        Caption = 'Delete Coupling';
                        ToolTip = 'Delete the coupling to a Microsoft Dynamics CRM product.';
                        ApplicationArea = All;
                        Enabled = CRMIsCoupledToRecord;
                        Image = UnLinkAccount;

                        trigger OnAction()
                        var
                            CRMCouplingManagement: Codeunit "CRM Coupling Management";
                        begin
                            CRMCouplingManagement.RemoveCoupling(RECORDID);
                        end;
                    }
                }
                action(Action30)
                {
                    RunObject = page "Item Variants";
                    Caption = 'Va&riants';
                    RunPageLink = "Item No." = field("No.");
                    Image = ItemVariant;
                }
                action(Action500)
                {
                    RunObject = page "Item Substitution Entry";
                    Caption = 'Substituti&ons';
                    ApplicationArea = Suite;
                    RunPageLink = Type = const(Item), "No." = field("No.");
                    Image = ItemSubstitution;
                }
                action(Action121)
                {
                    RunObject = page "Item Identifiers";
                    Caption = 'Identifiers';
                    RunPageView = sorting("Item No.", "Variant Code", "Unit of Measure Code");
                    RunPageLink = "Item No." = field("No.");
                    Image = BarCode;
                }
            }
            group("Assembly/Production")
            {
                Caption = 'Assembly/Production';
                Image = Production;
                action(Action52)
                {
                    Caption = 'Structure';
                    Image = Hierarchy;

                    trigger OnAction()
                    var
                        BOMStructure: Page "BOM Structure";
                    begin
                        BOMStructure.InitItem(Rec);
                        BOMStructure.RUN;
                    end;
                }
                action(Action50)
                {
                    Caption = 'Cost Shares';
                    Image = CostBudget;

                    trigger OnAction()
                    var
                        BOMCostShares: Page "BOM Cost Shares";
                    begin
                        BOMCostShares.InitItem(Rec);
                        BOMCostShares.RUN;
                    end;
                }
                group(Action49)
                {
                    Caption = 'Assemb&ly';
                    Image = AssemblyBOM;
                    action("<Action32>")
                    {
                        RunObject = page "Assembly BOM";
                        Caption = 'Assembly BOM';
                        RunPageLink = "Parent Item No." = field("No.");
                        Image = BOM;
                    }
                    action(Action47)
                    {
                        RunObject = page "Where-Used List";
                        Caption = 'Where-Used';
                        RunPageView = sorting(Type, "No.");
                        RunPageLink = Type = const(Item), "No." = field("No.");
                        Image = Track;
                    }
                    action(Action46)
                    {
                        AccessByPermission = tabledata "BOM Component" = R;
                        Caption = 'Calc. Stan&dard Cost';
                        Image = CalculateCost;

                        trigger OnAction()
                        begin
                            CalculateStdCost.CalcItem("No.",TRUE);
                        end;
                    }
                    action(Action44)
                    {
                        AccessByPermission = tabledata "BOM Component" = R;
                        Caption = 'Calc. Unit Price';
                        Image = SuggestItemPrice;

                        trigger OnAction()
                        begin
                            CalculateStdCost.CalcAssemblyItemPrice("No.");
                        end;
                    }
                }
                group(Action41)
                {
                    Caption = 'Production';
                    Image = Production;
                    action(Action32)
                    {
                        RunObject = page "Production BOM";
                        Caption = 'Production BOM';
                        RunPageLink = "No." = field("Production BOM No.");
                        Image = BOM;
                    }
                    action(Action29)
                    {
                        AccessByPermission = tabledata "BOM Component" = R;
                        Caption = 'Where-Used';
                        Image = WhereUsed;

                        trigger OnAction()
                        var
                            ProdBOMWhereUsed: Page "Prod. BOM Where-Used";
                        begin
                            ProdBOMWhereUsed.SetItem(Rec,WORKDATE);
                            ProdBOMWhereUsed.RUNMODAL;
                        end;
                    }
                    action(Action24)
                    {
                        AccessByPermission = tabledata "Production BOM Header" = R;
                        Caption = 'Calc. Stan&dard Cost';
                        Image = CalculateCost;

                        trigger OnAction()
                        begin
                            CalculateStdCost.CalcItem("No.",FALSE);
                        end;
                    }
                    action(Action77)
                    {
                        RunObject = page "Reservation Entries";
                        Caption = '&Reservation Entries';
                        RunPageView = sorting("Item No.", "Variant Code", "Location Code", "Reservation Status");
                        RunPageLink = "Reservation Status" = const(Reservation), "Item No." = field("No.");
                        Image = ReservationLedger;
                    }
                    action(Action5800)
                    {
                        RunObject = page "Value Entries";
                        Caption = '&Value Entries';
                        RunPageView = sorting("Item No.");
                        RunPageLink = "Item No." = field("No.");
                        Image = ValueLedger;
                    }
                    action(Action6500)
                    {
                        Caption = 'Item &Tracking Entries';
                        Image = ItemTrackingLedger;

                        trigger OnAction()
                        var
                            ItemTrackingDocMgt: Codeunit "Item Tracking Doc. Management";
                        begin
                            ItemTrackingDocMgt.ShowItemTrackingForMasterData(3,'',"No.",'','','','');
                        end;
                    }
                    action(Action7)
                    {
                        RunObject = page "Warehouse Entries";
                        Caption = '&Warehouse Entries';
                        RunPageView = sorting("Item No.", "Bin Code", "Location Code", "Variant Code", "Unit of Measure Code", "Lot No.", "Serial No.", "Entry Type", Dedicated);
                        RunPageLink = "Item No." = field("No.");
                        Image = BinLedger;
                    }
                }
                group(Action85)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    action(Action16)
                    {
                        ShortcutKey = 'F7';
                        Caption = 'Statistics';
                        Image = Statistics;

                        trigger OnAction()
                        var
                            ItemStatistics: Page "Item Statistics";
                        begin
                            ItemStatistics.SetItem(Rec);
                            ItemStatistics.RUNMODAL;
                        end;
                    }
                    action(Action17)
                    {
                        RunObject = page "Item Entry Statistics";
                        Caption = 'Entry Statistics';
                        RunPageLink = "No." = field("No."), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Location Filter" = field("Location Filter"), "Drop Shipment Filter" = field("Drop Shipment Filter"), "Variant Filter" = field("Variant Filter");
                        Image = EntryStatistics;
                    }
                    action(Action22)
                    {
                        RunObject = page "Item Turnover";
                        Caption = 'T&urnover';
                        RunPageLink = "No." = field("No."), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Location Filter" = field("Location Filter"), "Drop Shipment Filter" = field("Drop Shipment Filter"), "Variant Filter" = field("Variant Filter");
                        Image = Turnover;
                    }
                }
                action(Action15)
                {
                    RunObject = page "Comment Sheet";
                    Caption = 'Co&mments';
                    RunPageLink = "Table Name" = const(Item), "No." = field("No.");
                    Image = ViewComments;
                }
            }
            group(Action33)
            {
                Caption = 'S&ales';
                Image = Sales;
                action(Sales_Prices)
                {
                    RunObject = page "Sales Prices";
                    Caption = 'Prices';
                    RunPageView = sorting("Item No.");
                    RunPageLink = "Item No." = field("No.");
                    Image = Price;
                }
                action(Sales_LineDiscounts)
                {
                    RunObject = page "Sales Line Discounts";
                    Caption = 'Line Discounts';
                    RunPageView = sorting(Type, Code);
                    RunPageLink = Type = const(Item), Code = field("No.");
                    Image = LineDiscount;
                }
                action(Action124)
                {
                    RunObject = page "Sales Prepayment Percentages";
                    Caption = 'Prepa&yment Percentages';
                    RunPageLink = "Item No." = field("No.");
                    Image = PrepaymentPercentages;
                }
                action(Action37)
                {
                    RunObject = page "Sales Orders";
                    Caption = 'Orders';
                    RunPageView = sorting("Document Type", Type, "No.");
                    RunPageLink = Type = const(Item), "No." = field("No.");
                    Image = Document;
                }
                action(Action114)
                {
                    RunObject = page "Sales Return Orders";
                    Caption = 'Returns Orders';
                    RunPageView = sorting("Document Type", Type, "No.");
                    RunPageLink = Type = const(Item), "No." = field("No.");
                    Image = ReturnOrder;
                }
            }
            group(Action38)
            {
                Caption = '&Purchases';
                Image = Purchasing;
                action(Action118)
                {
                    RunObject = page "Item Vendor Catalog";
                    Caption = 'Ven&dors';
                    RunPageView = sorting("Item No.");
                    RunPageLink = "Item No." = field("No.");
                    Image = Vendor;
                }
                action(Action39)
                {
                    RunObject = page "Purchase Prices";
                    Caption = 'Prices';
                    RunPageView = sorting("Item No.");
                    RunPageLink = "Item No." = field("No.");
                    Image = Price;
                }
                action(Action42)
                {
                    RunObject = page "Purchase Line Discounts";
                    Caption = 'Line Discounts';
                    RunPageView = sorting("Item No.");
                    RunPageLink = "Item No." = field("No.");
                    Image = LineDiscount;
                }
                action(Action125)
                {
                    RunObject = page "Purchase Prepmt. Percentages";
                    Caption = 'Prepa&yment Percentages';
                    RunPageLink = "Item No." = field("No.");
                    Image = PrepaymentPercentages;
                }
                action(Action40)
                {
                    RunObject = page "Purchase Orders";
                    Caption = 'Orders';
                    ApplicationArea = Suite;
                    RunPageView = sorting("Document Type", Type, "No.");
                    RunPageLink = Type = const(Item), "No." = field("No.");
                    Image = Document;
                }
                action(Action115)
                {
                    RunObject = page "Purchase Return Orders";
                    Caption = 'Return Orders';
                    RunPageView = sorting("Document Type", Type, "No.");
                    RunPageLink = Type = const(Item), "No." = field("No.");
                    Image = ReturnOrder;
                }
                action(Action76)
                {
                    RunObject = page "Catalog Item List";
                    Caption = 'Nonstoc&k Items';
                    ApplicationArea = Basic, Suite;
                    Image = NonStockItem;
                }
            }
            group(Action58)
            {
                Caption = 'Warehouse';
                Image = Warehouse;
                action(Action116)
                {
                    RunObject = page "Item Bin Contents";
                    Caption = '&Bin Contents';
                    RunPageView = sorting("Item No.");
                    RunPageLink = "Item No." = field("No.");
                    Image = BinContent;
                }
                action(Action81)
                {
                    RunObject = page "Stockkeeping Unit List";
                    Caption = 'Stockkeepin&g Units';
                    RunPageView = sorting("Item No.");
                    RunPageLink = "Item No." = field("No.");
                    Image = SKU;
                }
            }
            group(Action60)
            {
                Caption = 'Service';
                Image = ServiceItem;
                action(Action103)
                {
                    RunObject = page "Service Items";
                    Caption = 'Ser&vice Items';
                    RunPageView = sorting("Item No.");
                    RunPageLink = "Item No." = field("No.");
                    Image = ServiceItem;
                }
                action(Action11)
                {
                    AccessByPermission = tabledata "Service Header" = R;
                    Caption = 'Troubleshooting';
                    Image = Troubleshoot;

                    trigger OnAction()
                    var
                        TroubleshootingHeader: Record "Troubleshooting Header";
                    begin
                        TroubleshootingHeader.ShowForItem(Rec);
                    end;
                }
                action(Action105)
                {
                    RunObject = page "Troubleshooting Setup";
                    Caption = 'Troubleshooting Setup';
                    RunPageLink = Type = const(Item), "No." = field("No.");
                    Image = Troubleshoot;
                }
            }
            group(Action62)
            {
                Caption = 'Resources';
                Image = Resource;
                group(Action107)
                {
                    Caption = 'R&esource';
                    Image = Resource;
                    action(Action108)
                    {
                        RunObject = page "Resource Skills";
                        Caption = 'Resource &Skills';
                        ToolTip = 'View the assignment of skills to resources, items, service item groups, and service items. You can use skill codes to allocate skilled resources to service items or items that need special skills for servicing.';
                        ApplicationArea = Jobs;
                        RunPageLink = Type = const(Item), "No." = field("No.");
                        Image = ResourceSkills;
                    }
                    action(Action109)
                    {
                        AccessByPermission = tabledata "Service Header" = R;
                        Caption = 'Skilled R&esources';
                        ToolTip = 'View a list of all registered resources with information about whether they have the skills required to service the particular service item group, item, or service item.';
                        ApplicationArea = Jobs;
                        Image = ResourceSkills;

                        trigger OnAction()
                        var
                            ResourceSkill: Record "Resource Skill";
                        begin
                            CLEAR(SkilledResourceList);
                            SkilledResourceList.Initialize(ResourceSkill.Type::Item,"No.",Description);
                            SkilledResourceList.RUNMODAL;
                        end;
                    }
                }
            }
        }
    }

    var
        TempFilterItemAttributesBuffer: Record "Filter Item Attributes Buffer" temporary;
        ApplicationAreaSetup: Record "Application Area Setup";
        CalculateStdCost: Codeunit "Calculate Standard Cost";
        ItemAvailFormsMgt: Codeunit "Item Availability Forms Mgt";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        SkilledResourceList: Page "Skilled Resource List";
        IsFoundationEnabled: Boolean;
        SocialListeningSetupVisible: Boolean;
        SocialListeningVisible: Boolean;
        CRMIntegrationEnabled: Boolean;
        CRMIsCoupledToRecord: Boolean;
        OpenApprovalEntriesExist: Boolean;
        IsService: Boolean;
        InventoryItemEditable: Boolean;
        EnabledApprovalWorkflowsExist: Boolean;
        CanCancelApprovalForRecord: Boolean;
        EventFilter: Text;

    procedure GetSelectionFilter(): Text
    var
        Item: Record Item;
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
    begin
        CurrPage.SETSELECTIONFILTER(Item);
        EXIT(SelectionFilterManagement.GetSelectionFilterForItem(Item));
    end;

    procedure SetSelection(var Item: Record Item)
    begin
        CurrPage.SETSELECTIONFILTER(Item);
    end;

    local procedure SetSocialListeningFactboxVisibility()
    var
        SocialListeningMgt: Codeunit "Social Listening Management";
    begin
        SocialListeningMgt.GetItemFactboxVisibility(Rec,SocialListeningSetupVisible,SocialListeningVisible);
    end;

    local procedure EnableControls()
    begin
        IsService := (Type = Type::Service);
        InventoryItemEditable := Type = Type::Inventory;
    end;

    local procedure SetWorkflowManagementEnabledState()
    var
        WorkflowManagement: Codeunit "Workflow Management";
        WorkflowEventHandling: Codeunit "Workflow Event Handling";
    begin
        EventFilter := WorkflowEventHandling.RunWorkflowOnSendItemForApprovalCode + '|' +
          WorkflowEventHandling.RunWorkflowOnItemChangedCode;

        EnabledApprovalWorkflowsExist := WorkflowManagement.EnabledWorkflowExist(DATABASE::Item,EventFilter);
    end;

    trigger OnOpenPage()
    var
        CRMIntegrationManagement: Codeunit "CRM Integration Management";
    begin
        CRMIntegrationEnabled := CRMIntegrationManagement.IsCRMIntegrationEnabled;
        IsFoundationEnabled := ApplicationAreaSetup.IsFoundationEnabled;
        SetWorkflowManagementEnabledState;
    end;

    trigger OnAfterGetRecord()
    begin
        SetSocialListeningFactboxVisibility;
        EnableControls;
    end;

    trigger OnAfterGetCurrRecord()
    var
        CRMCouplingManagement: Codeunit "CRM Coupling Management";
    begin
        SetSocialListeningFactboxVisibility;

        CRMIsCoupledToRecord :=
          CRMCouplingManagement.IsRecordCoupledToCRM(RECORDID) AND CRMIntegrationEnabled;

        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);

        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(RECORDID);
        CurrPage.ItemAttributesFactBox.PAGE.LoadItemAttributesData("No.");
    end;
}
