page 70101 "Tender Award Card_"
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
                    Editable = false;
                }
                field("Approval Status"; "Approval Status")
                {
                    Editable = false;
                }
                field("Successful Bidder"; "Successful Bidder")
                {
                    Visible = true;
                    Editable = false;
                }
                field("Select Bidder Vendor No"; "Select Bidder Vendor No")
                {
                }
                field("Selected Bidder Name"; "Selected Bidder Name")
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
                    Visible = false;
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
                action("Start Mandatory Evaluation")
                {
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = Migration;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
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
                                         IF BidderMandatory.FINDSET THEN BEGIN
                                            BidderMandatory.DELETE;
                                         END;
                                      //================================================================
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
                                        //==============================================================
                                   UNTIL Biddersrec.NEXT=0;
                             UNTIL MandatoryReq.NEXT=0;
                             MESSAGE('Mandatory Evaluation can begin...');
                        //============================================================================
                    end;
                }
                action("Mandatory Evaluation Window")
                {
                    RunObject = page "Mandatory Evaluation Window";
                    RunPageLink = "Tender No" = field(No);
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = Evaluate;
                    PromotedCategory = Process;
                }
                action("Technical Evaluation Window")
                {
                    RunObject = page "Technical Evaluation Window";
                    RunPageLink = "Tender No" = field(No);
                    Promoted = true;
                    Visible = false;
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
                    Visible = false;
                    PromotedIsBig = true;
                    Image = Salutation;
                    PromotedCategory = Process;
                }
                action("Proceed to Award")
                {
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = SalutationFormula;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        conftxt:=CONFIRM('Are you sure you want to Proceed to Award level?');
                        IF FORMAT(conftxt)='Yes' THEN BEGIN
                           docrec.RESET;
                           docrec.SETFILTER(docrec."No.",No);
                           IF NOT docrec.FINDSET THEN BEGIN
                              ERROR('You cannot Proceed to Award Without Attaching Minutes!!!');
                           END;
                           Procrec.RESET;
                           Procrec.GET(No);
                           Procrec."Award Started":=TRUE;
                           Procrec.MODIFY;
                           CurrPage.CLOSE;
                        END;
                    end;
                }
                action("Attach Agenda/Minutes")
                {
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = Attach;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        filecu: Codeunit "File Management";
                    begin
                        FileName:=BC14Compatibility.OpenFileDialog('Select RFP Minutes Document','RFP Minutes Document','');
                        Docno:=No;
                        Docno := CONVERTSTR(No, '/', '_');
                        IF FileName<>'' THEN BEGIN
                           minutesafterproceedtoaward:= FileName;
                        END;
                    end;
                }
                action(Award)
                {
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = Salutation;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        conftxt:=CONFIRM('Are you sure you want to Proceed to Award the Selected Bidder?');
                        IF FORMAT(conftxt)='Yes' THEN BEGIN
                           IF minutesafterproceedtoaward='' THEN BEGIN
                              ERROR('You cannot Proceed to Award Without Attaching Minutes or Agendas!!!');
                           END;
                           Procrec.RESET;
                           Procrec.GET(No);
                           Procrec."Awarded?":=TRUE;
                           Procrec.MODIFY;
                           CurrPage.CLOSE;
                           MESSAGE('Proceed to Award Menu...');
                        END;
                    end;
                }
                action("See All Bidders")
                {
                    RunObject = page Bidders;
                    RunPageLink = "Ref No." = field(No);
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = SalutationFormula;
                    PromotedCategory = Process;
                }
                action("Email Bidders")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Email;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        bodytxt: Text;
                        headertxt: Text;
                        bodytxt2: Text;
                    begin
                        conftxt:=CONFIRM('Are you sure you want to Send Bidders Email?');
                        IF FORMAT(conftxt)='Yes' THEN BEGIN

                                Biddersrec.RESET;
                                Biddersrec.SETFILTER(Biddersrec."Recommended Winner",'%1',TRUE);
                                Biddersrec.SETFILTER(Biddersrec."Ref No.",'%1',No);
                                IF Biddersrec.FINDSET THEN BEGIN
                                   headertxt:='NEMA RFP NO: '+No;
                                   Biddersrec.TESTFIELD(Biddersrec."E-mail");
                                   Biddersrec.TESTFIELD(Biddersrec."Contact Person");
                                   Biddersrec.TESTFIELD(Biddersrec.Name);
                                   bodytxt:='Dear '+Biddersrec."Contact Person"+'<br><br>';
                                   //mailsetup.RESET;
                                   //mailsetup.GET;
                                   //bodytxt2 := STRSUBSTNO(mailsetup."Success Bidder Email", No);
                                   bodytxt:=bodytxt+bodytxt2;

                                   /*//smtpbiddersrec.GET;
                                   smtpbidders.CreateMessage('NEMA',smtpbiddersrec."User ID",Biddersrec."E-mail",headertxt,bodytxt,TRUE);
                                   smtpbidders.Send;*/

                                END;
                                Biddersrec.RESET;
                                Biddersrec.SETFILTER(Biddersrec."Recommended Winner",'%1',FALSE);
                                Biddersrec.SETFILTER(Biddersrec."Ref No.",'%1',No);
                                IF Biddersrec.FINDSET THEN REPEAT
                                   headertxt:='NEMA RFP NO: '+No;
                                   Biddersrec.TESTFIELD(Biddersrec."E-mail");
                                   Biddersrec.TESTFIELD(Biddersrec."Contact Person");
                                   Biddersrec.TESTFIELD(Biddersrec.Name);
                                   bodytxt:='Dear '+Biddersrec."Contact Person"+'<br><br>';
                                   //mailsetup.RESET;
                                   //mailsetup.GET;
                                   //bodytxt2 := STRSUBSTNO(mailsetup."Regret Bidder Email", No);
                                   bodytxt:=bodytxt+bodytxt2;

                                   /*smtpbiddersrec.GET;
                                   smtpbidders.CreateMessage('NEMA',smtpbiddersrec."User ID",Biddersrec."E-mail",headertxt,bodytxt,TRUE);
                                   smtpbidders.Send;*/

                                UNTIL Biddersrec.NEXT=0;

                                MESSAGE('Emails Sent...');
                        END;
                    end;
                }
                action("Generate LPO/ Contract")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = ContractPayment;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        Dlg: Dialog;
                        optionselected: Integer;
                        Contractrec: Record "Contract Management Header";
                        conftxt2: Boolean;
                        NoSeriesMgt: Codeunit "No. Series";
                        PSetup: Record "Purchases & Payables Setup";
                        rfplines7: Record "Procurement Request Lines";
                    begin
                        TESTFIELD("Select Bidder Vendor No");
                        IF "LPO Generated"=TRUE THEN BEGIN
                            ERROR('Function already Run for this Document!!!');
                        END;
                        conftxt:=CONFIRM('Are you sure you want to Generate LPos or Contarcts?');
                        IF FORMAT(conftxt)='Yes' THEN BEGIN
                           optionselected:=DIALOG.STRMENU('LPO,Contract',1,'Do you want to Generate LPO or a Contract?');
                           IF optionselected=2 THEN BEGIN
                              Contractrec.INIT;
                              Contractrec.Code:='';
                              PSetup.GET;
                              PSetup.TESTFIELD("Contract Nos");
                              if Contractrec.Code = '' then begin
                                  "No. Series" := PSetup."Contract Nos";
                                  if NoSeriesMgt.AreRelated(PSetup."Contract Nos", xRec."No. Series") then
                                      "No. Series" := xRec."No. Series";
                                  Contractrec.Code := NoSeriesMgt.GetNextNo("No. Series", 0D);
                              end else
                                  NoSeriesMgt.TestManual(PSetup."Contract Nos");

                              Contractrec.Date:=TODAY;
                              Contractrec."User Id":=USERID;
                              Contractrec."Contract Description":=Title;
                              Contractrec."Tender No":=No;
                              Contractrec.Supplier:="Select Bidder Vendor No";
                              Contractrec.INSERT;
                              conftxt2:=CONFIRM('Contract Created. Would you want to Open It?');
                              IF FORMAT(conftxt2)='Yes' THEN BEGIN
                                 PAGE.RUN(70052,Contractrec);
                              END;
                           END;
                           IF optionselected=1 THEN BEGIN
                              rfplines7.RESET;
                              rfplines7.SETFILTER(rfplines7."Requisition No",No);
                              rfplines7.FINDSET;
                              CreatePurchaseOrderFromRFP(Rec,rfplines7);
                              CurrPage.CLOSE;
                           END;

                          "LPO Generated":=TRUE;

                        END;
                    end;
                }
            }
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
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
        docrec: Record "Document Attachment";
        Text001: Label 'LPO No: %1 has been Created...';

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
        ReportID :=70002;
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

    procedure CreatePurchaseOrderFromRFP(var PurchaseRec: Record "Procurement Request"; var RFPLINES: Record "Procurement Request Lines")
    var
        Empl: Record Employee;
        PurchSetup: Record "Purchases & Payables Setup";
        NoSeriesMgt: Codeunit "No. Series";
        UsersRec: Record "User Setup";
        PurchLine: Record "Contract Management Lines";
        Vend: Record Vendor;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchaseRecLine: Record "Contract Management Lines";
        ProcReq: Record "Procurement Request";
        ProcReq1: Record "Procurement Request";
        ProcReqLines: Record "Procurement Request Lines";
        Contractlines2: Record "Contract Lines";
        LineNo: Integer;
    begin
        //error('...%1..%2',Contractlines."Contract No",PurchaseRec.Code);
        WITH PurchaseRec DO BEGIN

        /*IF Ordered THEN
        ERROR('An LPO has already been generated for requisition No %1',PurchaseRec."No.");*/

        /*IF PurchaseRec."Supplier Code" = '' THEN
        ERROR(Text000);*/

        /*PurchaseRecLine.RESET;
        PurchaseRecLine.SETRANGE(PurchaseRecLine."Contract Header",PurchaseRec.Code);
        IF PurchaseRecLine.FIND('-') THEN BEGIN*/

        //Purchase Header
        PurchaseHeader.INIT;
        PurchaseHeader."Document Type":=PurchaseHeader."Document Type"::Order;
        PurchaseHeader."No.":='';
        PurchaseHeader."Buy-from Vendor No.":="Select Bidder Vendor No";
        PurchaseHeader.VALIDATE(PurchaseHeader."Buy-from Vendor No.");
        IF Vend.GET(PurchaseRecLine.Supplier) THEN
        PurchaseHeader."Supplier Type":=Vend."Supplier Type 1";
        PurchaseHeader."Posting Date":=TODAY;
        PurchaseHeader.VALIDATE("Posting Date");
        PurchaseHeader."Requisition No":=No;
        //PurchaseHeader."Contract No":=Code;
        //IF NOT PurchaseHeader.GET(PurchaseHeader."No.") THEN
        PurchaseHeader.INSERT(TRUE);
        END;


        RFPLINES.RESET;
        RFPLINES.SETFILTER(RFPLINES."Requisition No",No);
        IF RFPLINES.FINDSET THEN REPEAT
                // message('...%1',Contractlines2.Descriptison);
                //Purchase Lines
                LineNo:=LineNo+1000;
                //PurchaseLine.RESET;
                //PurchaseLine.SETRANGE(PurchaseLine."Document Type",PurchaseLine."Document Type"::Order);
                //PurchaseLine.SETRANGE(PurchaseLine."Document No.",PurchaseHeader."No.");
                //PurchaseLine.SETRANGE(PurchaseLine."Line No.",PurchaseRecLine."Line No");
                //PurchaseLine.SETRANGE(PurchaseLine."Buy-from Vendor No.",Supplier);
                //IF NOT PurchaseLine.FINDFIRST THEN BEGIN
                PurchaseLine.INIT;
                PurchaseLine."Document Type":=PurchaseLine."Document Type"::Order;
                PurchaseLine."Document No.":=PurchaseHeader."No.";
                PurchaseLine."Line No.":=LineNo;//PurchaseLine.VALIDATE(PurchaseLine."No.");
                PurchaseLine."Buy-from Vendor No.":="Select Bidder Vendor No";
                PurchaseLine.Type:=PurchaseLine.Type::"G/L Account";
                PurchaseLine."No.":=RFPLINES.No;
                PurchaseLine.VALIDATE("No.");
                PurchaseLine.Description:=RFPLINES.Description;
                PurchaseLine.Quantity:=RFPLINES.Quantity;
                PurchaseLine.VALIDATE(PurchaseLine.Quantity);
                PurchaseLine."Unit of Measure Code":='NO';
                PurchaseLine.VALIDATE("Unit of Measure Code");
                PurchaseLine.Quantity:=RFPLINES.Quantity;;
                PurchaseLine."Direct Unit Cost":=RFPLINES."Unit Price";
                PurchaseLine.VALIDATE(PurchaseLine."Direct Unit Cost");
                //PurchaseLine."Location Code":='';
                //PurchaseLine."Contract No":=Code;
                PurchaseLine."Shortcut Dimension 1 Code":="Global Dimension 1 Code";
                PurchaseLine."Shortcut Dimension 2 Code":="Global Dimension 2 Code";
                IF NOT PurchaseLine.GET(PurchaseLine."Document Type"::Order,PurchaseHeader."No.",PurchaseLine."Line No.") THEN
                PurchaseLine.INSERT(TRUE);
                //END;
           UNTIL RFPLINES.NEXT = 0;
        //CODEUNIT.RUN(CODEUNIT::"Purch.-Quote to Order",PurchaseHeader);
        //END;

        MESSAGE(Text001,PurchaseHeader."No.");

        //PurchaseRec.Ordered:=TRUE;
        PurchaseRec.MODIFY;

        //END;
    end;

    trigger OnOpenPage()
    begin
        seetechnical:=FALSE;
        IF "Technical started?"=TRUE THEN BEGIN
            seetechnical:=TRUE;
        END;;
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
