page 75061 "Supplier Contacts"
{
    Caption = 'Supplier Contacts';
    SourceTable = "Contact Business Relation";
    SourceTableView = where("Link to Table" = filter(Vendor));
    DataCaptionFields = "Business Relation Code";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("Contact No."; "Contact No.")
                {
                    ToolTip = 'Specifies the contact number of the company you are assigning a business relation.';
                    ApplicationArea = All;
                }
                field("Contact Name"; "Contact Name")
                {
                    DrillDown = false;
                    ToolTip = 'Specifies the name of the contact company to which you assign a business relation. This field is not editable.';
                    ApplicationArea = RelationshipMgmt;
                }
                field("Link to Table"; "Link to Table")
                {
                    ToolTip = 'Specifies the name of the table to which the contact is linked. There are four possible options: &lt;blank&gt;, Vendor, Customer, and Bank Account.';
                    ApplicationArea = RelationshipMgmt;
                }
                field("No."; "No.")
                {
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = RelationshipMgmt;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
                Visible = false;
            }
        }
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        Contact: Record Contact;
    begin
        Contact.TouchContact("Contact No.")
    end;

    trigger OnModifyRecord(): Boolean
    var
        Contact: Record Contact;
    begin
        Contact.TouchContact("Contact No.")
    end;

    trigger OnDeleteRecord(): Boolean
    var
        Contact: Record Contact;
    begin
        Contact.TouchContact("Contact No.")
    end;
}
