page 70013 "Requisition List"
{
    SourceTable = "Requisition Header1";
    PageType = List;
    CardPageId = "Requisition Header";

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                Editable = false;
                field("No."; "No.")
                {
                }
                field("Employee Code"; "Employee Code")
                {
                }
                field("Employee Name"; "Employee Name")
                {
                }
                field(Reason; Reason)
                {
                }
                field("Requisition Date"; "Requisition Date")
                {
                }
                field(Status; Status)
                {
                }
                field("Raised by"; "Raised by")
                {
                }
                field("No. Series"; "No. Series")
                {
                }
                field("Purchase?"; "Purchase?")
                {
                }
                field("MA Approval"; "MA Approval")
                {
                }
                field(Rejected; Rejected)
                {
                }
                field("Process Type"; "Process Type")
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field(Ordered; Ordered)
                {
                }
                field(User; User)
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
                field("Global Dimension 3 Code"; "Global Dimension 3 Code")
                {
                }
                field("Procurement Plan"; "Procurement Plan")
                {
                }
                field("Purchaser Code"; "Purchaser Code")
                {
                }
                field("Document Type"; "Document Type")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Date of Use"; "Date of Use")
                {
                }
                field("Requisition Type"; "Requisition Type")
                {
                }
                field(Posted; Posted)
                {
                }
                field("No of Approvals"; "No of Approvals")
                {
                }
            }
        }
    }

    var
        ApprovalMgt: Codeunit "Approvals Mgmt.";
        UserSetup: Record "User Setup";
        UserSetupRec: Record "User Setup";
        Users: Record "User Setup";

    trigger OnOpenPage()
    begin
        /*
          SETRANGE("Raised by",USERID);

          IF UserSetup.GET(USERID) THEN
          BEGIN

          IF UserSetup."Approver ID"=USERID THEN
          SETRANGE("Raised by");
          ApprovalTemplate.RESET;
          ApprovalTemplate.SETRANGE(ApprovalTemplate."Table ID",DATABASE::"Requisition Header1");
          ApprovalTemplate.SETRANGE(ApprovalTemplate.Enabled,TRUE);
          IF ApprovalTemplate.FIND('-') THEN
          BEGIN
          AdditionalApprovers.RESET;
          AdditionalApprovers.SETRANGE(AdditionalApprovers."Approval Code",ApprovalTemplate."Approval Code");
          AdditionalApprovers.SETRANGE(AdditionalApprovers."Approver ID",USERID);
          IF AdditionalApprovers.FIND('+') THEN
          SETRANGE("Raised by");
          END;
          IF ApprovalSetup.GET THEN
          IF ApprovalSetup."Approval Administrator"=USERID THEN
          SETRANGE("Raised by");


          ApprovalTemplate.RESET;
          ApprovalTemplate.SETRANGE(ApprovalTemplate."Table ID",DATABASE::"Requisition Header1");
          ApprovalTemplate.SETRANGE(ApprovalTemplate.Enabled,TRUE);
          IF ApprovalTemplate.FIND('-') THEN
          BEGIN
          AdditionalApprovers.RESET;
          AdditionalApprovers.SETRANGE(AdditionalApprovers."Approval Code",ApprovalTemplate."Approval Code");
          IF AdditionalApprovers.FIND('-') THEN
          REPEAT

           UserSetupRec.RESET;
           UserSetupRec.SETRANGE(UserSetupRec.Substitute,AdditionalApprovers."Approver ID");
           IF UserSetupRec.FIND('-') THEN
           SETRANGE("Raised by");
          UNTIL AdditionalApprovers.NEXT=0;

          END;
          END;
        */
    end;
}
