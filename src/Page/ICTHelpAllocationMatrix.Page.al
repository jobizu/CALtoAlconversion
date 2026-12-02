page 56219 "ICT Help Allocation Matrix"
{
    Caption = 'User Setup';
    ApplicationArea = Basic, Suite;
    SourceTable = "User Setup";
    PageType = List;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("User ID"; "User ID")
                {
                    ToolTip = 'Specifies the ID of the user who posted the entry, to be used, for example, in the change log.';
                    ApplicationArea = Basic, Suite;
                }
                field(CIDO; CIDO)
                {
                }
                field("Allow Posting From"; "Allow Posting From")
                {
                    ToolTip = 'Specifies the earliest date on which the user is allowed to post to the company.';
                    ApplicationArea = Basic, Suite;
                }
                field("Allow Posting To"; "Allow Posting To")
                {
                    ToolTip = 'Specifies the last date on which the user is allowed to post to the company.';
                    ApplicationArea = Basic, Suite;
                }
                field("Register Time"; "Register Time")
                {
                    ToolTip = 'Specifies whether to register the user''s time usage defined as the time spent from when the user logs in to when the user logs out. Unexpected interruptions, such as idle session timeout, terminal server idle session timeout, or a client crash are not recorded.';
                    ApplicationArea = Basic, Suite;
                }
                field("Salespers./Purch. Code"; "Salespers./Purch. Code")
                {
                    ToolTip = 'Specifies the code for the salesperson or purchaser for the user.';
                    ApplicationArea = Basic, Suite;
                }
                field("Sales Resp. Ctr. Filter"; "Sales Resp. Ctr. Filter")
                {
                    ToolTip = 'Specifies the code for the responsibility center to which you want to assign the user.';
                    ApplicationArea = Suite;
                }
                field("Purchase Resp. Ctr. Filter"; "Purchase Resp. Ctr. Filter")
                {
                    ToolTip = 'Specifies the code for the responsibility center to which you want to assign the user.';
                    ApplicationArea = Suite;
                }
                field("Service Resp. Ctr. Filter"; "Service Resp. Ctr. Filter")
                {
                    ToolTip = 'Specifies the code for the responsibility center you want to assign to the user. The user will only be able to see service documents for the responsibility center specified in the field. This responsibility center will also be the default responsibility center when the user creates new service documents.';
                    ApplicationArea = Service;
                }
                field("Time Sheet Admin."; "Time Sheet Admin.")
                {
                    ToolTip = 'Specifies if a user is a time sheet administrator. A time sheet administrator can access any time sheet and then edit, change, or delete it.';
                    ApplicationArea = Basic, Suite;
                }
                field("Employee No."; "User Employee No.")
                {
                }
                field("Employee Name"; "Employee Name")
                {
                }
                field(Receiptionist; Receiptionist)
                {
                }
                field("Accounts User"; "Accounts User")
                {
                }
                field(Leave; Leave)
                {
                }
                field("Resource No"; "Resource No")
                {
                }
                field("Imprest Account"; "Imprest Account")
                {
                }
                field("Payroll View"; "Payroll View")
                {
                }
                field("Post Memo"; "Post Memo")
                {
                }
                field("Post Requisition"; "Post Requisition")
                {
                }
                field("Procurement officer"; "Procurement officer")
                {
                }
                field("Procurement Manager"; "Procurement Manager")
                {
                }
                field("post surrender"; "post surrender")
                {
                }
                field("Allowed To Auto Reverse"; "Allowed To Auto Reverse")
                {
                }
                field("Approval Administrator"; "Approval Administrator")
                {
                }
                field(Email; "E-Mail")
                {
                    ToolTip = 'Specifies the user''s email address.';
                    ApplicationArea = Basic, Suite;
                }
                field("Portal User"; "Portal User")
                {
                }
                field("Create New Job"; "Create New Job")
                {
                }
                field("Update Job Status"; "Update Job Status")
                {
                }
                // BC29: The name 'Archive Document' does not exist in the current context.
                // field("Archive Document"; "Archive Document")
                // {
                // }
                // BC29: The name 'Region Code' does not exist in the current context.
                // field("Region Code"; "Region Code")
                // {
                // }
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

    trigger OnOpenPage()
    begin
        //HideExternalUsers;
    end;
}
