page 65058 "Funding Opportunity Closed"
{
    Caption = 'Funding Opportunity Announcement Card';
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "Funding Opportunity";
    DelayedInsert = false;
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
                field("Currency Code"; "Currency Code")
                {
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
        }
    }

    var
        WorkDescription: Text;

    trigger OnAfterGetRecord()
    begin
        WorkDescription := GetWorkDescription;
    end;
}
