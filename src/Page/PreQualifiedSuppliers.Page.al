page 70001 "Pre Qualified Suppliers"
{
    Caption = 'Pre Qualified Received';
    SourceTable = "Prequalified Suppliers1";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Vendor No"; "Vendor No")
                {
                }
                field("Fiscal Year"; "Fiscal Year")
                {
                    Editable = seetitbl;
                }
                field(Name; Name)
                {
                    Editable = seetitbl;
                }
                field(Selected; Selected)
                {

                    trigger OnValidate()
                    var
                        rec1: Record "Supplier Selection1";
                    begin
                        IF Selected=TRUE THEN BEGIN
                              IF bdno2<>'' THEN BEGIN
                                 //ERROR('...1');
                                 "Ref No.":=bdno2;
                                 VALIDATE("Ref No.");
                                  rec1.RESET;
                                  rec1.INIT;
                                  rec1."Reference No.":="Ref No.";
                                  rec1."Supplier Name":=Name;
                                  rec1."Supplier Category":=Category;
                                  rec1.INSERT;
                                  "Ref No.":=bdno2;

                              END;
                        END;
                        IF Selected=TRUE THEN BEGIN
                           //"Ref No.":='';
                        END;

                        IF Selected=FALSE THEN BEGIN
                          IF bdno2<>'' THEN BEGIN
                              rec1.RESET;
                              rec1.SETFILTER(rec1."Reference No.","Ref No.");
                              rec1.SETFILTER(rec1."Supplier Name",'%1',Name);
                              rec1.SETFILTER(rec1."Supplier Category",'%1',Category);
                              IF rec1.FINDSET THEN BEGIN
                               rec1.DELETE;
                              END;
                         END;
                        END;
                    end;
                }
                field("E-mail"; "E-mail")
                {
                    Editable = seetitbl;
                }
                field("Contact Person"; "Contact Person")
                {
                    Editable = seetitbl;
                }
                field("Company PIN No"; "Company PIN No")
                {
                    Editable = seetitbl;
                }
                field("Physical Address"; "Physical Address")
                {
                    Editable = seetitbl;
                }
                field(City; City)
                {
                    Editable = seetitbl;
                }
                field("Mobile No"; "Mobile No")
                {
                    Editable = seetitbl;
                }
                field(Category; Category)
                {
                    Editable = seetitbl;
                }
                field("Category Name"; "Category Name")
                {
                    Editable = seetitbl;
                }
                field("Supplier Type"; "Supplier Type")
                {
                    Editable = seetitbl;
                }
                field("Director 1 Name"; "Director 1 Name")
                {
                    Editable = seetitbl;
                }
                field("Director 2 Name"; "Director 2 Name")
                {
                    Editable = seetitbl;
                }
                field("Director 3 Name"; "Director 3 Name")
                {
                    Editable = seetitbl;
                }
                field("Ref No."; "Ref No.")
                {
                    Editable = seetitbl;
                }
                field("Pre Qualified"; "Pre Qualified")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Start Evaluation")
            {
                Promoted = true;
                Visible = seetit2;
                PromotedIsBig = true;
                Image = SetupPayment;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    rec2: Record "Quotations Evaluation";
                    rec3: Record "Procurement Request";
                    rec5: Record "Procurement Request";
                    rec7: Record "Quotations Evaluation";
                    rec8: Record "Quotations Evaluation";
                    reqlines: Record "Procurement Request Lines";
                    rec9: Record "Quotations Evaluation";
                    rec10: Record "Quotations Evaluation";
                    I: Integer;
                    J: Integer;
                    rec51: Record "Quotations Evaluation";
                begin
                    rec3.RESET;
                    IF rec3.GET(bdno2) THEN BEGIN
                        IF rec3."In Technical?"=TRUE THEN BEGIN
                          // ERROR('Technical Evaluation has already happened for this Quotation...');
                        END;
                    END;
                    rec2.RESET;
                    Rec.SETRANGE("Ref No.","Ref No.");
                    Rec.SETFILTER(Selected,'%1',TRUE);
                    IF Rec.FINDSET THEN BEGIN
                      REPEAT
                       rec2.INIT;
                       rec2.TRANSFERFIELDS(Rec);
                       rec2."Ref No.":=bdno2;
                       rec2.INSERT;

                    //added to be pushed to bidders
                    ProcurementLines.RESET;
                    ProcurementLines.SETRANGE(ProcurementLines."Requisition No","Ref No.");
                    //ProcurementLines.SETRANGE(ProcurementLines."Requisition No",No);
                    IF ProcurementLines.FIND('-') THEN BEGIN
                     REPEAT
                     //ProcurementLines.CALCFIELDS(Specifications); 28.11.2019 Hunaina
                      TenderBids.RESET;
                      TenderBids.SETRANGE(contactNo,"Contact No");
                      TenderBids.SETRANGE("Requisition No","Ref No.");
                      TenderBids.SETFILTER(Amount,'<>%1',0);
                      IF TenderBids.FINDSET THEN BEGIN

                      TenderBids."Bidder Name":=Name;
                      TenderBids."Bidder Email":="E-mail";
                      TenderBids.Type:=ProcurementLines.Type;
                      TenderBids.No:=ProcurementLines.No;
                      TenderBids.Description:=ProcurementLines.Specifications;
                     // TenderBids.Description:=ProcurementLines.Description;//commented for Nacosti
                      //IF NOT TenderBids.GET(TenderBids."Requisition No",TenderBids."Bidder Name",TenderBids."Bidder Email") THEN
                      TenderBids.MODIFY;
                      END ELSE BEGIN
                      //MESSAGE('Req No %1,Bidder Name %2,Bidder Email %3,No%4',"Ref No.",Name,"E-mail",ProcurementLines.No);
                      TenderBids.INIT;
                      TenderBids."Requisition No":="Ref No.";
                      TenderBids."Bidder Name":=Name;
                      TenderBids."Bidder Email":="E-mail";
                      TenderBids."Line No":=ProcurementLines."Line No";
                      TenderBids.Type:=ProcurementLines.Type;
                      TenderBids.No:=ProcurementLines.No;
                      TenderBids.Description:=ProcurementLines.Specifications;
                      //TenderBids.Description:=ProcurementLines.Description;//commented for Nacosti
                      IF NOT TenderBids.GET(TenderBids."Requisition No",TenderBids."Bidder Name",TenderBids."Bidder Email",TenderBids."Line No") THEN
                      TenderBids.INSERT;
                      END;
                    UNTIL ProcurementLines.NEXT=0;
                    END;
                    UNTIL Rec.NEXT=0;
                    END;



                    MESSAGE('Evaluation can begin in a separate Menu...');


                    rec3.RESET;
                    rec3.GET(bdno2);
                    rec3."In Technical?":=TRUE;
                    rec3.MODIFY;



                    IF rec3."Does Not Require TOR"=TRUE THEN BEGIN
                                            //==========================================================================================================================
                                            rec5.RESET;
                                            rec5.GET("Ref No.");

                                            IF rec5."In Financial?"=TRUE THEN BEGIN
                                               ERROR('The Quotation is already in Financial stage. Please Find it in the next stage.');
                                            END;
                                            //ERROR('%1',"Ref No.");
                                            rec51.RESET;
                                            rec51.SETFILTER(rec51."Ref No.","Ref No.");
                                            rec51.SETFILTER("Passes Technical?",'%1',TRUE);
                                            IF Rec.FINDSET THEN BEGIN
                                               MESSAGE('Finanncial Evaluation can begin in a separate Menu..');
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


                                            //==========================================================================================================================
                    END;
                    CurrPage.CLOSE;
                end;
            }
            action(Bidders)
            {
                RunObject = page Bidders;
                Visible = false;
            }
            action(Action23)
            {
                Caption = 'Create';
                Promoted = true;
                PromotedIsBig = true;
                Image = CustomerContact;

                trigger OnAction()
                begin
                    IF "Pre Qualified"=TRUE THEN
                    CreateVend(Rec);
                end;
            }
            action("Load Prequalified Suppliers")
            {
                Promoted = true;
                Image = Lock;

                trigger OnAction()
                begin
                    LoadPreQualifiedVend(Rec);
                end;
            }
        }
    }

    var
        bdno2: Code[50];
        seetitbl: Boolean;
        recit: Record "Procurement Request";
        seetit2: Boolean;
        dialogbd: Dialog;
        ProcurementLines: Record "Procurement Request Lines";
        TenderBids: Record "Tender Bids";

    procedure GetRefnopg(bdno: Code[50])
    begin
        bdno2:=bdno;
    end;

    trigger OnOpenPage()
    begin

        //Message('%1',bdno2);
        seetitbl:=TRUE;
        recit.RESET;
        IF recit.GET(bdno2) THEN BEGIN
          IF recit.Status<>recit.Status::Open THEN BEGIN
             seetitbl:=FALSE;
          END;
          IF recit."Quotation Evaluation"=TRUE THEN BEGIN
             seetit2:=TRUE;
          END;
        END;
    end;

    trigger OnAfterGetRecord()
    begin
        IF bdno2<>"Ref No." THEN BEGIN
          Selected:=FALSE;
          "Ref No.":='';
        END;
    end;
}
