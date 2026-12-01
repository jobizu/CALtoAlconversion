page 65135 "Grants  Role Center"
{
    Caption = 'Manager''s  Role Center';
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            part(Control139; "Headline RC Business Manager")
            {
                ApplicationArea = Basic, Suite;
            }
            part(Control16; "Grant Activities")
            {
                AccessByPermission = tabledata "Activities Cue" = I;
                ApplicationArea = Basic, Suite;
            }
            part(Control96; "Report Inbox Part")
            {
                AccessByPermission = tabledata "Report Inbox" = IMD;
                ApplicationArea = Basic, Suite;
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("User Task List")
            {
                RunObject = page "User Task List";
                Caption = 'Assign Tasks';
            }
            group(Action47)
            {
                Caption = '&SelfService';
                Image = Tools;
                action(Action48)
                {
                    RunObject = page "Imprest Memo";
                    Caption = 'Imprest Memo';
                    Promoted = false;
                    Image = New;
                    PromotedCategory = Process;
                    RunPageMode = Create;
                }
                action("Imprest Requisition")
                {
                    RunObject = page "Imprest Requisition";
                    Caption = 'Imprest Requisition';
                    Promoted = false;
                    Image = NewDocument;
                    PromotedCategory = Process;
                    RunPageMode = Create;
                }
                action(Action45)
                {
                    RunObject = page "Imprest Surrender";
                    Caption = 'Imprest Surrender';
                    Promoted = false;
                    Image = NewDocument;
                    PromotedCategory = Process;
                    RunPageMode = Create;
                }
                action(Action41)
                {
                    RunObject = page "Leave Application Card";
                    Caption = 'Leave Application';
                    Promoted = false;
                    Image = Document;
                    PromotedCategory = Process;
                    RunPageMode = Create;
                }
                action(Action43)
                {
                    RunObject = page "Purchase Requisition";
                    Caption = 'Purchase Requisition';
                    Promoted = false;
                    Image = Document;
                    PromotedCategory = Process;
                    RunPageMode = Create;
                }
            }
        }
        area(Processing)
        {
            group(Action144)
            {
                Caption = 'New';
                Image = New;
                action(Action100)
                {
                    RunObject = page "Customer Card";
                    AccessByPermission = tabledata Customer = IMD;
                    Caption = 'Funding Agencies';
                    ToolTip = 'Register a new =Funding Agent';
                    ApplicationArea = Basic, Suite;
                    RunPageView = where("Funding Class" = const(Grant));
                    Image = Customer;
                    RunPageMode = Create;
                }
                action(Action20)
                {
                    RunObject = page "Contact Card";
                    Caption = 'Collaborator & Partners';
                }
            }
            group(Action97)
            {
                Caption = 'Reports';
                group(Action34)
                {
                    Caption = 'Grants Reports';
                    Image = ReferenceData;
                    action("Research Centers")
                    {
                        RunObject = report "Research Center List";
                    }
                    action("Funding Announcements")
                    {
                        RunObject = report "FOA List";
                    }
                    action("Research Center Grants")
                    {
                        RunObject = report "Research Center Grants";
                        Caption = 'Grants Per Research Center';
                    }
                    action("Research Center Projects")
                    {
                        RunObject = report "Research Center Projects";
                        Caption = 'Projects Per Research Center';
                    }
                }
                group(Action30)
                {
                    Caption = 'Self Service Reports';
                    Image = ReferenceData;
                    action(Action37)
                    {
                        RunObject = report "Imprest Memo";
                        Caption = 'Imprest Memo';
                        Image = Report;
                    }
                    action(Action36)
                    {
                        RunObject = report "Imprest Requisition";
                        Caption = 'Imprest Requisition';
                        Image = Report;
                    }
                    action(Action35)
                    {
                        RunObject = report "Imprest Surrender";
                        Caption = 'Imprest Surrender';
                        Image = Report;
                    }
                    separator(Action33)
                    {
                    }
                    action(Action32)
                    {
                        RunObject = report "Leave Application";
                        Caption = ' Leave Application Print Out';
                        Image = Report;
                    }
                    separator(Action31)
                    {
                    }
                }
            }
        }
        area(Embedding)
        {
            action("Research Center List")
            {
                RunObject = page "Research Center List";
                Caption = 'Research Centers';
                ToolTip = 'View or organize the general ledger accounts that store your financial data. All values from business transactions or internal adjustments end up in designated G/L accounts. Business Central includes a standard chart of accounts that is ready to support businesses in your country, but you can change the default accounts and add new ones.';
                ApplicationArea = Basic, Suite;
            }
            action("Research Program List")
            {
                RunObject = page "Research Program List";
                Caption = 'Research Programs';
            }
            action(Researchers)
            {
                RunObject = page "Researcher List";
                Caption = 'Researchers';
            }
            action("[Admin List ]")
            {
                RunObject = page "Admin List";
                Caption = 'Grant Administrators';
            }
            action("Contact List")
            {
                RunObject = page "Contact List";
                Caption = 'Collaborators & Partners';
            }
            action("Funding Agency List")
            {
                RunObject = page "Funding Agency List";
                Caption = 'Funding Agencies';
            }
        }
        area(Sections)
        {
            group(Action40)
            {
                Caption = 'Pre-Award';
                ToolTip = 'Make quotes, orders, and credit memos to customers. Manage customers and view transaction history.';
                Image = Sales;
            }
            group(Action59)
            {
                Caption = 'My Request';
                // TODO: C/AL property not converted: ActionContainerType=HomeItems
                action(Action58)
                {
                    RunObject = page "Imprest Memos";
                    Caption = 'Imprest Memos';
                }
                action("<Page Project Imprest Requisition>")
                {
                    RunObject = page "Imprest Requisitions";
                    Caption = 'My Imprest Requisitions';
                    Image = Quote;
                }
                action(Action56)
                {
                    RunObject = page "Store Requisitions";
                    Caption = 'My Store Requisitions';
                    Image = Document;
                }
                action(Action54)
                {
                    RunObject = page "Imprest Surrenders";
                    Caption = 'My Imprest Surrenders';
                    Image = Document;
                }
                action(Action53)
                {
                    RunObject = page "Leave Applications List";
                    Caption = 'My Leave Applications';
                    Image = ServiceCode;
                }
                action(Action52)
                {
                    RunObject = page "ICT Helpdesk Request List";
                    Caption = 'ICT Helpdesk Request';
                    Visible = false;
                    Enabled = false;
                    Image = SendTo;
                }
                action(Action51)
                {
                    RunObject = page "Purchase Requisitions";
                    Caption = 'My Purchase Requisitions';
                    Image = Loaners;
                }
                action("Fleet Requisition List")
                {
                    RunObject = page "Fleet Requisition List";
                }
                action(Action49)
                {
                    RunObject = page "Item List";
                    Caption = 'Items';
                    Image = Item;
                }
            }
            group("My Approved Requests")
            {
                action("My Approved Leave Applications")
                {
                    RunObject = page "My Approved Leave Applications";
                }
                action("Approved Imprest Memos")
                {
                    RunObject = page "Approved Imprest Memos";
                }
                action("Approved Imprest Surrenders")
                {
                    RunObject = page "Approved Imprest Surrenders";
                }
                action("Approved Purchase Requisition")
                {
                    RunObject = page "Approved Purchase Requisition";
                }
            }
        }
    }

    /*
    CurrPage."Help And Setup List".ShowFeatured;
    */
}
