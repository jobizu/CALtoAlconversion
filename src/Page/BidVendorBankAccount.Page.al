page 75146 "Bid Vendor Bank Account"
{
    Editable = false;
    Caption = 'Vendor Bank Account List';
    SourceTable = "Bid Vendor Bank Account";
    DataCaptionFields = "Vendor No.";
    PageType = List;
    CardPageId = "Bid Vendor Bank Account Card";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field(Code; Code)
                {
                    ToolTip = 'Specifies a code to identify this vendor bank account.';
                    ApplicationArea = Basic, Suite;
                }
                field(Name; Name)
                {
                    ToolTip = 'Specifies the name of the bank where the vendor has this bank account.';
                    ApplicationArea = Basic, Suite;
                }
                field("Post Code"; "Post Code")
                {
                    ToolTip = 'Specifies the postal code.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                    ToolTip = 'Specifies the country/region of the address.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Phone No."; "Phone No.")
                {
                    ToolTip = 'Specifies the telephone number of the bank where the vendor has the bank account.';
                    ApplicationArea = Basic, Suite;
                }
                field("Fax No."; "Fax No.")
                {
                    ToolTip = 'Specifies the fax number associated with the address.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field(Contact; Contact)
                {
                    ToolTip = 'Specifies the name of the bank employee regularly contacted in connection with this bank account.';
                    ApplicationArea = Basic, Suite;
                }
                field("Bank Account No."; "Bank Account No.")
                {
                    ToolTip = 'Specifies the number used by the bank for the bank account.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("SWIFT Code"; "SWIFT Code")
                {
                    ToolTip = 'Specifies the SWIFT code (international bank identifier code) of the bank where the vendor has the account.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field(IBAN; IBAN)
                {
                    ToolTip = 'Specifies the bank account''s international bank account number.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Currency Code"; "Currency Code")
                {
                    ToolTip = 'Specifies the relevant currency code for the bank account.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field("Language Code"; "Language Code")
                {
                    ToolTip = 'Specifies the language that is used when translating specified text on documents to foreign business partner, such as an item description on an order confirmation.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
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
}
