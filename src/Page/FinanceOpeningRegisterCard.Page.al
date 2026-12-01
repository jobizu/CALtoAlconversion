page 75273 "Finance Opening Register Card"
{
    SourceTable = "Bid Opening Register";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(Code; Code)
                {
                }
                field("IFS Code"; "IFS Code")
                {
                }
                field(Description; Description)
                {
                }
                field("Primary Region"; "Primary Region")
                {
                }
                field("Bid Envelop Type"; "Bid Envelop Type")
                {
                }
                field("Tender Name"; "Tender Name")
                {
                }
                field("Appointed Bid Opening Com"; "Appointed Bid Opening Com")
                {
                    Caption = 'Tender Opening Committee Code';
                }
                field("Bid Opening Date"; "Bid Opening Date")
                {
                }
                field("Bid Opening Start Time"; "Bid Opening Start Time")
                {
                }
                field("Bid Opening End Date"; "Bid Opening End Date")
                {
                }
                field("Bid Opening End Time"; "Bid Opening End Time")
                {
                }
                field("Bid Opening Venue"; "Bid Opening Venue")
                {
                }
                field("Opening Person 1"; "Opening Person 1")
                {
                }
                field("Opening Person 2"; "Opening Person 2")
                {
                }
                field("Opening Person 3"; "Opening Person 3")
                {
                }
                field("Opening Person 4"; "Opening Person 4")
                {
                }
                field("Pre-bid Purchaser Code"; "Pre-bid Purchaser Code")
                {
                    Caption = 'Lead Procurement Officer';
                }
                field("Tender Evaluation Deadline"; "Tender Evaluation Deadline")
                {
                }
                field("No. of Intention To Bid Vendor"; "No. of Intention To Bid Vendor")
                {
                }
                field("No. of Submitted Bids"; "No. of Submitted Bids")
                {
                }
                field("Required Bid Security Amount"; "Required Bid Security Amount")
                {
                }
                field("Document Status"; "Document Status")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Created Date"; "Created Date")
                {
                }
                field("Created Time"; "Created Time")
                {
                }
            }
            part(Control28; "Bid Opening Register Line")
            {
                SubPageLink = Code = field(Code);
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action30)
            {
                action("Attendance Register")
                {
                    RunObject = page "Bid Opening Bidder Attendance";
                    RunPageLink = Code = field(upperlimit(Code)), "IFS Code" = field("IFS Code");
                    Promoted = true;
                    Image = AllocatedCapacity;
                    PromotedCategory = Category4;
                }
                action("Bid Opening Tender Committee")
                {
                    RunObject = page "Bid Opening Tender Committee";
                    RunPageLink = "Document No." = field(Code);
                    Promoted = true;
                    Image = TeamSales;
                    PromotedCategory = Category4;
                }
                action("Tender Opening Summary")
                {
                    RunObject = page "Tender Opening Summary Note";
                    RunPageLink = "Register ID" = field(Code);
                    Promoted = true;
                    Image = WIPEntries;
                    PromotedCategory = Process;
                }
                action(Print)
                {
                    Promoted = true;
                    Image = PrintAttachment;
                    PromotedCategory = Report;

                    trigger OnAction()
                    begin
                        RESET;
                        SETRANGE(Code,Code);
                        REPORT.RUN(70040,TRUE,TRUE,Rec);
                    end;
                }
                action(Post)
                {
                    Promoted = true;
                    Image = PostDocument;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        Procurement.PostBidOpeningRegister(Rec)
                    end;
                }
                action("Unseal Bid")
                {
                    Promoted = true;
                    Image = OpenWorksheet;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        Procurement.UnsealFinancialBid(Rec);
                    end;
                }
                action("Send Bid Opening Codes")
                {
                    Caption = 'Send Bid Opening Codes';
                    Promoted = true;
                    Image = OpenJournal;

                    trigger OnAction()
                    begin
                        Procurement.FnSendSecretCodeOnIFSBidOpening(Rec)
                    end;
                }
            }
        }
    }

    var
        Procurement: Codeunit "Procurement Processing";

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Type:=Type::Finance
    end;
}
