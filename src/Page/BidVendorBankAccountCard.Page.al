page 75147 "Bid Vendor Bank Account Card"
{
    Caption = 'Bid Vendor Bank Account Card';
    SourceTable = "Bid Vendor Bank Account";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(Control1)
            {
                Caption = 'General';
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
                field(Address; Address)
                {
                    ToolTip = 'Specifies the address of the bank where the vendor has the bank account.';
                    ApplicationArea = Basic, Suite;
                }
                field("Address 2"; "Address 2")
                {
                    ToolTip = 'Specifies additional address information.';
                    ApplicationArea = Basic, Suite;
                }
                field("Post Code"; "Post Code")
                {
                    ToolTip = 'Specifies the postal code.';
                    ApplicationArea = Basic, Suite;
                }
                field(City; City)
                {
                    ToolTip = 'Specifies the city of the bank where the vendor has the bank account.';
                    ApplicationArea = Basic, Suite;
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                    ToolTip = 'Specifies the country/region of the address.';
                    ApplicationArea = Basic, Suite;
                }
                field("Phone No."; "Phone No.")
                {
                    ToolTip = 'Specifies the telephone number of the bank where the vendor has the bank account.';
                    ApplicationArea = Basic, Suite;
                }
                field(Contact; Contact)
                {
                    ToolTip = 'Specifies the name of the bank employee regularly contacted in connection with this bank account.';
                    ApplicationArea = Basic, Suite;
                }
                field("Currency Code"; "Currency Code")
                {
                    ToolTip = 'Specifies the relevant currency code for the bank account.';
                    ApplicationArea = Suite;
                }
                field("Bank Branch No."; "Bank Branch No.")
                {
                    ToolTip = 'Specifies the number of the bank branch.';
                    ApplicationArea = Basic, Suite;
                }
                field("Bank Account No."; "Bank Account No.")
                {
                    ToolTip = 'Specifies the number used by the bank for the bank account.';
                    ApplicationArea = Basic, Suite;
                }
                field("Transit No."; "Transit No.")
                {
                    ToolTip = 'Specifies a bank identification number of your own choice.';
                    ApplicationArea = Basic, Suite;
                }
            }
            group(Control1902768601)
            {
                Caption = 'Communication';
                field("Fax No."; "Fax No.")
                {
                    ToolTip = 'Specifies the fax number of the bank where the vendor has the bank account.';
                    ApplicationArea = Basic, Suite;
                }
                field("E-Mail"; "E-Mail")
                {
                    ExtendedDatatype = EMail;
                    ToolTip = 'Specifies the email address associated with the bank account.';
                    ApplicationArea = Basic, Suite;
                }
                field("Home Page"; "Home Page")
                {
                    ToolTip = 'Specifies the bank web site.';
                    ApplicationArea = Basic, Suite;
                }
            }
            group(Control1905090301)
            {
                Caption = 'Transfer';
                field("SWIFT Code"; "SWIFT Code")
                {
                    ToolTip = 'Specifies the SWIFT code (international bank identifier code) of the bank where the vendor has the account.';
                    ApplicationArea = Basic, Suite;
                }
                field(IBAN; IBAN)
                {
                    ToolTip = 'Specifies the bank account''s international bank account number.';
                    ApplicationArea = Basic, Suite;
                }
                field("Bank Clearing Standard"; "Bank Clearing Standard")
                {
                    ToolTip = 'Specifies the format standard to be used in bank transfers if you use the Bank Clearing Code field to identify you as the sender.';
                    ApplicationArea = Basic, Suite;
                }
                field("Bank Clearing Code"; "Bank Clearing Code")
                {
                    ToolTip = 'Specifies the code for bank clearing that is required according to the format standard you selected in the Bank Clearing Standard field.';
                    ApplicationArea = Basic, Suite;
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
