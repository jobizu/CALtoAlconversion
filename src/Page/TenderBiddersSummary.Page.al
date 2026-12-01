page 70029 "Tender Bidders Summary"
{
    SourceTable = Bidders;
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field(Name; Name)
                {
                }
                field("Tender Amount"; "Tender Amount")
                {
                    Caption = ' Amount';
                }
                field("Bid Security Amount"; "Bid Security Amount")
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1000000028)
            {
                Caption = 'Bidders';
                action(Action1000000029)
                {
                    RunObject = page "Bidder Mandatory Requirements";
                    Caption = 'Mandatory Requirements -Compliance';
                    RunPageLink = "Tender No" = field("Ref No."), "Company Name" = field(Name);

                    trigger OnAction()
                    begin
                        MandatoryReq.RESET;
                        MandatoryReq.SETRANGE(MandatoryReq."Tender No","Ref No.");
                        IF MandatoryReq.FIND('-') THEN
                        REPEAT
                          BidderMandatory."Tender No":="Ref No.";
                          BidderMandatory."Company Name":=Name;
                          BidderMandatory.Specification:=MandatoryReq.Specification;
                          IF NOT BidderMandatory.GET(BidderMandatory."Tender No",BidderMandatory."Company Name",BidderMandatory.Specification)
                          THEN
                          BidderMandatory.INSERT;

                        UNTIL MandatoryReq.NEXT=0;
                    end;
                }
                action(Action1000000014)
                {
                    RunObject = page "Tender Bids";
                    Caption = 'Bids';
                    RunPageLink = "Requisition No" = field("Ref No."), "Bidder Name" = field(Name);

                    trigger OnAction()
                    begin
                        ProcurementLines.RESET;
                        ProcurementLines.SETRANGE(ProcurementLines."Requisition No","Ref No.");
                        IF ProcurementLines.FIND('-') THEN
                        REPEAT
                          TenderBids."Requisition No":="Ref No.";
                          TenderBids."Bidder Name":=Name;
                          TenderBids."Bidder Email":="E-mail";
                          TenderBids.Type:=ProcurementLines.Type;
                          TenderBids.No:=ProcurementLines.No;
                          TenderBids.Description:=ProcurementLines.Description;
                          IF NOT TenderBids.GET(TenderBids."Requisition No",TenderBids."Bidder Name",TenderBids."Bidder Email") THEN
                          TenderBids.INSERT;
                        UNTIL ProcurementLines.NEXT=0;
                    end;
                }
            }
        }
    }

    var
        MandatoryReq: Record "Tender Mandatory Requirements";
        BidderMandatory: Record "Bidder Mandatory Requirements";
        TenderBids: Record "Tender Bids";
        ProcurementLines: Record "Procurement Request Lines";
}
