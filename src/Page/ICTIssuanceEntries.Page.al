page 56142 "ICT Issuance Entries"
{
    Editable = false;
    SourceTable = "ICT Issuance Entries";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                }
                field(Code; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Serial No."; "Serial No.")
                {
                }
                field("Duration of Use start date"; "Duration of Use start date")
                {
                }
                field("Duration of Use end date"; "Duration of Use end date")
                {
                }
                field("Duration of Use"; "Duration of Use")
                {
                }
                field("FA No"; "FA No")
                {
                }
                field("Reason For Movement"; "Reason For Movement")
                {
                    Caption = 'Reason';
                }
                field(Type; Type)
                {
                }
                field("Issued To User ID"; "Issued To User ID")
                {
                }
                field("Issued To No."; "Issued To No.")
                {
                }
                field(Name; Name)
                {
                }
                field("Issued Date"; "Issued Date")
                {
                }
                field("Branches Code"; "Branches Code")
                {
                }
                field(Directorate; Directorate)
                {
                }
                field(Department; Department)
                {
                }
                field("Division/Unit"; "Division/Unit")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Issued By"; "Issued By")
                {
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                }
                field("Previously Assigned To"; "Previously Assigned To")
                {
                    Caption = 'Previously Assigned Employee';
                }
                field("Previously Assigned Dpt"; "Previously Assigned Dpt")
                {
                    Caption = 'Previously Assigned Department';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control26; Outlook)
            {
            }
            systempart(Control27; Notes)
            {
            }
            systempart(Control28; MyNotes)
            {
            }
            systempart(Control29; Links)
            {
            }
        }
    }
}
