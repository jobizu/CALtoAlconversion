page 70085 "Technical Evaluation Window"
{
    SourceTable = "Bidder Mandatory Requirements";
    SourceTableView = where(Finacial = const(false), Technical = const(true));
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Tender No"; "Tender No")
                {
                    Visible = false;
                }
                field("Company Name"; "Company Name")
                {
                    Editable = false;
                }
                field(Specification; Specification)
                {
                    Editable = false;
                }
                field("Technical score"; "Technical score")
                {
                }
                field("Technical Maximum Score"; "Technical Maximum Score")
                {
                    Editable = false;
                }
                field(Remarks; Remarks)
                {
                }
                field("System Score"; "System Score")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Start Technical Specification")
            {
                Promoted = true;
                Visible = false;
                PromotedIsBig = true;
                Image = SuggestVendorBills;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    //====================================================Mandatory Evaluation....
                        //ERROR('%1',"Tender No");


                         MandatoryReq.RESET;
                         MandatoryReq.SETFILTER(MandatoryReq."RFP No.",'%1',"Tender No");
                         MandatoryReq.SETFILTER(MandatoryReq."Evaluation Type",'%1',MandatoryReq."Evaluation Type"::Technical);
                         //MandatoryReq.SETFILTER(MandatoryReq."Line No",'%1',10);
                         IF MandatoryReq.FINDSET THEN        REPEAT
                             //message('%1',MandatoryReq.Description);
                               Biddersrec.RESET;
                               Biddersrec.SETFILTER(Biddersrec."Ref No.","Tender No");
                               IF Biddersrec.FINDSET THEN REPEAT

                                     BidderMandatory.RESET;
                                     BidderMandatory.SETFILTER(BidderMandatory."Tender No","Tender No");
                                     BidderMandatory.SETFILTER(BidderMandatory."Company Name",Biddersrec.Name);
                                     BidderMandatory.SETFILTER(BidderMandatory.Technical,'%1',TRUE);
                                     IF BidderMandatory.FINDSET THEN BEGIN
                                        BidderMandatory.DELETE;
                                     END;

                                  //================================================================
                                   BidderMandatory2.RESET;
                                   BidderMandatory2.SETFILTER(BidderMandatory2."Tender No","Tender No");
                                   BidderMandatory2.SETFILTER(BidderMandatory2."Company Name",'%1',Biddersrec.Name);
                                   IF  BidderMandatory2.FINDSET THEN REPEAT
                                       Biddersrec."Failed Mandatory":=FALSE;
                                       IF BidderMandatory2.Complied=FALSE THEN BEGIN
                                          Biddersrec."Failed Mandatory":=TRUE;
                                          Biddersrec.MODIFY;
                                       END;
                                       Biddersrec.MODIFY;
                                   UNTIL BidderMandatory2.NEXT=0;
                                   IF Biddersrec."Failed Mandatory"=FALSE THEN BEGIN

                                                evaluatorsrec.RESET;
                                                evaluatorsrec.SETFILTER(evaluatorsrec.tenderno,No);
                                                 IF evaluatorsrec.FINDSET THEN BEGIN
                                                    IF evaluatorsrec."Evaluator 1"<>'' THEN BEGIN
                                                          BidderMandatory.RESET;
                                                          BidderMandatory.INIT;
                                                          BidderMandatory."Tender No":="Tender No";
                                                          BidderMandatory."Company Name":=Biddersrec.Name;
                                                          BidderMandatory.Specification:=MandatoryReq.Description;
                                                          BidderMandatory."Technical score":=0;
                                                          BidderMandatory.Remarks:='';
                                                          BidderMandatory."Technical Maximum Score":=MandatoryReq."Maximum Score";
                                                          BidderMandatory.Technical:=TRUE;
                                                          BidderMandatory."Evaluater User Id":=evaluatorsrec."Evaluator 1";
                                                          BidderMandatory.INSERT;
                                                     END;
                                                    IF evaluatorsrec."Evaluator 2"<>'' THEN BEGIN
                                                          BidderMandatory.RESET;
                                                          BidderMandatory.INIT;
                                                          BidderMandatory."Tender No":="Tender No";
                                                          BidderMandatory."Company Name":=Biddersrec.Name;
                                                          BidderMandatory.Specification:=MandatoryReq.Description;
                                                          BidderMandatory."Technical score":=0;
                                                          BidderMandatory.Remarks:='';
                                                          BidderMandatory."Technical Maximum Score":=MandatoryReq."Maximum Score";
                                                          BidderMandatory.Technical:=TRUE;
                                                          BidderMandatory."Evaluater User Id":=evaluatorsrec."Evaluator 2";
                                                          BidderMandatory.INSERT;
                                                     END;
                                                    IF evaluatorsrec."Evaluator 3"<>'' THEN BEGIN
                                                          BidderMandatory.RESET;
                                                          BidderMandatory.INIT;
                                                          BidderMandatory."Tender No":="Tender No";
                                                          BidderMandatory."Company Name":=Biddersrec.Name;
                                                          BidderMandatory.Specification:=MandatoryReq.Description;
                                                          BidderMandatory."Technical score":=0;
                                                          BidderMandatory.Remarks:='';
                                                          BidderMandatory."Technical Maximum Score":=MandatoryReq."Maximum Score";
                                                          BidderMandatory.Technical:=TRUE;
                                                          BidderMandatory."Evaluater User Id":=evaluatorsrec."Evaluator 3";
                                                          BidderMandatory.INSERT;
                                                     END;
                                                    IF evaluatorsrec."Evaluator 4"<>'' THEN BEGIN
                                                          BidderMandatory.RESET;
                                                          BidderMandatory.INIT;
                                                          BidderMandatory."Tender No":="Tender No";
                                                          BidderMandatory."Company Name":=Biddersrec.Name;
                                                          BidderMandatory.Specification:=MandatoryReq.Description;
                                                          BidderMandatory."Technical score":=0;
                                                          BidderMandatory.Remarks:='';
                                                          BidderMandatory."Technical Maximum Score":=MandatoryReq."Maximum Score";
                                                          BidderMandatory.Technical:=TRUE;
                                                          BidderMandatory."Evaluater User Id":=evaluatorsrec."Evaluator 4";
                                                          BidderMandatory.INSERT;
                                                     END;
                                                    IF evaluatorsrec."Evaluator 5"<>'' THEN BEGIN
                                                          BidderMandatory.RESET;
                                                          BidderMandatory.INIT;
                                                          BidderMandatory."Tender No":="Tender No";
                                                          BidderMandatory."Company Name":=Biddersrec.Name;
                                                          BidderMandatory.Specification:=MandatoryReq.Description;
                                                          BidderMandatory."Technical score":=0;
                                                          BidderMandatory.Remarks:='';
                                                          BidderMandatory."Technical Maximum Score":=MandatoryReq."Maximum Score";
                                                          BidderMandatory.Technical:=TRUE;
                                                          BidderMandatory."Evaluater User Id":=evaluatorsrec."Evaluator 5";
                                                          BidderMandatory.INSERT;
                                                     END;
                                                    IF evaluatorsrec."Evaluator 6"<>'' THEN BEGIN
                                                          BidderMandatory.RESET;
                                                          BidderMandatory.INIT;
                                                          BidderMandatory."Tender No":="Tender No";
                                                          BidderMandatory."Company Name":=Biddersrec.Name;
                                                          BidderMandatory.Specification:=MandatoryReq.Description;
                                                          BidderMandatory."Technical score":=0;
                                                          BidderMandatory.Remarks:='';
                                                          BidderMandatory."Technical Maximum Score":=MandatoryReq."Maximum Score";
                                                          BidderMandatory.Technical:=TRUE;
                                                          BidderMandatory."Evaluater User Id":=evaluatorsrec."Evaluator 6";
                                                          BidderMandatory.INSERT;
                                                     END;
                                                    IF evaluatorsrec."Evaluator 7"<>'' THEN BEGIN
                                                          BidderMandatory.RESET;
                                                          BidderMandatory.INIT;
                                                          BidderMandatory."Tender No":="Tender No";
                                                          BidderMandatory."Company Name":=Biddersrec.Name;
                                                          BidderMandatory.Specification:=MandatoryReq.Description;
                                                          BidderMandatory."Technical score":=0;
                                                          BidderMandatory.Remarks:='';
                                                          BidderMandatory."Technical Maximum Score":=MandatoryReq."Maximum Score";
                                                          BidderMandatory.Technical:=TRUE;
                                                          BidderMandatory."Evaluater User Id":=evaluatorsrec."Evaluator 7";
                                                          BidderMandatory.INSERT;
                                                     END;
                                                    IF evaluatorsrec."Evaluator 8"<>'' THEN BEGIN
                                                          BidderMandatory.RESET;
                                                          BidderMandatory.INIT;
                                                          BidderMandatory."Tender No":="Tender No";
                                                          BidderMandatory."Company Name":=Biddersrec.Name;
                                                          BidderMandatory.Specification:=MandatoryReq.Description;
                                                          BidderMandatory."Technical score":=0;
                                                          BidderMandatory.Remarks:='';
                                                          BidderMandatory."Technical Maximum Score":=MandatoryReq."Maximum Score";
                                                          BidderMandatory.Technical:=TRUE;
                                                          BidderMandatory."Evaluater User Id":=evaluatorsrec."Evaluator 8";
                                                          BidderMandatory.INSERT;
                                                     END;

                                                  END;
                                            j+=1;
                                       END;
                                    //==============================================================
                               UNTIL Biddersrec.NEXT=0;
                         UNTIL MandatoryReq.NEXT=0;
                         IF j>1 THEN BEGIN
                            MESSAGE('Technical Evaluation can begin in a separate Window...');
                         END;
                         IF j=0 THEN BEGIN
                            MESSAGE('No Bidder has qualified');
                         END;

                    //============================================================================
                end;
            }
            action("Proceed to Financial Evaluation")
            {
                Promoted = true;
                Visible = Seeevaladmin;
                PromotedIsBig = true;
                Image = Bank;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    conf:=CONFIRM('Are you sure you want to Proceed to Financial Evaluation?');
                    IF FORMAT(conf)='Yes' THEN BEGIN
                        recrfp.RESET;
                        recrfp.GET("Tender No");
                        recrfp."Financial Started?":=TRUE;
                        recrfp.MODIFY;
                        CurrPage.CLOSE;

                        biiderec.RESET;
                        biiderec.SETFILTER(biiderec."Ref No.","Tender No");
                        PAGE.RUN(70087,biiderec);

                    END;
                end;
            }
        }
    }

    var
        evalrec: Record "Procurement Evaluators";
        eval1see: Boolean;
        eval2see: Boolean;
        eval3see: Boolean;
        eval4see: Boolean;
        eval5see: Boolean;
        eval6see: Boolean;
        eval7see: Boolean;
        eval8see: Boolean;
        seeit: array[8] of Boolean;
        i: Integer;
        MandatoryReq: Record "RFQ Evaluation Lists";
        BidderMandatory: Record "Bidder Mandatory Requirements";
        BidderMandatory2: Record "Bidder Mandatory Requirements";
        Biddersrec: Record Bidders;
        ans: Boolean;
        RFPREC: Record "Procurement Request";
        evaluatorsrec: Record "Procurement Evaluators";
        j: Integer;
        Seeevaladmin: Boolean;
        recrfp: Record "Procurement Request";
        conf: Boolean;
        biiderec: Record Bidders;

    trigger OnOpenPage()
    begin
        evalrec.RESET;
        //MESSAGE('%1',"Tender No");
        evalrec.SETFILTER(evalrec.tenderno,"Tender No");
        IF evalrec.FINDSET THEN BEGIN
           IF evalrec."Evaluator 1"=USERID THEN BEGIN
              eval1see:=TRUE;
           END;
           IF evalrec."Evaluator 2"=USERID THEN BEGIN
              eval2see:=TRUE;
           END;
           IF evalrec."Evaluator 2"=USERID THEN BEGIN
              eval2see:=TRUE;
           END;
           IF evalrec."Evaluator 3"=USERID THEN BEGIN
              eval3see:=TRUE;
           END;
           IF evalrec."Evaluator 4"=USERID THEN BEGIN
              eval4see:=TRUE;
           END;
           IF evalrec."Evaluator 5"=USERID THEN BEGIN
              eval5see:=TRUE;
           END;
           IF evalrec."Evaluator 6"=USERID THEN BEGIN
              eval6see:=TRUE;
           END;
           IF evalrec."Evaluator 7"=USERID THEN BEGIN
              eval7see:=TRUE;
           END;
           IF evalrec."Evaluator 8"=USERID THEN BEGIN
              eval8see:=TRUE;
           END;

        END;

        Seeevaladmin:=FALSE;
        RFPREC.RESET;
        RFPREC.GET("Tender No");
        IF RFPREC."Evaluation Admin"=USERID THEN BEGIN
           Seeevaladmin:=TRUE;
        END;


        SETFILTER("Evaluater User Id",USERID);
    end;
}
