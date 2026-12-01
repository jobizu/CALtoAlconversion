xmlport 70001 "Import Manual Bids"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Bid Tabulation Line"; "Bid Tabulation Line")
            {
                XmlName = 'FER';
                fieldelement(Code; "Bid Tabulation Line"."Tabulation ID")
                {
                }
                fieldelement(IFS; "Bid Tabulation Line"."Invitation For Supply No")
                {
                }
                fieldelement(VendorPIN; "Bid Tabulation Line"."Vendor PIN")
                {
                }
                fieldelement(VendorName; "Bid Tabulation Line"."Bidder Name")
                {
                }
                fieldelement(AttendedPreBid; "Bid Tabulation Line"."Attended Pre-bid Conference")
                {
                }
                fieldelement(PreBidDate; "Bid Tabulation Line"."Prebid Conference Date")
                {
                }
                fieldelement(BidOpeningDate; "Bid Tabulation Line"."Bid Opening Date")
                {
                }
                fieldelement(LateBid; "Bid Tabulation Line"."Late Bid (Opening Stage)")
                {
                }
                fieldelement(Withdrawal; "Bid Tabulation Line"."Withdrawn Bid (Opening Stage)")
                {
                }
                fieldelement(SuccessfulBid; "Bid Tabulation Line"."Succesful Bid (Opening Stage)")
                {
                }
                fieldelement(PreliminaryDate; "Bid Tabulation Line"."Preliminary Evaluation Date")
                {
                }
                fieldelement(Responsive; "Bid Tabulation Line"."Responsive Bid")
                {
                }
                fieldelement(TechnicalDate; "Bid Tabulation Line"."Technical Evaluation Date")
                {
                }
                fieldelement(WeightedScoreTech; "Bid Tabulation Line"."Weighted Tech Score %")
                {
                }
                fieldelement(PassedTech; "Bid Tabulation Line"."Passed Tech Evaluation")
                {
                }
                fieldelement(FinalEvaluatedPrice; "Bid Tabulation Line"."Final Evaluated Bid Price")
                {
                }
                fieldelement(FinancialDate; "Bid Tabulation Line"."Financial Evaluation Date")
                {
                }
                fieldelement(WeightedScoreFIN; "Bid Tabulation Line"."Weighted Financial Score %")
                {
                }
                fieldelement(EvaluationRemarks; "Bid Tabulation Line"."Financial Evaluation Comm Rem")
                {
                }
                fieldelement(EvaluationDecision; "Bid Tabulation Line"."Evaluation Committee Recomm")
                {
                }

                trigger OnAfterInsertRecord()
                begin
                    Vend.RESET;
                    Vend.SETRANGE("VAT Registration No.","Bid Tabulation Line"."Vendor PIN");
                    IF Vend.FINDSET THEN BEGIN
                          Bid.RESET;
                          Bid.SETRANGE("IFS Code","Bid Tabulation Line"."Invitation For Supply No");
                          Bid.SETRANGE("Vendor No.",Vend."No.");
                          IF NOT Bid.FINDSET THEN BEGIN
                            Bid.INIT;
                            Bid.VALIDATE("Buy-from Vendor No.",Vend."No.");

                            Bid.INSERT(TRUE);
                            IF Bid.INSERT(TRUE) THEN BEGIN
                            Bid.VALIDATE("Invitation For Supply No","Bid Tabulation Line"."Invitation For Supply No");
                            Bid.MODIFY(TRUE);
                            END;

                            "Bid Tabulation Line"."Bidder No":=Vend."No.";
                            "Bid Tabulation Line"."No.":=Bid."No.";
                            END ELSE BEGIN
                            "Bid Tabulation Line"."Bidder No":=Vend."No.";
                            "Bid Tabulation Line"."No.":=Bid."No.";
                            END;

                      END ELSE BEGIN
                        Vend.INIT;
                        Vend.VALIDATE(Name,"Bid Tabulation Line"."Bidder Name");
                        Vend.VALIDATE("VAT Registration No.","Bid Tabulation Line"."Vendor PIN");
                        Vend."Gen. Bus. Posting Group":='DOMESTIC';
                        Vend."VAT Bus. Posting Group":='DOMESTIC';
                        Vend."Vendor Posting Group":='CONTRACTOR';
                        IF Vend.INSERT(TRUE) THEN BEGIN
                          Bid.RESET;
                          Bid.SETRANGE("IFS Code","Bid Tabulation Line"."Invitation For Supply No");
                          Bid.SETRANGE("Vendor No.",Vend."No.");
                          IF NOT Bid.FINDSET THEN BEGIN
                            Bid.INIT;
                            Bid.VALIDATE("Buy-from Vendor No.",Vend."No.");

                            IF Bid.INSERT(TRUE) THEN BEGIN
                            Bid.VALIDATE("Invitation For Supply No","Bid Tabulation Line"."Invitation For Supply No");
                            Bid.MODIFY(TRUE);
                            END;
                            "Bid Tabulation Line"."Bidder No":=Vend."No.";
                            "Bid Tabulation Line"."No.":=Bid."No.";
                            END ELSE BEGIN
                             "Bid Tabulation Line"."Bidder No":=Vend."No.";
                            "Bid Tabulation Line"."No.":=Bid."No.";

                            END;
                          END;
                        END;
                    "Bid Tabulation Line"."Tabulation Type":="Bid Tabulation Line"."Tabulation Type"::"Evaluation Report";
                    "Bid Tabulation Line"."Document Type":="Bid Tabulation Line"."Document Type"::Quote;

                    "Bid Tabulation Line".INSERT;
                    Bidtab.RESET;
                    Bidtab.SETRANGE("Tabulation ID","Bid Tabulation Line"."Tabulation ID");
                    IF Bidtab.FINDSET THEN BEGIN
                      REPEAT
                      IF Bidtab."No."='' THEN
                        Bidtab.DELETE;
                      UNTIL Bidtab.NEXT=0;
                      END;
                end;
            }
        }
    }

    var
        Vend: Record Vendor;
        Bid: Record "Purchase Header";
        Bidtab: Record "Bid Tabulation Line";

    trigger OnPostXMLport()
    begin
        MESSAGE('Final Evaluation Report Imported Succesfully');
    end;
}
