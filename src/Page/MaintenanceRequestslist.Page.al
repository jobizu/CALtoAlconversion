page 59035 "Maintenance Requests list"
{
    DeleteAllowed = false;
    SourceTable = "Fuel & Maintenance Requisition";
    SourceTableView = where(Status = const(Open), Type = filter(Maintenance));
    PageType = List;
    CardPageId = "Maintenance Request";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Requisition No"; "Requisition No")
                {
                }
                field("Vehicle Reg No"; "Vehicle Reg No")
                {
                }
                field("Vendor(Dealer)"; "Vendor(Dealer)")
                {
                }
                field("Odometer Reading"; "Odometer Reading")
                {
                }
                field("Request Date"; "Request Date")
                {
                }
                field(Status; Status)
                {
                }
                field("Cheque No"; "Cheque No")
                {
                }
                field("Date Taken for Maintenance"; "Date Taken for Maintenance")
                {
                }
                field("Type of Maintenance"; "Type of Maintenance")
                {
                }
                field("Prepared By"; "Prepared By")
                {
                }
                field("Closed By"; "Closed By")
                {
                }
                field("Date Closed"; "Date Closed")
                {
                }
                field("Vendor Invoice No"; "Vendor Invoice No")
                {
                }
                field("Posted Invoice No"; "Posted Invoice No")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Send Approval Request")
            {

                trigger OnAction()
                begin
                    //ApprovalMgt.SendMaintApprovalRequest(Rec);
                end;
            }
        }
    }

    var
        ApprovalMgt: Codeunit "Approvals Mgmt.";
}
