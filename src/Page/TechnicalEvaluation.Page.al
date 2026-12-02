page 70066 "Technical Evaluation"
{
    InsertAllowed = true;
    DeleteAllowed = false;
    SourceTable = "Quotations Evaluation";
    SourceTableView = where(created = const(false));
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Ref No."; "Ref No.")
                {
                }
                field(Name; Name)
                {
                }
                field("Physical Address"; "Physical Address")
                {
                }
                field("Postal Address"; "Postal Address")
                {
                }
                field(City; City)
                {
                }
                field("E-mail"; "E-mail")
                {
                }
                field("Mobile No"; "Mobile No")
                {
                }
                field("Contact Person"; "Contact Person")
                {
                }
                field(Category; Category)
                {
                }
                field(Quantity; "Minimum Order Quantity")
                {
                }
                field(Amount; "Minimum Order Amount")
                {
                }
                field("Passes Technical?"; "Passes Technical?")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Attach Technical Documents")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = Attach;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    torpath: Record "Purchases & Payables Setup";
                    filename: Text;
                    filecu: Codeunit "File Management";
                    rec5: Record "Procurement Request";
                begin
                    filename:=BC14Compatibility.OpenFileDialog('Select Technical File(s)','Technical File','*.PDF|*.*');
                    IF filename<>'' THEN BEGIN
                       IF filecu.GetExtension(filename)<>'pdf' THEN BEGIN
                          ERROR('You can Only Attach PDF Files!!!');
                       END;
                       torpath.RESET;
                       torpath.GET;
                       torpath.TESTFIELD(torpath."RFQ Documents Path");
                       rec5.RESET;
                       rec5.GET("Ref No.");
                       BC14Compatibility.CopyClientFile(filename,torpath."RFQ Documents Path"+"Ref No."+'_'+filecu.GetFileName(filename),TRUE);
                       MESSAGE('File Selected Successfully!');
                       rec5."Technical Minutes":=torpath."RFQ Documents Path"+"Ref No."+'_'+filecu.GetFileName(filename);
                       rec5.MODIFY;
                    END;
                end;
            }
            action("View Technical Documents")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = Documents;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    rec5: Record "Procurement Request";
                begin
                    rec5.RESET;
                    rec5.GET("Ref No.");

                    IF rec5."Technical Minutes"<>'' THEN
                     HYPERLINK(rec5."Technical Minutes");
                end;
            }
            action("Proceed to Financial")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = CashFlow;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    rec5: Record "Procurement Request";
                    rec7: Record "Quotations Evaluation";
                    rec8: Record "Quotations Evaluation";
                    reqlines: Record "Procurement Request Lines";
                    rec9: Record "Quotations Evaluation";
                    rec10: Record "Quotations Evaluation";
                    I: Integer;
                    J: Integer;
                begin
                    //commented FOR purpose OF testing
                    /*rec5.RESET;
                    rec5.GET("Ref No.");
                    IF rec5."Technical Minutes"='' THEN BEGIN
                       ERROR('Please Attach Technical Minutes First.');
                    END;*/

                    IF rec5."In Financial?"=TRUE THEN BEGIN
                       ERROR('The Quotation is already in Financial stage. Please Find it in the next stage.');
                    END;
                    //ERROR('%1',"Ref No.");
                    Rec.SETFILTER("Passes Technical?",'%1',TRUE);
                    IF Rec.FINDSET THEN BEGIN
                       MESSAGE('Financial Evaluation can begin in a separate Menu..');
                       rec5.RESET;
                       rec5.GET("Ref No.");
                       rec5."In Financial?":=TRUE;
                       rec5.MODIFY;
                       //====================================================
                            rec7.RESET;
                            rec7.SETFILTER(rec7."Ref No.","Ref No.");
                            rec7.SETFILTER(rec7."Passes Technical?",'%1',TRUE);
                            rec7.SETFILTER(rec7.created,'%1',FALSE);
                            IF rec7.FINDSET THEN
                            BEGIN
                            I:=10;
                            REPEAT
                                        dialogbd.OPEN('Creating Entries for ##1');
                                        reqlines.RESET;
                                        reqlines.SETFILTER(reqlines."Requisition No",Rec."Ref No.");
                                        reqlines.SETFILTER(reqlines.Description,'<>%1','');
                                        IF reqlines.FINDSET THEN REPEAT
                                          rec9.INIT;
                                          rec9.COPY(rec7);
                                          rec9.entryno:=I;
                                          rec9."Item Description":=reqlines.Description;
                                          rec9.created:=TRUE;
                                          rec9.INSERT;
                                          dialogbd.UPDATE(1, rec9.Name);
                                          SLEEP(1000);
                                          //MESSAGE('%1..%2..%3',rec9.Name,rec9."Item Description",i);
                                          I+=10;


                                         UNTIL reqlines.NEXT=0;
                                         dialogbd.CLOSE;
                            UNTIL rec7.NEXT=0;
                            END;
                       //====================================================
                       CurrPage.CLOSE;
                    END;
                    IF NOT Rec.FINDSET THEN BEGIN
                       ERROR('No Supplier has passed Technical Specification...!!!');
                    END;
                end;
            }
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        dialogbd: Dialog;
        ProcurementLines: Record "Procurement Request";
        TenderBids: Record "Tender Bids";
}
