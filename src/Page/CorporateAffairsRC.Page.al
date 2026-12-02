page 56215 "Corporate Affairs  RC"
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
            group(Action33)
            {
                Caption = 'Self-Service';
                ToolTip = 'Manage your time sheets and assignments.';
                Image = HumanResources;
            }
        }
        area(Sections)
        {
            group(Action46)
            {
                Caption = 'Self-Service';
                ToolTip = 'Manage your time sheets and assignments.';
                Image = HumanResources;
                action(Action45)
                {
                    RunObject = page "Purchase Requisitions";
                    Caption = 'Page Purchase Requisitions';
                    ApplicationArea = Suite;
                    Gesture = None;
                }
                action(Action44)
                {
                    RunObject = page "Store Requisitions";
                    Caption = 'Store Requisitions';
                    ToolTip = 'Enable Users to request for items from the store';
                    ApplicationArea = Suite;
                    Gesture = None;
                }
                action(Action43)
                {
                    RunObject = page "Leave Applications List";
                    Caption = 'HR Leave Applications List';
                    ToolTip = 'HR Leave Applications List';
                    ApplicationArea = Suite;
                    Gesture = None;
                }
                action(Action42)
                {
                    RunObject = page "Posted Direct Voucher";
                    Caption = 'Leave Application Status';
                    ToolTip = 'Approved Leave Applications';
                    ApplicationArea = Suite;
                    Gesture = None;
                }
                action(Action41)
                {
                    RunObject = page "ICT Helpdesk Request List";
                    Caption = 'ICT Helpdesk Request List';
                    ToolTip = 'ICT Helpdesk Request List';
                    ApplicationArea = Suite;
                    Gesture = None;
                }
                action(Action40)
                {
                    RunObject = page "ICT Helpdesk Assign List";
                    Caption = 'ICT Helpdesk Assign List';
                    ToolTip = 'ICT Helpdesk Assign List';
                    ApplicationArea = Suite;
                    Gesture = None;
                }
                action(Action39)
                {
                    RunObject = page "Imprest Memos";
                    Caption = 'Imprest Memos';
                    ToolTip = 'Imprest Memos';
                    ApplicationArea = Suite;
                    Gesture = None;
                }
                action(Action38)
                {
                    RunObject = page "Approved Imprest Memos";
                    Caption = 'Approved Imprest Memos';
                    ToolTip = 'Approved Imprest Memos';
                    ApplicationArea = Suite;
                    Gesture = None;
                }
                action(Action37)
                {
                    RunObject = page "Imprest Requisitions";
                    Caption = 'Imprest Requisitions';
                    ToolTip = 'Imprest Requisitions';
                    ApplicationArea = Suite;
                    Gesture = None;
                }
                action(Action36)
                {
                    RunObject = page "Direct Voucher Header";
                    Caption = 'Imprest Requisitions Status';
                    ApplicationArea = Suite;
                    Gesture = None;
                }
                action(Action35)
                {
                    RunObject = page "Imprest Surrenders";
                    Caption = 'Imprest Surrenders';
                    ToolTip = 'Imprest Surrenders';
                    ApplicationArea = Suite;
                    Gesture = None;
                }
                action(Action34)
                {
                    RunObject = page "Approved Imprest Surrenders";
                    Caption = 'Approved Imprest Surrenders';
                    ToolTip = 'Approved Imprest Surrenders';
                    ApplicationArea = Suite;
                    Gesture = None;
                }
                action(Action18)
                {
                    RunObject = page "Standing Imprest List";
                    Caption = 'Salary Advance  Requisitions';
                    ToolTip = 'Salary Advance  Requisitions';
                    ApplicationArea = Suite;
                    Gesture = None;
                }
                action(Action17)
                {
                    RunObject = page "Posted Direct Voucher List";
                    Caption = 'Salary Advance Status';
                    ApplicationArea = Suite;
                    Gesture = None;
                }
                action(Action16)
                {
                    RunObject = page "Staff Claims";
                    Caption = 'Staff Claims';
                    ToolTip = 'Staff Claims';
                    ApplicationArea = Suite;
                    Gesture = None;
                }
                action(Action10)
                {
                    RunObject = page "Direct Voucher Lines";
                    Caption = 'Staff Claims Status';
                    ApplicationArea = Suite;
                    Gesture = None;
                }
                // BC29: Page 'Missing Page 57144' is missing
                // action(Action3)
                // {
                    // RunObject = page "Missing Page 57144";
                    // Caption = 'Petty Cash Requisition';
                    // ApplicationArea = Suite;
                    // Gesture = None;
                // }
                action(Action2)
                {
                    RunObject = page "Petty Cash Surrenders";
                    Caption = 'Petty Cash Surrenders';
                    ToolTip = 'Petty Cash Surrenders';
                    ApplicationArea = Suite;
                    Gesture = None;
                }
            }
            group(Action4)
            {
                Caption = 'Property Contracts';
                ToolTip = 'Manage your time sheets and assignments.';
                Image = HumanResources;
                // BC29: Page 'Missing Page 55305' is missing
                // action(Action7)
                // {
                    // RunObject = page "Missing Page 55305";
                    // Caption = 'Property Contracts List';
                    // ApplicationArea = Suite;
                    // Gesture = None;
                // }
                // BC29: Page 'Missing Page 55303' is missing
                // action(Action11)
                // {
                    // RunObject = page "Missing Page 55303";
                    // Caption = 'Property Item List';
                    // ApplicationArea = Suite;
                    // Gesture = None;
                // }
                // BC29: Page 'Missing Page 55300' is missing
                // action(Action12)
                // {
                    // RunObject = page "Missing Page 55300";
                    // Caption = 'Property List';
                    // ApplicationArea = Suite;
                    // Gesture = None;
                // }
                action(Action15)
                {
                    RunObject = page "Posted Service Invoices";
                    Caption = 'Posted Service Invoices';
                    ApplicationArea = Suite;
                    Gesture = None;
                }
            }
        }
        area(Creation)
        {
        }
    }
}
