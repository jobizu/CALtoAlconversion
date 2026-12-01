page 59026 "Fuel Requisition Card"
{
    DeleteAllowed = false;
    SourceTable = "Fuel & Maintenance Requisition";
    SourceTableView = where(Type = filter(Fuel));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Requisition No"; "Requisition No")
                {
                    Editable = false;
                }
                field("Vendor(Dealer)"; "Vendor(Dealer)")
                {
                    TableRelation = Vendor;
                    Editable = VendorEditable;
                    LookupPageId = "Vendor List";
                }
                field("Vendor Name"; "Vendor Name")
                {
                    Editable = false;
                }
                field("Total Price of Fuel"; "Total Price of Fuel")
                {
                    Caption = 'Total Amount Requested';
                    Editable = TotalAmountEditable;
                }
                field("Request Date"; "Request Date")
                {
                    Editable = RequestDateEditable;
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Prepared By"; "Prepared By")
                {
                    Editable = false;
                }
                field("Posted Invoice No"; "Posted Invoice No")
                {
                    Caption = 'Posted Invoice No';
                    Visible = false;
                    Editable = chequeEditable;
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
                Promoted = true;
                Image = SendApprovalRequest;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin

                    //TESTFIELD("Vehicle Reg No");
                    TESTFIELD("Vendor(Dealer)");
                    TESTFIELD("Total Price of Fuel");
                    //ApprovalMgt.SendFuelMaintApprovalRequest(Rec);


                    /*IF ApprovalsMgmt.CheckFuelReqApprovalsWorkflowEnabled(Rec) THEN
                    ApprovalsMgmt.OnSendFuelReqForApproval(Rec);*/
                    TESTFIELD(Status,Status::Open);
                    Status:=Status::Approved;
                    MODIFY;
                    MESSAGE('Document has been Approved Automatically');
                end;
            }
            action("Cancel Document")
            {
                Promoted = true;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                             //ApprovalMgt.CancelFuelMaintApprovalRequest(Rec,TRUE,TRUE);

                    /*
                    ApprovalsMgmt.OnCancelFuelReqApprovalRequest(Rec)
                    */
                    TESTFIELD(Status,Status::"Pending Approval");
                      Status:=Status::Open;
                      MODIFY;
                      MESSAGE('Approval Request has been cancelled');
                end;
            }
            action("Close Fuel Request")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = RegisteredDocs;

                trigger OnAction()
                begin
                    //TESTFIELD("Posted Invoice No");

                    IF CONFIRM('Are you sure you want to close this Fuel Request?',TRUE)=FALSE THEN BEGIN
                    EXIT
                    END ELSE
                    Status:=Status::Closed;
                    "Closed By":=USERID;
                    "Date Closed":=TODAY;
                     MODIFY;
                end;
            }
        }
    }

    var
        VendorEditable: Boolean;
        TotalAmountEditable: Boolean;
        RequestDateEditable: Boolean;
        chequeEditable: Boolean;

    procedure updatecontrols()
    begin
            IF Status=Status::Open THEN BEGIN
            VendorEditable:=TRUE;
            TotalAmountEditable:=TRUE;
            RequestDateEditable:=TRUE;
            chequeEditable:=FALSE;
        END ELSE
         IF Status=Status::"Pending Approval" THEN BEGIN
            VendorEditable:=FALSE;
            TotalAmountEditable:=FALSE;
            RequestDateEditable:=FALSE;
            chequeEditable:=FALSE;

              END ELSE
           IF Status=Status::Approved THEN BEGIN
            VendorEditable:=FALSE;
            TotalAmountEditable:=FALSE;
            RequestDateEditable:=FALSE;
            chequeEditable:=TRUE;
              END ELSE

        IF Status=Status::Rejected THEN BEGIN
            VendorEditable:=FALSE;
            TotalAmountEditable:=FALSE;
            RequestDateEditable:=FALSE;
            chequeEditable:=FALSE;

              END
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin

        Type:=Type::Fuel;
        "Request Date":=TODAY;
        Status:=Status::Open;
          //IF FltUserSetup.GET(USERID) THEN BEGIN
             //FltUserSetup.TESTFIELD("User Department");
             "Prepared By":=USERID;
             //Department:=FltUserSetup."User Department";
          //END ELSE
           //ERROR(Text0001);
    end;

    trigger OnAfterGetCurrRecord()
    begin
        updatecontrols
    end;
}
