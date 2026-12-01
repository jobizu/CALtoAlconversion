page 70111 "Disposal Header"
{
    SourceTable = "Disposal Header";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(No; No)
                {
                    Editable = false;
                }
                field(Title; Title)
                {
                    Editable = EditableVar;
                }
                field(Date; Date)
                {
                    Editable = EditableVar;
                }
                field("Closing Date"; "Closing Date")
                {
                    Editable = EditableVar;
                }
                field("Disposal Plan"; "Disposal Plan")
                {
                }
                field(Status; Status)
                {
                    Editable = true;
                }
                field("Reason For Disposal"; "Reason For Disposal")
                {
                    Visible = false;
                    Editable = EditableVar;
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    Editable = EditableVar;
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                    Editable = EditableVar;
                }
                field("Select Customer"; "Select Customer")
                {
                    Visible = biddersvisible;
                }
                field("Customer Name"; "Customer Name")
                {
                    Visible = biddersvisible;
                    Editable = false;
                }
            }
            part(Control11; "Disposal Sub Page")
            {
                SubPageLink = "Document No." = field(No);
                Editable = EditableVar;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action13)
            {
                action(Bidders)
                {
                    RunObject = page "Disposal Bidders";
                    RunPageLink = "Disposal No." = field(No);
                    Promoted = true;
                    Enabled = biddersvisible;
                    PromotedIsBig = true;
                    Image = Vendor;

                    trigger OnAction()
                    begin
                        /*
                        DisposalBidders.RESET;
                        DisposalBidders.SETRANGE("Disposal No.",No);
                        IF DisposalBidders.FINDFIRST THEN

                        DisposalLines.RESET;
                        DisposalLines.SETRANGE("Document No.",No);
                        IF DisposalLines.FINDSET THEN
                          BEGIN
                            REPEAT
                              DisposalBidsPerLine1.INIT;
                              DisposalBidsPerLine1."Document No.":=DisposalLines."Document No.";
                              DisposalBidsPerLine1."Disposal No":=DisposalLines."Document No.";
                              DisposalBidsPerLine1.Type:=DisposalBidsPerLine1.Type::"Fixed Asset";
                              DisposalBidsPerLine1.No:=DisposalLines."Fixed Asset No.";
                              DisposalBidsPerLine1.Description:=DisposalLines."FA Name";
                              DisposalBidsPerLine1.Quantity:=1;
                              DisposalBidsPerLine1.Customer:=DisposalBidders.Name;
                              DisposalBidsPerLine1.INSERT;
                              UNTIL DisposalLines.NEXT=0;

                            END;
                            */
                    end;
                }
                action("Send Approval Request")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = SendApprovalRequest;

                    trigger OnAction()
                    begin
                        //IF ApprovalsMgmt.CheckDisposalRequestApprovalPossible(Rec) THEN
                        TESTFIELD(Status,Status::Open);
                        //  ApprovalsMgmt.OnSendDisposalRequestDocForApproval(Rec);
                    end;
                }
                action("Cancel Approval Request")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = CancelApprovalRequest;

                    trigger OnAction()
                    begin
                        TESTFIELD(Status,Status::"Pending Approval");
                        //IF ApprovalsMgmt.CheckDisposalRequestApprovalPossible(Rec) THEN
                          //ApprovalsMgmt.OnCancelDisposalRequestApprovalRequest(Rec);
                    end;
                }
                action("Create Sales Order")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = SalesInvoice;

                    trigger OnAction()
                    begin
                        TESTFIELD("Select Customer");
                        TESTFIELD("Sales Order Created",FALSE);
                        DisposalBidders.RESET;
                        DisposalBidders.SETRANGE("Disposal No.",No);
                        IF DisposalBidders.FIND('-') THEN
                              BEGIN
                               REPEAT
                                  DisposalBidders.TESTFIELD(Name);
                                  DisposalBidders.TESTFIELD("Email Address");
                                  DisposalBidders.TESTFIELD(Amount);
                                  DisposalBidders.TESTFIELD("Phone No.");
                                  DisposalBidders.TESTFIELD("Contact Person");
                                  DisposalBidders.TESTFIELD("Physical Addess");
                               UNTIL DisposalBidders.NEXT=0;
                              END;
                        DisposalBidders.RESET;
                        DisposalBidders.SETRANGE("Disposal No.",No);
                        DisposalBidders.SETRANGE(Award,TRUE);
                        IF NOT DisposalBidders.FINDFIRST THEN
                          BEGIN
                            ERROR('You must award the disposal to atleast one bidder');
                            END;

                        SalesSetup.GET;
                        SalesSetup.TESTFIELD("Posted Shipment Nos.");
                        SalesSetup.TESTFIELD("Posted Invoice Nos.");
                        Rec.RESET;
                        IF Rec.GET(No) THEN
                          BEGIN
                          SalesHeader.RESET;
                          SalesHeader.INIT;
                          SalesHeader."Document Type":=SalesHeader."Document Type"::Order;
                          SalesHeader.VALIDATE("Document Type");
                          SalesHeader."No.":=NoMgt.GetNextNo(SalesSetup."Order Nos.", TODAY);
                          SalesHeader."Document Type":=SalesHeader."Document Type"::Order;
                          SalesHeader."Sell-to Customer No.":=Rec."Select Customer";
                          SalesHeader.VALIDATE("Sell-to Customer No.");
                          SalesHeader."Assigned User ID":=USERID;
                          //SalesHeader.//"Customer Category":=SalesHeader."Customer Category"::Organization;
                          SalesHeader."Posting No. Series":=SalesSetup."Posted Invoice Nos.";

                          SalesHeader."Shipping No. Series":=SalesSetup."Posted Shipment Nos.";
                             IF UserSetup.GET(USERID) THEN
                             BEGIN
                                 SalesHeader."Shortcut Dimension 1 Code":=UserSetup."Global Dimension 1 Code";
                                 SalesHeader."Shortcut Dimension 2 Code":=UserSetup."Shortcut Dimension 2 Code";

                              END;
                          SalesHeader.INSERT;
                          END;

                         DisposalLines.RESET;
                         DisposalLines.SETRANGE("Document No.",Rec.No);
                         IF DisposalLines.FINDSET THEN
                           BEGIN
                             REPEAT
                             "LineNo.":="LineNo."+1;
                             /*FnCreateSalesline(SalesHeader."Document Type",
                                               "LineNo.",DisposalLines."Fixed Asset/Item No."
                                               ,1,1,SalesHeader."No.");*/
                                               //ERROR('%1',SalesHeader."Document Type");
                                               FnCreateSaleslineNew(DisposalLines,"LineNo.",SalesHeader."No.");
                              UNTIL DisposalLines.NEXT=0;
                            END;
                        Rec."Sales Order Created":=TRUE;
                        MODIFY;
                        MESSAGE('Sales Order No. %1 has been created',SalesHeader."No.");
                        CurrPage.CLOSE;
                    end;
                }
            }
        }
    }

    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        DisposalLines: Record "Disposal Lines";
        DisposalBidsPerLine1: Record "Disposal Bids Per Line 1";
        DisposalBidders: Record "Disposal Bidders";
        biddersvisible: Boolean;
        EditableVar: Boolean;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        NoMgt: Codeunit "No. Series";
        SalesSetup: Record "Sales & Receivables Setup";
        "LineNo.": Integer;
        UserSetup: Record "User Setup";

    local procedure Approvededit()
    begin
        EditableVar:=FALSE;
        IF Status=Status::Open THEN
          EditableVar:=TRUE;
    end;

    procedure FnCreateSalesline(Type: Option; "Lineno.": Integer; No1: Code[20]; Quantityl: Integer; "Unit price": Decimal; "DocumentNo.": Code[20])
    var
        SalesLine: Record "Sales Line";
        FADeBook: Record "FA Depreciation Book";
        UserSetup: Record "User Setup";
    begin
        WITH SalesLine DO
          BEGIN
          INIT;
          "Document Type":="Document Type"::Order;
          "Document No.":="DocumentNo.";
           "Line No.":="Lineno."+1;

           Type:=Type::"Fixed Asset";
           "No.":=No1;
           FADeBook.RESET;
           FADeBook.SETRANGE("FA No.","No.");
           IF FADeBook.FINDSET THEN
              FADeBook.CALCFIELDS("Book Value");
              VALIDATE("No.");
           Quantity:=Quantityl;
           VALIDATE(Quantity);
           "Unit Price":=FADeBook."Book Value";
           VALIDATE("Unit Price");
              IF UserSetup.GET(USERID) THEN
             BEGIN
                "Shortcut Dimension 1 Code":=UserSetup."Shortcut Dimension 2 Code";
                "Shortcut Dimension 2 Code":=UserSetup."Shortcut Dimension 3 Code";
                 VALIDATE("Shortcut Dimension 1 Code");
                 VALIDATE("Shortcut Dimension 2 Code");
              END;
          INSERT;
          END;
    end;

    procedure FnCreateSaleslineNew(DisposalLine: Record "Disposal Lines"; "Lineno.": Integer; "DocumentNo.": Code[20])
    var
        SalesLine: Record "Sales Line";
        FADeBook: Record "FA Depreciation Book";
        UserSetup: Record "User Setup";
    begin
        WITH SalesLine DO
          BEGIN
          INIT;
          "Document Type":="Document Type"::Order;
          "Document No.":="DocumentNo.";
           "Line No.":="Lineno."+1;
           IF DisposalLine.Type=DisposalLine.Type::"Fixed Asset" THEN
             Type:=Type::"Fixed Asset"
           ELSE
             Type:=Type::Item;
           "No.":=DisposalLine."Fixed Asset/Item No.";
           IF Type=Type::"Fixed Asset" THEN BEGIN
           FADeBook.RESET;
           FADeBook.SETRANGE("FA No.","No.");
           IF FADeBook.FINDSET THEN
              FADeBook.CALCFIELDS("Book Value");
           END;
              VALIDATE("No.");
           Quantity:=DisposalLine.Quantity;
           VALIDATE(Quantity);
           "Unit Price":=DisposalLine."Estimated current value";
           VALIDATE("Unit Price");
              IF UserSetup.GET(USERID) THEN
             BEGIN
                "Shortcut Dimension 1 Code":=UserSetup."Shortcut Dimension 2 Code";
                "Shortcut Dimension 2 Code":=UserSetup."Shortcut Dimension 3 Code";
                 VALIDATE("Shortcut Dimension 1 Code");
                 VALIDATE("Shortcut Dimension 2 Code");
              END;
          INSERT;
          END;
    end;

    trigger OnOpenPage()
    begin
        biddersvisible:=FALSE;
        IF Status=Status::Approved THEN
           biddersvisible:=TRUE;
        Approvededit();
    end;

    trigger OnAfterGetRecord()
    begin
        biddersvisible:=FALSE;
        IF Status=Status::Approved THEN
           biddersvisible:=TRUE;
        Approvededit();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        biddersvisible:=FALSE;
        IF Status=Status::Approved THEN
           biddersvisible:=TRUE;
        Approvededit();
    end;
}
