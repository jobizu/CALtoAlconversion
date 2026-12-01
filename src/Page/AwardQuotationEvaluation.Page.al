page 70068 "Award Quotation Evaluation"
{
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTable = "Quotations Evaluation";
    SourceTableView = where(created = const(true), "Financial Amount" = filter(> 0));
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Ref No."; "Ref No.")
                {
                    Editable = false;
                }
                field(Name; Name)
                {
                    Editable = false;
                }
                field("Passes Technical?"; "Passes Technical?")
                {
                    Editable = false;
                }
                field("Item Description"; "Item Description")
                {
                    Editable = false;
                }
                field("Financial Amount"; "Financial Amount")
                {
                    Editable = false;
                }
                field("Linked vendor"; "Linked vendor")
                {
                }
                field("Quotation Awarded?"; "Quotation Awarded?")
                {

                    trigger OnValidate()
                    var
                        countno: Integer;
                        rec61: Record "Quotations Evaluation";
                        Workplanrec: Record "Procurement Plan 1";
                        perec: Record "Procurement Plan 1";
                        procrec: Record "Procurement Plan 1";
                    begin
                        IF "Quotation Awarded?"=TRUE THEN BEGIN
                            rec5.RESET;
                            rec5.SETFILTER(rec5."Requisition No","Ref No.");
                            rec5.SETFILTER(rec5.Description,'<>%1','');
                            IF rec5.FINDSET THEN      REPEAT
                                               countno:=1;
                                               rec61.RESET;
                                               rec61.SETRANGE(rec61."Item Description","Item Description");
                                               rec61.SETRANGE(rec61."Ref No.","Ref No.");
                                               rec61.SETRANGE(rec61."Quotation Awarded?",TRUE);
                                               IF rec61.FINDSET THEN REPEAT
                                                  countno+=1;
                                               UNTIL rec61.NEXT=0;
                                              // message('%1',countno);

                                               IF countno>1 THEN BEGIN
                                                  ERROR('Item: %1 has been Awarded More than Once!!!',rec5.Description);
                                               END;
                                               IF "Item Description"=rec5.Description THEN BEGIN
                                                      IF "Linked vendor"='' THEN BEGIN
                                                         ERROR('Please Input a Linked Vendor');
                                                      END;
                                                      IF "Financial Amount">rec5.Amount THEN BEGIN
                                                         ERROR('The Quoted Amount is more than the Requisition Figure of %1!!!',rec5.Amount,rec5.Description);
                                                      END;
                                               END;
                                            UNTIL rec5.NEXT=0;
                        END;
                    end;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Awarded Quotations")
            {
                Caption = 'Move to Awarded Quotations';
                Promoted = true;
                PromotedIsBig = true;
                Image = Pause;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    rec6.RESET;
                    rec6.SETFILTER(rec6.No,"Ref No.");
                    IF rec6.FINDSET THEN BEGIN
                       IF rec6."Pending LPO?"=TRUE THEN BEGIN
                          ERROR('This quotation has already been awarded. Please find it in Awarded Quotations !!');
                       END;
                    END;


                    rec5.RESET;
                    rec5.SETFILTER(rec5."Requisition No","Ref No.");
                    rec5.SETFILTER(rec5.Description,'<>%1','');
                    IF rec5.FINDSET THEN REPEAT
                       Rec.SETRANGE("Item Description",rec5.Description);
                       //Rec.SETFILTER("Financial Amount",'<>%1',0);
                       Rec.SETFILTER("Ref No.",rec5."Requisition No");
                       Rec.SETFILTER("Quotation Awarded?",'%1',TRUE);
                       IF Rec.FINDSET THEN REPEAT
                          IF "Financial Amount"=0 THEN BEGIN
                              ERROR('Some Line(s) do not have Amount Field!!!');
                          END;
                       UNTIL Rec.NEXT=0;
                    UNTIL rec5.NEXT=0;

                    rec6.RESET;
                    rec6.SETFILTER(rec6.No,"Ref No.");
                    IF rec6.FINDSET THEN BEGIN
                       rec6."Pending LPO?":=TRUE;
                       rec6.MODIFY;
                    END;
                    MESSAGE('Moved to Quotations Awarded Quotations...');
                    CurrPage.CLOSE;
                end;
            }
        }
    }

    var
        rec5: Record "Procurement Request Lines";
        rec6: Record "Procurement Request";
}
