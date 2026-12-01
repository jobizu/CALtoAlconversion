page 70054 "Contract Milestones"
{
    SourceTable = "Contract Milestones";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Milestone No"; "Milestone No")
                {
                }
                field("Milestone Description"; "Milestone Description")
                {
                }
                field(Status; Status)
                {
                }
                field("Date of Approval"; "Date of Approval")
                {
                }
                field("Approved By"; "Approved By")
                {
                }
                field("LPO Generated"; "LPO Generated")
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(Action9)
            {
                Caption = 'Generate Purchase Order';
                Promoted = true;
                PromotedIsBig = true;
                Image = CreateBinContent;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    ContMngtHeader.RESET;
                    ContMngtHeader.SETRANGE(Code,"Contract Header");
                    ContMngtHeader.SETRANGE("Requires Milestone",TRUE);
                    IF ContMngtHeader.FIND('-') THEN BEGIN

                        TenderRec.RESET;
                        TenderRec.SETRANGE(No,ContMngtHeader."Tender No");
                        IF TenderRec.FIND('-') THEN BEGIN

                        IF PurchReq.GET(TenderRec."Requisition No")  THEN
                        IF PurchReq.Status = PurchReq.Status::Released THEN BEGIN

                          IF CONFIRM('Are u sure u want to generate Orders for the selected Vendor(s)',TRUE) THEN BEGIN
                          //IF USERID = PurchReq."Assigned User ID" THEN
                           PurchReq.CreatePurchaseOrder(PurchReq)
                          //ELSE ERROR( 'User %1 has not been assigned permission to generate Purchase Order for this requisition',USERID);
                          END ELSE EXIT;

                        END ELSE ERROR(Text000);

                        END ELSE ERROR('There is no tender document attached to this contract');

                    END;
                end;
            }
        }
    }

    var
        PurchReq: Record "Requisition Header1";
        TenderRec: Record "Procurement Request";
        Text000: Label 'The Status has to be Released';
        Text001: Label 'A Purchase Order has already been created for this Requisition';
        ContMngtHeader: Record "Contract Management Header";
}
