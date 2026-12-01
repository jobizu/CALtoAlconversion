page 70036 Tender
{
    SourceTable = "Procurement Request";
    SourceTableView = where("Process Type" = const(Tender));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(Control1000000000)
            {
                Caption = 'General';
                field(No; No)
                {
                }
                field(Title; Title)
                {
                }
                field("Requisition No"; "Requisition No")
                {
                }
                field("Procurement Plan No"; "Procurement Plan No")
                {
                }
                field("Tender Type"; "Tender Type")
                {
                }
                field("Document No"; "Document No")
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("User ID"; "User ID")
                {
                }
                field("Procurement Method"; "Procurement Method")
                {
                    Visible = false;
                }
                field("Supplier Category"; "Supplier Category")
                {
                }
                field("Issued Date"; "Issued Date")
                {
                }
                field("Validity Period"; "Validity Period")
                {
                }
                field("Tender Closing Date"; "Tender Closing Date")
                {
                }
                field("Tender Opening Date"; "Tender Opening Date")
                {
                }
                field("Extended Date"; "Extended Date")
                {
                }
                field("Tender Status"; "Tender Status")
                {
                }
                field("No of Tender Documents"; "No of Tender Documents")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Tender Amount"; "Tender Amount")
                {
                }
            }
            part(Control1000000019; "Procurement Request Lines")
            {
                SubPageLink = "Requisition No" = field(No);
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1000000016)
            {
                Caption = 'Tender';
                action(Action1000000029)
                {
                    RunObject = page "Tender Mandatory Requirements";
                    Caption = 'Mandatory Requirements';
                    RunPageLink = "Tender No" = field(No);
                }
                action(Action1000000018)
                {
                    RunObject = page "Tender Specifications";
                    Caption = 'Technical Specifications';
                    RunPageLink = "Requisition No" = field(No);
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action1000000028)
                {
                    Caption = 'Close Tender';

                    trigger OnAction()
                    begin
                        Closed:=TRUE;
                        MODIFY;
                    end;
                }
                action(Action1000000017)
                {
                    RunObject = page Bidders;
                    Caption = 'Bidders';
                    RunPageLink = "Ref No." = field(No);
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action1000000024)
                {
                    RunObject = page "Tender Bidders Summary";
                    Caption = 'Tender Opening Summary';
                    RunPageLink = "Ref No." = field(No);
                }
                action("<Send Approval Request>")
                {
                    RunObject = page Bidders;
                    Caption = 'Send Approval Request';
                    RunPageLink = "Ref No." = field(No);
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ApprovalMgt: Codeunit "Approvals Mgmt.";
                    begin
                        //ApprovalMgt.SendProcApprovalRequest(Rec);
                    end;
                }
                action("<Page Supplier Selection>")
                {
                    RunObject = page "Tender Supplier";
                    Caption = 'Supplier Selection';
                    RunPageView = sorting("Reference No.", "Supplier No");
                    RunPageLink = "Reference No." = field(No);
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action1000000027)
                {
                    Caption = 'Cost Comparison Sheet';

                    trigger OnAction()
                    begin
                        TenderBids.RESET;
                        TenderBids.SETFILTER(TenderBids."Requisition No",No);
                        REPORT.RUN(70003,TRUE,TRUE,TenderBids);
                    end;
                }
            }
        }
    }

    var
        TenderBids: Record "Tender Bids";

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Process Type":="Process Type"::Tender;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        "Process Type":="Process Type"::Tender;
    end;
}
