page 75192 "Consumable Items"
{
    Editable = false;
    Caption = 'Items';
    ApplicationArea = Basic, Suite, Assembly, Service;
    DeleteAllowed = false;
    SourceTable = Item;
    SourceTableView = sorting("Search Description") order(ascending) where("IEC Materials" = const(false));
    PageType = List;
    UsageCategory = Lists;
    QueryCategory = 'Item List';
    AdditionalSearchTerms = 'product,finished good,component,raw material,assembly item';
    CardPageId = "Item Card";
    RefreshOnActivate = true;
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
                    Visible = true;
                }
                field("Vote Item"; "Vote Item")
                {
                    Visible = false;
                }
                field(Description; Description)
                {
                    ToolTip = 'Specifies a description of the item.';
                    ApplicationArea = All;
                }
                field(Type; Type)
                {
                    ToolTip = 'Specifies if the item card represents a physical inventory unit (Inventory), a labor time unit (Service), or a physical unit that is not tracked in inventory (Non-Inventory).';
                    ApplicationArea = Basic, Suite;
                    Visible = IsFoundationEnabled;
                }
                field(Inventory; Inventory)
                {
                    ToolTip = 'Specifies how many units, such as pieces, boxes, or cans, of the item are in inventory.';
                    ApplicationArea = Basic, Suite, Invoicing;
                    HideValue = IsNonInventoriable;
                }
                field("Created From Nonstock Item"; "Created From Nonstock Item")
                {
                    ToolTip = 'Specifies that the item was created from a catalog item.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Substitutes Exist"; "Substitutes Exist")
                {
                    ToolTip = 'Specifies that a substitute exists for this item.';
                    ApplicationArea = Suite;
                }
                field("Stockkeeping Unit Exists"; "Stockkeeping Unit Exists")
                {
                    ToolTip = 'Specifies that a stockkeeping unit exists for this item.';
                    ApplicationArea = Warehouse;
                    Visible = false;
                }
                field("Assembly BOM"; "Assembly BOM")
                {
                    AccessByPermission = tabledata "BOM Component" = R;
                    ToolTip = 'Specifies if the item is an assembly BOM.';
                    ApplicationArea = Assembly;
                }
                field("Production BOM No."; "Production BOM No.")
                {
                    ToolTip = 'Specifies the number of the production BOM that the item represents.';
                    ApplicationArea = Manufacturing;
                }
                field("Routing No."; "Routing No.")
                {
                    ToolTip = 'Specifies the number of the production routing that the item is used in.';
                    ApplicationArea = Manufacturing;
                }
                field("Base Unit of Measure"; "Base Unit of Measure")
                {
                    ToolTip = 'Specifies the base unit used to measure the item, such as piece, box, or pallet. The base unit of measure also serves as the conversion basis for alternate units of measure.';
                    ApplicationArea = Basic, Suite, Invoicing;
                }
                field("Shelf No."; "Shelf No.")
                {
                    ToolTip = 'Specifies where to find the item in the warehouse. This is informational only.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Costing Method"; "Costing Method")
                {
                    ToolTip = 'Specifies how the item''s cost flow is recorded and whether an actual or budgeted value is capitalized and used in the cost calculation.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Cost is Adjusted"; "Cost is Adjusted")
                {
                    ToolTip = 'Specifies whether the item''s unit cost has been adjusted, either automatically or manually.';
                    ApplicationArea = Basic, Suite;
                }
                field("Standard Cost"; "Standard Cost")
                {
                    ToolTip = 'Specifies the unit cost that is used as an estimation to be adjusted with variances later. It is typically used in assembly and production where costs can vary.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Unit Cost"; "Unit Cost")
                {
                    ToolTip = 'Specifies the cost per unit of the item.';
                    ApplicationArea = Basic, Suite;
                }
                field("Last Direct Cost"; "Last Direct Cost")
                {
                    ToolTip = 'Specifies the most recent direct unit cost that was paid for the item.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Price/Profit Calculation"; "Price/Profit Calculation")
                {
                    ToolTip = 'Specifies the relationship between the Unit Cost, Unit Price, and Profit Percentage fields associated with this item.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Profit %"; "Profit %")
                {
                    ToolTip = 'Specifies the profit margin that you want to sell the item at. You can enter a profit percentage manually or have it entered according to the Price/Profit Calculation field';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Unit Price"; "Unit Price")
                {
                    ToolTip = 'Specifies the price for one unit of the item, in LCY.';
                    ApplicationArea = Basic, Suite, Invoicing;
                }
                field("Inventory Posting Group"; "Inventory Posting Group")
                {
                    ToolTip = 'Specifies links between business transactions made for the item and an inventory account in the general ledger, to group amounts for that item type.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Gen. Prod. Posting Group"; "Gen. Prod. Posting Group")
                {
                    ToolTip = 'Specifies the item''s product type to link transactions made for this item with the appropriate general ledger account according to the general posting setup.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field("VAT Prod. Posting Group"; "VAT Prod. Posting Group")
                {
                    ToolTip = 'Specifies the VAT product posting group. Links business transactions made for the item, resource, or G/L account with the general ledger, to account for VAT amounts resulting from trade with that record.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Item Disc. Group"; "Item Disc. Group")
                {
                    ToolTip = 'Specifies an item group code that can be used as a criterion to grant a discount when the item is sold to a certain customer.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Vendor No."; "Vendor No.")
                {
                    ToolTip = 'Specifies the vendor code of who supplies this item by default.';
                    ApplicationArea = Basic, Suite;
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    ToolTip = 'Specifies the number that the vendor uses for this item.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Tariff No."; "Tariff No.")
                {
                    ToolTip = 'Specifies a code for the item''s tariff number.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Search Description"; "Search Description")
                {
                    ToolTip = 'Specifies a search description that you use to find the item in lists.';
                    ApplicationArea = Advanced;
                }
                field("Overhead Rate"; "Overhead Rate")
                {
                    ToolTip = 'Specifies the item''s indirect cost as an absolute amount.';
                    ApplicationArea = Manufacturing;
                    Visible = false;
                }
                field("Indirect Cost %"; "Indirect Cost %")
                {
                    ToolTip = 'Specifies the percentage of the item''s last purchase cost that includes indirect costs, such as freight that is associated with the purchase of the item.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Last Date Modified"; "Last Date Modified")
                {
                    ToolTip = 'Specifies when the item card was last modified.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Item Category Code"; "Item Category Code")
                {
                    ToolTip = 'Specifies the category that the item belongs to. Item categories also contain any assigned item attributes.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field(Blocked; Blocked)
                {
                    ToolTip = 'Specifies that transactions with the item cannot be posted, for example, because the item is in quarantine.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Sales Unit of Measure"; "Sales Unit of Measure")
                {
                    ToolTip = 'Specifies the unit of measure code used when you sell the item.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field("Replenishment System"; "Replenishment System")
                {
                    ToolTip = 'Specifies the type of supply order created by the planning system when the item needs to be replenished.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Purch. Unit of Measure"; "Purch. Unit of Measure")
                {
                    ToolTip = 'Specifies the unit of measure code used when you purchase the item.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field("Lead Time Calculation"; "Lead Time Calculation")
                {
                    ToolTip = 'Specifies a date formula for the amount of time it takes to replenish the item.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Manufacturing Policy"; "Manufacturing Policy")
                {
                    ToolTip = 'Specifies if additional orders for any related components are calculated.';
                    ApplicationArea = Manufacturing;
                    Visible = false;
                }
                field("Flushing Method"; "Flushing Method")
                {
                    ToolTip = 'Specifies how consumption of the item (component) is calculated and handled in production processes. Manual: Enter and post consumption in the consumption journal manually. Forward: Automatically posts consumption according to the production order component lines when the first operation starts. Backward: Automatically calculates and posts consumption according to the production order component lines when the production order is finished. Pick + Forward / Pick + Backward: Variations with warehousing.';
                    ApplicationArea = Manufacturing;
                    Visible = false;
                }
                field("Assembly Policy"; "Assembly Policy")
                {
                    ToolTip = 'Specifies which default order flow is used to supply this assembly item.';
                    ApplicationArea = Assembly;
                    Visible = false;
                }
                field("Item Tracking Code"; "Item Tracking Code")
                {
                    ToolTip = 'Specifies how items are tracked in the supply chain.';
                    ApplicationArea = ItemTracking;
                    Visible = false;
                }
                field("Default Deferral Template Code"; "Default Deferral Template Code")
                {
                    Caption = 'Default Deferral Template';
                    ToolTip = 'Specifies the default template that governs how to defer revenues and expenses to the periods when they occurred.';
                    ApplicationArea = Suite;
                    Importance = Additional;
                }
            }
        }
        area(FactBoxes)
        {
            part("Power BI Report FactBox"; "Power BI Report FactBox")
            {
                Caption = 'Power BI Reports';
                ApplicationArea = Basic, Suite;
                Visible = PowerBIVisible;
            }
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
                ApplicationArea = Basic, Suite;
            }
            part(Control1903326807; "Item Replenishment FactBox")
            {
                SubPageLink = "No." = field("No."), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Location Filter" = field("Location Filter"), "Drop Shipment Filter" = field("Drop Shipment Filter"), "Bin Filter" = field("Bin Filter"), "Variant Filter" = field("Variant Filter"), "Lot No. Filter" = field("Lot No. Filter"), "Serial No. Filter" = field("Serial No. Filter");
                ApplicationArea = Basic, Suite;
                Visible = false;
            }
            part(Control1906840407; "Item Planning FactBox")
            {
                SubPageLink = "No." = field("No."), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Location Filter" = field("Location Filter"), "Drop Shipment Filter" = field("Drop Shipment Filter"), "Bin Filter" = field("Bin Filter"), "Variant Filter" = field("Variant Filter"), "Lot No. Filter" = field("Lot No. Filter"), "Serial No. Filter" = field("Serial No. Filter");
                ApplicationArea = Basic, Suite;
            }
            part(Control1901796907; "Item Warehouse FactBox")
            {
                SubPageLink = "No." = field("No."), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Location Filter" = field("Location Filter"), "Drop Shipment Filter" = field("Drop Shipment Filter"), "Bin Filter" = field("Bin Filter"), "Variant Filter" = field("Variant Filter"), "Lot No. Filter" = field("Lot No. Filter"), "Serial No. Filter" = field("Serial No. Filter");
                ApplicationArea = Basic, Suite;
                Visible = false;
            }
            part(ItemAttributesFactBox; "Item Attributes Factbox")
            {
                ApplicationArea = Basic, Suite;
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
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
                    ToolTip = 'Set up the different units that the item can be traded in, such as piece, box, or hour.';
                    ApplicationArea = Advanced;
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
                    ApplicationArea = Advanced;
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
                    ToolTip = 'Find items that match specific attributes. To make sure you include recent changes made by other users, clear the filter and then reset it.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = EditFilter;
                    PromotedCategory = Category10;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ItemAttributeManagement: Codeunit "Item Attribute Management";
                        TypeHelper: Codeunit "Type Helper";
                        CloseAction: Action;
                        FilterText: Text;
                        FilterPageID: Integer;
                        ParameterCount: Integer;
                    begin
                        FilterPageID := PAGE::"Filter Items by Attribute";
                        IF ClientTypeManagement.GetCurrentClientType = CLIENTTYPE::Phone THEN
                          FilterPageID := PAGE::"Filter Items by Att. Phone";

                        CloseAction := PAGE.RUNMODAL(FilterPageID,TempFilterItemAttributesBuffer);
                        IF (ClientTypeManagement.GetCurrentClientType <> CLIENTTYPE::Phone) AND (CloseAction <> ACTION::LookupOK) THEN
                          EXIT;

                        IF TempFilterItemAttributesBuffer.ISEMPTY THEN BEGIN
                          ClearAttributesFilter;
                          EXIT;
                        END;

                        ItemAttributeManagement.FindItemsByAttributes(TempFilterItemAttributesBuffer,TempItemFilteredFromAttributes);
                        FilterText := ItemAttributeManagement.GetItemNoFilterText(TempItemFilteredFromAttributes,ParameterCount);

                        IF ParameterCount < TypeHelper.GetMaxNumberOfParametersInSQLQuery - 100 THEN BEGIN
                          FILTERGROUP(0);
                          MARKEDONLY(FALSE);
                          SETFILTER("No.",FilterText);
                        END ELSE BEGIN
                          RunOnTempRec := TRUE;
                          CLEARMARKS;
                          RESET;
                        END;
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
                        ClearAttributesFilter;
                        TempItemFilteredFromAttributes.RESET;
                        TempItemFilteredFromAttributes.DELETEALL;
                        RunOnTempRec := FALSE;

                        RestoreTempItemFilteredFromAttributes;
                    end;
                }
                action(Action30)
                {
                    RunObject = page "Item Variants";
                    Caption = 'Va&riants';
                    ToolTip = 'View how the inventory level of an item will develop over time according to the variant that you select.';
                    ApplicationArea = Planning;
                    RunPageLink = "Item No." = field("No.");
                    Image = ItemVariant;
                }
                action(Action500)
                {
                    RunObject = page "Item Substitution Entry";
                    Caption = 'Substituti&ons';
                    ToolTip = 'View substitute items that are set up to be sold instead of the item.';
                    ApplicationArea = Suite;
                    RunPageLink = Type = const(Item), "No." = field("No.");
                    Image = ItemSubstitution;
                }
                action(Action121)
                {
                    RunObject = page "Item Identifiers";
                    Caption = 'Identifiers';
                    ToolTip = 'View a unique identifier for each item that you want warehouse employees to keep track of within the warehouse when using handheld devices. The item identifier can include the item number, the variant code and the unit of measure.';
                    ApplicationArea = Warehouse;
                    RunPageView = sorting("Item No.", "Variant Code", "Unit of Measure Code");
                    RunPageLink = "Item No." = field("No.");
                    Image = BarCode;
                }
                action(Action82)
                {
                    RunObject = page "Item Cross Reference Entries";
                    Caption = 'Cross Re&ferences';
                    ToolTip = 'Set up a customer''s or vendor''s own identification of the selected item. Cross-references to the customer''s item number means that the item number is automatically shown on sales documents instead of the number that you use.';
                    ApplicationArea = Advanced;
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
                    ToolTip = 'Select or set up additional text for the description of the item. Extended text can be inserted under the Description field on document lines for the item.';
                    ApplicationArea = Advanced;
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
                    ApplicationArea = Advanced;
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
                        Enabled = IsInventoriable;
                        Image = InventoryCalculation;
                        PromotedCategory = Category4;
                        PromotedOnly = true;
                        Scope = Repeater;

                        trigger OnAction()
                        var
                            AdjustInventory: Page "Adjust Inventory";
                        begin
                            COMMIT;
                            AdjustInventory.SetItem("No.");
                            AdjustInventory.RUNMODAL;
                        end;
                    }
                }
                group(Action94)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    action(DimensionsSingle)
                    {
                        RunObject = page "Default Dimensions";
                        ShortcutKey = 'Shift+Ctrl+D';
                        Caption = 'Dimensions-Single';
                        ToolTip = 'View or edit the single set of dimensions that are set up for the selected record.';
                        ApplicationArea = Dimensions;
                        RunPageLink = "Table ID" = const(27), "No." = field("No.");
                        Image = Dimensions;
                        Scope = Repeater;
                    }
                    action(DimensionsMultiple)
                    {
                        AccessByPermission = tabledata Dimension = R;
                        Caption = 'Dimensions-&Multiple';
                        ToolTip = 'View or edit dimensions for a group of records. You can assign dimension codes to transactions to distribute costs and analyze historical information.';
                        ApplicationArea = Dimensions;
                        Image = DimensionSets;

                        trigger OnAction()
                        var
                            Item: Record Item;
                            DefaultDimMultiple: Page "Default Dimensions-Multiple";
                        begin
                            CurrPage.SETSELECTIONFILTER(Item);
                            DefaultDimMultiple.SetMultiRecord(Item,FIELDNO("No."));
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
                        ToolTip = 'View the history of transactions that have been posted for the selected record.';
                        ApplicationArea = Advanced;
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
                        ToolTip = 'View how many units of the item you had in stock at the last physical count.';
                        ApplicationArea = Warehouse;
                        RunPageView = sorting("Item No.");
                        RunPageLink = "Item No." = field("No.");
                        Image = PhysicalInventoryLedger;
                        PromotedCategory = Category5;
                        Scope = Repeater;
                    }
                    action(Action77)
                    {
                        RunObject = page "Reservation Entries";
                        Caption = '&Reservation Entries';
                        ToolTip = 'View all reservations that are made for the item, either manually or automatically.';
                        ApplicationArea = Reservation;
                        RunPageView = sorting("Item No.", "Variant Code", "Location Code", "Reservation Status");
                        RunPageLink = "Reservation Status" = const(Reservation), "Item No." = field("No.");
                        Image = ReservationLedger;
                    }
                    action(Action5800)
                    {
                        RunObject = page "Value Entries";
                        Caption = '&Value Entries';
                        ToolTip = 'View the history of posted amounts that affect the value of the item. Value entries are created for every transaction with the item.';
                        ApplicationArea = Advanced;
                        RunPageView = sorting("Item No.");
                        RunPageLink = "Item No." = field("No.");
                        Image = ValueLedger;
                    }
                    action(Action6500)
                    {
                        Caption = 'Item &Tracking Entries';
                        ToolTip = 'View serial or lot numbers that are assigned to items.';
                        ApplicationArea = ItemTracking;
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
                        ToolTip = 'View the history of quantities that are registered for the item in warehouse activities. ';
                        ApplicationArea = Warehouse;
                        RunPageView = sorting("Item No.", "Bin Code", "Location Code", "Variant Code", "Unit of Measure Code", "Lot No.", "Serial No.", "Entry Type", Dedicated);
                        RunPageLink = "Item No." = field("No.");
                        Image = BinLedger;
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
                    ApplicationArea = Advanced;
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
                    ApplicationArea = Advanced;
                    RunPageView = sorting(Type, Code);
                    RunPageLink = Type = const(Item), Code = field("No.");
                    Image = LineDiscount;
                    PromotedCategory = Category6;
                    Scope = Repeater;
                }
                action(PricesDiscountsOverview)
                {
                    Caption = 'Special Prices & Discounts Overview';
                    ToolTip = 'View the special prices and line discounts that you grant for this item when certain criteria are met, such as vendor, quantity, or ending date.';
                    ApplicationArea = Advanced;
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
                    ToolTip = 'Change to the unit price for the item or specify how you want to enter changes in the price agreement for one customer, a group of customers, or all customers.';
                    ApplicationArea = Advanced;
                    Promoted = true;
                    Visible = NOT IsOnPhone;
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
                    ToolTip = 'Request approval to change the record.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Enabled = (NOT OpenApprovalEntriesExist) AND EnabledApprovalWorkflowsExist AND CanRequestApprovalForFlow;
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
                    ApplicationArea = Suite;
                    Promoted = true;
                    Enabled = CanCancelApprovalForRecord OR CanCancelApprovalForFlow;
                    Image = CancelApprovalRequest;
                    PromotedCategory = Category7;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        WorkflowWebhookManagement: Codeunit "Workflow Webhook Management";
                    begin
                        ApprovalsMgmt.OnCancelItemApprovalRequest(Rec);
                        WorkflowWebhookManagement.FindAndCancel(RECORDID);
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
                    ToolTip = 'Create an instance of the item at each location that is set up.';
                    ApplicationArea = Warehouse;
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
                    ToolTip = 'Prepare for a physical inventory by calculating which items or SKUs need to be counted in the current period.';
                    ApplicationArea = Warehouse;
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
                ToolTip = 'Calculate a supply plan to fulfill item demand with purchases or transfers.';
                ApplicationArea = Planning;
                Image = Worksheet;
            }
            action(Action1904344904)
            {
                RunObject = page "Item Journal";
                Caption = 'Item Journal';
                ToolTip = 'Open a list of journals where you can adjust the physical quantity of items on inventory.';
                ApplicationArea = Basic, Suite;
                Promoted = true;
                Image = Journals;
                PromotedCategory = Process;
            }
            action(Action1906716204)
            {
                RunObject = page "Item Reclass. Journal";
                Caption = 'Item Reclassification Journal';
                ToolTip = 'Change information on item ledger entries, such as dimensions, location codes, bin codes, and serial or lot numbers.';
                ApplicationArea = Warehouse;
                Promoted = true;
                Image = Journals;
                PromotedCategory = Process;
            }
            action(Action1902532604)
            {
                RunObject = page "Item Tracing";
                Caption = 'Item Tracing';
                ToolTip = 'Trace where a lot or serial number assigned to the item was used, for example, to find which lot a defective component came from or to find all the customers that have received items containing the defective component.';
                ApplicationArea = Basic, Suite;
                Image = ItemTracing;
            }
            action(Action1900805004)
            {
                RunObject = report "Adjust Item Costs/Prices";
                Caption = 'Adjust Item Cost/Price';
                ToolTip = 'Adjusts the Last Direct Cost, Standard Cost, Unit Price, Profit %, or Indirect Cost % fields on selected item or stockkeeping unit cards and for selected filters. For example, you can change the last direct cost by 5% on all items from a specific vendor.';
                ApplicationArea = Basic, Suite;
                Image = AdjustItemCost;
            }
            action(ApplyTemplate)
            {
                Ellipsis = true;
                Caption = 'Apply Template';
                ToolTip = 'Apply a template to update one or more entities with your standard settings for a certain type of entity.';
                ApplicationArea = Basic, Suite;
                Image = ApplyTemplate;

                trigger OnAction()
                var
                    Item: Record Item;
                    ItemTemplate: Record "Item Template";
                begin
                    CurrPage.SETSELECTIONFILTER(Item);
                    ItemTemplate.UpdateItemsFromTemplate(Item);
                end;
            }
            group(Action142)
            {
                Caption = 'Display';
                action(ReportFactBoxVisibility)
                {
                    Caption = 'Show/Hide Power BI Reports';
                    ToolTip = 'Select if the Power BI FactBox is visible or not.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;

                    trigger OnAction()
                    begin
                        // save visibility value into the table
                        CurrPage."Power BI Report FactBox".PAGE.SetFactBoxVisibility(PowerBIVisible);
                    end;
                }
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
                    ToolTip = 'View key sales figures for assembly components that may be sold either as part of assembly items in assemble-to-order sales or as separate items directly from inventory. Use this report to analyze the quantity, cost, sales, and profit figures of assembly components to support decisions, such as whether to price a kit differently or to stop or start using a particular item in assemblies.';
                    ApplicationArea = Assembly;
                    Image = Report;
                }
                action(Action1902353206)
                {
                    RunObject = report "Where-Used (Top Level)";
                    Caption = 'Where-Used (Top Level)';
                    ToolTip = 'View where and in what quantities the item is used in the product structure. The report only shows information for the top-level item. For example, if item "A" is used to produce item "B", and item "B" is used to produce item "C", the report will show item B if you run this report for item A. If you run this report for item B, then item C will be shown as where-used.';
                    ApplicationArea = Assembly;
                    Image = Report;
                }
                action(Action1907778006)
                {
                    RunObject = report "Quantity Explosion of BOM";
                    Caption = 'Quantity Explosion of BOM';
                    ToolTip = 'View an indented BOM listing for the item or items that you specify in the filters. The production BOM is completely exploded for all levels.';
                    ApplicationArea = Assembly;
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
                        ToolTip = 'View inventory valuation for selected production orders in your WIP inventory. The report also shows information about the value of consumption, capacity usage and output in WIP. The printed report only shows invoiced amounts, that is, the cost of entries that have been posted as invoiced.';
                        ApplicationArea = Basic, Suite;
                        Image = Report;
                    }
                    action(Action1905889606)
                    {
                        RunObject = report "Cost Shares Breakdown";
                        Caption = 'Cost Shares Breakdown';
                        ToolTip = 'View the item''s cost broken down in inventory, WIP, or COGS, according to purchase and material cost, capacity cost, capacity overhead cost, manufacturing overhead cost, subcontracted cost, variance, indirect cost, revaluation, and rounding. The report breaks down cost at a single BOM level and does not roll up the costs from lower BOM levels. The report does not calculate the cost share from items that use the Average costing method.';
                        ApplicationArea = Basic, Suite;
                        Image = Report;
                    }
                    action(Action1901374406)
                    {
                        RunObject = report "Detailed Calculation";
                        Caption = 'Detailed Calculation';
                        ToolTip = 'View the list of all costs for the item taking into account any scrap during production.';
                        ApplicationArea = Basic, Suite;
                        Image = Report;
                    }
                    action(Action1900812706)
                    {
                        RunObject = report "Rolled-up Cost Shares";
                        Caption = 'Rolled-up Cost Shares';
                        ToolTip = 'View the cost shares of all items in the parent item''s product structure, their quantity and their cost shares specified in material, capacity, overhead, and total cost. Material cost is calculated as the cost of all items in the parent item''s product structure. Capacity and subcontractor costs are calculated as the costs related to produce all of the items in the parent item''s product structure. Material cost is calculated as the cost of all items in the item''s product structure. Capacity and subcontractor costs are the cost related to the parent item only.';
                        ApplicationArea = Manufacturing;
                        Image = Report;
                    }
                    action(Action1901316306)
                    {
                        RunObject = report "Single-level Cost Shares";
                        Caption = 'Single-Level Cost Shares';
                        ToolTip = 'View the cost shares of all items in the item''s product structure, their quantity and their cost shares specified in material, capacity, overhead, and total cost. Material cost is calculated as the cost of all items in the parent item''s product structure. Capacity and subcontractor costs are calculated as the costs related to produce all of the items in the parent item''s product structure.';
                        ApplicationArea = Manufacturing;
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
                    ToolTip = 'View various information about the item, such as name, unit of measure, posting group, shelf number, vendor''s item number, lead time calculation, minimum inventory, and alternate item number. You can also see if the item is blocked.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action1906212206)
                {
                    RunObject = report "Inventory - Availability Plan";
                    Caption = 'Inventory - Availability Plan';
                    ToolTip = 'View a list of the quantity of each item in customer, purchase, and transfer orders and the quantity available in inventory. The list is divided into columns that cover six periods with starting and ending dates as well as the periods before and after those periods. The list is useful when you are planning your inventory purchases.';
                    ApplicationArea = Basic, Suite;
                    Image = ItemAvailability;
                }
                action(Action1900430206)
                {
                    RunObject = report "Item/Vendor Catalog";
                    Caption = 'Item/Vendor Catalog';
                    ToolTip = 'View a list of the vendors for the selected items. For each combination of item and vendor, it shows direct unit cost, lead time calculation and the vendor''s item number.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action1907644006)
                {
                    RunObject = report "Phys. Inventory List";
                    Caption = 'Phys. Inventory List';
                    ToolTip = 'View a list of the lines that you have calculated in the Phys. Inventory Journal window. You can use this report during the physical inventory count to mark down actual quantities on hand in the warehouse and compare them to what is recorded in the program.';
                    ApplicationArea = Warehouse;
                    Image = Report;
                }
                action(Action1907253406)
                {
                    RunObject = report "Catalog Item Sales";
                    Caption = 'Catalog Item Sales';
                    ToolTip = 'View a list of item sales for each catalog item during a selected time period. It can be used to review a company''s sale of catalog items.';
                    ApplicationArea = Basic, Suite;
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
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action1901091106)
                {
                    RunObject = report "Inventory Availability";
                    Caption = 'Inventory Availability';
                    ToolTip = 'View, print, or save a summary of historical inventory transactions with selected items, for example, to decide when to purchase the items. The report specifies quantity on sales order, quantity on purchase order, back orders from vendors, minimum inventory, and whether there are reorders.';
                    ApplicationArea = Basic, Suite;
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
                        ToolTip = 'View one or more selected item registers showing quantity. The report can be used to document a register''s contents for internal or external audits.';
                        ApplicationArea = Basic, Suite;
                        Image = Report;
                    }
                    action(Action1902962906)
                    {
                        RunObject = report "Item Register - Value";
                        Caption = 'Item Register - Value';
                        ToolTip = 'View one or more selected item registers showing value. The report can be used to document the contents of a register for internal or external audits.';
                        ApplicationArea = Basic, Suite;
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
                        ToolTip = 'View information about selected items, unit of measure, standard cost, and costing method, as well as additional information about item entries: unit amount, direct unit cost, unit cost variance (the difference between the unit amount and unit cost), invoiced quantity, and total variance amount (quantity * unit cost variance). The report can be used primarily if you have chosen the Standard costing method on the item card.';
                        ApplicationArea = Basic, Suite;
                        Image = ItemCosts;
                    }
                    action(Action1904299906)
                    {
                        RunObject = report "Invt. Valuation - Cost Spec.";
                        Caption = 'Invt. Valuation - Cost Spec.';
                        ToolTip = 'View an overview of the current inventory value of selected items and specifies the cost of these items as of the date specified in the Valuation Date field. The report includes all costs, both those posted as invoiced and those posted as expected. For each of the items that you specify when setting up the report, the printed report shows quantity on stock, the cost per unit and the total amount. For each of these columns, the report specifies the cost as the various value entry types.';
                        ApplicationArea = Basic, Suite;
                        Image = Report;
                    }
                    action(Action1907846806)
                    {
                        RunObject = report "Compare List";
                        Caption = 'Compare List';
                        ToolTip = 'View a comparison of components for two items. The printout compares the components, their unit cost, cost share and cost per component.';
                        ApplicationArea = Basic, Suite;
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
                        ToolTip = 'View transaction details with entries for the selected items for a selected period. The report shows the inventory at the beginning of the period, all of the increase and decrease entries during the period with a running update of the inventory, and the inventory at the close of the period. The report can be used at the close of an accounting period, for example, or for an audit.';
                        ApplicationArea = Basic, Suite;
                        Image = Report;
                    }
                    action(Action1900461506)
                    {
                        RunObject = report "Item Charges - Specification";
                        Caption = 'Item Charges - Specification';
                        ToolTip = 'View a specification of the direct costs that your company has assigned and posted as item charges. The report shows the various value entries that have been posted as item charges. It includes all costs, both those posted as invoiced and those posted as expected.';
                        ApplicationArea = ItemCharges;
                        Image = Report;
                    }
                    action(Action1900111206)
                    {
                        RunObject = report "Item Age Composition - Qty.";
                        Caption = 'Item Age Composition - Quantity';
                        ToolTip = 'View, print, or save an overview of the current age composition of selected items in your inventory.';
                        ApplicationArea = Basic, Suite;
                        Image = Report;
                    }
                    action(Action1906747006)
                    {
                        RunObject = report "Item Expiration - Quantity";
                        Caption = 'Item Expiration - Quantity';
                        ToolTip = 'View an overview of the quantities of selected items in your inventory whose expiration dates fall within a certain period. The list shows the number of units of the selected item that will expire in a given time period. For each of the items that you specify when setting up the report, the printed document shows the number of units that will expire during each of three periods of equal length and the total inventory quantity of the selected item.';
                        ApplicationArea = ItemTracking;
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
                        ToolTip = 'View information about the items with the highest or lowest sales within a selected period. You can also choose that items that are not on hand or have not been sold are not included in the report. The items are sorted by order size within the selected period. The list gives a quick overview of the items that have sold either best or worst, or the items that have the most or fewest units on inventory.';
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
                        ApplicationArea = Basic, Suite;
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
                    ToolTip = 'View a list of the orders that have not yet been shipped or received and the items in the orders. It shows the order number, customer''s name, shipment date, order quantity, quantity on back order, outstanding quantity and unit price, as well as possible discount percentage and amount. The quantity on back order and outstanding quantity and amount are totaled for each item. The report can be used to find out whether there are currently shipment problems or any can be expected.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action1904739806)
                {
                    RunObject = report "Inventory Purchase Orders";
                    Caption = 'Inventory Purchase Orders';
                    ToolTip = 'View a list of items on order from vendors. It also shows the expected receipt date and the quantity and amount on back orders. The report can be used, for example, to see when items should be received and whether a reminder of a back order should be issued.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action1906231806)
                {
                    RunObject = report "Inventory - Vendor Purchases";
                    Caption = 'Inventory - Vendor Purchases';
                    ToolTip = 'View a list of the vendors that your company has purchased items from within a selected period. It shows invoiced quantity, amount and discount. The report can be used to analyze a company''s item purchases.';
                    ApplicationArea = Basic, Suite;
                    Image = Report;
                }
                action(Action1906101206)
                {
                    RunObject = report "Inventory - Reorders";
                    Caption = 'Inventory - Reorders';
                    ToolTip = 'View a list of items with negative inventory that is sorted by vendor. You can use this report to help decide which items have to be reordered. The report shows how many items are inbound on purchase orders or transfer orders and how many items are in inventory. Based on this information and any defined reorder quantity for the item, a suggested value is inserted in the Qty. to Order field.';
                    ApplicationArea = Planning;
                    Promoted = true;
                    Image = Report;
                    PromotedCategory = Report;
                }
                action(Action1900210306)
                {
                    RunObject = report "Inventory - Sales Back Orders";
                    Caption = 'Inventory - Sales Back Orders';
                    ToolTip = 'Shows a list of order lines with shipment dates that are exceeded. The report also shows if there are other items for the customer on back order.';
                    ApplicationArea = Basic, Suite;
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
                    ApplicationArea = Location;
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
                        ToolTip = 'View how the actual and the projected available balance of an item will develop over time according to supply and demand events.';
                        ApplicationArea = Advanced;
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
                        ToolTip = 'Show the projected quantity of the item over time according to time periods, such as day, week, or month.';
                        ApplicationArea = Advanced;
                        RunPageLink = "No." = field("No."), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Location Filter" = field("Location Filter"), "Drop Shipment Filter" = field("Drop Shipment Filter"), "Variant Filter" = field("Variant Filter");
                        Image = Period;
                    }
                    action(Action80)
                    {
                        RunObject = page "Item Availability by Variant";
                        Caption = 'Variant';
                        ToolTip = 'View or edit the item''s variants. Instead of setting up each color of an item as a separate item, you can set up the various colors as variants of the item.';
                        ApplicationArea = Planning;
                        RunPageLink = "No." = field("No."), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Location Filter" = field("Location Filter"), "Drop Shipment Filter" = field("Drop Shipment Filter"), "Variant Filter" = field("Variant Filter");
                        Image = ItemVariant;
                    }
                    action(Action78)
                    {
                        RunObject = page "Item Availability by Location";
                        Caption = 'Location';
                        ToolTip = 'View the actual and projected quantity of the item per location.';
                        ApplicationArea = Advanced;
                        RunPageLink = "No." = field("No."), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Location Filter" = field("Location Filter"), "Drop Shipment Filter" = field("Drop Shipment Filter"), "Variant Filter" = field("Variant Filter");
                        Image = Warehouse;
                    }
                    action(Action13)
                    {
                        Caption = 'BOM Level';
                        ToolTip = 'View availability figures for items on bills of materials that show how many units of a parent item you can make based on the availability of child items.';
                        ApplicationArea = Assembly;
                        Image = BOMLevel;

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt.ShowItemAvailFromItem(Rec,ItemAvailFormsMgt.ByBOM);
                        end;
                    }
                    action(Action19)
                    {
                        Caption = 'Timeline';
                        ToolTip = 'Get a graphical view of an item''s projected inventory based on future supply and demand events, with or without planning suggestions. The result is a graphical representation of the inventory profile.';
                        ApplicationArea = Advanced;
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
                Caption = 'Dynamics 365 for Sales';
                Visible = CRMIntegrationEnabled;
                action(CRMGoToProduct)
                {
                    Caption = 'Product';
                    ToolTip = 'Open the coupled Dynamics 365 for Sales product.';
                    ApplicationArea = Suite;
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
                    Caption = 'Synchronize';
                    ToolTip = 'Send updated data to Dynamics 365 for Sales.';
                    ApplicationArea = Suite;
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
                    ToolTip = 'Create, change, or delete a coupling between the Business Central record and a Dynamics 365 for Sales record.';
                    Image = LinkAccount;
                    action(ManageCRMCoupling)
                    {
                        AccessByPermission = tabledata "CRM Integration Record" = IM;
                        Caption = 'Set Up Coupling';
                        ToolTip = 'Create or modify the coupling to a Dynamics 365 for Sales product.';
                        ApplicationArea = Suite;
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
                        ToolTip = 'Delete the coupling to a Dynamics 365 for Sales product.';
                        ApplicationArea = Suite;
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
                action(ShowLog)
                {
                    Caption = 'Synchronization Log';
                    ToolTip = 'View integration synchronization jobs for the item table.';
                    ApplicationArea = Suite;
                    Image = Log;

                    trigger OnAction()
                    var
                        CRMIntegrationManagement: Codeunit "CRM Integration Management";
                    begin
                        CRMIntegrationManagement.ShowLog(RECORDID);
                    end;
                }
            }
            group("Assembly/Production")
            {
                Caption = 'Assembly/Production';
                Image = Production;
                action(Action52)
                {
                    Caption = 'Structure';
                    ToolTip = 'View which child items are used in an item''s assembly BOM or production BOM. Each item level can be collapsed or expanded to obtain an overview or detailed view.';
                    ApplicationArea = Assembly;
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
                    ToolTip = 'View how the costs of underlying items in the BOM roll up to the parent item. The information is organized according to the BOM structure to reflect at which levels the individual costs apply. Each item level can be collapsed or expanded to obtain an overview or detailed view.';
                    ApplicationArea = Advanced;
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
                        ToolTip = 'View or edit the bill of material that specifies which items and resources are required to assemble the assembly item.';
                        ApplicationArea = Assembly;
                        RunPageLink = "Parent Item No." = field("No.");
                        Image = BOM;
                    }
                    action(Action47)
                    {
                        RunObject = page "Where-Used List";
                        Caption = 'Where-Used';
                        ToolTip = 'View a list of BOMs in which the item is used.';
                        ApplicationArea = Assembly;
                        RunPageView = sorting(Type, "No.");
                        RunPageLink = Type = const(Item), "No." = field("No.");
                        Image = Track;
                    }
                    action(Action46)
                    {
                        AccessByPermission = tabledata "BOM Component" = R;
                        Caption = 'Calc. Stan&dard Cost';
                        ToolTip = 'Calculate the unit cost of the item by rolling up the unit cost of each component and resource in the item''s assembly BOM or production BOM. The unit cost of a parent item must always equals the total of the unit costs of its components, subassemblies, and any resources.';
                        ApplicationArea = Assembly;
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
                        ToolTip = 'Calculate the unit price based on the unit cost and the profit percentage.';
                        ApplicationArea = Assembly;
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
                        ToolTip = 'Open the item''s production bill of material to view or edit its components.';
                        ApplicationArea = Manufacturing;
                        RunPageLink = "No." = field("Production BOM No.");
                        Image = BOM;
                    }
                    action(Action29)
                    {
                        AccessByPermission = tabledata "BOM Component" = R;
                        Caption = 'Where-Used';
                        ToolTip = 'View a list of BOMs in which the item is used.';
                        ApplicationArea = Manufacturing;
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
                        ToolTip = 'Calculate the unit cost of the item by rolling up the unit cost of each component and resource in the item''s assembly BOM or production BOM. The unit cost of a parent item must always equals the total of the unit costs of its components, subassemblies, and any resources.';
                        ApplicationArea = Manufacturing;
                        Image = CalculateCost;

                        trigger OnAction()
                        begin
                            CalculateStdCost.CalcItem("No.",FALSE);
                        end;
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
                        ToolTip = 'View statistical information, such as the value of posted entries, for the record.';
                        ApplicationArea = Suite;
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
                        ToolTip = 'View statistics for item ledger entries.';
                        ApplicationArea = Suite;
                        RunPageLink = "No." = field("No."), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Location Filter" = field("Location Filter"), "Drop Shipment Filter" = field("Drop Shipment Filter"), "Variant Filter" = field("Variant Filter");
                        Image = EntryStatistics;
                    }
                    action(Action22)
                    {
                        RunObject = page "Item Turnover";
                        Caption = 'T&urnover';
                        ToolTip = 'View a detailed account of item turnover by periods after you have set the relevant filters for location and variant.';
                        ApplicationArea = Suite;
                        RunPageLink = "No." = field("No."), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Location Filter" = field("Location Filter"), "Drop Shipment Filter" = field("Drop Shipment Filter"), "Variant Filter" = field("Variant Filter");
                        Image = Turnover;
                    }
                }
                action(Action15)
                {
                    RunObject = page "Comment Sheet";
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Comments;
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
                    ToolTip = 'View or set up different prices for the item. An item price is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';
                    ApplicationArea = Advanced;
                    RunPageView = sorting("Item No.");
                    RunPageLink = "Item No." = field("No.");
                    Image = Price;
                }
                action(Sales_LineDiscounts)
                {
                    RunObject = page "Sales Line Discounts";
                    Caption = 'Line Discounts';
                    ToolTip = 'View or set up different discounts for the item. An item discount is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';
                    ApplicationArea = Advanced;
                    RunPageView = sorting(Type, Code);
                    RunPageLink = Type = const(Item), Code = field("No.");
                    Image = LineDiscount;
                }
                action(Action124)
                {
                    RunObject = page "Sales Prepayment Percentages";
                    Caption = 'Prepa&yment Percentages';
                    ToolTip = 'View or edit the percentages of the price that can be paid as a prepayment. ';
                    ApplicationArea = Prepayments;
                    RunPageLink = "Item No." = field("No.");
                    Image = PrepaymentPercentages;
                }
                action(Action37)
                {
                    RunObject = page "Sales Orders";
                    Caption = 'Orders';
                    ToolTip = 'View a list of ongoing orders for the item.';
                    ApplicationArea = Advanced;
                    RunPageView = sorting("Document Type", Type, "No.");
                    RunPageLink = Type = const(Item), "No." = field("No.");
                    Image = Document;
                }
                action(Action114)
                {
                    RunObject = page "Sales Return Orders";
                    Caption = 'Returns Orders';
                    ToolTip = 'View ongoing sales or purchase return orders for the item.';
                    ApplicationArea = Advanced;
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
                    ToolTip = 'View the list of vendors who can supply the item, and at which lead time.';
                    ApplicationArea = Planning;
                    RunPageView = sorting("Item No.");
                    RunPageLink = "Item No." = field("No.");
                    Image = Vendor;
                }
                action(Action39)
                {
                    RunObject = page "Purchase Prices";
                    Caption = 'Prices';
                    ToolTip = 'View or set up different prices for the item. An item price is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';
                    ApplicationArea = Advanced;
                    RunPageView = sorting("Item No.");
                    RunPageLink = "Item No." = field("No.");
                    Image = Price;
                }
                action(Action42)
                {
                    RunObject = page "Purchase Line Discounts";
                    Caption = 'Line Discounts';
                    ToolTip = 'View or set up different discounts for the item. An item discount is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';
                    ApplicationArea = Advanced;
                    RunPageView = sorting("Item No.");
                    RunPageLink = "Item No." = field("No.");
                    Image = LineDiscount;
                }
                action(Action125)
                {
                    RunObject = page "Purchase Prepmt. Percentages";
                    Caption = 'Prepa&yment Percentages';
                    ToolTip = 'View or edit the percentages of the price that can be paid as a prepayment. ';
                    ApplicationArea = Prepayments;
                    RunPageLink = "Item No." = field("No.");
                    Image = PrepaymentPercentages;
                }
                action(Action40)
                {
                    RunObject = page "Purchase Orders";
                    Caption = 'Orders';
                    ToolTip = 'View a list of ongoing orders for the item.';
                    ApplicationArea = Suite;
                    RunPageView = sorting("Document Type", Type, "No.");
                    RunPageLink = Type = const(Item), "No." = field("No.");
                    Image = Document;
                }
                action(Action115)
                {
                    RunObject = page "Purchase Return Orders";
                    Caption = 'Return Orders';
                    ToolTip = 'Open the list of ongoing return orders for the item.';
                    ApplicationArea = SalesReturnOrder;
                    RunPageView = sorting("Document Type", Type, "No.");
                    RunPageLink = Type = const(Item), "No." = field("No.");
                    Image = ReturnOrder;
                }
                action(Action76)
                {
                    RunObject = page "Catalog Item List";
                    Caption = 'Ca&talog Items';
                    ToolTip = 'View the list of items that you do not carry in inventory. ';
                    ApplicationArea = Basic, Suite;
                    Image = NonStockItem;
                }
            }
            group(PurchPricesandDiscounts)
            {
                Caption = 'Special Purchase Prices & Discounts';
                action(Action144)
                {
                    RunObject = page "Purchase Prices";
                    Caption = 'Set Special Prices';
                    ToolTip = 'Set up different prices for the item. An item price is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';
                    ApplicationArea = Suite;
                    RunPageView = sorting("Item No.");
                    RunPageLink = "Item No." = field("No.");
                    Image = Price;
                }
                action(Action143)
                {
                    RunObject = page "Purchase Line Discounts";
                    Caption = 'Set Special Discounts';
                    ToolTip = 'Set up different discounts for the item. An item discount is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';
                    ApplicationArea = Suite;
                    RunPageLink = "Item No." = field("No.");
                    Image = LineDiscount;
                }
                action(PurchPricesDiscountsOverview)
                {
                    Caption = 'Special Prices & Discounts Overview';
                    ToolTip = 'View the special prices and line discounts that you grant for this item when certain criteria are met, such as vendor, quantity, or ending date.';
                    ApplicationArea = Suite;
                    Image = PriceWorksheet;

                    trigger OnAction()
                    var
                        PurchasesPriceAndLineDisc: Page "Purchases Price and Line Disc.";
                    begin
                        PurchasesPriceAndLineDisc.LoadItem(Rec);
                        PurchasesPriceAndLineDisc.RUNMODAL;
                    end;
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
                    ToolTip = 'View the quantities of the item in each bin where it exists. You can see all the important parameters relating to bin content, and you can modify certain bin content parameters in this window.';
                    ApplicationArea = Warehouse;
                    RunPageView = sorting("Item No.");
                    RunPageLink = "Item No." = field("No.");
                    Image = BinContent;
                }
                action(Action81)
                {
                    RunObject = page "Stockkeeping Unit List";
                    Caption = 'Stockkeepin&g Units';
                    ToolTip = 'Open the item''s SKUs to view or edit instances of the item at different locations or with different variants. ';
                    ApplicationArea = Warehouse;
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
                    ToolTip = 'View instances of the item as service items, such as machines that you maintain or repair for customers through service orders. ';
                    ApplicationArea = Service;
                    RunPageView = sorting("Item No.");
                    RunPageLink = "Item No." = field("No.");
                    Image = ServiceItem;
                }
                action(Action11)
                {
                    AccessByPermission = tabledata "Service Header" = R;
                    Caption = 'Troubleshooting';
                    ToolTip = 'View or edit information about technical problems with a service item.';
                    ApplicationArea = Service;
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
                    ToolTip = 'View or edit your settings for troubleshooting service items.';
                    ApplicationArea = Service;
                    RunPageLink = Type = const(Item), "No." = field("No.");
                    Image = Troubleshoot;
                }
            }
            group(Action62)
            {
                Caption = 'Resources';
                Image = Resource;
                action(Action108)
                {
                    RunObject = page "Resource Skills";
                    Caption = 'Resource &Skills';
                    ToolTip = 'View the assignment of skills to resources, items, service item groups, and service items. You can use skill codes to allocate skilled resources to service items or items that need special skills for servicing.';
                    ApplicationArea = Service;
                    RunPageLink = Type = const(Item), "No." = field("No.");
                    Image = ResourceSkills;
                }
                action(Action109)
                {
                    AccessByPermission = tabledata "Service Header" = R;
                    Caption = 'Skilled R&esources';
                    ToolTip = 'View a list of all registered resources with information about whether they have the skills required to service the particular service item group, item, or service item.';
                    ApplicationArea = Service;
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

    var
        TempFilterItemAttributesBuffer: Record "Filter Item Attributes Buffer" temporary;
        TempItemFilteredFromAttributes: Record Item temporary;
        TempItemFilteredFromPickItem: Record Item temporary;
        ApplicationAreaMgmtFacade: Codeunit "Application Area Mgmt. Facade";
        CalculateStdCost: Codeunit "Calculate Standard Cost";
        ItemAvailFormsMgt: Codeunit "Item Availability Forms Mgt";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        ClientTypeManagement: Codeunit "Client Type Management";
        SkilledResourceList: Page "Skilled Resource List";
        IsFoundationEnabled: Boolean;
        SocialListeningSetupVisible: Boolean;
        SocialListeningVisible: Boolean;
        CRMIntegrationEnabled: Boolean;
        CRMIsCoupledToRecord: Boolean;
        OpenApprovalEntriesExist: Boolean;
        EnabledApprovalWorkflowsExist: Boolean;
        CanCancelApprovalForRecord: Boolean;
        IsOnPhone: Boolean;
        RunOnTempRec: Boolean;
        EventFilter: Text;
        PowerBIVisible: Boolean;
        CanRequestApprovalForFlow: Boolean;
        CanCancelApprovalForFlow: Boolean;
        IsNonInventoriable: Boolean;
        IsInventoriable: Boolean;
        RunOnPickItem: Boolean;
        UserSetup: Record "User Setup";
        LocationItem: Record Item;

    procedure SelectActiveItems(): Text
    var
        Item: Record Item;
    begin
        EXIT(SelectInItemList(Item));
    end;

    procedure SelectActiveItemsForSale(): Text
    var
        Item: Record Item;
    begin
        Item.SETRANGE("Sales Blocked",FALSE);
        EXIT(SelectInItemList(Item));
    end;

    procedure SelectActiveItemsForPurchase(): Text
    var
        Item: Record Item;
    begin
        Item.SETRANGE("Purchasing Blocked",FALSE);
        EXIT(SelectInItemList(Item));
    end;

    local procedure SelectInItemList(var Item: Record Item): Text
    var
        ItemListPage: Page "Item List";
    begin
        Item.SETRANGE(Blocked,FALSE);
        ItemListPage.SETTABLEVIEW(Item);
        ItemListPage.LOOKUPMODE(TRUE);
        IF ItemListPage.RUNMODAL = ACTION::LookupOK THEN
          EXIT(ItemListPage.GetSelectionFilter);
    end;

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

    local procedure EnableControls()
    begin
        IsNonInventoriable := IsNonInventoriableType;
        IsInventoriable := IsInventoriableType;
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

    local procedure ClearAttributesFilter()
    begin
        CLEARMARKS;
        MARKEDONLY(FALSE);
        TempFilterItemAttributesBuffer.RESET;
        TempFilterItemAttributesBuffer.DELETEALL;
        FILTERGROUP(0);
        SETRANGE("No.");
    end;

    procedure SetTempFilteredItemRec(var Item: Record Item)
    begin
        TempItemFilteredFromAttributes.RESET;
        TempItemFilteredFromAttributes.DELETEALL;

        TempItemFilteredFromPickItem.RESET;
        TempItemFilteredFromPickItem.DELETEALL;

        RunOnTempRec := TRUE;
        RunOnPickItem := TRUE;

        IF Item.FINDSET THEN
          REPEAT
            TempItemFilteredFromAttributes := Item;
            TempItemFilteredFromAttributes.INSERT;
            TempItemFilteredFromPickItem := Item;
            TempItemFilteredFromPickItem.INSERT;
          UNTIL Item.NEXT = 0;
    end;

    local procedure RestoreTempItemFilteredFromAttributes()
    begin
        IF NOT RunOnPickItem THEN
          EXIT;

        TempItemFilteredFromAttributes.RESET;
        TempItemFilteredFromAttributes.DELETEALL;
        RunOnTempRec := TRUE;

        IF TempItemFilteredFromPickItem.FINDSET THEN
          REPEAT
            TempItemFilteredFromAttributes := TempItemFilteredFromPickItem;
            TempItemFilteredFromAttributes.INSERT;
          UNTIL TempItemFilteredFromPickItem.NEXT = 0;
    end;

    trigger OnInit()
    begin
        CurrPage."Power BI Report FactBox".PAGE.InitFactBox(CurrPage.OBJECTID(FALSE),CurrPage.CAPTION,PowerBIVisible);
        CALCFIELDS("Location Code");
    end;

    trigger OnOpenPage()
    var
        SocialListeningSetup: Record "Social Listening Setup";
        CRMIntegrationManagement: Codeunit "CRM Integration Management";
        ClientTypeManagement: Codeunit "Client Type Management";
    begin
        CRMIntegrationEnabled := CRMIntegrationManagement.IsCRMIntegrationEnabled;
        WITH SocialListeningSetup DO
          SocialListeningSetupVisible := GET AND "Show on Customers" AND "Accept License Agreement" AND ("Solution ID" <> '');
        IsFoundationEnabled := ApplicationAreaMgmtFacade.IsFoundationEnabled;
        SetWorkflowManagementEnabledState;
        IsOnPhone := ClientTypeManagement.GetCurrentClientType = CLIENTTYPE::Phone;

            CALCFIELDS("Location Code",Inventory);
            UserSetup.GET(USERID);
            FILTERGROUP(2);
            SETRANGE("Location Filter",UserSetup."Purchase Resp. Ctr. Filter");
            SETFILTER(Inventory,'>%1',0);
            FILTERGROUP(0);
    end;

    trigger OnFindRecord(Which: Text): Boolean
    var
        Found: Boolean;
    begin
        IF RunOnTempRec THEN BEGIN
          TempItemFilteredFromAttributes.COPY(Rec);
          Found := TempItemFilteredFromAttributes.FIND(Which);
          IF Found THEN
            Rec := TempItemFilteredFromAttributes;
          EXIT(Found);
        END;
        EXIT(FIND(Which));
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    var
        ResultSteps: Integer;
    begin
        IF RunOnTempRec THEN BEGIN
          TempItemFilteredFromAttributes.COPY(Rec);
          ResultSteps := TempItemFilteredFromAttributes.NEXT(Steps);
          IF ResultSteps <> 0 THEN
            Rec := TempItemFilteredFromAttributes;
          EXIT(ResultSteps);
        END;
        EXIT(NEXT(Steps));
    end;

    trigger OnAfterGetRecord()
    begin
        EnableControls;

        CALCFIELDS("Location Code",Inventory);
            UserSetup.GET(USERID);
            FILTERGROUP(2);
            SETRANGE("Location Filter",UserSetup."Purchase Resp. Ctr. Filter");
            SETFILTER(Inventory,'>%1',0);
            FILTERGROUP(0);
        /*CALCFIELDS("Location Code");
            UserSetup.GET(USERID);
            FILTERGROUP(2);
            SETFILTER("Location Code",UserSetup."Region Code");
            FILTERGROUP(0);*/
            /*
            UserSetup.GET(USERID);
           // FILTERGROUP(2);
            LocationItem.RESET;
            LocationItem.SETFILTER("Location Filter",UserSetup."Region Code");
           // FILTERGROUP(0);*/
    end;

    trigger OnAfterGetCurrRecord()
    var
        CRMCouplingManagement: Codeunit "CRM Coupling Management";
        SocialListeningMgt: Codeunit "Social Listening Management";
        WorkflowWebhookManagement: Codeunit "Workflow Webhook Management";
    begin
        IF SocialListeningSetupVisible THEN
          SocialListeningMgt.GetItemFactboxVisibility(Rec,SocialListeningSetupVisible,SocialListeningVisible);

        IF CRMIntegrationEnabled THEN
          CRMIsCoupledToRecord := CRMCouplingManagement.IsRecordCoupledToCRM(RECORDID);

        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);

        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(RECORDID);
        CurrPage.ItemAttributesFactBox.PAGE.LoadItemAttributesData("No.");

        WorkflowWebhookManagement.GetCanRequestAndCanCancel(RECORDID,CanRequestApprovalForFlow,CanCancelApprovalForFlow);

        SetWorkflowManagementEnabledState;

        // Contextual Power BI FactBox: send data to filter the report in the FactBox
        CurrPage."Power BI Report FactBox".PAGE.SetCurrentListSelection("No.",FALSE,PowerBIVisible);


            CALCFIELDS("Location Code",Inventory);
            UserSetup.GET(USERID);
            FILTERGROUP(2);
            SETRANGE("Location Filter",UserSetup."Purchase Resp. Ctr. Filter");
            SETFILTER(Inventory,'>%1',0);
            FILTERGROUP(0);
    end;
}
