page 56047 "Document Registration List"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = "Document registration";
    SourceTableView = where(RegistrationType = const(Document));
    PageType = List;
    CardPageId = "Document Registration Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Document Type"; "Document Type")
                {
                }
                field("Entry No"; "Entry No")
                {
                }
                field("Document Sub Type"; "Document Sub Type")
                {
                }
                field("Case ID"; "Case ID")
                {
                }
                field("Case Title"; "Case Title")
                {
                }
                field("Accused Name"; "Accused Name")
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
                field("Court Date"; "Court Date")
                {
                }
                field("Assigned Investigator"; "Assigned Investigator")
                {
                }
                field(Status; Status)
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
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        RegistrationType:=RegistrationType::Document;
    end;
}
