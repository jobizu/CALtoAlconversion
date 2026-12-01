report 70008 "Evaluation Report"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Mandatory; "Bidder Mandatory Requirements")
        {
            DataItemTableView = where(Technical = filter(false), Finacial = filter(false));
            RequestFilterHeading = 'Mandatory Requirements';
            column(Specification_Mandatory; Mandatory.Specification)
            {
            }
            column(Complied_Mandatory; Compliedtxt)
            {
            }
            column(EvaluaterUserId_Mandatory; Mandatory."Evaluater User Id")
            {
            }
            column(CompanyName_Mandatory; Mandatory."Company Name")
            {
            }
            column(Ref_no; Mandatory."Tender No")
            {
            }
            column(logo; corec.Picture)
            {
            }
            column(passedmandatory; passedmandatory)
            {
            }
            column(i; i)
            {
            }

            trigger OnPreDataItem()
            begin
                corec.CALCFIELDS(corec.Picture);
                Compliedtxt:='No';
                //======================================================
                 bidderrec.RESET;
                 bidderrec.SETFILTER(bidderrec."Ref No.",Mandatory."Tender No");
                 IF bidderrec.FINDSET THEN REPEAT
                    bidderrec."Failed Mandatory":=FALSE;
                    bidderrec.MODIFY;
                 UNTIL bidderrec.NEXT=0;

                 bidderrec.RESET;
                 bidderrec.SETFILTER(bidderrec."Ref No.",Mandatory."Tender No");
                 IF bidderrec.FINDSET THEN REPEAT
                    mandrec.RESET;
                    mandrec.SETFILTER(mandrec."Tender No",Mandatory."Tender No");
                    mandrec.SETFILTER(mandrec."Company Name",bidderrec.Name);
                    mandrec.SETFILTER(mandrec.Technical,'%1',FALSE);
                    mandrec.SETFILTER(mandrec.Complied,'%1',FALSE);
                    IF mandrec.FINDSET THEN BEGIN
                        bidderrec."Failed Mandatory":=TRUE;
                        bidderrec.MODIFY;
                    END;
                 UNTIL bidderrec.NEXT=0;

                //======================================================
                //i:=1;
                SETFILTER(Mandatory."Company Name",'<>%1','');
            end;

            trigger OnAfterGetRecord()
            begin
                 Compliedtxt:='No';
                 passedmandatory:='Yes';
                 IF Mandatory.Complied=TRUE THEN BEGIN
                    Compliedtxt:='Yes';
                 END;
                //=====================================Successful Bidders in Mandatory
                 bidderrec.RESET;
                 bidderrec.SETFILTER(bidderrec."Ref No.",Mandatory."Tender No");
                 bidderrec.SETFILTER(bidderrec.Name,'%1',Mandatory."Company Name");
                 IF bidderrec.FINDSET THEN BEGIN
                     IF Mandatory.Complied=FALSE THEN BEGIN
                        passedmandatory:='No';
                     END;
                     IF bidderrec."Failed Mandatory"=TRUE THEN BEGIN
                        passedmandatory:='No';
                        i:=1000;
                     END;
                     IF bidderrec."Failed Mandatory"=FALSE THEN BEGIN
                        IF previousvend<>Mandatory."Company Name" THEN BEGIN
                           i:=0;
                           //message('%1..%2',previousvend,Mandatory."Company Name");
                        END;
                            previousvend:=Mandatory."Company Name";
                            passedmandatory:='Yes';
                            i+=1;
                            IF Mandatory.Complied=FALSE THEN BEGIN
                               passedmandatory:='No';
                               i+=1000;
                            END;


                     END;
                     IF i=0 THEN BEGIN
                        CurrReport.SKIP;
                     END;

                 END;
                //====================================================================
                //message('%1',i);
            end;
        }
        dataitem(Financial; "Bidder Mandatory Requirements")
        {
            DataItemTableView = where(Technical = const(true));
            RequestFilterHeading = 'Technical Requirements';
            column(Specification_Financial; Financial.Specification)
            {
            }
            column(Technicalscore_Financial; Financial."Technical score")
            {
            }
            column(SystemScore_Financial; Financial."System Score")
            {
            }
            column(EvaluaterUserId_Financial; Financial."Evaluater User Id")
            {
            }
            column(CompanyName_Financial; Financial."Company Name")
            {
            }
            column(TechnicalMaximumScore_Financial; Financial."Technical Maximum Score")
            {
            }
            column(Financialavg; Financialavg)
            {
            }
            column(J; j)
            {
            }
            column(Financialthreshold; Financialthreshold)
            {
            }
            column(k; k)
            {
            }
            column(Financialquote; Financialquote)
            {
            }
            column(financialscore; financialscore)
            {
            }
            column(leastfinancial; leastfinancial)
            {
            }
            column(biddingwinner; biddingwinner)
            {
            }

            trigger OnPreDataItem()
            begin
                Financial.SETRANGE(Financial."Tender No",Mandatory."Tender No");
                //===========================================================================
                procrec.RESET;
                procrec.SETFILTER(procrec.No,Mandatory."Tender No");
                IF procrec.FINDSET THEN BEGIN
                   Financialthreshold:=procrec."Technical Score";
                END;
                //===========================================================================
                //message('%1',Financialthreshold);
            end;

            trigger OnAfterGetRecord()
            begin
                //k+=1;
                finacialrec.RESET;
                 bidderrec.RESET;
                 bidderrec.SETFILTER(bidderrec."Ref No.",Financial."Tender No");
                 bidderrec.SETFILTER(bidderrec.Name,'%1',Financial."Company Name");
                 IF bidderrec.FINDSET THEN BEGIN
                     IF bidderrec."Failed Mandatory"=TRUE THEN BEGIN
                        CurrReport.SKIP;
                     END;
                     IF bidderrec."Failed Mandatory"=FALSE THEN BEGIN
                         j:=0; Financialtot:=0; Financialavg:=0;
                         finacialrec.RESET;
                         finacialrec.SETFILTER(finacialrec."Tender No",Financial."Tender No");
                         finacialrec.SETFILTER(finacialrec."Company Name",Financial."Company Name");
                         finacialrec.SETFILTER(finacialrec.Technical,'%1',TRUE);
                         IF finacialrec.FINDSET THEN REPEAT
                            Financialtot:=Financialtot+finacialrec."System Score";
                            j+=1;         //message('%1',finacialrec."System Score");
                         UNTIL finacialrec.NEXT=0;
                         Financialavg:=Financialtot/j;

                         //IF (((Financialquote<=bidderrec."Quoted Amount") and (bidderrec."Quoted Amount">0)) and (Financialquote>0)) then begin
                         //   leastfinancial:=Financialquote;
                         //end;
                         IF bidderrec."Quoted Amount">0 THEN BEGIN
                            Financialquote:=bidderrec."Quoted Amount";
                            IF leastfinancial>Financialquote THEN BEGIN
                               leastfinancial:=Financialquote;
                            END;
                            IF leastfinancial<Financialquote THEN BEGIN
                               IF leastfinancial=0 THEN BEGIN
                                  leastfinancial:=Financialquote;
                               END;
                            END;
                            //MESSAGE('least %1..quote:%2',leastfinancial,Financialquote);
                            biddingwinner:='';
                            IF bidderrec."Recommended Winner"=TRUE THEN BEGIN
                               biddingwinner:=bidderrec.Name;
                            END;
                         END;

                     END;

                 END;
                        //message('%1',Financialavg);
                        IF previousvend2<>Financial."Company Name" THEN BEGIN
                          k:=1
                        END;
                        IF previousvend2=Financial."Company Name" THEN BEGIN
                          k:=k+1
                        END;

                        previousvend2:=Financial."Company Name";
                       // k:=k+1;

                //message('%1..%2',k,Financial."Company Name");
                //message('%1',Financialthreshold);
                //MESSAGE('%1',leastfinancial);
                IF Financialquote=0 THEN BEGIN
                   Financialquote:=1;
                END ;
                financialscore:=ROUND(leastfinancial/Financialquote*(100-Financialthreshold),0.02);
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/EvaluationReport.rdlc';
        }
    }

    var
        corec: Record "Company Information";
        avoidrep: array[100000] of Text;
        i: Integer;
        j: Integer;
        Compliedtxt: Text;
        procrec: Record "Procurement Request";
        bidderrec: Record Bidders;
        passedmandatory: Text;
        previousvend: Text;
        finacialrec: Record "Bidder Mandatory Requirements";
        Financialtot: Decimal;
        Financialavg: Decimal;
        Financialthreshold: Decimal;
        previousvend2: Text;
        k: Integer;
        Financialquote: Decimal;
        financialscore: Decimal;
        leastfinancial: Decimal;
        leastfinancial2: Decimal;
        biddingwinner: Text;
        mandrec: Record "Bidder Mandatory Requirements";
}
