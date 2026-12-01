page 70084 "Mandatory Evaluation Window"
{
    SourceTable = "Bidder Mandatory Requirements";
    SourceTableView = where(Finacial = const(false), Technical = const(false));
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Tender No"; "Tender No")
                {
                }
                field("Company Name"; "Company Name")
                {
                }
                field(Specification; Specification)
                {
                }
                field(Complied; Complied)
                {
                }
                field(Remarks; Remarks)
                {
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
                Visible = Seeevaladmin;
                PromotedIsBig = true;
                Image = SuggestVendorBills;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    procrec: Record "Procurement Request";
                    evalrec: Record "Procurement Evaluators";
                    userrec: Record "User Setup";
                    smtpcu: Codeunit "Email Message";
                    smtpcuEmail: Codeunit Email;
                    smtprec: Record "Email Account" temporary;
                    smtprecScenario: Codeunit "Email Scenario";
                    evalusers: array[8] of Text;
                    evalmails: array[8] of Text;
                    Evaltxtmails: Text;
                    Evalbody: Text;
                    Cnftxt: Boolean;
                begin
                    Cnftxt:=CONFIRM('Are you sure you want to Proceed to Technical Evaluation?');
                    IF FORMAT(Cnftxt)='Yes' THEN BEGIN
                                               //====================================================Mandatory Evaluation....
                                                 //ERROR('%1',"Tender No");
                                                evalrec.RESET;
                                                evalrec.SETFILTER(evalrec.tenderno,No);
                                                IF evalrec.FINDSET THEN BEGIN
                                                   evalusers[1]:=evalrec."Evaluator 1";  evalusers[2]:=evalrec."Evaluator 2"; evalusers[3]:=evalrec."Evaluator 3"; evalusers[4]:=evalrec."Evaluator 4";
                                                   evalusers[5]:=evalrec."Evaluator 5";  evalusers[6]:=evalrec."Evaluator 6"; evalusers[7]:=evalrec."Evaluator 7"; evalusers[8]:=evalrec."Evaluator 8";
                                                   userrec.RESET;
                                                   IF userrec.GET(evalusers[1]) THEN BEGIN
                                                      evalmails[1]:=userrec."E-Mail"; Evaltxtmails:=evalmails[1];
                                                   END;
                                                   IF userrec.GET(evalusers[2]) THEN BEGIN
                                                      evalmails[2]:=userrec."E-Mail"; Evaltxtmails:=Evaltxtmails+';'+evalmails[2];
                                                   END;
                                                   IF userrec.GET(evalusers[3]) THEN BEGIN
                                                      evalmails[3]:=userrec."E-Mail"; Evaltxtmails:=Evaltxtmails+';'+evalmails[3];
                                                   END;
                                                   IF userrec.GET(evalusers[4]) THEN BEGIN
                                                      evalmails[4]:=userrec."E-Mail"; Evaltxtmails:=Evaltxtmails+';'+evalmails[4];
                                                   END;
                                                   IF userrec.GET(evalusers[5]) THEN BEGIN
                                                      evalmails[5]:=userrec."E-Mail"; Evaltxtmails:=Evaltxtmails+';'+evalmails[5];
                                                   END;
                                                   IF userrec.GET(evalusers[6]) THEN BEGIN
                                                      evalmails[6]:=userrec."E-Mail"; Evaltxtmails:=Evaltxtmails+';'+evalmails[6];
                                                   END;
                                                   IF userrec.GET(evalusers[7]) THEN BEGIN
                                                      evalmails[7]:=userrec."E-Mail"; Evaltxtmails:=Evaltxtmails+';'+evalmails[7];
                                                   END;
                                                   IF userrec.GET(evalusers[8]) THEN BEGIN
                                                      evalmails[8]:=userrec."E-Mail"; Evaltxtmails:=Evaltxtmails+';'+evalmails[8];
                                                   END;

                                                   //error('%1..',Evaltxtmails);
                                                   Evalbody:='Dear Sir/Madam<br><br><br>Mandatory Evaluations for RFP No: '+No+' has ended and Technical Evaluation will start Immediately.<br><br>Kind Regards<br><br>';
                                                   smtprecScenario.GetDefaultEmailAccount(smtprec);
                                                   smtpcu.Create(Evaltxtmails, No+' EVALUATION', Evalbody, TRUE);
                                                   //smtpcu.Send  //Remove comment...


                                                END;


                                                  //===========================DELETE ALL Existing Technical Specifications for this tender....
                                                              BidderMandatory.RESET;
                                                              BidderMandatory.SETFILTER(BidderMandatory."Tender No","Tender No");
                                                              BidderMandatory.SETFILTER(BidderMandatory."Company Name",Biddersrec.Name);
                                                              BidderMandatory.SETFILTER(BidderMandatory.Technical,'%1',TRUE);
                                                              IF BidderMandatory.FINDSET THEN REPEAT
                                                                 BidderMandatory.DELETE;
                                                              UNTIL BidderMandatory.NEXT=0;

                                                  //===========================================================================================
                                                  MandatoryReq.RESET;
                                                  MandatoryReq.SETFILTER(MandatoryReq."RFP No.",'%1',"Tender No");
                                                  MandatoryReq.SETFILTER(MandatoryReq."Evaluation Type",'%1',MandatoryReq."Evaluation Type"::Technical);
                                                  //MandatoryReq.SETFILTER(MandatoryReq."Line No",'%1',10);
                                                  IF MandatoryReq.FINDSET THEN        REPEAT
                                                      //message('%1',MandatoryReq.Description);
                                                        Biddersrec.RESET;
                                                        Biddersrec.SETFILTER(Biddersrec."Ref No.","Tender No");
                                                        Biddersrec.SETFILTER(Biddersrec."Failed Mandatory",'%1',FALSE);
                                                        IF Biddersrec.FINDSET THEN REPEAT
                                                           //================================================================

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

                                                             //==============================================================
                                                        UNTIL Biddersrec.NEXT=0;
                                                  UNTIL MandatoryReq.NEXT=0;
                                                  IF j>1 THEN BEGIN
                                                     MESSAGE('Technical Evaluation can begin in a separate Window...');
                                                     procrec.RESET;
                                                     procrec.GET("Tender No");
                                                     procrec."Technical started?":=TRUE;

                                                     procrec.MODIFY;
                                                  END;
                                                  IF j=0 THEN BEGIN
                                                     MESSAGE('No Bidder has qualified');
                                                  END;
                                                  CurrPage.CLOSE;
                                             //============================================================================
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


        SETFILTER("Evaluater User Id",USERID);


        RFPREC.RESET;
        RFPREC.GET("Tender No");
        IF RFPREC."Evaluation Admin"=USERID THEN BEGIN
           Seeevaladmin:=TRUE;
        END;
    end;
}
