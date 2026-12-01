page 65063 "Grant Funding App Card-Award"
{
    SourceTable = "Grant Funding Application";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Application No"; "Application No")
                {
                    Editable = false;
                }
                field("Document Date"; "Document Date")
                {
                }
                field("FOA ID"; "FOA ID")
                {
                }
                field("External Document No"; "External Document No")
                {
                    Editable = false;
                }
                field(Description; Description)
                {
                }
                field("Opportunity  Title"; "Opportunity  Title")
                {
                    Editable = false;
                }
                field("Call Type"; "Call Type")
                {
                    Editable = false;
                }
                field("Grant Type"; "Grant Type")
                {
                }
                field("Justification for Application"; "Justification for Application")
                {
                }
                field("Research Center"; "Research Center")
                {
                }
                field("Primary Research Program ID"; "Primary Research Program ID")
                {
                }
                field("Primary Research Area"; "Primary Research Area")
                {
                }
                field("Principal Investigator"; "Principal Investigator")
                {
                }
                field("Grant Admin Team Code"; "Grant Admin Team Code")
                {
                }
                field("Application Status"; "Application Status")
                {
                    Editable = false;
                }
                field("Approval Status"; "Approval Status")
                {
                }
                field("Created By"; "Created By")
                {
                    Editable = false;
                }
                field("Created On"; "Created On")
                {
                    Editable = false;
                }
                field("Closed Date"; "Closed Date")
                {
                }
            }
            group("Award Info")
            {
                field("Posting Date"; "Posting Date")
                {
                }
                field("Currency Code"; "Currency Code")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.SAVERECORD;
                        //SalesCalcDiscountByType.ApplyDefaultInvoiceDiscount(0,Rec);
                    end;

                    trigger OnAssistEdit()
                    begin
                        CLEAR(ChangeExchangeRate);
                        IF "Posting Date" <> 0D THEN
                          ChangeExchangeRate.SetParameter("Currency Code","Currency Factor","Posting Date")
                        ELSE
                          ChangeExchangeRate.SetParameter("Currency Code","Currency Factor",WORKDATE);
                        IF ChangeExchangeRate.RUNMODAL = ACTION::OK THEN BEGIN
                          VALIDATE("Currency Factor",ChangeExchangeRate.GetParameter);
                          CurrPage.UPDATE;
                        END;
                        CLEAR(ChangeExchangeRate);
                    end;
                }
                field("Requested Grant Amount"; "Requested Grant Amount")
                {
                }
                field("Requested Grant Amount(LCY)"; "Requested Grant Amount(LCY)")
                {
                }
                field("Awarded Grant Amount"; "Awarded Grant Amount")
                {
                }
                field("Awarded Grant Amount (LCY)"; "Awarded Grant Amount (LCY)")
                {
                }
            }
            group("Deadlines && Dates")
            {
                field("Application Due Date"; "Application Due Date")
                {
                }
                field("Application Submitted Date"; "Application Submitted Date")
                {
                }
                field("Estimated Award Date"; "Estimated Award Date")
                {
                }
            }
            group("Grantor Information")
            {
                field("Grantor No."; "Grantor No.")
                {
                }
                field("Grantor Name"; "Grantor Name")
                {
                    Editable = false;
                }
                field(Address; Address)
                {
                }
                field(Address2; Address2)
                {
                }
                field("Post Code"; "Post Code")
                {
                }
                field(City; City)
                {
                }
                field("Phone No"; "Phone No")
                {
                }
                field("Mobile Phone No"; "Mobile Phone No")
                {
                }
                field("Grantor Research Contact ID"; "Grantor Research Contact ID")
                {
                }
                field("Grantor Research Reviewer"; "Grantor Research Reviewer")
                {
                    Editable = false;
                }
                field("Grantor Admin Contact ID"; "Grantor Admin Contact ID")
                {
                }
                field("Grantor Admin Name"; "Grantor Admin Name")
                {
                    Editable = false;
                }
                field("Grantor Finance Contact ID"; "Grantor Finance Contact ID")
                {
                }
                field("Grantor Finance Contact"; "Grantor Finance Contact")
                {
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control46; Outlook)
            {
            }
            systempart(Control47; Notes)
            {
            }
            systempart(Control48; MyNotes)
            {
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Research Approval Committees")
            {
            }
        }
    }

    var
        ChangeExchangeRate: Page "Change Exchange Rate";
}
