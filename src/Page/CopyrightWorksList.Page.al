page 56049 "Copyright Works List"
{
    Editable = false;
    Caption = 'Copyright Works List';
    SourceTable = "Service Item";
    SourceTableView = where("Customer Type" = const("Copyright Applicant"));
    PageType = List;
    CardPageId = "Copyright Works Card";
    RefreshOnActivate = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                Editable = false;
                field("No."; "No.")
                {
                    ToolTip = 'Contains the number of the item.';
                }
                field(Description; Description)
                {
                    ToolTip = 'Contains a description of this item.';
                }
                field(Type; Type)
                {
                }
                field("Customer Category"; "Customer Category")
                {
                }
                field("ID. No."; "ID. No.")
                {
                }
                field("P.I.N"; "P.I.N")
                {
                }
                field("Copyright Title"; "Copyright Title")
                {
                }
                field("Serial No."; "Serial No.")
                {
                    ToolTip = 'Contains the serial number of this item.';
                }
                field("Customer No."; "Customer No.")
                {
                    ToolTip = 'Contains the number of the customer who owns this item.';
                }
                field(Status; Status)
                {
                    ToolTip = 'Contains the status of the service item.';
                    Visible = false;
                }
                field(Priority; Priority)
                {
                    ToolTip = 'Specifies the service priority for this item.';
                    Visible = false;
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
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action25)
            {
                Caption = '&Service Item';
                Image = ServiceItem;
                action(Action31)
                {
                    RunObject = page "Service Item Component List";
                    Caption = 'Com&ponent List';
                    RunPageView = sorting(Active, "Parent Service Item No.", "Line No.");
                    RunPageLink = Active = const(true), "Parent Service Item No." = field("No.");
                    Image = Components;
                }
                separator(Action27)
                {
                }
                group(Action19)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    action(Action15)
                    {
                        RunObject = page "Default Dimensions";
                        ShortcutKey = 'Shift+Ctrl+D';
                        Caption = '&Dimensions-Single';
                        RunPageLink = "Table ID" = const(5940), "No." = field("No.");
                        Image = Dimensions;
                    }
                    action(Action18)
                    {
                        AccessByPermission = tabledata Dimension = R;
                        Caption = 'Dimensions-&Multiple';
                        ToolTip = 'View or edit dimensions for a group of records. You can assign dimension codes to transactions to distribute costs and analyze historical information.';
                        Image = DimensionSets;

                        trigger OnAction()
                        var
                            ServiceItem: Record "Service Item";
                            DefaultDimMultiple: Page "Default Dimensions-Multiple";
                        begin
                            CurrPage.SETSELECTIONFILTER(ServiceItem);
                            DefaultDimMultiple.SetMultiServiceItem(ServiceItem);
                            DefaultDimMultiple.RUNMODAL;
                        end;
                    }
                }
                separator(Action58)
                {
                    Caption = '';
                }
                group(Action11)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    action(Action59)
                    {
                        RunObject = page "Service Item Statistics";
                        ShortcutKey = 'F7';
                        Caption = 'Statistics';
                        RunPageLink = "No." = field("No.");
                        Promoted = true;
                        Image = Statistics;
                        PromotedCategory = Process;
                    }
                    action(Action60)
                    {
                        RunObject = page "Service Item Trendscape";
                        Caption = 'Tr&endscape';
                        RunPageLink = "No." = field("No.");
                        Image = Trendscape;
                    }
                }
                separator(Action61)
                {
                    Caption = '';
                }
                group(Action7)
                {
                    Caption = 'Troubleshooting';
                    Image = Troubleshoot;
                    action(Action44)
                    {
                        RunObject = page "Troubleshooting Setup";
                        Caption = 'Troubleshooting Setup';
                        RunPageLink = Type = const("Service Item"), "No." = field("No.");
                        Promoted = true;
                        Image = Troubleshoot;
                        PromotedCategory = Process;
                    }
                    action(Action3)
                    {
                        Caption = 'Troubleshooting';
                        Image = Troubleshoot;

                        trigger OnAction()
                        var
                            TroubleshootingHeader: Record "Troubleshooting Header";
                        begin
                            TroubleshootingHeader.ShowForServItem(Rec);
                        end;
                    }
                }
                action(Action54)
                {
                    RunObject = page "Resource Skills";
                    Caption = 'Resource Skills';
                    RunPageLink = Type = const("Service Item"), "No." = field("No.");
                    Image = ResourceSkills;
                }
                action(Action55)
                {
                    Caption = 'S&killed Resources';
                    Image = ResourceSkills;

                    trigger OnAction()
                    begin
                        CLEAR(SkilledResourceList);
                        SkilledResourceList.Initialize(ResourceSkill.Type::"Service Item","No.",Description);
                        SkilledResourceList.RUNMODAL;
                    end;
                }
                separator(Action56)
                {
                    Caption = '';
                }
                action(Action57)
                {
                    RunObject = page "Service Comment Sheet";
                    Caption = 'Co&mments';
                    RunPageLink = "Table Name" = const("Service Item"), "Table Subtype" = const(0), "No." = field("No.");
                    Image = ViewComments;
                }
            }
            group(Action10)
            {
                Caption = 'Documents';
                Image = Documents;
                group(Action63)
                {
                    Caption = 'S&ervice Orders';
                    Image = Order;
                    action(Action64)
                    {
                        RunObject = page "Service Item Lines";
                        Caption = '&Item Lines';
                        RunPageView = sorting("Service Item No.");
                        RunPageLink = "Service Item No." = field("No.");
                        Image = ItemLines;
                    }
                    action(Action65)
                    {
                        RunObject = page "Service Line List";
                        Caption = '&Service Lines';
                        RunPageView = sorting("Service Item No.");
                        RunPageLink = "Service Item No." = field("No.");
                        Image = ServiceLines;
                    }
                }
                group(Action66)
                {
                    Caption = 'Service Shi&pments';
                    Image = Shipment;
                    action(Action67)
                    {
                        RunObject = page "Posted Shpt. Item Line List";
                        Caption = '&Item Lines';
                        RunPageView = sorting("Service Item No.");
                        RunPageLink = "Service Item No." = field("No.");
                        Image = ItemLines;
                    }
                    action(Action68)
                    {
                        RunObject = page "Posted Serv. Shpt. Line List";
                        Caption = '&Service Lines';
                        RunPageView = sorting("Service Item No.");
                        RunPageLink = "Service Item No." = field("No.");
                        Image = ServiceLines;
                    }
                }
                action(Action9)
                {
                    RunObject = page "Serv. Contr. List (Serv. Item)";
                    Caption = 'Ser&vice Contracts';
                    RunPageView = sorting("Service Item No.", "Contract Status");
                    RunPageLink = "Service Item No." = field("No.");
                    Promoted = true;
                    Image = ServiceAgreement;
                    PromotedCategory = Process;
                }
            }
            group(Action13)
            {
                Caption = 'History';
                Image = History;
                action(Action62)
                {
                    RunObject = page "Service Item Log";
                    Caption = 'Service Item Lo&g';
                    RunPageLink = "Service Item No." = field("No.");
                    Image = Log;
                }
                action(Action28)
                {
                    RunObject = page "Service Ledger Entries";
                    ShortcutKey = 'Ctrl+F7';
                    Caption = 'Service Ledger E&ntries';
                    RunPageView = sorting("Service Item No. (Serviced)", "Entry Type", "Moved from Prepaid Acc.", Type, "Posting Date");
                    RunPageLink = "Service Item No. (Serviced)" = field("No."), "Service Order No." = field("Service Order Filter"), "Service Contract No." = field("Contract Filter"), "Posting Date" = field("Date Filter");
                    Image = ServiceLedger;
                }
                action(Action29)
                {
                    RunObject = page "Warranty Ledger Entries";
                    Caption = '&Warranty Ledger Entries';
                    RunPageView = sorting("Service Item No. (Serviced)", "Posting Date", "Document No.");
                    RunPageLink = "Service Item No. (Serviced)" = field("No.");
                    Image = WarrantyLedger;
                }
                separator(Action30)
                {
                    Caption = '';
                }
            }
        }
        area(Processing)
        {
            group(Action5)
            {
                Caption = 'New';
                action(Action1900294905)
                {
                    RunObject = page "Item Card";
                    Caption = 'New Item';
                    Promoted = true;
                    Image = NewItem;
                    PromotedCategory = New;
                    RunPageMode = Create;
                }
            }
        }
        area(Reporting)
        {
            action(Action1904837406)
            {
                RunObject = report "Service Items";
                Caption = 'Service Item';
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1905919306)
            {
                RunObject = report "Service Item Line Labels";
                Caption = 'Service Item Label';
                Promoted = false;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1907713806)
            {
                RunObject = report "Service Item - Resource Usage";
                Caption = 'Service Item Resource usage';
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1901646906)
            {
                RunObject = report "Service Items Out of Warranty";
                Caption = 'Service Item Out of Warranty';
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
        }
    }

    var
        ResourceSkill: Record "Resource Skill";
        SkilledResourceList: Page "Skilled Resource List";
}
