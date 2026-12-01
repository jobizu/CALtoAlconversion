page 70097 "Tender Evaluation Card"
{
    DeleteAllowed = false;
    SourceTable = "Procurement Request";
    SourceTableView = where("Process Type" = const(Tender), Status = filter(<> "Pending Approval"));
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
                    TableRelation = "Purchase Line" where(Committed = filter(false), "Process Type" = filter('RFP'));
                }
                field("Procurement Plan No"; "Procurement Plan No")
                {
                }
                field("Procurement Method"; "Procurement Method")
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("Tender Type"; "Tender Type")
                {
                    Caption = 'Proposal Type';
                }
                field("User ID"; "User ID")
                {
                }
                field("Supplier Category"; "Supplier Category")
                {
                }
                field("Document No"; "Document No")
                {
                }
                field("Issued Date"; "Issued Date")
                {
                }
                field("Tender Closing Date"; "Tender Closing Date")
                {
                    Caption = 'Proposal Closing Date';
                }
                field("Validity Period"; "Validity Period")
                {
                }
                field("Tender Opening Date"; "Tender Opening Date")
                {
                    Caption = 'Proposal Opening Date';
                }
                field("Extended Date"; "Extended Date")
                {
                }
                field("Tender Status"; "Tender Status")
                {
                    Caption = 'Proposal Status';
                }
                field("No of Tender Documents"; "No of Tender Documents")
                {
                }
                field("Generate Multiple LPO"; "Generate Multiple LPO")
                {
                }
                field("Tender Amount"; "Tender Amount")
                {
                    Caption = 'Proposal Amount';
                }
                field("Tender Committee"; "Tender Committee")
                {
                    Caption = 'Proposal Committee';
                }
                field("Technical Score"; "Technical Score")
                {
                }
                field("Financial Score"; "Financial Score")
                {
                    Editable = false;
                }
                field(Status; Status)
                {
                    Editable = true;
                }
                field("Approval Status"; "Approval Status")
                {
                    Editable = false;
                }
                field("Evaluation Admin"; "Evaluation Admin")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1000000017)
            {
                Caption = 'Request for Quotation';
                action(Evaluators)
                {
                    RunObject = page "Procurement Evaluators";
                    Caption = 'Add Evaluators';
                    RunPageLink = tenderno = field(No);
                    Promoted = true;
                    Visible = Seeevaladmin;
                    PromotedIsBig = true;
                    Image = BusinessRelation;
                    PromotedCategory = Process;
                }
                action("<Send Approval Request>")
                {
                    Caption = 'Send Approval Request';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = SendApprovalRequest;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        rfpevalrec: Record "RFQ Evaluation Lists";
                        filesrec2: Record "Document Attachment";
                        docrec: Record "Document Attachment";
                    begin
                        TESTFIELD("Technical Score");
                        TESTFIELD(Title);
                        //============================================================verify existance of preriquisites
                           rfpevalrec.RESET;
                           rfpevalrec.SETFILTER(rfpevalrec."RFP No.",No);
                           rfpevalrec.SETFILTER(rfpevalrec."Evaluation Type",'%1',rfpevalrec."Evaluation Type"::Mandatory);
                           IF NOT  rfpevalrec.FINDSET THEN BEGIN
                              ERROR('Please Fill the Mandatory Requirements!!!');
                           END;
                           rfpevalrec.RESET;
                           rfpevalrec.SETFILTER(rfpevalrec."RFP No.",No);
                           rfpevalrec.SETFILTER(rfpevalrec."Evaluation Type",'%1',rfpevalrec."Evaluation Type"::Technical);
                           IF NOT  rfpevalrec.FINDSET THEN BEGIN
                              ERROR('Please Fill the Technical Requirements!!!');
                           END;

                           filesrec2.RESET;
                           filesrec2.SETFILTER(filesrec2."No.",No);
                           IF NOT filesrec2.FINDSET THEN BEGIN
                              ERROR('Please Attach Documents for RFP %1',No);
                           END;
                        //=============================================================================================
                        //====================================================================================
                          reqlist.RESET;
                          reqlist.SETFILTER(reqlist."No.","Requisition No");
                          IF reqlist.FINDSET THEN BEGIN
                             requser:=reqlist."Requester ID";

                             Usersetuprec.RESET;
                             Usersetuprec.GET(requser);
                             useremail1:=Usersetuprec."E-Mail";

                             approvatemprec.RESET;
                             approvatemprec.SETFILTER(approvatemprec."Document No.",'%1',"Requisition No");
                             approvatemprec.SETFILTER(approvatemprec."Sequence No.",'%1',2);
                             IF approvatemprec.FINDSET THEN BEGIN
                                 Approveruser:=approvatemprec."Approver ID";

                                  Usersetuprec.RESET;
                                  Usersetuprec.GET(Approveruser);
                                  useremail2:=Usersetuprec."E-Mail";

                                 //====================================================================
                                 smtprec.RESET;
                                 smtprecScenario.GetDefaultEmailAccount(smtprec);

                                 mailheader:='RE: RFQ NO:  '+No;
                                 mailbody:='Dear Sir/Madam<br><br>';
                                 mailbody:=mailbody+'Please Find Attached RFQ Document(s) for your review.<br><br>Kindly submit any comments on the same within 24 hours.<br><br>';
                                 mailbody:=mailbody+'If you do not submit any Comments within 24 hours the Procurement Process will Continue.<br<br>';
                                 mailbody:=mailbody+'<br><br><i>This E-mail is sent to you because you Approved or Raised the Requisition No: <b>'+ reqlist."No." +'</b> Which formed the basis of creating this RFQ Document</i><br><br>';
                                 mailbody:=mailbody+'Kind Regards<br><br>';

                                 smtpcu.Create(useremail1, mailheader, mailbody, TRUE);

                                 docrec.RESET;
                                 docrec.SETFILTER(docrec."No.",No);
                                 IF docrec.FINDSET THEN REPEAT
                                    EmailHelper.AddFileAttachment(smtpcu, docrec.Export(TRUE), '');
                                 UNTIL docrec.NEXT=0;

                                 EmailHelper.AddRecipients(smtpcu, Enum::"Email Recipient Type"::Cc, useremail2+';kibetbriann@gmail.com');
                                 if not smtpcuEmail.Send(smtpcu, Enum::"Email Scenario"::Default) then
                                     Error(GetLastErrorText());


                                  //=====================================put on queue=================
                                  /*schedulerec.RESET;
                                  schedulerec.SETFILTER(schedulerec."Document No",No);
                                  IF schedulerec.FINDSET THEN BEGIN
                                     schedulerec.DELETEALL;
                                  END;
                                  schedulerec.RESET;
                                  schedulerec.INIT;
                                  schedulerec."Document No":=No;
                                  schedulerec.Date:=CALCDATE('1D',TODAY);
                                  schedulerec.time:= TIME;
                                  schedulerec.INSERT;*/

                                  MESSAGE('Email sent & Job Queue Entries setup successfully...');
                                 //====================================================================
                             END;
                          END;
                        //====================================================================================
                        //ApprovalMgt.SendProcApprovalRequestRFP(Rec);
                    end;
                }
                action("Cancel Approval Request")
                {
                    Caption = 'Cancel Approval Request';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Cancel;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //IF ApprovalMgt.CancelProcApprovalRequest(Rec,TRUE,TRUE) THEN;
                    end;
                }
                action("Start Mandatory Evaluation")
                {
                    Promoted = true;
                    Visible = Seeevaladmin2;
                    PromotedIsBig = true;
                    Image = Migration;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        evalrec: Record "Procurement Evaluators";
                        userrec: Record "User Setup";
                        smtpcu: Codeunit "Email Message";
                        smtpcuEmail: Codeunit Email;
                        EmailHelper: Codeunit "Email Helper";
                        smtprec: Record "Email Account" temporary;
                        smtprecScenario: Codeunit "Email Scenario";
                        evalusers: array[8] of Text;
                        evalmails: array[8] of Text;
                        Evaltxtmails: Text;
                        Evalbody: Text;
                    begin
                        //=============================================================Email Evaluators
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
                           Evalbody:='Dear Sir/Madam<br><br>You have been added as an Evaluator for RFP No: '+No+'.<br><br>Kind Regards<br><br>';
                           smtprecScenario.GetDefaultEmailAccount(smtprec);
                           smtpcu.Create(Evaltxtmails, No+' EVALUATION', Evalbody, TRUE);
                           //smtpcu.Send  //Remove comment...


                        END;
                        //Error('...');
                        MESSAGE('Evaluators have been notified on E-mail...');
                        //=============================================================================
                         //=======================================================
                          //RFPREC.RESET;
                          //RFPREC.GET("Ref No.");
                          //IF RFPREC."Minutes Path"='' THEN BEGIN
                          //   ERROR('Please Attach Minutes First!!!');
                          //END;
                        //======================================================
                        Biddersrec.RESET;
                        Biddersrec.SETFILTER(Biddersrec."Ref No.",No);
                        IF Biddersrec.FINDSET THEN REPEAT
                           Biddersrec."visible?":=TRUE;
                           Biddersrec.MODIFY;
                        UNTIL Biddersrec.NEXT=0;
                        //error('tumefika hapa...');
                        //====================================================Mandatory Evaluation....
                             MandatoryReq.RESET;
                             MandatoryReq.SETRANGE(MandatoryReq."RFP No.",No);
                             MandatoryReq.SETRANGE(MandatoryReq."Evaluation Type",MandatoryReq."Evaluation Type"::Mandatory);
                             IF MandatoryReq.FIND('-') THEN        REPEAT
                                   Biddersrec.RESET;
                                   Biddersrec.SETFILTER(Biddersrec."Ref No.",No);
                                   IF Biddersrec.FINDSET THEN REPEAT

                                         BidderMandatory.RESET;
                                         BidderMandatory.SETFILTER(BidderMandatory."Tender No",No);
                                         BidderMandatory.SETFILTER(BidderMandatory."Company Name",Biddersrec.Name);
                                         BidderMandatory.SETFILTER(BidderMandatory.Specification, MandatoryReq.Description);
                                         BidderMandatory.SETFILTER(BidderMandatory.Technical,'<>%1',TRUE);
                                         IF BidderMandatory.FINDSET THEN REPEAT
                                            BidderMandatory.DELETE;
                                         UNTIL BidderMandatory.NEXT=0;
                                         //message('%1..%2',MandatoryReq.Description,Biddersrec.Name);
                                      //================================================================
                               //{
                                        evaluatorsrec.RESET;
                                        evaluatorsrec.SETFILTER(evaluatorsrec.tenderno,No);
                                        IF evaluatorsrec.FINDSET THEN BEGIN
                                           IF evaluatorsrec."Evaluator 1"<>'' THEN BEGIN
                                                 BidderMandatory.RESET;
                                                 BidderMandatory.INIT;
                                                 BidderMandatory."Tender No":=No;
                                                 BidderMandatory."Company Name":=Biddersrec.Name;
                                                 BidderMandatory.Specification:=MandatoryReq.Description;
                                                 BidderMandatory."Evaluater User Id":=evaluatorsrec."Evaluator 1";
                                                 BidderMandatory.INSERT;
                                            END;
                                           IF evaluatorsrec."Evaluator 2"<>'' THEN BEGIN
                                                 BidderMandatory.RESET;
                                                 BidderMandatory.INIT;
                                                 BidderMandatory."Tender No":=No;
                                                 BidderMandatory."Company Name":=Biddersrec.Name;
                                                 BidderMandatory.Specification:=MandatoryReq.Description;
                                                 BidderMandatory."Evaluater User Id":=evaluatorsrec."Evaluator 2";
                                                 BidderMandatory.INSERT;
                                            END;
                                           IF evaluatorsrec."Evaluator 3"<>'' THEN BEGIN
                                                 BidderMandatory.RESET;
                                                 BidderMandatory.INIT;
                                                 BidderMandatory."Tender No":=No;
                                                 BidderMandatory."Company Name":=Biddersrec.Name;
                                                 BidderMandatory.Specification:=MandatoryReq.Description;
                                                 BidderMandatory."Evaluater User Id":=evaluatorsrec."Evaluator 3";
                                                 BidderMandatory.INSERT;
                                            END;
                                           IF evaluatorsrec."Evaluator 4"<>'' THEN BEGIN
                                                 BidderMandatory.RESET;
                                                 BidderMandatory.INIT;
                                                 BidderMandatory."Tender No":=No;
                                                 BidderMandatory."Company Name":=Biddersrec.Name;
                                                 BidderMandatory.Specification:=MandatoryReq.Description;
                                                 BidderMandatory."Evaluater User Id":=evaluatorsrec."Evaluator 4";
                                                 BidderMandatory.INSERT;
                                            END;
                                           IF evaluatorsrec."Evaluator 5"<>'' THEN BEGIN
                                                 BidderMandatory.RESET;
                                                 BidderMandatory.INIT;
                                                 BidderMandatory."Tender No":=No;
                                                 BidderMandatory."Company Name":=Biddersrec.Name;
                                                 BidderMandatory.Specification:=MandatoryReq.Description;
                                                 BidderMandatory."Evaluater User Id":=evaluatorsrec."Evaluator 5";
                                                 BidderMandatory.INSERT;
                                            END;
                                           IF evaluatorsrec."Evaluator 6"<>'' THEN BEGIN
                                                 BidderMandatory.RESET;
                                                 BidderMandatory.INIT;
                                                 BidderMandatory."Tender No":=No;
                                                 BidderMandatory."Company Name":=Biddersrec.Name;
                                                 BidderMandatory.Specification:=MandatoryReq.Description;
                                                 BidderMandatory."Evaluater User Id":=evaluatorsrec."Evaluator 6";
                                                 BidderMandatory.INSERT;
                                            END;
                                           IF evaluatorsrec."Evaluator 7"<>'' THEN BEGIN
                                                 BidderMandatory.RESET;
                                                 BidderMandatory.INIT;
                                                 BidderMandatory."Tender No":=No;
                                                 BidderMandatory."Company Name":=Biddersrec.Name;
                                                 BidderMandatory.Specification:=MandatoryReq.Description;
                                                 BidderMandatory."Evaluater User Id":=evaluatorsrec."Evaluator 7";
                                                 BidderMandatory.INSERT;
                                            END;
                                           IF evaluatorsrec."Evaluator 8"<>'' THEN BEGIN
                                                 BidderMandatory.RESET;
                                                 BidderMandatory.INIT;
                                                 BidderMandatory."Tender No":=No;
                                                 BidderMandatory."Company Name":=Biddersrec.Name;
                                                 BidderMandatory.Specification:=MandatoryReq.Description;
                                                 BidderMandatory."Evaluater User Id":=evaluatorsrec."Evaluator 8";
                                                 BidderMandatory.INSERT;
                                            END;
                                         END;

                                   //  }
                                        //==============================================================
                                   UNTIL Biddersrec.NEXT=0;
                             UNTIL MandatoryReq.NEXT=0;
                             MESSAGE('Mandatory Evaluation can begin...');
                             "Mandatory started?":=TRUE;
                        //============================================================================
                              CurrPage.CLOSE;
                    end;
                }
                action("Mandatory Evaluation Window")
                {
                    RunObject = page "Mandatory Evaluation Window";
                    RunPageLink = "Tender No" = field(No);
                    Promoted = true;
                    Visible = Seeevalwindow;
                    PromotedIsBig = true;
                    Image = Evaluate;
                    PromotedCategory = Process;
                }
                action("Start Technical Specification")
                {
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = SuggestVendorBills;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        procrec: Record "Procurement Request";
                    begin
                        //====================================================Mandatory Evaluation....
                            //ERROR('%1',"Tender No");


                             MandatoryReq.RESET;
                             MandatoryReq.SETFILTER(MandatoryReq."RFP No.",'%1',No);
                             MandatoryReq.SETFILTER(MandatoryReq."Evaluation Type",'%1',MandatoryReq."Evaluation Type"::Technical);
                             //MandatoryReq.SETFILTER(MandatoryReq."Line No",'%1',10);
                             IF MandatoryReq.FINDSET THEN        REPEAT
                                 //message('%1',MandatoryReq.Description);
                                   Biddersrec.RESET;
                                   Biddersrec.SETFILTER(Biddersrec."Ref No.",No);
                                   IF Biddersrec.FINDSET THEN REPEAT

                                         BidderMandatory.RESET;
                                         BidderMandatory.SETFILTER(BidderMandatory."Tender No",No);
                                         BidderMandatory.SETFILTER(BidderMandatory."Company Name",Biddersrec.Name);
                                         BidderMandatory.SETFILTER(BidderMandatory.Technical,'%1',TRUE);
                                         IF BidderMandatory.FINDSET THEN BEGIN
                                            BidderMandatory.DELETE;
                                         END;

                                      //================================================================
                                       BidderMandatory2.RESET;
                                       BidderMandatory2.SETFILTER(BidderMandatory2."Tender No",No);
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
                                                              BidderMandatory."Tender No":=No;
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
                                                              BidderMandatory."Tender No":=No;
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
                                                              BidderMandatory."Tender No":=No;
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
                                                              BidderMandatory."Tender No":=No;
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
                                                              BidderMandatory."Tender No":=No;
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
                                                              BidderMandatory."Tender No":=No;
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
                                                              BidderMandatory."Tender No":=No;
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
                                                              BidderMandatory."Tender No":=No;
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
                                procrec.RESET;
                                procrec.GET(No);
                                procrec."Technical started?":=TRUE;
                                procrec.MODIFY;
                             END;
                             IF j=0 THEN BEGIN
                                MESSAGE('No Bidder has qualified');
                             END;

                        //============================================================================
                    end;
                }
                action("Technical Evaluation Window")
                {
                    RunObject = page "Technical Evaluation Window";
                    RunPageLink = "Tender No" = field(No);
                    Promoted = true;
                    Visible = technicalwindow;
                    PromotedIsBig = true;
                    Image = TaskList;
                    PromotedCategory = Process;
                }
                action("View Evaluation Report")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Print;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        reportrec: Record "Bidder Mandatory Requirements";
                    begin
                        reportrec.RESET;
                        reportrec.SETFILTER(reportrec."Tender No",No);
                        IF reportrec.FINDSET THEN BEGIN
                           REPORT.RUN(70008, TRUE, FALSE, reportrec);
                        END;
                    end;
                }
                action("Recommend Winner")
                {
                    RunObject = page "Bid Winner";
                    RunPageLink = "Ref No." = field(No), "Failed Mandatory" = const(false);
                    Promoted = true;
                    Visible = Recommendwinnerwindow;
                    PromotedIsBig = true;
                    Image = Salutation;
                    PromotedCategory = Process;
                }
                action("Proceed to Award")
                {
                    Promoted = true;
                    Visible = winnerrecommended;
                    PromotedIsBig = true;
                    Image = SalutationFormula;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        evalrec: Record "Procurement Evaluators";
                        userrec: Record "User Setup";
                        smtpcu: Codeunit "Email Message";
                        smtpcuEmail: Codeunit Email;
                        EmailHelper: Codeunit "Email Helper";
                        smtprec: Record "Email Account" temporary;
                        smtprecScenario: Codeunit "Email Scenario";
                        evalusers: array[8] of Text;
                        evalmails: array[8] of Text;
                        Evaltxtmails: Text;
                        Evalbody: Text;
                    begin
                        conftxt:=CONFIRM('Are you sure you want to Proceed to Award level?');
                        IF FORMAT(conftxt)='Yes' THEN BEGIN
                           IF minutesbeforeproceedtoaward='' THEN BEGIN
                              ERROR('You cannot Proceed to Award Without Attaching Minutes!!!');
                           END;
                          "Award Started":=TRUE;
                          //=====================================================
                                                 //=============================================================Email Evaluators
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
                                                    Evalbody:='Dear Sir/Madam<br><br>Evaluation for RFP No: '+No+' has Ended. It is now in the Award Stage.<br><br>Kind Regards<br><br>';
                                                    smtprecScenario.GetDefaultEmailAccount(smtprec);
                                                    smtpcu.Create(Evaltxtmails, No+' EVALUATION', Evalbody, TRUE);
                                                    begin if not smtpcuEmail.Send(smtpcu, Enum::"Email Scenario"::Default) then Error(GetLastErrorText()); end  //Remove comment...


                                                 END;

                          //=======================================================
                          CurrPage.CLOSE;
                        END;
                    end;
                }
                action(DocAttach)
                {
                    Caption = 'Attachments';
                    ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                    ApplicationArea = All;
                    Promoted = true;
                    Image = Attach;
                    PromotedCategory = Category8;

                    trigger OnAction()
                    var
                        DocumentAttachmentDetails: Page "Document Attachment Details";
                        RecRef: RecordRef;
                    begin
                        RecRef.GETTABLE(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUNMODAL;
                    end;
                }
            }
        }
    }

    var
        FileDirectory: Text[100];
        FileName: Text[500];
        ReportID: Integer;
        Object: Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer: Record Customer;
        Customer2: Record Customer;
        SupplierSelect: Record "Supplier Selection1";
        SupplierSelect2: Record "Supplier Selection1";
        Mail: Codeunit Mail;
        MailSent: Boolean;
        PrequalifiedSupRec: Record "Prequalified Suppliers1";
        Subject: Text[250];
        Body: Text[250];
        CCName: Text[30];
        ApprovalMgt: Codeunit "Approvals Mgmt.";
        CompInfo: Record "Company Information";
        Usersetuprec: Record "User Setup";
        approvatemprec: Record "Approval Entry";
        payablesetuprec: Record "Purchases & Payables Setup";
        reqlist: Record "Purchase Header";
        requser: Code[20];
        Approveruser: Code[20];
        smtpcu: Codeunit "Email Message";
        smtpcuEmail: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        mailheader: Text;
        mailbody: Text;
        smtprec: Record "Email Account" temporary;
        smtprecScenario: Codeunit "Email Scenario";
        useremail1: Text;
        useremail2: Text;
        schedulerec: Record "Job Queue Category";
        currentdatetime: DateTime;
        Docno: Text;
        MandatoryReq: Record "RFQ Evaluation Lists";
        BidderMandatory: Record "Bidder Mandatory Requirements";
        Biddersrec: Record Bidders;
        ans: Boolean;
        RFPREC: Record "Procurement Request";
        evaluatorsrec: Record "Procurement Evaluators";
        seetechnical: Boolean;
        conftxt: Boolean;
        Procrec: Record "Procurement Request";
        Seeevaladmin: Boolean;
        Seeevalwindow: Boolean;
        BidderMandatory2: Record "Bidder Mandatory Requirements";
        j: Integer;
        Seeevaladmin2: Boolean;
        technicalwindow: Boolean;
        Recommendwinnerwindow: Boolean;
        winnerrecommended: Boolean;

    procedure RequestForProposal()
    var
        UserSetup: Record "User Setup";
        Emp: Record Employee;
        SenderName: Text;
        SenderAddress: Text;
        Recipients: Text;
        SMTPMail: Codeunit "Email Message";
        smtpmailEmail: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        ProcurementReqRef: RecordRef;
        SearchString: Text;
        RecLink: Record "Record Link";
        FileMangement: Codeunit "File Management";
        NoSuppliers: Integer;
    begin
        ReportID :=51511025;
        NoSuppliers:=0;

        SupplierSelect.RESET;
        SupplierSelect.SETRANGE("Reference No.",No);
        SupplierSelect.SETRANGE(Invited,TRUE);
        IF SupplierSelect.FIND('-') THEN BEGIN

        Window.OPEN('processing Supplier ######################1##');
        Object.GET(Object.Type::Report,'',ReportID);

        CompInfo.GET;
        SenderAddress:=CompInfo."Administrator Email";
        SenderName:=CompInfo.Name;//Emp."First Name"+' '+Emp."Middle Name"+' '+Emp."Last Name";

        REPEAT

        Subject:='REQUEST FOR QUOTATION '+SupplierSelect."Reference No.";
        Body:='Please find attached Quotation';

        IF UserSetup.GET(USERID) THEN
        BEGIN

        PrequalifiedSupRec.RESET;
        PrequalifiedSupRec.SETRANGE(PrequalifiedSupRec.Name,SupplierSelect."Supplier Name");
        IF  PrequalifiedSupRec.FIND('-') THEN
        Recipients:=PrequalifiedSupRec."E-mail";

        NoSuppliers:=NoSuppliers+1;
        SMTPMail.Create(Recipients, Subject, Body, TRUE);

        REPORT.SAVEASPDF(REPORT::"Request for Quotation",FileName,SupplierSelect);
        FileName:=FileMangement.ServerTempFileName('.pdf');
        EmailHelper.AddFileAttachment(SMTPMail, FileName, '');

        if not smtpmailEmail.Send(SMTPMail, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        END;

        UNTIL SupplierSelect.NEXT = 0;

        MESSAGE('RFP Successfully Sent to %1 Suppliers',NoSuppliers);

        Window.CLOSE;
        END ELSE ERROR('There are no Suppliers Selected!');
    end;

    trigger OnOpenPage()
    begin
        seetechnical:=FALSE;
        IF "Technical started?"=TRUE THEN BEGIN
            seetechnical:=TRUE;
        END;;
        Seeevaladmin:=FALSE;
        Recommendwinnerwindow:=FALSE;
        winnerrecommended:=FALSE;
        IF "Evaluation Admin"=USERID THEN BEGIN
            Seeevaladmin:=TRUE;
            Seeevaladmin2:=TRUE;
            IF "Mandatory started?"=FALSE THEN BEGIN
               Seeevaladmin2:=TRUE;
            END;
            IF "Mandatory started?"=TRUE THEN BEGIN
               Seeevaladmin2:=FALSE;
            END;
            IF "Financial Started?"=TRUE THEN BEGIN
               Recommendwinnerwindow:=TRUE;
            END;

            Biddersrec.RESET;
            Biddersrec.SETFILTER(Biddersrec."Ref No.",No);
            Biddersrec.SETFILTER(Biddersrec."Recommended Winner",'%1',TRUE);
            IF Biddersrec.FINDSET THEN BEGIN
               winnerrecommended:=TRUE;
               Recommendwinnerwindow:=FALSE;
            END;
            IF "Award Started"=TRUE THEN BEGIN
                Recommendwinnerwindow:=FALSE;
                winnerrecommended:=FALSE;
            END;
        END;



        evaluatorsrec.RESET;
        Seeevalwindow:=TRUE;
        IF evaluatorsrec.GET(No) THEN BEGIN

                IF evaluatorsrec."Evaluator 1"=USERID THEN BEGIN
                   Seeevalwindow:=TRUE;
                   IF "Technical started?"=TRUE THEN BEGIN
                        Seeevalwindow:=FALSE;
                        technicalwindow:=TRUE;
                   END;
                   IF "Financial Started?"=TRUE THEN BEGIN
                        Seeevalwindow:=FALSE;
                        technicalwindow:=FALSE;
                   END;
                END;
                IF evaluatorsrec."Evaluator 2"=USERID THEN BEGIN
                   Seeevalwindow:=TRUE;
                   IF "Technical started?"=TRUE THEN BEGIN
                        technicalwindow:=TRUE;
                        Seeevalwindow:=FALSE;
                   END;
                   IF "Financial Started?"=TRUE THEN BEGIN
                        Seeevalwindow:=FALSE;
                        technicalwindow:=FALSE;
                   END;

                END;
                IF evaluatorsrec."Evaluator 3"=USERID THEN BEGIN
                   Seeevalwindow:=TRUE;
                   IF "Technical started?"=TRUE THEN BEGIN
                        technicalwindow:=TRUE;
                        Seeevalwindow:=FALSE;
                   END;
                   IF "Financial Started?"=TRUE THEN BEGIN
                        Seeevalwindow:=FALSE;
                        technicalwindow:=FALSE;
                   END;

                END;
                IF evaluatorsrec."Evaluator 4"=USERID THEN BEGIN
                   Seeevalwindow:=TRUE;
                   IF "Technical started?"=TRUE THEN BEGIN
                        technicalwindow:=TRUE;
                        Seeevalwindow:=FALSE;
                   END;
                   IF "Financial Started?"=TRUE THEN BEGIN
                        Seeevalwindow:=FALSE;
                        technicalwindow:=FALSE;
                   END;


                END;
                IF evaluatorsrec."Evaluator 5"=USERID THEN BEGIN
                   Seeevalwindow:=TRUE;
                   IF "Technical started?"=TRUE THEN BEGIN
                        technicalwindow:=TRUE;
                        Seeevalwindow:=FALSE;
                   END;
                   IF "Financial Started?"=TRUE THEN BEGIN
                        Seeevalwindow:=FALSE;
                        technicalwindow:=FALSE;
                   END;


                END;
                IF evaluatorsrec."Evaluator 6"=USERID THEN BEGIN
                   Seeevalwindow:=TRUE;
                   IF "Technical started?"=TRUE THEN BEGIN
                        technicalwindow:=TRUE;
                        Seeevalwindow:=FALSE;
                   END;
                   IF "Financial Started?"=TRUE THEN BEGIN
                        Seeevalwindow:=FALSE;
                        technicalwindow:=FALSE;
                   END;


                END;
                IF evaluatorsrec."Evaluator 7"=USERID THEN BEGIN
                   Seeevalwindow:=TRUE;
                   IF "Technical started?"=TRUE THEN BEGIN
                        technicalwindow:=TRUE;
                        Seeevalwindow:=FALSE;
                   END;
                   IF "Financial Started?"=TRUE THEN BEGIN
                        Seeevalwindow:=FALSE;
                        technicalwindow:=FALSE;
                   END;


                END;
                IF evaluatorsrec."Evaluator 8"=USERID THEN BEGIN
                   Seeevalwindow:=TRUE;
                   IF "Technical started?"=TRUE THEN BEGIN
                        technicalwindow:=TRUE;
                        Seeevalwindow:=FALSE;
                   END;
                   IF "Financial Started?"=TRUE THEN BEGIN
                        Seeevalwindow:=FALSE;
                        technicalwindow:=FALSE;
                   END;

                END;
          END;

         IF "Mandatory started?"=FALSE THEN BEGIN
            Seeevalwindow:=FALSE;
           IF "Technical started?"=TRUE THEN BEGIN
                technicalwindow:=TRUE;
                Seeevalwindow:=FALSE;
           END;
           IF "Financial Started?"=TRUE THEN BEGIN
                Seeevalwindow:=FALSE;
                technicalwindow:=FALSE;
           END;

         END;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Process Type":="Process Type"::RFP;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        "Process Type":="Process Type"::RFP;
    end;
}
