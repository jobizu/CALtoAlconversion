page 56048 "Document Registration Card"
{
    SourceTable = "Document registration";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Entry No"; "Entry No")
                {
                }
                field("Case ID"; "Case ID")
                {
                }
                field("Document Type"; "Document Type")
                {

                    trigger OnValidate()
                    begin
                        IF DocType.GET("Document Type") THEN BEGIN
                          IF DocType."Require Court Date?"=TRUE THEN
                            Court:=TRUE
                          ELSE
                            Court:=FALSE
                        END;
                    end;
                }
                group(Control22)
                {
                    Caption = '.';
                    Visible = Court;
                    field("Court Date"; "Court Date")
                    {
                    }
                }
                field("Document Sub Type"; "Document Sub Type")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Document Description"; "Document Description")
                {
                }
                field("Document Origin"; "Document Origin")
                {
                }
                field("Case Title"; "Case Title")
                {
                    Editable = false;
                }
                field("Accused Name"; "Accused Name")
                {
                    Editable = false;
                }
                field("Assigned Investigator"; "Assigned Investigator")
                {
                    Editable = false;
                }
                field("Court Rank"; "Court Rank")
                {
                }
                field("Court Station"; "Court Station")
                {
                }
                field(Status; Status)
                {
                }
                field(Blocked; Blocked)
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Date Created"; "Date Created")
                {
                }
                field("Time Created"; "Time Created")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control19; Outlook)
            {
            }
            systempart(Control20; Notes)
            {
            }
            systempart(Control21; MyNotes)
            {
            }
        }
    }

    var
        Court: Boolean;
        DocType: Record "Case Document Types";

    trigger OnInit()
    begin
        Court:=FALSE;
    end;

    trigger OnOpenPage()
    begin
        Court:=FALSE;
    end;

    trigger OnClosePage()
    begin
        Court:=FALSE;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        RegistrationType:=RegistrationType::Document;
    end;
}
