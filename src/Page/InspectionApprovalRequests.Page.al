page 51002 "Inspection Approval Requests"
{
    SourceTable = "Goods & Services Inspection";
    SourceTableView = sorting("No.", "User ID") order(ascending) where(Decision = filter(" "));
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                    Editable = false;
                }
                field("Vendor Shipment No."; "Vendor Shipment No.")
                {
                }
                field("Vendor Invoice No."; "Vendor Invoice No.")
                {
                }
                field("User ID"; "User ID")
                {
                    Editable = false;
                }
                field("Committee Role"; "Committee Role")
                {
                    Editable = false;
                }
                field(Decision; Decision)
                {
                    Editable = false;
                }
                field(Comments; Comments)
                {
                    Editable = true;
                }
                field("Date-Time Sent for Approval"; "Date-Time Sent for Approval")
                {
                    Editable = false;
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                }
                field("Buy-from Vendor Name"; "Buy-from Vendor Name")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000009; Notes)
            {
            }
            systempart(Control1000000010; MyNotes)
            {
            }
            systempart(Control1000000011; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Action1000000015)
            {
                RunObject = page "Purchase Order";
                Caption = 'Record';
                RunPageLink = "No." = field("No.");
                Promoted = true;
                PromotedIsBig = true;
                Image = Document;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    //ShowRecord;
                end;
            }
            action(Approve)
            {
                Caption = 'Approve';
                Promoted = true;
                PromotedIsBig = true;
                Image = Approve;
                PromotedCategory = Process;
                Scope = Repeater;

                trigger OnAction()
                var
                    WarehouseInspection: Record "Goods & Services Inspection";
                    PurchaseReceiptHeader: Record "Purch. Rcpt. Header";
                begin

                    CurrPage.SETSELECTIONFILTER(WarehouseInspection);
                    WarehouseInspection.MARKEDONLY(TRUE);
                    IF WarehouseInspection.FINDSET THEN BEGIN
                     IF WarehouseInspection."User ID"<>USERID THEN
                       ERROR('Document %1 can only be Approved by %2, Please check!',WarehouseInspection."No.",WarehouseInspection."User ID");
                     //IF NOT WarehouseReceiptHeader.GET(WarehouseInspection."No.") THEN
                      // ERROR('Document %1 does not exist or has been posted, Please check!',WarehouseInspection."No.");
                       WarehouseInspection.TESTFIELD(WarehouseInspection.Comments);
                       WarehouseInspection.Approved:=TRUE;
                       WarehouseInspection."Date-Time Sent for Approval":=CURRENTDATETIME;
                       WarehouseInspection.Decision:=WarehouseInspection.Decision::Approved;
                       WarehouseInspection.MODIFY;
                    END;
                end;
            }
            action(Reject)
            {
                Caption = 'Reject';
                Promoted = true;
                PromotedIsBig = true;
                Image = Reject;
                PromotedCategory = Process;
                Scope = Repeater;

                trigger OnAction()
                var
                    WarehouseInspection: Record "Goods & Services Inspection";
                    WarehouseReceiptHeader: Record "Warehouse Receipt Header";
                begin

                    CurrPage.SETSELECTIONFILTER(WarehouseInspection);
                    WarehouseInspection.MARKEDONLY(TRUE);
                    IF WarehouseInspection.FINDSET THEN BEGIN
                     IF WarehouseInspection."User ID"<>USERID THEN
                       ERROR('Document %1 can only be Rejected by %2, Please check!',WarehouseInspection."No.",WarehouseInspection."User ID");
                     //IF NOT WarehouseReceiptHeader.GET(WarehouseInspection."No.") THEN
                      // ERROR('Document %1 does not exist or has been posted, Please check!',WarehouseInspection."No.");
                       WarehouseInspection.TESTFIELD(WarehouseInspection.Comments);
                       WarehouseInspection.Approved:=TRUE;
                       WarehouseInspection."Date-Time Sent for Approval":=CURRENTDATETIME;
                       WarehouseInspection.Decision:=WarehouseInspection.Decision::Rejected;
                       WarehouseInspection.MODIFY;
                    END;
                end;
            }
        }
    }

    var
        Usersetup: Record "User Setup";

    trigger OnOpenPage()
    begin
        IF Usersetup.GET(USERID) THEN
          IF NOT Usersetup."Approval Administrator" THEN BEGIN
            FILTERGROUP(2);
            SETCURRENTKEY("User ID");
            SETFILTER("User ID",'=%1',Usersetup."User ID");
            FILTERGROUP(0);
          END;
    end;
}
