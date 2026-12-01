page 70021 "Requisition Details"
{
    DeleteAllowed = true;
    SourceTable = "Requisition Lines1";
    SourceTableView = where("Requisition Status" = const(Approved), "Request Generated" = const(false));
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field("Requisition No"; "Requisition No")
                {
                    Editable = false;
                }
                field(Type; Type)
                {
                    Editable = false;
                }
                field(No; No)
                {
                    Editable = false;
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                    Editable = false;
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                    Editable = false;
                }
                field("Unit Cost"; "Unit Cost")
                {
                    Editable = false;
                }
                field(Amount; Amount)
                {
                    Editable = false;
                }
                field("Process Type"; "Process Type")
                {
                }
                field("Procurement Plan"; "Procurement Plan")
                {
                    Editable = false;
                }
                field("Procurement Plan Item"; "Procurement Plan Item")
                {
                    Editable = false;
                }
                field("Budget Line"; "Budget Line")
                {
                    Editable = false;
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    Editable = false;
                }
                field(Select; Select)
                {
                }
                field("Requisition Status"; "Requisition Status")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action1000000030)
            {
                Caption = 'Actions';
                action(Action1000000031)
                {
                    Caption = 'Generate RFQ';
                    Promoted = true;
                    Image = ReturnOrder;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin

                        RequestLines.RESET;
                        RequestLines.SETRANGE(RequestLines.Select,TRUE);
                        RequestLines.SETRANGE(RequestLines."Request Generated",FALSE);
                        IF RequestLines.FIND('-') THEN
                        BEGIN

                        IF RequisitionHeader.GET(RequestLines."Requisition No") THEN
                        BEGIN

                        ProcurementRequest.INIT;
                        ProcurementRequest."Process Type":=RequestLines."Process Type"::RFQ;
                        IF NOT PPSetup.GET THEN
                         ERROR(Text000);
                         CASE ProcurementRequest."Process Type" OF
                           ProcurementRequest."Process Type"::RFQ:
                            BEGIN
                              PPSetup.TESTFIELD("Request for Quotation Nos.");
                              ProcurementRequest.No:=NoSeriesMgt.GetNextNo(PPSetup."Request for Quotation Nos.", TODAY);
                            END;
                           ProcurementRequest."Process Type"::RFP:
                            BEGIN
                              PPSetup.TESTFIELD("Request for Proposals Nos.");
                              ProcurementRequest.No:=NoSeriesMgt.GetNextNo(PPSetup."Request for Proposals Nos.", TODAY);
                            END;
                           ProcurementRequest."Process Type"::Tender:
                            BEGIN
                              PPSetup.TESTFIELD("Tenders Nos");
                              ProcurementRequest.No:=NoSeriesMgt.GetNextNo(PPSetup."Tenders Nos", TODAY);
                            END;
                         END;
                        ProcurementRequest.Title:=RequestLines.Description;
                        ProcurementRequest."Requisition No":=RequestLines."Requisition No";
                        ProcurementRequest."Creation Date":=TODAY;
                        ProcurementRequest."User ID":=USERID;
                        ProcurementRequest.INSERT(TRUE);
                        END;
                        REPEAT
                        LineNo:=LineNo+10000;
                        ProcurementRequestLine.INIT;
                        ProcurementRequestLine.TRANSFERFIELDS(RequestLines);
                        ProcurementRequestLine."Requisition No":=ProcurementRequest.No;
                        ProcurementRequestLine."Line No":=LineNo;
                        IF NOT ProcurementRequestLine.GET(ProcurementRequest.No,LineNo) THEN
                        ProcurementRequestLine.INSERT;
                        RequestLines."Request Generated":=TRUE;
                        RequestLines.MODIFY;
                        UNTIL RequestLines.NEXT=0;
                        END;
                    end;
                }
                action(Action1000000002)
                {
                    Caption = 'Generate RFP';
                    Promoted = true;
                    Image = PostOrder;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        RequestLines.RESET;
                        RequestLines.SETRANGE(RequestLines.Select,TRUE);
                        RequestLines.SETRANGE(RequestLines."Request Generated",FALSE);
                        IF RequestLines.FIND('-') THEN
                        BEGIN

                        IF RequisitionHeader.GET(RequestLines."Requisition No") THEN
                        BEGIN

                        ProcurementRequest.INIT;
                        ProcurementRequest."Process Type":=RequestLines."Process Type"::RFP;
                        IF NOT PPSetup.GET THEN
                         ERROR(Text000);
                         CASE ProcurementRequest."Process Type" OF
                           ProcurementRequest."Process Type"::RFQ:
                            BEGIN
                              PPSetup.TESTFIELD("Request for Quotation Nos.");
                              ProcurementRequest.No:=NoSeriesMgt.GetNextNo(PPSetup."Request for Quotation Nos.", TODAY);
                            END;
                           ProcurementRequest."Process Type"::RFP:
                            BEGIN
                              PPSetup.TESTFIELD("Request for Proposals Nos.");
                              ProcurementRequest.No:=NoSeriesMgt.GetNextNo(PPSetup."Request for Proposals Nos.", TODAY);
                            END;
                           ProcurementRequest."Process Type"::Tender:
                            BEGIN
                              PPSetup.TESTFIELD("Tenders Nos");
                              ProcurementRequest.No:=NoSeriesMgt.GetNextNo(PPSetup."Tenders Nos", TODAY);
                            END;
                         END;
                        ProcurementRequest.Title:=RequestLines.Description;
                        ProcurementRequest."Requisition No":=RequestLines."Requisition No";
                        ProcurementRequest."Creation Date":=TODAY;
                        ProcurementRequest."User ID":=USERID;
                        ProcurementRequest.INSERT(TRUE);
                        END;
                        REPEAT
                        LineNo:=LineNo+10000;
                        ProcurementRequestLine.INIT;
                        ProcurementRequestLine.TRANSFERFIELDS(RequestLines);
                        ProcurementRequestLine."Requisition No":=ProcurementRequest.No;
                        ProcurementRequestLine."Line No":=LineNo;
                        IF NOT ProcurementRequestLine.GET(ProcurementRequest.No,LineNo) THEN
                        ProcurementRequestLine.INSERT;
                        RequestLines."Request Generated":=TRUE;
                        RequestLines.MODIFY;
                        UNTIL RequestLines.NEXT=0;
                        END;
                    end;
                }
                action(Action1000000004)
                {
                    Caption = 'Generate Tender';
                    Promoted = true;
                    Image = Purchase;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        RequestLines.RESET;
                        RequestLines.SETRANGE(RequestLines.Select,TRUE);
                        RequestLines.SETRANGE(RequestLines."Request Generated",FALSE);
                        IF RequestLines.FIND('-') THEN
                        BEGIN

                        IF RequisitionHeader.GET(RequestLines."Requisition No") THEN
                        BEGIN

                        ProcurementRequest.INIT;
                        ProcurementRequest."Process Type":=RequestLines."Process Type"::Tender;
                        IF NOT PPSetup.GET THEN
                         ERROR(Text000);
                         CASE ProcurementRequest."Process Type" OF
                           ProcurementRequest."Process Type"::RFQ:
                            BEGIN
                              PPSetup.TESTFIELD("Request for Quotation Nos.");
                              ProcurementRequest.No:=NoSeriesMgt.GetNextNo(PPSetup."Request for Quotation Nos.", TODAY);
                            END;
                           ProcurementRequest."Process Type"::RFP:
                            BEGIN
                              PPSetup.TESTFIELD("Request for Proposals Nos.");
                              ProcurementRequest.No:=NoSeriesMgt.GetNextNo(PPSetup."Request for Proposals Nos.", TODAY);
                            END;
                           ProcurementRequest."Process Type"::Tender:
                            BEGIN
                              PPSetup.TESTFIELD("Tenders Nos");
                              ProcurementRequest.No:=NoSeriesMgt.GetNextNo(PPSetup."Tenders Nos", TODAY);
                            END;
                         END;
                        ProcurementRequest.Title:=RequestLines.Description;
                        ProcurementRequest."Requisition No":=RequestLines."Requisition No";
                        ProcurementRequest."Creation Date":=TODAY;
                        ProcurementRequest."User ID":=USERID;
                        ProcurementRequest.INSERT(TRUE);
                        END;
                        REPEAT
                        LineNo:=LineNo+10000;
                        ProcurementRequestLine.INIT;
                        ProcurementRequestLine.TRANSFERFIELDS(RequestLines);
                        ProcurementRequestLine."Requisition No":=ProcurementRequest.No;
                        ProcurementRequestLine."Line No":=LineNo;
                        IF NOT ProcurementRequestLine.GET(ProcurementRequest.No,LineNo) THEN
                        ProcurementRequestLine.INSERT;
                        RequestLines."Request Generated":=TRUE;
                        RequestLines.MODIFY;
                        UNTIL RequestLines.NEXT=0;
                        END;
                    end;
                }
                action(Action1000000034)
                {
                    RunObject = page "Requisition Header";
                    Caption = 'Show Req Card';
                    RunPageLink = "No." = field("Requisition No");
                    Promoted = true;
                    Image = Card;
                    PromotedCategory = Process;
                }
            }
        }
    }

    var
        RequestRec: Record "Procurement Request";
        RequestLine: Record "Procurement Request Lines";
        RequestLines: Record "Requisition Lines1";
        RequisitionHeader: Record "Requisition Header1";
        ProcurementRequest: Record "Procurement Request";
        ProcurementRequestLine: Record "Procurement Request Lines";
        LineNo: Integer;
        NoSeriesMgt: Codeunit "No. Series";
        PPSetup: Record "Purchases & Payables Setup";
        Text000: Label 'Purchases Setup doesn''''nt exist';
}
