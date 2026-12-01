page 50088 "IEC Material"
{
    Caption = 'IEC Material';
    SourceTable = Item;
    PageType = Card;
    RefreshOnActivate = true;
    PromotedActionCategories = 'New,Process,Report,Item,History,Special Prices & Discounts,Approve,Request Approval';

    layout
    {
        area(Content)
        {
            group(Item)
            {
                Caption = 'Item';
                field("No."; "No.")
                {
                    ToolTip = 'Specifies the number of the item.';
                    ApplicationArea = All;
                    Importance = Additional;

                    trigger OnAssistEdit()
                    begin
                        IF AssistEdit THEN
                          CurrPage.UPDATE;
                    end;
                }
                field(Description; Description)
                {
                    ToolTip = 'Specifies a description of the item.';
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field(Blocked; Blocked)
                {
                    ToolTip = 'Specifies that transactions with the item cannot be posted, for example, because the item is in quarantine.';
                    ApplicationArea = Basic, Suite;
                }
                field(Type; Type)
                {
                    ToolTip = 'Specifies if the item card represents a physical item (Inventory) or a service (Service).';
                    ApplicationArea = Basic, Suite;

                    trigger OnValidate()
                    begin
                        EnableControls;
                    end;
                }
                field("Base Unit of Measure"; "Base Unit of Measure")
                {
                    ToolTip = 'Specifies the unit in which the item is held in inventory.';
                    ApplicationArea = Basic, Suite;
                    Importance = Promoted;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.UPDATE(TRUE);
                        GET("No.");
                    end;
                }
                field("Last Date Modified"; "Last Date Modified")
                {
                    ToolTip = 'Specifies when the item card was last modified.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Inventory Value Zero"; "Inventory Value Zero")
                {
                }
                field(GTIN; GTIN)
                {
                    ToolTip = 'Specifies the item in connection with electronic document sending and receiving.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
            }
            group(InventoryGrp)
            {
                Caption = 'Inventory';
                field("Assembly BOM"; "Assembly BOM")
                {
                    ToolTip = 'Indicates if the item is an assembly BOM.';
                }
                field("Shelf No."; "Shelf No.")
                {
                    ToolTip = 'Specifies where to find the item in the warehouse.';
                }
                field("Created From Nonstock Item"; "Created From Nonstock Item")
                {
                    ToolTip = 'Specifies that the item was created from a nonstock item.';
                    Importance = Additional;
                }
                field("Item Category Code"; "Item Category Code")
                {
                    ToolTip = 'Specifies the category that the item belongs to.';
                    ApplicationArea = Basic, Suite;

                    trigger OnValidate()
                    var
                        ItemAttributeManagement: Codeunit "Item Attribute Management";
                    begin
                        ItemAttributeManagement.InheritAttributesFromItemCategory(Rec,"Item Category Code",xRec."Item Category Code");
                        CurrPage.ItemAttributesFactbox.PAGE.LoadItemAttributesData("No.");
                        EnableCostingControls;
                    end;
                }
                field("Product Group Code"; "Product Group Code")
                {
                    ToolTip = 'Contains a product group code associated with the item category.';
                    Visible = false;
                }
                field("Service Item Group"; "Service Item Group")
                {
                    ToolTip = 'Contains the code of the service item group that the item belongs to.';
                    Importance = Additional;
                }
                field("Search Description"; "Search Description")
                {
                    ToolTip = 'Specifies a search description.';
                    Importance = Additional;
                }
                field(Inventory; Inventory)
                {
                    DrillDown = false;
                    ToolTip = 'Specifies how many units, such as pieces, boxes, or cans, of the item are in inventory.';
                    ApplicationArea = Basic, Suite;
                    Importance = Promoted;
                    Enabled = InventoryItemEditable;

                    trigger OnAssistEdit()
                    begin
                        MODIFY(TRUE);
                        COMMIT;
                        IF PAGE.RUNMODAL(PAGE::"Adjust Inventory",Rec) = ACTION::LookupOK THEN
                          FIND;
                        CurrPage.UPDATE
                    end;
                }
                field("Qty. on Purch. Order"; "Qty. on Purch. Order")
                {
                    ToolTip = 'Shows how many units of the item are inbound on purchase orders, meaning listed on outstanding purchase order lines.';
                }
                field("Qty. on Prod. Order"; "Qty. on Prod. Order")
                {
                    ToolTip = 'Shows how many units of the item are allocated to production orders, meaning listed on outstanding production order lines.';
                }
                field("Qty. on Component Lines"; "Qty. on Component Lines")
                {
                    ToolTip = 'Shows how many units of the item are allocated as production order components, meaning listed under outstanding production order lines.';
                }
                field("Qty. on Sales Order"; "Qty. on Sales Order")
                {
                    ToolTip = 'Shows how many units of the item are allocated to sales orders, meaning listed on outstanding sales orders lines.';
                }
                field("Qty. on Service Order"; "Qty. on Service Order")
                {
                    ToolTip = 'Shows how many units of the item are allocated to service orders, meaning listed on outstanding service order lines.';
                    Importance = Additional;
                }
                field("Qty. on Job Order"; "Qty. on Job Order")
                {
                    ToolTip = 'Shows how many units of the item are allocated to jobs, meaning listed on outstanding job planning lines.';
                    Importance = Additional;
                }
                field("Qty. on Assembly Order"; "Qty. on Assembly Order")
                {
                    ToolTip = 'Shows how many units of the item are allocated to assembly orders, which is how many are listed on outstanding assembly order headers.';
                    Importance = Additional;
                }
                field("Qty. on Asm. Component"; "Qty. on Asm. Component")
                {
                    ToolTip = 'Shows how many units of the item are allocated as assembly components, which means how many are listed on outstanding assembly order lines.';
                    Importance = Additional;
                }
                field(StockoutWarningDefaultYes; "Stockout Warning")
                {
                    Caption = 'Stockout Warning';
                    ToolTip = 'Specifies if a warning is displayed when you enter a quantity on a sales document that brings the item''s inventory below zero.';
                    OptionCaption = 'Default (Yes),No,Yes';
                    ApplicationArea = All;
                    Visible = ShowStockoutWarningDefaultYes;
                }
                field(StockoutWarningDefaultNo; "Stockout Warning")
                {
                    Caption = 'Stockout Warning';
                    ToolTip = 'Specifies if a warning is displayed when you enter a quantity on a sales document that brings the item''s inventory below zero.';
                    OptionCaption = 'Default (No),No,Yes';
                    ApplicationArea = All;
                    Visible = ShowStockoutWarningDefaultNo;
                }
                field(PreventNegInventoryDefaultYes; "Prevent Negative Inventory")
                {
                    Caption = 'Prevent Negative Inventory';
                    ToolTip = 'Specifies if you can post a transaction that will bring the item''s inventory below zero.';
                    OptionCaption = 'Default (Yes),No,Yes';
                    ApplicationArea = All;
                    Importance = Additional;
                    Visible = ShowPreventNegInventoryDefaultYes;
                }
                field(PreventNegInventoryDefaultNo; "Prevent Negative Inventory")
                {
                    Caption = 'Prevent Negative Inventory';
                    ToolTip = 'Specifies if you can post a transaction that will bring the item''s inventory below zero.';
                    OptionCaption = 'Default (No),No,Yes';
                    ApplicationArea = All;
                    Importance = Additional;
                    Visible = ShowPreventNegInventoryDefaultNo;
                }
                field("Net Weight"; "Net Weight")
                {
                    ToolTip = 'Specifies the net weight of the item.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Gross Weight"; "Gross Weight")
                {
                    ToolTip = 'Specifies the gross weight of the item.';
                    Importance = Additional;
                }
                field("Automatic Ext. Texts"; "Automatic Ext. Texts")
                {
                    ToolTip = 'Specifies that an extended text that you have set up will be added automatically on sales or purchase documents for this item.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
            }
            group("Price & Posting")
            {
                Caption = 'Price & Posting';
                field("Unit Price"; "Unit Price")
                {
                    ToolTip = 'Specifies the price for one unit of the item, in LCY.';
                    ApplicationArea = Basic, Suite;
                    Importance = Promoted;
                    Editable = PriceEditable;
                }
                field(CalcUnitPriceExclVAT; CalcUnitPriceExclVAT)
                {
                    ToolTip = 'Specifies the unit price excluding VAT.';
                    ApplicationArea = Basic, Suite;
                    CaptionClass = '2,0,' + FIELDCAPTION("Unit Price");
                    Importance = Additional;
                }
                field("Price Includes VAT"; "Price Includes VAT")
                {
                    ToolTip = 'Specifies if the Unit Price and Line Amount fields on sales document lines for this item should be shown with or without VAT.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;

                    trigger OnValidate()
                    begin
                        IF "Price Includes VAT" = xRec."Price Includes VAT" THEN
                          EXIT;
                    end;
                }
                field("Price/Profit Calculation"; "Price/Profit Calculation")
                {
                    ToolTip = 'Specifies if the Profit Percentage field, the Unit Price field, or neither field is calculated and filled.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;

                    trigger OnValidate()
                    begin
                        EnableControls;
                    end;
                }
                field(SpecialPricesAndDiscountsTxt; SpecialPricesAndDiscountsTxt)
                {
                    Caption = 'Special Prices & Discounts';
                    ToolTip = 'Specifies special prices and line discounts for the item.';
                    ApplicationArea = Basic, Suite;
                    Importance = Promoted;
                    Editable = false;

                    trigger OnDrillDown()
                    var
                        SalesPrice: Record "Sales Price";
                        SalesLineDiscount: Record "Sales Line Discount";
                        SalesPriceAndLineDiscounts: Page "Sales Price and Line Discounts";
                    begin
                        IF SpecialPricesAndDiscountsTxt = ViewOrChangeExistingTxt THEN BEGIN
                          SalesPriceAndLineDiscounts.InitPage(TRUE);
                          SalesPriceAndLineDiscounts.LoadItem(Rec);
                          SalesPriceAndLineDiscounts.RUNMODAL;
                          EXIT;
                        END;

                        CASE STRMENU(STRSUBSTNO('%1,%2',CreateNewSpecialPriceTxt,CreateNewSpecialDiscountTxt),1,'') OF
                          1:
                            BEGIN
                              SalesPrice.SETRANGE("Item No.","No.");
                              PAGE.RUNMODAL(PAGE::"Sales Prices",SalesPrice);
                            END;
                          2:
                            BEGIN
                              SalesLineDiscount.SETRANGE(Type,SalesLineDiscount.Type::Item);
                              SalesLineDiscount.SETRANGE(Code,"No.");
                              PAGE.RUNMODAL(PAGE::"Sales Line Discounts",SalesLineDiscount);
                            END;
                        END;
                    end;
                }
                field("Profit %"; "Profit %")
                {
                    ToolTip = 'Specifies the profit margin you want to sell the item at.';
                    ApplicationArea = Basic, Suite;
                    DecimalPlaces = 2 : 2;
                    Editable = ProfitEditable;
                }
                field("Unit Cost"; "Unit Cost")
                {
                    ToolTip = 'Specifies the cost per unit of the item.';
                    ApplicationArea = Basic, Suite;
                    Enabled = UnitCostEnable;
                    Editable = UnitCostEditable;

                    trigger OnDrillDown()
                    var
                        ShowAvgCalcItem: Codeunit "Show Avg. Calc. - Item";
                    begin
                        ShowAvgCalcItem.DrillDownAvgCostAdjmtPoint(Rec)
                    end;
                }
                field("Overhead Rate"; "Overhead Rate")
                {
                    ToolTip = 'Specifies the item''s indirect cost as an absolute amount.';
                    Importance = Additional;
                }
                field("Allow Invoice Disc."; "Allow Invoice Disc.")
                {
                    ToolTip = 'Specifies if the item should be included in the calculation of an invoice discount on documents where the item is traded.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Item Disc. Group"; "Item Disc. Group")
                {
                    ToolTip = 'Specifies an item group code that can be used as a criterion to grant a discount when the item is sold to a certain customer.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                group("Cost Details")
                {
                    Caption = 'Cost Details';
                    field("Costing Method"; "Costing Method")
                    {
                        ToolTip = 'Specifies how the item''s cost flow is recorded and whether an actual or budgeted value is capitalized and used in the cost calculation.';
                        Importance = Additional;

                        trigger OnValidate()
                        begin
                            EnableCostingControls;
                        end;
                    }
                    field("Indirect Cost %"; "Indirect Cost %")
                    {
                        ToolTip = 'Specifies the percentage of the item''s direct unit cost that makes up indirect costs, such as freight and warehouse handling.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                    }
                    field("Last Direct Cost"; "Last Direct Cost")
                    {
                        Caption = 'Last Purchase Cost';
                        ToolTip = 'Specifies the most recent direct unit cost of the item.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                    }
                }
                group("Financial Details")
                {
                    Caption = 'Financial Details';
                    field("Gen. Prod. Posting Group"; "Gen. Prod. Posting Group")
                    {
                        ToolTip = 'Specifies the item''s general product posting group. It links business transactions made for this item with the general ledger to account for the value of trade with the item.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                        ShowMandatory = true;
                    }
                    field("VAT Prod. Posting Group"; "VAT Prod. Posting Group")
                    {
                        ToolTip = 'Specifies the VAT product posting group. Links business transactions made for this item with the general ledger, to account for VAT amounts resulting from trade with the item.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                        ShowMandatory = true;
                    }
                    field("Inventory Posting Group"; "Inventory Posting Group")
                    {
                        ToolTip = 'Specifies the inventory posting group. Links business transactions made for the item with an inventory account in the general ledger, to group amounts for that item type.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                        Editable = InventoryItemEditable;
                        ShowMandatory = InventoryItemEditable;
                    }
                }
                group(ForeignTrade)
                {
                    Caption = 'Foreign Trade';
                    field("Tariff No."; "Tariff No.")
                    {
                        ToolTip = 'Specifies a code for the item''s tariff number.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                    }
                    field("Country/Region of Origin Code"; "Country/Region of Origin Code")
                    {
                        ToolTip = 'Specifies a code for the country/region where the item was produced or processed.';
                        Importance = Additional;
                    }
                }
            }
            group(Control1905885101)
            {
                Caption = 'Invoicing';
                field("Cost is Adjusted"; "Cost is Adjusted")
                {
                    ToolTip = 'Specifies whether the item''s unit cost has been adjusted, either automatically or manually.';
                }
                field("Cost is Posted to G/L"; "Cost is Posted to G/L")
                {
                    ToolTip = 'Specifies that all the inventory costs for this item have been posted to the general ledger.';
                }
                field("Vote Item"; "Vote Item")
                {
                }
                field("Standard Cost"; "Standard Cost")
                {
                    ToolTip = 'Specifies the unit cost that is used as a standard measure.';
                    Enabled = StandardCostEnable;

                    trigger OnDrillDown()
                    var
                        ShowAvgCalcItem: Codeunit "Show Avg. Calc. - Item";
                    begin
                        ShowAvgCalcItem.DrillDownAvgCostAdjmtPoint(Rec)
                    end;
                }
                field("Default Deferral Template Code"; "Default Deferral Template Code")
                {
                    Caption = 'Default Deferral Template';
                    ToolTip = 'Specifies how revenue or expenses for the item are deferred to other accounting periods by default.';
                    ApplicationArea = Suite;
                }
                field("Net Invoiced Qty."; "Net Invoiced Qty.")
                {
                    ToolTip = 'Shows how many units of the item in inventory have been invoiced.';
                }
                field("Sales Unit of Measure"; "Sales Unit of Measure")
                {
                    ToolTip = 'Contains the unit of measure code used when you sell the item.';
                }
                field("Application Wksh. User ID"; "Application Wksh. User ID")
                {
                    ToolTip = 'Specifies the ID of a user who is working in the Application Worksheet window.';
                    Importance = Additional;
                    Visible = false;
                }
            }
            group(Control1904731401)
            {
                Caption = 'Replenishment';
                field("Replenishment System"; "Replenishment System")
                {
                    ToolTip = 'Specifies the type of supply order created by the planning system when the item needs to be replenished.';
                    Importance = Promoted;
                }
                field("Lead Time Calculation"; "Lead Time Calculation")
                {
                    ToolTip = 'Specifies a date formula for the amount of time it takes to replenish the item.';
                }
                group(Control229)
                {
                    Caption = 'Purchase';
                    field("Vendor No."; "Vendor No.")
                    {
                        ToolTip = 'Specifies the vendor code of who supplies this item by default.';
                        ApplicationArea = Basic, Suite;
                    }
                    field("Vendor Item No."; "Vendor Item No.")
                    {
                        ToolTip = 'Specifies the number that the vendor uses for this item.';
                    }
                    field("Purch. Unit of Measure"; "Purch. Unit of Measure")
                    {
                        ToolTip = 'Contains the unit of measure code used when you purchase the item.';
                    }
                }
                group(Control230)
                {
                    Caption = 'Production';
                    field("Manufacturing Policy"; "Manufacturing Policy")
                    {
                        ToolTip = 'Defines whether additional orders for any related components are calculated.';
                    }
                    field("Routing No."; "Routing No.")
                    {
                        ToolTip = 'Specifies the number of the routing.';
                    }
                    field("Production BOM No."; "Production BOM No.")
                    {
                        ToolTip = 'Specifies the number of the production BOM.';
                    }
                    field("Rounding Precision"; "Rounding Precision")
                    {
                        ToolTip = 'Defines how calculated consumption quantities are rounded when entered on consumption journal lines.';
                    }
                    field("Flushing Method"; "Flushing Method")
                    {
                        ToolTip = 'Specifies the method used to calculate and handle the consumption of the item as a component in production processes.';
                    }
                    field("Scrap %"; "Scrap %")
                    {
                        ToolTip = 'Specifies the percentage of the item that you expect to be scrapped in the production process.';
                    }
                    field("Lot Size"; "Lot Size")
                    {
                        ToolTip = 'Specifies how many units of the item are processed in one production operation by default.';
                    }
                }
                group(Control13)
                {
                    Caption = 'Assembly';
                    field("Assembly Policy"; "Assembly Policy")
                    {
                        ToolTip = 'Specifies which default order flow is used to supply this assembly item.';
                    }
                }
            }
            group(Control1901343701)
            {
                Caption = 'Planning';
                field("Reordering Policy"; "Reordering Policy")
                {
                    ToolTip = 'Specifies the reordering policy.';
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        EnablePlanningControls
                    end;
                }
                field(Reserve; Reserve)
                {
                    ToolTip = 'Indicates whether the program will allow reservations to be made for this item.';
                    Importance = Additional;
                }
                field("Order Tracking Policy"; "Order Tracking Policy")
                {
                    ToolTip = 'Specifies if and how order tracking entries are created and maintained between supply and its corresponding demand.';
                    Importance = Promoted;
                }
                field("Stockkeeping Unit Exists"; "Stockkeeping Unit Exists")
                {
                    ToolTip = 'Specifies that a SKU exists for this item.';
                }
                field("Dampener Period"; "Dampener Period")
                {
                    ToolTip = 'Specifies a period of time during which you do not want the planning system to propose to reschedule existing supply orders.';
                    Importance = Additional;
                    Enabled = DampenerPeriodEnable;
                }
                field("Dampener Quantity"; "Dampener Quantity")
                {
                    ToolTip = 'Specifies a dampener quantity to block insignificant change suggestions for an existing supply, if the change quantity is lower than the dampener quantity.';
                    Importance = Additional;
                    Enabled = DampenerQtyEnable;
                }
                field(Critical; Critical)
                {
                    ToolTip = 'Specifies if the item is included in availability calculations to promise a shipment date for its parent item.';
                }
                field("Safety Lead Time"; "Safety Lead Time")
                {
                    ToolTip = 'Defines a date formula to indicate a safety lead time that can be used as a buffer period for production and other delays.';
                    Enabled = SafetyLeadTimeEnable;
                }
                field("Safety Stock Quantity"; "Safety Stock Quantity")
                {
                    ToolTip = 'Defines a quantity of stock to have in inventory to protect against supply-and-demand fluctuations during replenishment lead time.';
                    Enabled = SafetyStockQtyEnable;
                }
                group(Control43)
                {
                    Caption = 'Lot-for-Lot Parameters';
                    field("Include Inventory"; "Include Inventory")
                    {
                        ToolTip = 'Includes inventory in the projected available balance when replenishment orders are calculated.';
                        Enabled = IncludeInventoryEnable;

                        trigger OnValidate()
                        begin
                            EnablePlanningControls
                        end;
                    }
                    field("Lot Accumulation Period"; "Lot Accumulation Period")
                    {
                        ToolTip = 'Defines a period in which multiple demands are accumulated into one supply order when you use the Lot-for-Lot reordering policy.';
                        Enabled = LotAccumulationPeriodEnable;
                    }
                    field("Rescheduling Period"; "Rescheduling Period")
                    {
                        ToolTip = 'Defines a period within which any suggestion to change a supply date always consists of a Reschedule action and never a Cancel + New action.';
                        Enabled = ReschedulingPeriodEnable;
                    }
                }
                group(Control39)
                {
                    Caption = 'Reorder-Point Parameters';
                    grid(Control65)
                    {
                        GridLayout = Rows;
                        group(Control64)
                        {
                            field("Reorder Point"; "Reorder Point")
                            {
                                ToolTip = 'Specifies a stock quantity that sets the inventory below the level that you must replenish the item.';
                                Enabled = ReorderPointEnable;
                            }
                            field("Reorder Quantity"; "Reorder Quantity")
                            {
                                ToolTip = 'Specifies a standard lot size quantity to be used for all order proposals.';
                                Enabled = ReorderQtyEnable;
                            }
                            field("Maximum Inventory"; "Maximum Inventory")
                            {
                                ToolTip = 'Specifies a quantity that you want to use as a maximum inventory level.';
                                Enabled = MaximumInventoryEnable;
                            }
                        }
                    }
                    field("Overflow Level"; "Overflow Level")
                    {
                        ToolTip = 'Specifies a quantity you allow projected inventory to exceed the reorder point, before the system suggests to decrease supply orders.';
                        Importance = Additional;
                        Enabled = OverflowLevelEnable;
                    }
                    field("Time Bucket"; "Time Bucket")
                    {
                        ToolTip = 'Specifies a time period that defines the recurring planning horizon used with Fixed Reorder Qty. or Maximum Qty. reordering policies.';
                        Importance = Additional;
                        Enabled = TimeBucketEnable;
                    }
                }
                group(Control63)
                {
                    Caption = 'Order Modifiers';
                    grid(Control60)
                    {
                        GridLayout = Rows;
                        group(Control61)
                        {
                            field("Minimum Order Quantity"; "Minimum Order Quantity")
                            {
                                ToolTip = 'Defines a minimum allowable quantity for an item order proposal.';
                                Enabled = MinimumOrderQtyEnable;
                            }
                            field("Maximum Order Quantity"; "Maximum Order Quantity")
                            {
                                ToolTip = 'Specifies a maximum allowable quantity for an item order proposal.';
                                Enabled = MaximumOrderQtyEnable;
                            }
                            field("Order Multiple"; "Order Multiple")
                            {
                                ToolTip = 'Defines a parameter used by the planning system to modify the quantity of planned supply orders.';
                                Enabled = OrderMultipleEnable;
                            }
                        }
                    }
                }
            }
            group(Control1904830201)
            {
                Caption = 'Item Tracking';
                field("Item Tracking Code"; "Item Tracking Code")
                {
                    ToolTip = 'Contains the code that indicates how the program will track the item in inventory.';
                    Importance = Promoted;
                }
                field("Serial Nos."; "Serial Nos.")
                {
                    ToolTip = 'Specifies a number series code to assign consecutive serial numbers to items produced.';
                }
                field("Lot Nos."; "Lot Nos.")
                {
                    ToolTip = 'Contains the number series code that will be used when assigning lot numbers.';
                }
                field("Expiration Calculation"; "Expiration Calculation")
                {
                    ToolTip = 'Contains the formula for calculating the expiration date on the item tracking line.';
                }
            }
            group(Control1907509201)
            {
                Caption = 'Warehouse';
                field("Warehouse Class Code"; "Warehouse Class Code")
                {
                    ToolTip = 'Specifies the warehouse class code for the item.';
                }
                field("Special Equipment Code"; "Special Equipment Code")
                {
                    ToolTip = 'Contains the code of the equipment that warehouse employees must use when handling the item.';
                    Importance = Additional;
                }
                field("Put-away Template Code"; "Put-away Template Code")
                {
                    ToolTip = 'Contains the code of the put-away template by which the program determines the most appropriate zone and bin for storage of the item after receipt.';
                }
                field("Put-away Unit of Measure Code"; "Put-away Unit of Measure Code")
                {
                    ToolTip = 'Contains the code of the item unit of measure in which the program will put the item away.';
                    Importance = Promoted;
                }
                field("Phys Invt Counting Period Code"; "Phys Invt Counting Period Code")
                {
                    ToolTip = 'Contains the code of the counting period that indicates how often you want to count the item in a physical inventory.';
                    Importance = Promoted;
                }
                field("Last Phys. Invt. Date"; "Last Phys. Invt. Date")
                {
                    ToolTip = 'Contains the date on which you last posted the results of a physical inventory for the item to the item ledger.';
                }
                field("Last Counting Period Update"; "Last Counting Period Update")
                {
                    ToolTip = 'Contains the last date on which you calculated the counting period. It is updated when you use the function Calculate Counting Period.';
                }
                field("Next Counting Start Date"; "Next Counting Start Date")
                {
                }
                field("Next Counting End Date"; "Next Counting End Date")
                {
                }
                field("Identifier Code"; "Identifier Code")
                {
                    ToolTip = 'Contains a unique code for the item in terms that are useful for automatic data capture.';
                    Importance = Additional;
                }
                field("Use Cross-Docking"; "Use Cross-Docking")
                {
                    ToolTip = 'Specifies if this item can be cross-docked.';
                    Importance = Additional;
                }
            }
        }
        area(FactBoxes)
        {
            part(ItemPicture; "Item Picture")
            {
                SubPageLink = "No." = field("No."), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Location Filter" = field("Location Filter"), "Drop Shipment Filter" = field("Drop Shipment Filter"), "Variant Filter" = field("Variant Filter");
                Caption = 'Picture';
                ApplicationArea = All;
            }
            part(ItemAttributesFactbox; "Item Attributes Factbox")
            {
                ApplicationArea = Basic, Suite;
            }
            part(Control132; "Social Listening FactBox")
            {
                SubPageLink = "Source Type" = const(Item), "Source No." = field("No.");
                ApplicationArea = All;
                Visible = SocialListeningVisible;
            }
            part(Control134; "Social Listening Setup FactBox")
            {
                SubPageLink = "Source Type" = const(Item), "Source No." = field("No.");
                ApplicationArea = All;
                Visible = SocialListeningSetupVisible;
                UpdatePropagation = Both;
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
        area(Processing)
        {
            group(Action123)
            {
                Caption = 'Item';
                Image = DataEntry;
                action(Attributes)
                {
                    AccessByPermission = tabledata "Item Attribute" = R;
                    Caption = 'Attributes';
                    ToolTip = 'View or edit the item''s attributes, such as color, size, or other characteristics that help to describe the item.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = Category;
                    PromotedCategory = Category4;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin
                        PAGE.RUNMODAL(PAGE::"Item Attribute Value Editor",Rec);
                        CurrPage.SAVERECORD;
                        CurrPage.ItemAttributesFactbox.PAGE.LoadItemAttributesData("No.");
                    end;
                }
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

                    trigger OnAction()
                    begin
                        COMMIT;
                        PAGE.RUNMODAL(PAGE::"Adjust Inventory",Rec)
                    end;
                }
                action(Action119)
                {
                    RunObject = page "Item Variants";
                    Caption = 'Va&riants';
                    RunPageLink = "Item No." = field("No.");
                    Image = ItemVariant;
                }
                action(Action218)
                {
                    RunObject = page "Item Identifiers";
                    Caption = 'Identifiers';
                    RunPageView = sorting("Item No.", "Variant Code", "Unit of Measure Code");
                    RunPageLink = "Item No." = field("No.");
                    Image = BarCode;
                }
            }
            group(PricesandDiscounts)
            {
                Caption = 'Special Prices & Discounts';
                action(Action82)
                {
                    RunObject = page "Sales Prices";
                    Caption = 'Set Special Prices';
                    ToolTip = 'Set up different prices for the item. An item price is automatically granted on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';
                    ApplicationArea = Basic, Suite;
                    RunPageLink = "Item No." = field("No.");
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Price;
                    PromotedCategory = Category6;
                }
                action(Action80)
                {
                    RunObject = page "Sales Line Discounts";
                    Caption = 'Set Special Discounts';
                    ToolTip = 'Set up different discounts for the item. An item discount is automatically granted on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';
                    ApplicationArea = Basic, Suite;
                    RunPageView = sorting(Type, Code);
                    RunPageLink = Type = const(Item), Code = field("No.");
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = LineDiscount;
                    PromotedCategory = Category6;
                }
                action(PricesDiscountsOverview)
                {
                    Caption = 'Special Prices & Discounts Overview';
                    ToolTip = 'View the special prices and line discounts that you grant for this item when certain criteria are met, such as customer, quantity, or ending date.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedIsBig = true;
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
            }
            group(Action160)
            {
                Caption = 'Approval';
                action(Approve)
                {
                    Caption = 'Approve';
                    ToolTip = 'Approve the requested changes.';
                    ApplicationArea = All;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistCurrUser;
                    PromotedIsBig = true;
                    Image = Approve;
                    PromotedCategory = Category7;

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
                    PromotedCategory = Category7;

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
                    PromotedCategory = Category7;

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
                    ToolTip = 'View or add comments.';
                    ApplicationArea = All;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistCurrUser;
                    Image = ViewComments;
                    PromotedCategory = Category7;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.GetApprovalComment(Rec);
                    end;
                }
            }
            group(Action150)
            {
                Caption = 'Request Approval';
                Image = SendApprovalRequest;
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    ToolTip = 'Send an approval request.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Enabled = (NOT OpenApprovalEntriesExist) AND EnabledApprovalWorkflowsExist;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category8;
                    PromotedOnly = true;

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
                    Enabled = OpenApprovalEntriesExist;
                    Image = CancelApprovalRequest;
                    PromotedCategory = Category8;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.OnCancelItemApprovalRequest(Rec);
                    end;
                }
            }
            group(Action193)
            {
                Caption = 'Workflow';
                action(CreateApprovalWorkflow)
                {
                    Caption = 'Create Approval Workflow';
                    ToolTip = 'Set up an approval workflow for creating or changing items, by going through a few pages that will guide you.';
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
            group(Action91)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(Action92)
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
                action(CalculateCountingPeriod)
                {
                    AccessByPermission = tabledata "Phys. Invt. Item Selection" = R;
                    Caption = 'C&alculate Counting Period';
                    Image = CalculateCalendar;

                    trigger OnAction()
                    var
                        Item: Record Item;
                        PhysInvtCountMgt: Codeunit "Phys. Invt. Count.-Management";
                    begin
                        Item.SETRANGE("No.","No.");
                        PhysInvtCountMgt.UpdateItemPhysInvtCount(Item);
                    end;
                }
                separator(Action241)
                {
                }
                action(Templates)
                {
                    RunObject = page "Config Templates";
                    Caption = 'Templates';
                    ToolTip = 'View or edit item templates.';
                    ApplicationArea = Basic, Suite;
                    RunPageLink = "Table ID" = const(27);
                    Image = Template;
                }
                action(ApplyTemplate)
                {
                    Ellipsis = true;
                    Caption = 'Apply Template';
                    ToolTip = 'Use a template to quickly create a new item card.';
                    ApplicationArea = Basic, Suite;
                    Image = ApplyTemplate;

                    trigger OnAction()
                    var
                        ItemTemplate: Record "Item Template";
                    begin
                        ItemTemplate.UpdateItemFromTemplate(Rec);
                    end;
                }
                action(SaveAsTemplate)
                {
                    Ellipsis = true;
                    Caption = 'Save as Template';
                    ToolTip = 'Save the item card as a template that can be reused to create new item cards. Item templates contain preset information to help you fill in fields on item cards.';
                    ApplicationArea = Basic, Suite;
                    Image = Save;

                    trigger OnAction()
                    var
                        TempItemTemplate: Record "Item Template" temporary;
                    begin
                        TempItemTemplate.SaveAsTemplate(Rec);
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
        }
        area(Navigation)
        {
            group(Action126)
            {
                Caption = 'History';
                Image = History;
                group(Action101)
                {
                    Caption = 'E&ntries';
                    Image = Entries;
                    action(Action105)
                    {
                        RunObject = page "Item Ledger Entries";
                        ShortcutKey = 'Ctrl+F7';
                        Caption = 'Ledger E&ntries';
                        ToolTip = 'View the history of transactions that have been posted for the selected record.';
                        ApplicationArea = Basic, Suite;
                        RunPageView = sorting("Item No.") order(descending);
                        RunPageLink = "Item No." = field("No.");
                        PromotedIsBig = true;
                        Image = ItemLedger;
                        PromotedCategory = Category5;
                    }
                    action(Action112)
                    {
                        RunObject = page "Phys. Inventory Ledger Entries";
                        Caption = '&Phys. Inventory Ledger Entries';
                        ToolTip = 'View how many units of the item you had in stock at the last physical count.';
                        RunPageView = sorting("Item No.");
                        RunPageLink = "Item No." = field("No.");
                        Promoted = true;
                        PromotedIsBig = true;
                        Image = PhysicalInventoryLedger;
                        PromotedCategory = Category5;
                    }
                    action(Action75)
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
                    action(Action11)
                    {
                        RunObject = page "Warehouse Entries";
                        Caption = '&Warehouse Entries';
                        RunPageView = sorting("Item No.", "Bin Code", "Location Code", "Variant Code", "Unit of Measure Code", "Lot No.", "Serial No.", "Entry Type", Dedicated);
                        RunPageLink = "Item No." = field("No.");
                        Image = BinLedger;
                    }
                    action(Action237)
                    {
                        RunObject = page "Application Worksheet";
                        Caption = 'Application Worksheet';
                        RunPageLink = "Item No." = field("No.");
                        Image = ApplicationWorksheet;
                    }
                }
            }
            group(Action190)
            {
                Caption = 'Item';
                action(Action184)
                {
                    RunObject = page "Default Dimensions";
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    ToolTip = 'View or edits dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                    ApplicationArea = Suite;
                    RunPageLink = "Table ID" = const(27), "No." = field("No.");
                    PromotedIsBig = true;
                    Image = Dimensions;
                    PromotedCategory = Category4;
                }
                action(Action161)
                {
                    RunObject = page "Item Cross Reference Entries";
                    Caption = 'Cross Re&ferences';
                    ToolTip = 'Set up a customer''s or vendor''s own identification of the item. Cross-references to the customer''s item number means that the item number is automatically shown on sales documents instead of the number that you use.';
                    ApplicationArea = Basic, Suite;
                    RunPageLink = "Item No." = field("No.");
                    PromotedIsBig = true;
                    Image = Change;
                    PromotedCategory = Category4;
                }
                action(Action114)
                {
                    RunObject = page "Item Units of Measure";
                    Caption = '&Units of Measure';
                    ToolTip = 'Set up the different units that the item can be traded in, such as piece, box, or hour.';
                    ApplicationArea = Basic, Suite;
                    RunPageLink = "Item No." = field("No.");
                    PromotedIsBig = true;
                    Image = UnitOfMeasure;
                    PromotedCategory = Category4;
                }
                action(Action117)
                {
                    RunObject = page "Extended Text List";
                    Caption = 'E&xtended Texts';
                    ToolTip = 'Set up additional text for the description of the item. Extended text can be inserted under the Description field on document lines for the item.';
                    ApplicationArea = Suite;
                    RunPageView = sorting("Table Name", "No.", "Language Code", "All Language Codes", "Starting Date", "Ending Date");
                    RunPageLink = "Table Name" = const(Item), "No." = field("No.");
                    PromotedIsBig = true;
                    Image = Text;
                    PromotedCategory = Category4;
                }
                action(Action116)
                {
                    RunObject = page "Item Translations";
                    Caption = 'Translations';
                    ToolTip = 'View or edit translated item descriptions. Translated item descriptions are automatically inserted on documents according to the language code.';
                    ApplicationArea = Basic, Suite;
                    RunPageLink = "Item No." = field("No.");
                    PromotedIsBig = true;
                    Image = Translations;
                    PromotedCategory = Category4;
                }
                action(Action158)
                {
                    RunObject = page "Item Substitution Entry";
                    Caption = 'Substituti&ons';
                    ApplicationArea = Suite;
                    RunPageLink = Type = const(Item), "No." = field("No.");
                    Image = ItemSubstitution;
                }
                action(ApprovalEntries)
                {
                    AccessByPermission = tabledata "Approval Entry" = R;
                    Caption = 'Approvals';
                    ToolTip = 'View a list of the records that are waiting to be approved. For example, you can see who requested the record to be approved, when it was sent, and when it is due to be approved.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Image = Approvals;
                    PromotedCategory = Category8;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin
                        ApprovalsMgmt.OpenApprovalEntriesPage(RECORDID);
                    end;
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
                        CRMIntegrationManagement: Codeunit "CRM Integration Management";
                    begin
                        CRMIntegrationManagement.UpdateOneNow(RECORDID);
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
            }
            group(Action124)
            {
                Caption = 'Availability';
                Image = ItemAvailability;
                action(ItemsByLocation)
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
                group(Action76)
                {
                    Caption = '&Item Availability by';
                    Image = ItemAvailability;
                    action("<Action110>")
                    {
                        Caption = 'Event';
                        ToolTip = 'View how the actual and projected inventory level of an item will develop over time according to supply and demand events.';
                        ApplicationArea = Basic, Suite;
                        Image = Event;

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt.ShowItemAvailFromItem(Rec,ItemAvailFormsMgt.ByEvent);
                        end;
                    }
                    action(Action110)
                    {
                        RunObject = page "Item Availability by Periods";
                        Caption = 'Period';
                        ToolTip = 'Show the actual and projected quantity of an item over time according to a specified time interval, such as by day, week or month.';
                        ApplicationArea = Basic, Suite;
                        RunPageLink = "No." = field("No."), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Location Filter" = field("Location Filter"), "Drop Shipment Filter" = field("Drop Shipment Filter"), "Variant Filter" = field("Variant Filter");
                        Image = Period;
                    }
                    action(Action77)
                    {
                        RunObject = page "Item Availability by Variant";
                        Caption = 'Variant';
                        ToolTip = 'View how the inventory level of an item will develop over time according to the variant that you select.';
                        RunPageLink = "No." = field("No."), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Location Filter" = field("Location Filter"), "Drop Shipment Filter" = field("Drop Shipment Filter"), "Variant Filter" = field("Variant Filter");
                        Image = ItemVariant;
                    }
                    action(Action69)
                    {
                        RunObject = page "Item Availability by Location";
                        Caption = 'Location';
                        RunPageLink = "No." = field("No."), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Location Filter" = field("Location Filter"), "Drop Shipment Filter" = field("Drop Shipment Filter"), "Variant Filter" = field("Variant Filter");
                        Image = Warehouse;
                    }
                    action(Action67)
                    {
                        Caption = 'BOM Level';
                        ToolTip = 'View availability figures for BOM items that indicate how many units of a parent you can make based on the availability of child items on underlying lines.';
                        Image = BOMLevel;

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt.ShowItemAvailFromItem(Rec,ItemAvailFormsMgt.ByBOM);
                        end;
                    }
                    action(Action74)
                    {
                        Caption = 'Timeline';
                        ToolTip = 'View a graphical view of an item┬s projected inventory based on future supply and demand events, with or without planning suggestions.';
                        Image = Timeline;

                        trigger OnAction()
                        begin
                            ShowTimelineFromItem(Rec);
                        end;
                    }
                }
                group(Action102)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    action(Statistics)
                    {
                        ShortcutKey = 'F7';
                        Caption = 'Statistics';
                        ToolTip = 'View statistical information, such as the value of posted entries, for the record.';
                        ApplicationArea = Basic, Suite;
                        Image = Statistics;

                        trigger OnAction()
                        var
                            ItemStatistics: Page "Item Statistics";
                        begin
                            ItemStatistics.SetItem(Rec);
                            ItemStatistics.RUNMODAL;
                        end;
                    }
                    action(Action108)
                    {
                        RunObject = page "Item Entry Statistics";
                        Caption = 'Entry Statistics';
                        ToolTip = 'View statistics for item ledger entries.';
                        ApplicationArea = Basic, Suite;
                        RunPageLink = "No." = field("No."), "Date Filter" = field("Date Filter"), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Location Filter" = field("Location Filter"), "Drop Shipment Filter" = field("Drop Shipment Filter"), "Variant Filter" = field("Variant Filter");
                        Image = EntryStatistics;
                    }
                    action(Action111)
                    {
                        RunObject = page "Item Turnover";
                        Caption = 'T&urnover';
                        ToolTip = 'View a detailed account of item turnover by periods after you have set the relevant filters for location and variant.';
                        ApplicationArea = Suite;
                        RunPageLink = "No." = field("No."), "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"), "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"), "Location Filter" = field("Location Filter"), "Drop Shipment Filter" = field("Drop Shipment Filter"), "Variant Filter" = field("Variant Filter");
                        Image = Turnover;
                    }
                }
                action(Action106)
                {
                    RunObject = page "Comment Sheet";
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments.';
                    RunPageLink = "Table Name" = const(Item), "No." = field("No.");
                    Image = ViewComments;
                }
            }
            group(Action84)
            {
                Caption = '&Purchases';
                Image = Purchasing;
                action(Action81)
                {
                    RunObject = page "Item Vendor Catalog";
                    Caption = 'Ven&dors';
                    RunPageView = sorting("Item No.");
                    RunPageLink = "Item No." = field("No.");
                    Image = Vendor;
                }
                action(Action85)
                {
                    RunObject = page "Purchase Prices";
                    Caption = 'Set Special Prices';
                    RunPageView = sorting("Item No.");
                    RunPageLink = "Item No." = field("No.");
                    Image = Price;
                }
                action(Action86)
                {
                    RunObject = page "Purchase Line Discounts";
                    Caption = 'Set Special Discounts';
                    RunPageLink = "Item No." = field("No.");
                    Image = LineDiscount;
                }
                action(Action240)
                {
                    RunObject = page "Purchase Prepmt. Percentages";
                    Caption = 'Prepa&yment Percentages';
                    RunPageLink = "Item No." = field("No.");
                    Image = PrepaymentPercentages;
                }
                separator(Action47)
                {
                }
                action(Action87)
                {
                    RunObject = page "Purchase Orders";
                    Caption = 'Orders';
                    ApplicationArea = Suite;
                    RunPageView = sorting("Document Type", Type, "No.");
                    RunPageLink = Type = const(Item), "No." = field("No.");
                    Image = Document;
                }
                action(Action191)
                {
                    RunObject = page "Purchase Return Orders";
                    Caption = 'Return Orders';
                    RunPageView = sorting("Document Type", Type, "No.");
                    RunPageLink = Type = const(Item), "No." = field("No.");
                    Image = ReturnOrder;
                }
                action(Action70)
                {
                    RunObject = page "Catalog Item List";
                    Caption = 'Nonstoc&k Items';
                    ApplicationArea = Basic, Suite;
                    Image = NonStockItem;
                }
            }
            group(Action79)
            {
                Caption = 'S&ales';
                Image = Sales;
                action(Action300)
                {
                    RunObject = page "Sales Prepayment Percentages";
                    Caption = 'Prepa&yment Percentages';
                    RunPageLink = "Item No." = field("No.");
                    Image = PrepaymentPercentages;
                }
                separator(Action46)
                {
                }
                action(Action83)
                {
                    RunObject = page "Sales Orders";
                    Caption = 'Orders';
                    RunPageView = sorting("Document Type", Type, "No.");
                    RunPageLink = Type = const(Item), "No." = field("No.");
                    Image = Document;
                }
                action(Action163)
                {
                    RunObject = page "Sales Return Orders";
                    Caption = 'Return Orders';
                    RunPageView = sorting("Document Type", Type, "No.");
                    RunPageLink = Type = const(Item), "No." = field("No.");
                    Image = ReturnOrder;
                }
            }
            group(Action128)
            {
                Caption = 'Assembly/Production';
                Image = Production;
                action(Action121)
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
                action(Action104)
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
                group(Action100)
                {
                    Caption = 'Assemb&ly';
                    Image = AssemblyBOM;
                    action(Action98)
                    {
                        RunObject = page "Assembly BOM";
                        Caption = 'Assembly BOM';
                        RunPageLink = "Parent Item No." = field("No.");
                        Image = BOM;
                    }
                    action(Action96)
                    {
                        RunObject = page "Where-Used List";
                        Caption = 'Where-Used';
                        RunPageView = sorting(Type, "No.");
                        RunPageLink = Type = const(Item), "No." = field("No.");
                        Image = Track;
                    }
                    action(Action94)
                    {
                        AccessByPermission = tabledata "BOM Component" = R;
                        Caption = 'Calc. Stan&dard Cost';
                        Image = CalculateCost;

                        trigger OnAction()
                        begin
                            CLEAR(CalculateStdCost);
                            CalculateStdCost.CalcItem("No.",TRUE);
                        end;
                    }
                    action(Action90)
                    {
                        AccessByPermission = tabledata "BOM Component" = R;
                        Caption = 'Calc. Unit Price';
                        Image = SuggestItemPrice;

                        trigger OnAction()
                        begin
                            CLEAR(CalculateStdCost);
                            CalculateStdCost.CalcAssemblyItemPrice("No.")
                        end;
                    }
                }
                group(Action89)
                {
                    Caption = 'Production';
                    Image = Production;
                    action(Action88)
                    {
                        RunObject = page "Production BOM";
                        Caption = 'Production BOM';
                        RunPageLink = "No." = field("Production BOM No.");
                        Image = BOM;
                    }
                    action(Action78)
                    {
                        AccessByPermission = tabledata "Production BOM Header" = R;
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
                    action(Action5)
                    {
                        AccessByPermission = tabledata "Production BOM Header" = R;
                        Caption = 'Calc. Stan&dard Cost';
                        Image = CalculateCost;

                        trigger OnAction()
                        begin
                            CLEAR(CalculateStdCost);
                            CalculateStdCost.CalcItem("No.",FALSE);
                        end;
                    }
                }
            }
            group(Action103)
            {
                Caption = 'Warehouse';
                Image = Warehouse;
                action(Action212)
                {
                    RunObject = page "Item Bin Contents";
                    Caption = '&Bin Contents';
                    RunPageView = sorting("Item No.");
                    RunPageLink = "Item No." = field("No.");
                    Image = BinContent;
                }
                action(Action157)
                {
                    RunObject = page "Stockkeeping Unit List";
                    Caption = 'Stockkeepin&g Units';
                    RunPageView = sorting("Item No.");
                    RunPageLink = "Item No." = field("No.");
                    Image = SKU;
                }
            }
            group(Action122)
            {
                Caption = 'Service';
                Image = ServiceItem;
                action(Action183)
                {
                    RunObject = page "Service Items";
                    Caption = 'Ser&vice Items';
                    RunPageView = sorting("Item No.");
                    RunPageLink = "Item No." = field("No.");
                    Image = ServiceItem;
                }
                action(Action17)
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
                action(Action185)
                {
                    RunObject = page "Troubleshooting Setup";
                    Caption = 'Troubleshooting Setup';
                    RunPageLink = Type = const(Item), "No." = field("No.");
                    Image = Troubleshoot;
                }
            }
            group(Action127)
            {
                Caption = 'Resources';
                Image = Resource;
                group(Action151)
                {
                    Caption = 'R&esource';
                    Image = Resource;
                    action(Action187)
                    {
                        RunObject = page "Resource Skills";
                        Caption = 'Resource Skills';
                        ToolTip = 'View the assignment of skills to resources, items, service item groups, and service items. You can use skill codes to allocate skilled resources to service items or items that need special skills for servicing.';
                        RunPageLink = Type = const(Item), "No." = field("No.");
                        Image = ResourceSkills;
                    }
                    action(Action188)
                    {
                        AccessByPermission = tabledata "Service Header" = R;
                        Caption = 'Skilled Resources';
                        ToolTip = 'View a list of all registered resources with information about whether they have the skills required to service the particular service item group, item, or service item.';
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
        ApplicationAreaSetup: Record "Application Area Setup";
        CalculateStdCost: Codeunit "Calculate Standard Cost";
        ItemAvailFormsMgt: Codeunit "Item Availability Forms Mgt";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        SkilledResourceList: Page "Skilled Resource List";
        IsFoundationEnabled: Boolean;
        ShowStockoutWarningDefaultYes: Boolean;
        ShowStockoutWarningDefaultNo: Boolean;
        ShowPreventNegInventoryDefaultYes: Boolean;
        ShowPreventNegInventoryDefaultNo: Boolean;
        TimeBucketEnable: Boolean;
        SafetyLeadTimeEnable: Boolean;
        SafetyStockQtyEnable: Boolean;
        ReorderPointEnable: Boolean;
        ReorderQtyEnable: Boolean;
        MaximumInventoryEnable: Boolean;
        MinimumOrderQtyEnable: Boolean;
        MaximumOrderQtyEnable: Boolean;
        OrderMultipleEnable: Boolean;
        IncludeInventoryEnable: Boolean;
        ReschedulingPeriodEnable: Boolean;
        LotAccumulationPeriodEnable: Boolean;
        DampenerPeriodEnable: Boolean;
        DampenerQtyEnable: Boolean;
        OverflowLevelEnable: Boolean;
        StandardCostEnable: Boolean;
        UnitCostEnable: Boolean;
        SocialListeningSetupVisible: Boolean;
        SocialListeningVisible: Boolean;
        CRMIntegrationEnabled: Boolean;
        CRMIsCoupledToRecord: Boolean;
        OpenApprovalEntriesExistCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        ShowWorkflowStatus: Boolean;
        InventoryItemEditable: Boolean;
        UnitCostEditable: Boolean;
        ProfitEditable: Boolean;
        PriceEditable: Boolean;
        SpecialPricesAndDiscountsTxt: Text;
        CreateNewTxt: Label 'Create New...';
        ViewOrChangeExistingTxt: Label 'View or Change Existing...';
        CreateNewSpecialPriceTxt: Label 'Create New Special Price...';
        CreateNewSpecialDiscountTxt: Label 'Create New Special Discount...';
        EnabledApprovalWorkflowsExist: Boolean;
        EventFilter: Text;
        NoFieldVisible: Boolean;
        NewMode: Boolean;

    local procedure EnableControls()
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        CRMIntegrationManagement: Codeunit "CRM Integration Management";
        DocumentNoVisibility: Codeunit DocumentNoVisibility;
    begin
        InventoryItemEditable := Type = Type::Inventory;

        IF Type = Type::Inventory THEN BEGIN
          ItemLedgerEntry.SETRANGE("Item No.","No.");
          UnitCostEditable := ItemLedgerEntry.ISEMPTY;
        END ELSE
          UnitCostEditable := TRUE;

        ProfitEditable := "Price/Profit Calculation" <> "Price/Profit Calculation"::"Profit=Price-Cost";
        PriceEditable := "Price/Profit Calculation" <> "Price/Profit Calculation"::"Price=Cost+Profit";

        EnablePlanningControls;
        EnableCostingControls;

        EnableShowStockOutWarning;

        SetSocialListeningFactboxVisibility;
        NoFieldVisible := DocumentNoVisibility.ItemNoIsVisible;
        EnableShowShowEnforcePositivInventory;
        CRMIntegrationEnabled := CRMIntegrationManagement.IsCRMIntegrationEnabled;

        UpdateSpecialPricesAndDiscountsTxt;
    end;

    local procedure OnNewRec()
    var
        DocumentNoVisibility: Codeunit DocumentNoVisibility;
    begin
        IF GUIALLOWED THEN BEGIN
          EnableControls;
          IF "No." = '' THEN
            IF DocumentNoVisibility.ItemNoSeriesIsDefault THEN
              NewMode := TRUE;
        END;
    end;

    local procedure EnableShowStockOutWarning()
    var
        SalesSetup: Record "Sales & Receivables Setup";
    begin
        SalesSetup.GET;
        ShowStockoutWarningDefaultYes := SalesSetup."Stockout Warning";
        ShowStockoutWarningDefaultNo := NOT ShowStockoutWarningDefaultYes;

        EnableShowShowEnforcePositivInventory
    end;

    local procedure InsertItemUnitOfMeasure()
    var
        ItemUnitOfMeasure: Record "Item Unit of Measure";
    begin
        IF "Base Unit of Measure" <> '' THEN BEGIN
          ItemUnitOfMeasure.INIT;
          ItemUnitOfMeasure."Item No." := "No.";
          ItemUnitOfMeasure.VALIDATE(Code,"Base Unit of Measure");
          ItemUnitOfMeasure."Qty. per Unit of Measure" := 1;
          ItemUnitOfMeasure.INSERT;
        END;
    end;

    local procedure EnableShowShowEnforcePositivInventory()
    var
        InventorySetup: Record "Inventory Setup";
    begin
        InventorySetup.GET;
        ShowPreventNegInventoryDefaultYes := InventorySetup."Prevent Negative Inventory";
        ShowPreventNegInventoryDefaultNo := NOT ShowPreventNegInventoryDefaultYes;
    end;

    local procedure EnablePlanningControls()
    var
        PlanningGetParam: Codeunit "Planning-Get Parameters";
        TimeBucketEnabled: Boolean;
        SafetyLeadTimeEnabled: Boolean;
        SafetyStockQtyEnabled: Boolean;
        ReorderPointEnabled: Boolean;
        ReorderQtyEnabled: Boolean;
        MaximumInventoryEnabled: Boolean;
        MinimumOrderQtyEnabled: Boolean;
        MaximumOrderQtyEnabled: Boolean;
        OrderMultipleEnabled: Boolean;
        IncludeInventoryEnabled: Boolean;
        ReschedulingPeriodEnabled: Boolean;
        LotAccumulationPeriodEnabled: Boolean;
        DampenerPeriodEnabled: Boolean;
        DampenerQtyEnabled: Boolean;
        OverflowLevelEnabled: Boolean;
    begin
        PlanningGetParam.SetUpPlanningControls("Reordering Policy","Include Inventory",
          TimeBucketEnabled,SafetyLeadTimeEnabled,SafetyStockQtyEnabled,
          ReorderPointEnabled,ReorderQtyEnabled,MaximumInventoryEnabled,
          MinimumOrderQtyEnabled,MaximumOrderQtyEnabled,OrderMultipleEnabled,IncludeInventoryEnabled,
          ReschedulingPeriodEnabled,LotAccumulationPeriodEnabled,
          DampenerPeriodEnabled,DampenerQtyEnabled,OverflowLevelEnabled);

        TimeBucketEnable := TimeBucketEnabled;
        SafetyLeadTimeEnable := SafetyLeadTimeEnabled;
        SafetyStockQtyEnable := SafetyStockQtyEnabled;
        ReorderPointEnable := ReorderPointEnabled;
        ReorderQtyEnable := ReorderQtyEnabled;
        MaximumInventoryEnable := MaximumInventoryEnabled;
        MinimumOrderQtyEnable := MinimumOrderQtyEnabled;
        MaximumOrderQtyEnable := MaximumOrderQtyEnabled;
        OrderMultipleEnable := OrderMultipleEnabled;
        IncludeInventoryEnable := IncludeInventoryEnabled;
        ReschedulingPeriodEnable := ReschedulingPeriodEnabled;
        LotAccumulationPeriodEnable := LotAccumulationPeriodEnabled;
        DampenerPeriodEnable := DampenerPeriodEnabled;
        DampenerQtyEnable := DampenerQtyEnabled;
        OverflowLevelEnable := OverflowLevelEnabled;
    end;

    local procedure EnableCostingControls()
    begin
        StandardCostEnable := "Costing Method" = "Costing Method"::Standard;
        UnitCostEnable := "Costing Method" <> "Costing Method"::Standard;
    end;

    local procedure SetSocialListeningFactboxVisibility()
    var
        SocialListeningMgt: Codeunit "Social Listening Management";
    begin
        SocialListeningMgt.GetItemFactboxVisibility(Rec,SocialListeningSetupVisible,SocialListeningVisible);
    end;

    local procedure InitControls()
    begin
        UnitCostEnable := TRUE;
        StandardCostEnable := TRUE;
        OverflowLevelEnable := TRUE;
        DampenerQtyEnable := TRUE;
        DampenerPeriodEnable := TRUE;
        LotAccumulationPeriodEnable := TRUE;
        ReschedulingPeriodEnable := TRUE;
        IncludeInventoryEnable := TRUE;
        OrderMultipleEnable := TRUE;
        MaximumOrderQtyEnable := TRUE;
        MinimumOrderQtyEnable := TRUE;
        MaximumInventoryEnable := TRUE;
        ReorderQtyEnable := TRUE;
        ReorderPointEnable := TRUE;
        SafetyStockQtyEnable := TRUE;
        SafetyLeadTimeEnable := TRUE;
        TimeBucketEnable := TRUE;

        InventoryItemEditable := Type = Type::Inventory;
        "Costing Method" := "Costing Method"::FIFO;
        UnitCostEditable := TRUE;
    end;

    local procedure UpdateSpecialPricesAndDiscountsTxt()
    var
        TempSalesPriceAndLineDiscBuff: Record "Sales Price and Line Disc Buff" temporary;
    begin
        SpecialPricesAndDiscountsTxt := CreateNewTxt;
        TempSalesPriceAndLineDiscBuff.LoadDataForItem(Rec);
        IF NOT TempSalesPriceAndLineDiscBuff.ISEMPTY THEN
          SpecialPricesAndDiscountsTxt := ViewOrChangeExistingTxt;
    end;

    local procedure CreateItemFromTemplate()
    var
        ItemTemplate: Record "Item Template";
        Item: Record Item;
    begin
        IF NewMode THEN BEGIN
          IF ItemTemplate.NewItemFromTemplate(Item) THEN BEGIN
            COPY(Item);
            CurrPage.UPDATE;
          END;

          // Enforce FIFO costing method for Foundation
          IF ApplicationAreaSetup.IsFoundationEnabled THEN
            Item.VALIDATE("Costing Method","Costing Method"::FIFO);

          NewMode := FALSE;
        END;
    end;

    trigger OnInit()
    begin
        InitControls
    end;

    trigger OnOpenPage()
    begin
        IsFoundationEnabled := ApplicationAreaSetup.IsFoundationEnabled;
        EnableControls;
    end;

    trigger OnAfterGetRecord()
    begin
        EnableControls
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        OnNewRec
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        InsertItemUnitOfMeasure;
    end;

    trigger OnAfterGetCurrRecord()
    var
        CRMCouplingManagement: Codeunit "CRM Coupling Management";
        WorkflowManagement: Codeunit "Workflow Management";
        WorkflowEventHandling: Codeunit "Workflow Event Handling";
    begin
        CreateItemFromTemplate;
        CRMIsCoupledToRecord := CRMIntegrationEnabled AND CRMCouplingManagement.IsRecordCoupledToCRM(RECORDID);
        OpenApprovalEntriesExistCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
        ShowWorkflowStatus := CurrPage.WorkflowStatus.PAGE.SetFilterOnWorkflowRecord(RECORDID);

        EventFilter := WorkflowEventHandling.RunWorkflowOnSendItemForApprovalCode + '|' +
          WorkflowEventHandling.RunWorkflowOnItemChangedCode;

        EnabledApprovalWorkflowsExist := WorkflowManagement.EnabledWorkflowExist(DATABASE::Item,EventFilter);

        CurrPage.ItemAttributesFactbox.PAGE.LoadItemAttributesData("No.");
    end;
}
