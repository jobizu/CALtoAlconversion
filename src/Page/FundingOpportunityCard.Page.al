page 65044 "Funding Opportunity Card"
{
    Caption = 'Funding Opportunity Announcement Card';
    SourceTable = "Funding Opportunity";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Call No."; "Call No.")
                {
                    Editable = false;
                }
                field("Organization ID"; "Organization ID")
                {
                }
                field("Issuing Organization"; "Issuing Organization")
                {
                }
                field("Grant Type"; "Grant Type")
                {
                }
                field(Title; Title)
                {
                }
                field("Call Type"; "Call Type")
                {
                }
                field("External Announcement No"; "External Announcement No")
                {
                }
                field("Release Date"; "Release Date")
                {
                }
                field("Application Due Date"; "Application Due Date")
                {
                }
                field("Application date"; "Application date")
                {
                }
                field("Expiration Date"; "Expiration Date")
                {
                }
                field("Project Duration"; "Project Duration")
                {
                }
                field("Home Page"; "Home Page")
                {
                    Caption = 'Home Page';
                }
                field(Status; Status)
                {
                }
                group("Title Details:")
                {
                    Caption = 'Title Details:';
                    field("Opportunity Details"; WorkDescription)
                    {
                        MultiLine = true;
                        StyleExpr = TRUE;

                        trigger OnValidate()
                        begin
                            SetWorkDescription(WorkDescription);
                        end;
                    }
                }
            }
            group("Finance Details")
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
                field("Opportunity Amount"; "Opportunity Amount")
                {
                }
                field("Opportunity Amount(LCY)"; "Opportunity Amount(LCY)")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control23; Outlook)
            {
            }
            systempart(Control22; Notes)
            {
            }
            systempart(Control21; MyNotes)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Grants Applications")
            {
                RunObject = page "Grant Funding Application List";
                RunPageLink = "FOA ID" = field("Call No.");
                Promoted = true;
                Image = Grid;
                PromotedCategory = Process;
            }
            action("Print Funding Opportunity")
            {
                Promoted = true;
                Image = Print;
                PromotedCategory = Category6;

                trigger OnAction()
                begin
                    SETRANGE("Call No.","Call No.");
                    REPORT.RUN(65017,TRUE,TRUE,Rec)
                end;
            }
        }
    }

    var
        WorkDescription: Text;
        ChangeExchangeRate: Page "Change Exchange Rate";

    trigger OnAfterGetRecord()
    begin
        WorkDescription := GetWorkDescription;
    end;
}
