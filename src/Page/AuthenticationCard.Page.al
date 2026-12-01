page 56052 "Authentication Card"
{
    SourceTable = "Authentication Device Applicat";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; "No.")
                {
                    Editable = false;
                }
                field("Applicant No."; "Applicant No.")
                {
                }
                field("Applicant Name"; "Applicant Name")
                {
                }
                field("Copyright Works"; "Copyright Works")
                {
                }
                field("Copyright Title"; "Copyright Title")
                {
                }
                field(Date; Date)
                {
                }
                field("Authentication Item"; "Authentication Item")
                {
                }
                field("Authentication Description"; "Authentication Description")
                {
                }
                field("Unit Price"; "Unit Price")
                {
                }
                field("Quantity Requested"; "Quantity Requested")
                {
                }
                field("Amount Due"; "Amount Due")
                {
                }
                field("Minimum Quantity"; "Minimum Quantity")
                {
                }
                field("Date Created"; "Date Created")
                {
                }
                field("Time Created"; "Time Created")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Captured by"; "Captured by")
                {
                }
                field(Created; Created)
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action30)
            {
                Caption = 'Function';
                group(Approvals)
                {
                    Caption = '-';
                }
                action("Send Approval Request")
                {
                    Caption = 'Send Approval Request';
                    Promoted = true;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        Text001: Label 'This request is already pending approval';
                    begin
                    end;
                }
                action("Approval Request Entries")
                {
                    Caption = 'Approvals';
                    Promoted = true;
                    Image = Approval;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                    begin
                    end;
                }
                action("Approved Request Entries")
                {
                    RunObject = page "Approval Entries";
                    RunPageLink = "Document No." = field("No.");
                    Promoted = true;
                    Image = approval;
                    PromotedCategory = Category4;
                }
                action("Cancel Approval Request")
                {
                    Caption = 'Cancel Approval Request';
                    Promoted = true;
                    Image = Cancel;
                    PromotedCategory = Category4;
                }
                separator(Action24)
                {
                    Caption = '       -';
                }
                action(SUMBIT)
                {
                    Caption = 'SUBMIT';
                    Promoted = true;
                    Visible = true;
                    Image = Customer;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        SalesOrder.RESET;
                        SalesOrder.SETRANGE("Bill-to Customer No.","Applicant No.");
                        SalesOrder.SETRANGE("External Document No.","No.");
                        IF SalesOrder.FIND('-') THEN BEGIN
                          ERROR('The Sales Order has already been created.');

                        END ELSE BEGIN

                        SalesOrder.INIT;
                        SalesOrder."Document Type":=SalesOrder."Document Type"::Order;
                        SalesOrder."No.":='';
                        SalesOrder.VALIDATE(SalesOrder."Sell-to Customer No.","Applicant No.");
                        SalesOrder."Document Date":=Date;
                        SalesOrder."Order Date":=Date;
                        SalesOrder."Posting Date":=Date;
                        SalesOrder."External Document No.":="No.";
                        SalesOrder.Type:=SalesOrder.Type::"Authentication Device";
                        SalesOrder.INSERT(TRUE);

                        SalesLine.INIT;
                        SalesLine."Document Type":=SalesLine."Document Type"::Order;
                        SalesLine."Document No.":=SalesOrder."No.";
                        SalesLine.Type:=SalesLine.Type::Item;
                        SalesLine.VALIDATE(SalesLine."No.","Authentication Item");
                        SalesLine.VALIDATE(SalesLine.Quantity,"Minimum Quantity");
                        SalesLine.VALIDATE(SalesLine."Unit Price","Unit Price");
                        SalesLine.INSERT(TRUE);

                        Created:=TRUE;
                        MODIFY;
                        END;
                    end;
                }
                action(Action22)
                {
                    RunObject = page "Default Dimensions";
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    RunPageLink = "No." = field("No.");
                    Image = Dimensions;
                }
            }
            group(Action21)
            {
                Caption = 'Print';
                Image = Print;
                action(Action20)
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
                        REPORT.RUN(58001,TRUE,TRUE,Rec)
                    end;
                }
            }
        }
    }

    var
        SalesOrder: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Cust: Record Customer;
}
