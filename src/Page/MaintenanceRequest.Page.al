page 59036 "Maintenance Request"
{
    DeleteAllowed = false;
    SourceTable = "Fuel & Maintenance Requisition";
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
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                }
                field("Department Name"; "Department Name")
                {
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                }
                field("Project Name"; "Project Name")
                {
                }
                field("Shortcut Dimension 3 Code"; "Shortcut Dimension 3 Code")
                {
                }
                field("Unit  Name"; "Unit  Name")
                {
                }
                field("Vehicle Reg No"; "Vehicle Reg No")
                {
                    Editable = VehicleRegNoEditable;
                }
                field("Vendor(Dealer)"; "Vendor(Dealer)")
                {
                    Editable = vendorEditable;
                    LookupPageId = "Vendor List";
                }
                field("Vendor Name"; "Vendor Name")
                {
                    Editable = false;
                }
                field("Odometer Reading"; "Odometer Reading")
                {
                }
                field("Request Date"; "Request Date")
                {
                }
                field("Date Taken for Maintenance"; "Date Taken for Maintenance")
                {
                    Editable = DateofMaintenanceEditable;
                }
                field(Description; Description)
                {
                }
                field("Service Code"; "Service Code")
                {
                }
                field("Service Name"; "Service Name")
                {
                }
                field("G/L Account"; "G/L Account")
                {
                }
                field("G/L Account Name"; "G/L Account Name")
                {
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Prepared By"; "Prepared By")
                {
                    Editable = false;
                }
                field("Closed By"; "Closed By")
                {
                    Visible = false;
                    Editable = closedbyEditable;
                    LookupPageId = "User Setup";
                }
                field("Date Closed"; "Date Closed")
                {
                    Visible = false;
                    Editable = DateclosedEditable;
                }
                field("Vendor Invoice No"; "Vendor Invoice No")
                {
                    Visible = false;
                    Editable = vendorInvoiceEditable;
                    LookupPageId = "Purchase Invoices";
                }
                field("Posted Invoice No"; "Posted Invoice No")
                {
                    Caption = 'Posted LSO';
                    Visible = true;
                    Editable = postedInvoiceEditable;
                    LookupPageId = "Posted Purchase Invoice";
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Send Approval Request")
            {
                Promoted = true;
                Image = Approval;

                trigger OnAction()
                begin
                    //ApprovalMgt.SendMaintApprovalRequest(Rec);
                    IF Status<>Status::Open THEN
                    ERROR('Status must be open');

                    /*
                    IF ApprovalMgt.CheckFuelReqApprovalsWorkflowEnabled(Rec) THEN
                      ApprovalMgt.OnSendFuelReqForApproval(Rec);
                    */

                    Status:=Status::Approved;
                    MODIFY;
                    MESSAGE('Approved successfully');
                end;
            }
            action("Cancel Approval Request")
            {
                Promoted = true;
                Image = approval;

                trigger OnAction()
                begin
                       //ApprovalMgt.CancelMaintApprovalRequest(Rec,TRUE,TRUE);
                       /*
                       ApprovalMgt.OnCancelFuelReqApprovalRequest(Rec)
                    */

                    Status:=Status::Cancelled;
                    MODIFY;
                    MESSAGE('Cancelled successfully');
                end;
            }
            action("Close Maintenance Request.")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = RegisteredDocs;

                trigger OnAction()
                begin
                    TESTFIELD("Posted Invoice No");
                    IF "PO Created" = TRUE THEN
                    BEGIN
                      IF CONFIRM('Are you sure you want to close this Maintenance Request?',TRUE)=FALSE THEN BEGIN
                      EXIT
                      END ELSE
                      Status:=Status::Closed;
                      "Closed By":=USERID;
                      "Date Closed":=TODAY;
                       MODIFY;
                    END ELSE
                    ERROR('You cannot close the request until the LSO is created');
                end;
            }
            action("Process LSO")
            {
                Promoted = true;
                Image = Purchasing;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    IF Status = Status::Approved THEN
                    BEGIN
                      IF CONFIRM(Text004,FALSE) THEN
                      BEGIN
                        RequsitionManager.MaintanceReview(Rec);
                        "PO Created By" :=USERID;
                        "Date PO Created":=TODAY;
                        "PO Created" := TRUE;
                         MODIFY;
                        MESSAGE(Text005);
                      END;
                    END;
                end;
            }
        }
    }

    var
        ApprovalMgt: Codeunit "Approvals Mgmt.";
        VehicleRegNoEditable: Boolean;
        vendorEditable: Boolean;
        RequestDateEditable: Boolean;
        DateofMaintenanceEditable: Boolean;
        typeofmaintenanceEditable: Boolean;
        chequenoEditable: Boolean;
        closedbyEditable: Boolean;
        DateclosedEditable: Boolean;
        vendorInvoiceEditable: Boolean;
        postedInvoiceEditable: Boolean;
        Text004: Label 'Do you want to proceed and perform the selected action on the Maintanance request?';
        GLSetup: Record "Purchases & Payables Setup";
        NoSeriesMgt: Codeunit "No. Series";
        LineNo2: Code[20];
        gCuNoSeriesMngmnt: Codeunit "No. Series";
        PurchaseHeader: Record "Purchase Header";
        purchaseLine: Record "Purchase Line";
        RequsitionManager: Codeunit "Requisition Management";
        UserSetup: Record "User Setup";
        Text005: Label 'Purchase Review process completed';

    procedure updatecontrols()
    begin
            IF Status=Status::Open THEN BEGIN
            VehicleRegNoEditable:=TRUE;
            vendorEditable:=TRUE;
            RequestDateEditable:=TRUE;
            DateofMaintenanceEditable:=TRUE;
            typeofmaintenanceEditable:=TRUE;
            chequenoEditable:=FALSE;
            closedbyEditable:=FALSE;
            DateclosedEditable:=FALSE;
            vendorInvoiceEditable:=TRUE;
            postedInvoiceEditable:=TRUE;
            END;
            IF Status=Status::"Pending Approval" THEN BEGIN
            VehicleRegNoEditable:=FALSE;
            vendorEditable:=FALSE;
            RequestDateEditable:=FALSE;
            DateofMaintenanceEditable:=FALSE;
            typeofmaintenanceEditable:=FALSE;
            chequenoEditable:=FALSE;
            closedbyEditable:=FALSE;
            DateclosedEditable:=FALSE;
            vendorInvoiceEditable:=FALSE;
            postedInvoiceEditable:=FALSE;
              END;
           IF Status=Status::Approved THEN BEGIN
            VehicleRegNoEditable:=FALSE;
            vendorEditable:=FALSE;
            RequestDateEditable:=FALSE;
            DateofMaintenanceEditable:=FALSE;
            typeofmaintenanceEditable:=FALSE;
            chequenoEditable:=TRUE;
            closedbyEditable:=FALSE;
            DateclosedEditable:=FALSE;
            vendorInvoiceEditable:=TRUE;
            postedInvoiceEditable:=TRUE;
                END;
        IF Status=Status::Rejected THEN BEGIN
            VehicleRegNoEditable:=FALSE;
            vendorEditable:=FALSE;
            RequestDateEditable:=FALSE;
            DateofMaintenanceEditable:=FALSE;
            typeofmaintenanceEditable:=FALSE;
            chequenoEditable:=TRUE;
            closedbyEditable:=FALSE;
            DateclosedEditable:=FALSE;
            vendorInvoiceEditable:=FALSE;
            postedInvoiceEditable:=FALSE;
              END;
           IF Status=Status::Closed THEN BEGIN
            VehicleRegNoEditable:=FALSE;
            vendorEditable:=FALSE;
            RequestDateEditable:=FALSE;
            DateofMaintenanceEditable:=FALSE;
            typeofmaintenanceEditable:=FALSE;
            chequenoEditable:=TRUE;
            closedbyEditable:=FALSE;
            DateclosedEditable:=FALSE;
            vendorInvoiceEditable:=FALSE;
            postedInvoiceEditable:=FALSE;
                END;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Type:=Type::Maintenance;
        "Request Date":=TODAY;
          //IF FltUserSetup.GET(USERID) THEN BEGIN
             //FltUserSetup.TESTFIELD("User Department");
             "Prepared By":=USERID;
             Status:=Status::Open;
            // Department:=FltUserSetup."User Department";
          //END ELSE
           //ERROR(Text0001);
    end;

    trigger OnAfterGetCurrRecord()
    begin
        updatecontrols
    end;
}
