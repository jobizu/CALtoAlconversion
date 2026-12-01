page 56213 "Employee Self-Service RC"
{
    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            group(Control1900724808)
            {
                part(Control1904652008; "Employee service Activities")
                {
                }
            }
            group(Control1900724708)
            {
                part(Control29; "Report Inbox Part")
                {
                    ApplicationArea = Basic, Suite;
                }
                part(Control21; "My Job Queue")
                {
                    Visible = false;
                }
                systempart(Control1901377608; MyNotes)
                {
                }
            }
        }
    }

    actions
    {
        area(Reporting)
        {
            action(Action5)
            {
                RunObject = report "Imprest Memo";
                Caption = 'Imprest Memo';
                Image = Report;
            }
            action(Action6)
            {
                RunObject = report "Imprest Requisition";
                Caption = 'Imprest Requisition';
                Image = Report;
            }
            action(Action8)
            {
                RunObject = report "Imprest Surrender";
                Caption = 'Imprest Surrender';
                Image = Report;
            }
            separator(Action9)
            {
            }
            action(Action13)
            {
                RunObject = report "Leave Application";
                Caption = ' Leave Application Print Out';
                Image = Report;
            }
            separator(Action14)
            {
            }
        }
        area(Embedding)
        {
            action("[ Imprest Memos]")
            {
                RunObject = page "Imprest Memos";
            }
            action("Imprest Requisitions")
            {
                RunObject = page "Imprest Requisitions";
                Image = Quote;
            }
            action("Imprest Surrenders")
            {
                RunObject = page "Imprest Surrenders";
                Image = Document;
            }
            action("Store Requisitions")
            {
                RunObject = page "Store Requisitions";
                Image = Document;
            }
            action("Page Approved Store Requisition")
            {
                RunObject = page "Approved Store Requisitions";
                Caption = 'Approved Store Requisitions';
            }
            action("Page Posted Store Requisitions>")
            {
                RunObject = page "Posted Store Requisitions";
                Caption = 'Store Requisitions Posted';
            }
            action("Leave Applications List")
            {
                RunObject = page "Leave Applications List";
                Image = ServiceCode;
            }
            action("ICT Helpdesk Request List")
            {
                RunObject = page "ICT Helpdesk Request List";
                Visible = false;
                Enabled = false;
            }
            action("Purchase Requisitions")
            {
                RunObject = page "Purchase Requisitions";
                Image = Loaners;
            }
            action(Action26)
            {
                RunObject = page "Purchase Requisitions List";
                Caption = 'Purchase Requisitions List';
            }
            action(Action11)
            {
                RunObject = page "Approved Purchase Requisition";
                Caption = 'Approved Purchase Requsitions';
            }
            action("Item List")
            {
                RunObject = page "Item List";
                Image = Item;
            }
            action("p9 Self Services")
            {
                RunObject = page "p9 Self Services";
            }
            action(PaySlip)
            {
                RunObject = page "Pay Periods-Self Service";
            }
            action("Staff Claims")
            {
                RunObject = page "Staff Claims";
            }
        }
        area(Sections)
        {
            group(Action39)
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                action(Action60)
                {
                    RunObject = page "Posted Imprest Memos";
                    Caption = 'Posted Imprest Memos';
                    Image = PostedVoucherGroup;
                }
                action(Action61)
                {
                    RunObject = page "Posted Imprest Requisitions";
                    Caption = 'Posted Imprest Requisitions';
                    Image = PostedServiceOrder;
                }
                action(Action62)
                {
                    RunObject = page "Imprest Surrenders";
                    Caption = 'Posted Imprest Surrender';
                }
            }
        }
        area(Creation)
        {
            group(Action18)
            {
                Caption = '&SelfService';
                Image = Tools;
                action(Action17)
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
                action("My p9 Self Services")
                {
                    RunObject = page "p9 Self Services";
                    Image = New;
                }
                action("My PaySlip")
                {
                    RunObject = page "Pay Periods-Self Service";
                    Image = New;
                }
                action(Action16)
                {
                    RunObject = page "Imprest Surrender";
                    Caption = 'Imprest Surrender';
                    Promoted = false;
                    Image = NewDocument;
                    PromotedCategory = Process;
                    RunPageMode = Create;
                }
            }
            action(Action3)
            {
                RunObject = page "Leave Application Card";
                Caption = 'Leave Application';
                Promoted = false;
                Image = Document;
                PromotedCategory = Process;
                RunPageMode = Create;
            }
            action(Action2)
            {
                RunObject = page "Purchase Requisition";
                Caption = 'Purchase Requisition';
                Promoted = false;
                Image = Document;
                PromotedCategory = Process;
                RunPageMode = Create;
            }
        }
        area(Processing)
        {
            group("[My Self-Service ]")
            {
            }
            action("My P9 Form")
            {
                RunObject = page "p9 Self Services";
                Image = Employee;
            }
            action("My PaySlips")
            {
                RunObject = page "Pay Periods-Self Service";
                Image = Email;
            }
        }
    }
}
