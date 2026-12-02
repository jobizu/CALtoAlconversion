page 50078 "Posted Store Requisition"
{
    Editable = true;
    Caption = 'Approved Store Requisition';
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "Purchase Header";
    SourceTableView = where("Document Type" = filter("Store Requisition"), Status = const(Released), Replenishment = const(false), "Fully Issued" = const(true));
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
                    Visible = false;
                }
                field("Order Date"; "Order Date")
                {
                    Caption = 'Request Date';
                    Visible = false;
                }
                field(Description; Description)
                {
                }
                field("Requisition Type"; "Requisition Type")
                {
                    Editable = true;
                }
                field("Currency Code"; "Currency Code")
                {
                    Visible = false;
                }
                field(Status; Status)
                {
                    Visible = true;
                    Editable = false;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Editable = true;

                    trigger OnValidate()
                    begin
                        ShortcutDimension2CodeOnAfterV;
                    end;
                }
                field("Department Name"; "Department Name")
                {
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Visible = false;
                }
                field("Project Name"; "Project Name")
                {
                    Caption = 'Program Name';
                    Visible = false;
                }
                field("Shortcut Dimension 3 Code"; "Shortcut Dimension 3 Code")
                {
                    Visible = false;
                }
                field("Unit  Name"; "Unit  Name")
                {
                    Caption = 'Section Name';
                    Visible = false;
                }
                field("Requisition Amount"; "Requisition Amount")
                {
                    Visible = false;
                    Style = Favorable;
                    StyleExpr = TRUE;
                }
                field("No. of Archived Versions"; "No. of Archived Versions")
                {
                    Importance = Additional;
                    Visible = false;
                }
            }
            part(PurchLines; "Posted SR Subform")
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
                action(Action22)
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
                        ApprovalEntries.SetRecordFilters(DATABASE::"Purchase Header","Approval Document Type"::"Store Requisition","No.");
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
                action(Action1000000018)
                {
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Dimensions;

                    trigger OnAction()
                    begin
                        ShowDocDim;
                        CurrPage.SAVERECORD;
                    end;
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
                    Visible = false;
                    PromotedIsBig = true;
                    Image = PostOrder;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //Post(CODEUNIT::"Purch.-Post (Yes/No)");


                        IF CONFIRM('Are you sure you would like to issue this requisition?',FALSE)=TRUE THEN BEGIN

                        IF "Requisition Type"="Requisition Type"::"Stock Replenishment"  THEN
                        ERROR('YOU CANNOT ISSUE A STOCK REPLENISHMENT IR.PLEASE CHECK!!');



                        IF "Requisition Type"="Requisition Type"::Project  THEN BEGIN
                        //TESTFIELD("Taken By");
                        TESTFIELD("Posting Date");
                        //if


                        JobJnlLine.RESET;
                        JobJnlLine.SETRANGE(JobJnlLine."Journal Template Name",'JOB');
                        JobJnlLine.SETRANGE(JobJnlLine."Journal Batch Name",'SREQ');
                        JobJnlLine.DELETEALL(TRUE);

                        JobJnlLine.RESET;
                        JobJnlLine.SETRANGE(JobJnlLine."Journal Template Name",'JOB');
                        JobJnlLine.SETRANGE(JobJnlLine."Journal Batch Name",'SREQ');
                        IF JobJnlLine.FINDLAST THEN
                        Linenumber:=ItemGnl."Line No."
                        ELSE
                        Linenumber:=10000;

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
                        ERROR('YOU CANNOT ISSUE ZERO QUANTITIES.PLEASE CHECK!!');


                        JobJnlLine.INIT;

                        JobJnlLine."Journal Template Name":='JOB';
                        JobJnlLine."Journal Batch Name":='SREQ';
                        JobJnlLine."Line No.":=Linenumber;
                        //ItemGnl."Quantity Requested":=RequisitionLine.Quantity;
                        //ItemGnl."Posting Date":=020107D;
                        //ItemGnl."Posting Date":=RequisitionLine."Order Date";
                        JobJnlLine."Posting Date":="Posting Date";
                        JobJnlLine.VALIDATE(JobJnlLine."Posting Date");
                        JobJnlLine."Document No.":="No.";
                        JobJnlLine.VALIDATE("Document No.");
                        JobJnlLine."Job No.":=RequisitionLine."Job No.";
                        JobJnlLine.VALIDATE(JobJnlLine."Job No.");
                        JobJnlLine."Job Task No.":=RequisitionLine."Job Task No.";
                        JobJnlLine.VALIDATE(JobJnlLine."Job Task No.");
                        JobJnlLine.Type:=JobJnlLine.Type::Item;
                        JobJnlLine.VALIDATE(JobJnlLine.Type);
                        JobJnlLine."No.":=RequisitionLine."No.";
                        JobJnlLine.VALIDATE(JobJnlLine."No.");
                        JobJnlLine.Description:=RequisitionLine.Description;

                        JobJnlLine."Location Code":=RequisitionLine."Location Code";
                        JobJnlLine.VALIDATE(JobJnlLine."Location Code");
                        JobJnlLine.Quantity:=RequisitionLine."Quantity To  Issue";
                        JobJnlLine.VALIDATE(JobJnlLine.Quantity);
                        JobJnlLine."Unit of Measure Code":=RequisitionLine."Unit of Measure Code";

                        JobJnlLine.VALIDATE(JobJnlLine."Unit of Measure Code");
                        JobJnlLine."Unit Cost":=RequisitionLine."Direct Unit Cost";
                        JobJnlLine."Total Cost":=RequisitionLine."Line Amount";
                        //MESSAGE('%1',RequisitionLine."Dimension Set ID");
                        //JobJnlLine."Dimension Set ID":=RequisitionLine."Dimension Set ID";
                        //JobJnlLine.VALIDATE(JobJnlLine."Dimension Set ID");
                        JobJnlLine.INSERT(TRUE);

                        JobJnlLine."Dimension Set ID":=RequisitionLine."Dimension Set ID";
                        //JobJnlLine.VALIDATE(JobJnlLine."Dimension Set ID");
                        JobJnlLine.MODIFY(TRUE);
                        /*,
                        //ItemGnl."Entry Type":=ItemGnl."Entry Type"::"Negative Adjmt.";
                        ItemGnl."Item No.":=RequisitionLine."No.";
                        ItemGnl.VALIDATE("Item No.");
                        ItemGnl.Description:=RequisitionLine.Description;
                        ItemGnl."Job No.":=RequisitionLine."Job No.";
                        ItemGnl."Location Code":=RequisitionLine."Location Code";
                        ItemGnl.VALIDATE(ItemGnl."Job No.");
                        ItemGnl."Job Task No.":=RequisitionLine."Job Task No.";
                        ItemGnl.VALIDATE(ItemGnl."Job Task No.");

                        ItemGnl.Quantity:=RequisitionLine."Quantity To  Issue";
                        ItemGnl.VALIDATE(Quantity);
                        ItemGnl."Unit of Measure Code":=RequisitionLine."Unit of Measure Code";
                        ItemGnl.VALIDATE("Unit of Measure Code");

                        //ItemGnl."ISBN No.":="Taken By";
                          //Ushindi.....
                            ItemGnl."Gen. Bus. Posting Group":=RequisitionLine."Gen. Bus. Posting Group";
                            ItemGnl."External Document No.":= RequisitionLine."IR Line Reference";
                          //Ushindi

                        ItemGnl."Line No.":=Linenumber;
                        //MESSAGE('%1',RequisitionLine."Dimension Set ID");
                        ItemGnl.CopyDim(RequisitionLine."Dimension Set ID");
                        //ItemGnl."Dimension Set ID":=RequisitionLine."Dimension Set ID";
                        //ItemGnl."Dimension Set ID":= DimMgt.GetDimensionSetID(RequisitionLine."Dimension Set ID");

                        //ItemGnl.VALIDATE(ItemGnl."Dimension Set ID");

                        ItemGnl.INSERT(TRUE);
                        */

                        Linenumber:=Linenumber+10000;
                        UNTIL RequisitionLine.NEXT=0;


                        //post journal.
                        JobJnlLine.RESET;
                        JobJnlLine.SETRANGE(JobJnlLine."Journal Template Name",'JOB');
                        JobJnlLine.SETRANGE(JobJnlLine."Journal Batch Name",'SREQ');
                        //ItemGnl.SETRANGE(ItemGnl."Document No.","Requisition No.");
                        CODEUNIT.RUN(CODEUNIT::"Job Jnl.-Post",JobJnlLine);



                        //END ELSE BEGIN
                        //ERROR('YOU HAVE NOT SELECTED ANY LINE.PLEASE CHECK!!');
                        END;


                          END ELSE BEGIN

                        //TESTFIELD("Taken By");
                        TESTFIELD("Posting Date");
                        //if
                        ItemGnl.RESET;
                        ItemGnl.SETRANGE(ItemGnl."Journal Template Name",'ITEM');
                        ItemGnl.SETRANGE(ItemGnl."Journal Batch Name",'REQ');
                        ItemGnl.DELETEALL(TRUE);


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
                        MESSAGE('RERE');
                        MESSAGE("No.");

                        IF RequisitionLine."Quantity To  Issue"=0 THEN
                        ERROR('YOU CANNOT ISSUE ZERO QUANTITIES.PLEASE CHECK!!');

                        ItemGnl.INIT;

                        ItemGnl."Journal Template Name":='ITEM';
                        ItemGnl."Journal Batch Name":='REQ';
                        ItemGnl."Document No.":="No.";
                        //ItemGnl."Quantity Requested":=RequisitionLine.Quantity;
                        //ItemGnl."Posting Date":=020107D;
                        //ItemGnl."Posting Date":=RequisitionLine."Order Date";
                        ItemGnl."Posting Date":="Posting Date";
                        ItemGnl."Entry Type":=ItemGnl."Entry Type"::"Negative Adjmt.";
                        ItemGnl."Item No.":=RequisitionLine."No.";
                        ItemGnl.VALIDATE("Item No.");
                        ItemGnl.Description:=RequisitionLine.Description;
                        ItemGnl."Job No.":=RequisitionLine."Job No.";
                        ItemGnl."Location Code":=RequisitionLine."Location Code";
                        ItemGnl.VALIDATE(ItemGnl."Job No.");
                        ItemGnl."Job Task No.":=RequisitionLine."Job Task No.";
                        ItemGnl.VALIDATE(ItemGnl."Job Task No.");

                        ItemGnl.Quantity:=RequisitionLine."Quantity To  Issue";
                        ItemGnl.VALIDATE(Quantity);
                        ItemGnl."Unit of Measure Code":=RequisitionLine."Unit of Measure Code";
                        ItemGnl.VALIDATE("Unit of Measure Code");

                        //ItemGnl."ISBN No.":="Taken By";
                          //Ushindi.....
                            ItemGnl."Gen. Bus. Posting Group":=RequisitionLine."Gen. Bus. Posting Group";
                            ItemGnl."External Document No.":= RequisitionLine."IR Line Reference";
                          //Ushindi

                        ItemGnl."Line No.":=Linenumber;
                        //MESSAGE('%1',RequisitionLine."Dimension Set ID");
                        ItemGnl.CopyDim(RequisitionLine."Dimension Set ID");
                        //ItemGnl."Dimension Set ID":=RequisitionLine."Dimension Set ID";
                        //ItemGnl."Dimension Set ID":= DimMgt.GetDimensionSetID(RequisitionLine."Dimension Set ID");

                        //ItemGnl.VALIDATE(ItemGnl."Dimension Set ID");

                        ItemGnl.INSERT(TRUE);


                        Linenumber:=Linenumber+10000;
                        UNTIL RequisitionLine.NEXT=0;






                        //post journal.
                        ItemGnl.RESET;
                        ItemGnl.SETRANGE(ItemGnl."Journal Template Name",'ITEM');
                        ItemGnl.SETRANGE(ItemGnl."Journal Batch Name",'REQ');
                        //ItemGnl.SETRANGE(ItemGnl."Document No.","Requisition No.");
                        CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post",ItemGnl);



                        END ELSE BEGIN
                        //ERROR('YOU HAVE NOT SELECTED ANY LINE.PLEASE CHECK!!');
                        END;

                        END;

                        /*
                        FIND('=');

                        "Store keeper":=USERID;
                        "Issue Date":=TODAY;

                        "Issued?":=TRUE;
                        MODIFY;

                        RequisitionLine.RESET;
                        RequisitionLine.SETRANGE(RequisitionLine."Requistion No.","Requisition No.");
                        IF RequisitionLine.FIND('-') THEN BEGIN
                        REPEAT
                        RequisitionLine.Issued:=TRUE;
                        RequisitionLine.MODIFY;
                        UNTIL RequisitionLine.NEXT=0;
                        END;
                        */





                        /*

                        ItemGnl.RESET;
                        ItemGnl.SETRANGE(ItemGnl."Journal Template Name",'ITEM');
                        ItemGnl.SETRANGE(ItemGnl."Journal Batch Name",'REQ');
                        //ItemGnl.SETRANGE(ItemGnl."Document No.","Requisition No.");
                        IF ItemGnl.FIND('-') THEN
                        EXIT;

                        */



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
                        REPORT.RUN(70009,TRUE,TRUE,Rec);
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
        DimMgt: Codeunit DimensionManagement;
        JobJnlBatch: Record "Job Journal Template";
        JobJnlLine: Record "Job Journal Line";
        AvailableBudget: Decimal;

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
