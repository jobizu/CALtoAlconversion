page 50063 "Approved Stock Returns2"
{
    Editable = true;
    Caption = 'Purchase Order';
    SourceTable = "Purchase Header";
    SourceTableView = where("Document Type" = filter("Store Requisition"), Status = const(Released), Replenishment = const(false), "Fully Issued" = const(false), "Requisition Type" = const("Stock Return"));
    PageType = Document;
    RefreshOnActivate = true;

    layout
    {
        area(Content)
        {
            group(Control1)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    Editable = false;
                }
                field("Requester ID"; "Requester ID")
                {
                    Editable = false;
                }
                field("Request-By No."; "Request-By No.")
                {
                    Editable = false;
                }
                field("Request-By Name"; "Request-By Name")
                {
                }
                field("Location Code"; "Location Code")
                {
                    Visible = true;
                }
                field("Order Date"; "Order Date")
                {
                    Caption = 'Request Date';
                    Editable = false;
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field("Requisition Type"; "Requisition Type")
                {
                    Editable = false;
                }
                field("Currency Code"; "Currency Code")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Editable = false;

                    trigger OnValidate()
                    begin
                        ShortcutDimension2CodeOnAfterV;
                    end;
                }
                field("Department Name"; "Department Name")
                {
                }
                field("Project Name"; "Project Name")
                {
                }
                field(Status; Status)
                {
                    Visible = true;
                }
                field("No. of Archived Versions"; "No. of Archived Versions")
                {
                    Importance = Additional;
                }
                field("Taken By"; "Taken By")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
            }
            part(PurchLines; "Approved SR Subform")
            {
                SubPageLink = "Document No." = field("No.");
            }
        }
        area(FactBoxes)
        {
            part(Control1903326807; "Item Replenishment FactBox")
            {
                SubPageLink = "No." = field("No.");
                Provider = PurchLines;
                Visible = false;
            }
            part(Control1906354007; "Approval FactBox")
            {
                SubPageLink = "Table ID" = const(38), "Document Type" = field("Document Type"), "Document No." = field("No.");
                Visible = false;
            }
            part(Control3; "Purchase Line FactBox")
            {
                SubPageLink = "Document Type" = field("Document Type"), "No." = field("No."), "Line No." = field("Line No.");
                Provider = PurchLines;
            }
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
            group(Action61)
            {
                Caption = 'O&rder';
                Image = Order;
                action(Action220)
                {
                    Caption = 'Approvals';
                    Promoted = true;
                    PromotedIsBig = false;
                    Image = Approvals;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                    begin
                        ApprovalEntries.SetRecordFilters(DATABASE::"Purchase Header",BC14Compatibility.ApprovalDocumentType("Document Type"),"No.");
                        ApprovalEntries.RUN;
                    end;
                }
                action(Action1000000017)
                {
                    RunObject = page "Value Entries";
                    Caption = 'Posted Entries';
                    RunPageLink = "Document No." = field("No.");
                    Image = ViewPostedOrder;
                }
                action(Action65)
                {
                    RunObject = page "Purch. Comment Sheet";
                    Caption = 'Co&mments';
                    RunPageLink = "Document Type" = field("Document Type"), "No." = field("No."), "Document Line No." = const(0);
                    Image = ViewComments;
                }
            }
            group(Action1000000014)
            {
                Caption = 'P&osting';
                Image = Post;
                action(Post)
                {
                    ShortcutKey = 'F9';
                    Ellipsis = true;
                    Caption = 'P&ost';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = PostOrder;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //Post(CODEUNIT::"Purch.-Post (Yes/No)");


                        IF CONFIRM('Are you sure you would like to Post this requisition?',FALSE)=TRUE THEN BEGIN
                         TESTFIELD("Taken By");

                        //if
                        ItemGnl.RESET;
                        ItemGnl.SETRANGE(ItemGnl."Journal Template Name",'ITEM');
                        ItemGnl.SETRANGE(ItemGnl."Journal Batch Name",'REQ');
                        ItemGnl.DELETEALL;
                         /*
                        JLDim.RESET;
                        JLDim.SETRANGE(JLDim."Table ID",83);
                        JLDim.SETRANGE(JLDim."Journal Template Name",'ITEM');
                        JLDim.SETRANGE(JLDim."Journal Batch Name",'REQ');
                         JLDim.DELETEALL;
                        */


                        ItemGnl.RESET;
                        ItemGnl.SETRANGE(ItemGnl."Journal Template Name",'ITEM');
                        ItemGnl.SETRANGE(ItemGnl."Journal Batch Name",'REQ');
                        IF ItemGnl.FINDLAST THEN
                        Linenumber:=ItemGnl."Line No."
                        ELSE
                        Linenumber:=10000;
                        //MESSAGE('%1',Linenumber);

                        RequisitionLine.RESET;

                        RequisitionLine.SETRANGE(RequisitionLine."Document No.","No.");
                        RequisitionLine.SETRANGE(RequisitionLine."Document Type","Document Type");
                        RequisitionLine.SETRANGE(RequisitionLine.Type,RequisitionLine.Type::Item);

                        RequisitionLine.SETRANGE(RequisitionLine.Select,TRUE);
                        //RequisitionLine.SETRANGE(RequisitionLine."HOD Action",RequisitionLine."HOD Action"::Approved);
                        //RequisitionLine.GET(RequisitionLine."Journal Batch Name");
                        IF RequisitionLine.FIND('-') THEN BEGIN
                        REPEAT
                        //MESSAGE('RERE');
                        //MESSAGE("Requisition No.");

                        IF RequisitionLine."Quantity To  Issue"=0 THEN
                        ERROR('YOU CANNOT POST ZERO QUANTITIES.PLEASE CHECK!!');

                        ItemGnl.INIT;

                        ItemGnl."Journal Template Name":='ITEM';
                        ItemGnl."Journal Batch Name":='REQ';
                        ItemGnl."Document No.":="No.";
                        //ItemGnl."Quantity Requested":=RequisitionLine.Quantity;
                        //ItemGnl."Posting Date":=020107D;
                        ItemGnl."Posting Date":=RequisitionLine."Order Date";
                        ItemGnl."Entry Type":=ItemGnl."Entry Type"::"Positive Adjmt.";
                        ItemGnl."Item No.":=RequisitionLine."No.";
                        ItemGnl.VALIDATE("Item No.");
                        ItemGnl.Description:=RequisitionLine.Description;
                        //ItemGnl."Job No.":=RequisitionLine."Job No.";
                        ItemGnl."Location Code":=RequisitionLine."Location Code";
                        //ItemGnl.VALIDATE(ItemGnl."Job No.");
                        //ItemGnl."Job Task No.":=RequisitionLine."Job Task No.";
                        //ItemGnl.VALIDATE(ItemGnl."Job Task No.");
                         //Ushindi
                        ItemGnl."Gen. Bus. Posting Group":=RequisitionLine."Gen. Bus. Posting Group";

                         //End of Ushindi changes
                        ItemGnl.Quantity:=RequisitionLine."Quantity To  Issue";
                        ItemGnl.VALIDATE(Quantity);
                        ItemGnl."Unit of Measure Code":=RequisitionLine."Unit of Measure Code";
                        ItemGnl.VALIDATE("Unit of Measure Code");
                        ItemGnl."Unit Amount":=RequisitionLine."Direct Unit Cost";
                        ItemGnl.VALIDATE("Unit Amount");
                        //ItemGnl.VALIDATE(Quantity);
                        //ItemGnl."Dimension Set ID":=RequisitionLine."Dimension Set ID";

                        ItemGnl.CopyDim(RequisitionLine."Dimension Set ID");



                        // ItemGnl."ISBN No.":="Taken By";
                        ItemGnl."Line No.":=Linenumber+10000;
                        ItemGnl.INSERT;



                        Linenumber:=Linenumber+10000;
                        UNTIL RequisitionLine.NEXT=0;


                        /*
                        ItemGnl.RESET;
                        ItemGnl.SETRANGE(ItemGnl."Journal Template Name",'ITEM');
                        ItemGnl.SETRANGE(ItemGnl."Journal Batch Name",'REQ');

                        IF ItemJnlLine.FIND('-') THEN BEGIN
                        REPEAT
                        //i:=0;
                        DocDimen.RESET;
                        DocDimen.SETRANGE(DocDimen."Table ID",38);
                        DocDimen.SETRANGE(DocDimen."Document Type",DocDimen."Document Type"::"Store Requisition");
                        DocDimen.SETRANGE(DocDimen."Document No.",ItemJnlLine."Document No.");
                        //DocDimen.SETRANGE(DocDimen."Line No.",RequisitionLine."Line No.");

                        IF DocDimen.FIND('-') THEN BEGIN
                        REPEAT

                        JLDim.INIT;
                        JLDim."Table ID":=83;
                        JLDim.VALIDATE("Table ID");
                        JLDim."Journal Template Name":='ITEM';
                        JLDim.VALIDATE("Journal Template Name");
                        JLDim."Journal Batch Name":='REQ';
                        JLDim.VALIDATE("Journal Batch Name");
                        JLDim."Journal Line No.":=ItemJnlLine."Line No.";
                        JLDim.VALIDATE("Journal Line No.");

                        JLDim."Allocation Line No.":=0;
                        JLDim.VALIDATE(JLDim."Allocation Line No.");

                        JLDim."Dimension Code":=DocDimen."Dimension Code";
                        JLDim.VALIDATE("Dimension Code");
                        JLDim."Dimension Value Code":=DocDimen."Dimension Value Code";
                        JLDim.VALIDATE("Dimension Value Code");
                        JLDim."New Dimension Value Code":='';
                        JLDim.VALIDATE(JLDim."New Dimension Value Code");
                        JLDim.INSERT(TRUE);
                        //JLDim.VALIDATE("Dimension Value Code");
                        //MESSAGE('%1',Linenumber);

                        //i:=i+1;
                        UNTIL DocDimen.NEXT=0;
                        END;

                        UNTIL ItemJnlLine.NEXT=0;
                        END;
                        */



                        //post journal.
                        ItemGnl.RESET;
                        ItemGnl.SETRANGE(ItemGnl."Journal Template Name",'ITEM');
                        ItemGnl.SETRANGE(ItemGnl."Journal Batch Name",'REQ');
                        //ItemGnl.SETRANGE(ItemGnl."Document No.","Requisition No.");
                        CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post",ItemGnl);


                        END ELSE BEGIN
                        //ERROR('YOU HAVE NOT SELECTED ANY LINE.PLEASE CHECK!!');
                        END;

                        //END;



                        "Taken By":='';
                        MODIFY;
                        RequisitionLine.RESET;
                        RequisitionLine.SETRANGE(RequisitionLine."Document No.","No.");
                        RequisitionLine.SETRANGE(RequisitionLine."Document Type","Document Type");
                        RequisitionLine.SETRANGE(RequisitionLine.Select,TRUE);
                        IF RequisitionLine.FIND('-') THEN BEGIN
                        REPEAT
                        RequisitionLine."Last Issued By":=USERID;
                        RequisitionLine."Last Issue date":=TODAY;
                        RequisitionLine."Last Issue Time":=TIME;
                        RequisitionLine."Quantity  issued":=RequisitionLine."Quantity  issued"+RequisitionLine."Quantity To  Issue";
                        RequisitionLine."Quantity To  Issue":=0;
                        RequisitionLine.Select:=FALSE;
                        IF  RequisitionLine."Quantity  issued"=RequisitionLine."Qty. Requested" THEN BEGIN
                        RequisitionLine."Fully Issued":=TRUE;
                        END;
                        RequisitionLine.MODIFY;
                        UNTIL RequisitionLine.NEXT=0;

                        END;


                        RequisitionLine.RESET;
                        RequisitionLine.SETRANGE(RequisitionLine."Document No.","No.");
                        RequisitionLine.SETRANGE(RequisitionLine."Document Type","Document Type");
                        RequisitionLine.SETRANGE(RequisitionLine."Fully Issued",FALSE);

                        IF RequisitionLine.COUNT>0 THEN BEGIN
                         //"Fully Issued":=TRUE;
                         //MODIFY;
                        END ELSE BEGIN
                        "Fully Issued":=TRUE;
                         MODIFY;

                        END;



                        END;


                        /*

                        Req.RESET;
                        Req.SETRANGE(Req."Requisition No.","Requisition No.");

                        REPORT.RUN(51061,TRUE,TRUE,Req);
                        END;

                        */
                    end;
                }
                separator(Action611)
                {
                }
            }
            group(Action19)
            {
                Caption = 'Print';
                Image = Print;
                action(Action82)
                {
                    Ellipsis = true;
                    Caption = '&Print';
                    Promoted = true;
                    Image = Print;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //DocPrint.PrintPurchHeader(Rec);
                        SETRANGE("No.","No.");
                        REPORT.RUN(50095,TRUE,TRUE,Rec)
                    end;
                }
            }
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        ChangeExchangeRate: Page "Change Exchange Rate";
        CopyPurchDoc: Report "Copy Purchase Document";
        MoveNegPurchLines: Report "Move Negative Purchase Lines";
        ReportPrint: Codeunit "Test Report-Print";
        DocPrint: Codeunit "Document-Print";
        UserMgt: Codeunit "User Setup Management";
        ArchiveManagement: Codeunit ArchiveManagement;
        JobQueueVisible: Boolean;
        PurchSetupRec: Record "Purchases & Payables Setup";
        ItemJnlTemplate: Record "Item Journal Template";
        ItemJnlBatch: Record "Item Journal Batch";
        ItemJnlLine: Record "Item Journal Line";
        StoreReqHeader: Record "Purchase Header";
        StoreReqLine: Record "Purchase Line";
        ItemGnl: Record "Item Journal Line";
        RequisitionLine: Record "Purchase Line";
        Linenumber: Integer;
        Req: Record "Purchase Header";
        Dim: Record "Dimension Set Entry";

    local procedure Post(PostingCodeunitID: Integer)
    begin
        SendToPosting(PostingCodeunitID);
        IF "Job Queue Status" = "Job Queue Status"::"Scheduled for Posting" THEN
          CurrPage.CLOSE;
        CurrPage.UPDATE(FALSE);
    end;

    local procedure ApproveCalcInvDisc()
    begin
        CurrPage.PurchLines.PAGE.ApproveCalcInvDisc;
    end;

    local procedure BuyfromVendorNoOnAfterValidate()
    begin
        IF GETFILTER("Buy-from Vendor No.") = xRec."Buy-from Vendor No." THEN
          IF "Buy-from Vendor No." <> xRec."Buy-from Vendor No." THEN
            SETRANGE("Buy-from Vendor No.");
        CurrPage.UPDATE;
    end;

    local procedure PurchaserCodeOnAfterValidate()
    begin
        CurrPage.PurchLines.PAGE.UpdateForm(TRUE);
    end;

    local procedure PaytoVendorNoOnAfterValidate()
    begin
        CurrPage.UPDATE;
    end;

    local procedure ShortcutDimension1CodeOnAfterV()
    begin
        CurrPage.PurchLines.PAGE.UpdateForm(TRUE);
    end;

    local procedure ShortcutDimension2CodeOnAfterV()
    begin
        CurrPage.PurchLines.PAGE.UpdateForm(TRUE);
    end;

    local procedure PricesIncludingVATOnAfterValid()
    begin
        CurrPage.UPDATE;
    end;

    local procedure CurrencyCodeOnAfterValidate()
    begin
        CurrPage.PurchLines.PAGE.UpdateForm(TRUE);
    end;

    local procedure Prepayment37OnAfterValidate()
    begin
        CurrPage.UPDATE;
    end;

    trigger OnOpenPage()
    begin
        IF UserMgt.GetPurchasesFilter <> '' THEN BEGIN
          FILTERGROUP(2);
          SETRANGE("Responsibility Center",UserMgt.GetPurchasesFilter);
          FILTERGROUP(0);
        END;
    end;

    trigger OnAfterGetRecord()
    begin
        JobQueueVisible := "Job Queue Status" = "Job Queue Status"::"Scheduled for Posting";
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Responsibility Center" := UserMgt.GetPurchasesFilter;
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        CurrPage.SAVERECORD;
        EXIT(ConfirmDeletion);
    end;
}
