page 56019 "Copyright Setup"
{
    SourceTable = "Copyright Setup";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Primary Key"; "Primary Key")
                {
                    Visible = false;
                }
                field("Applicant Nos"; "Applicant Nos")
                {
                }
                field("Complains Nos"; "Complains Nos")
                {
                }
                field("Case Nos"; "Case Nos")
                {
                }
                field("Court Attendance Nos"; "Court Attendance Nos")
                {
                }
                field("Case File Movement Nos"; "Case File Movement Nos")
                {
                }
                field("Document Registration Nos"; "Document Registration Nos")
                {
                }
                field("Copyright Registration Nos."; "Copyright Registration Nos.")
                {
                }
                field("CMO Registration Nos"; "CMO Registration Nos")
                {
                }
                field("CMO Renewal Nos"; "CMO Renewal Nos")
                {
                }
                field("Internal Memo Nos"; "Internal Memo Nos")
                {
                }
                field("Customer FeedBack Nos"; "Customer FeedBack Nos")
                {
                }
                field("Visitor Pass Nos"; "Visitor Pass Nos")
                {
                }
            }
            group(Control11)
            {
                Caption = 'Authentication Devices';
                field("Authentication Nos"; "Authentication Nos")
                {
                }
                field("APSD Minimum Quantity"; "APSD Minimum Quantity")
                {
                }
                field("APSD Default Unit Price"; "APSD Default Unit Price")
                {
                }
                field("Default APSD Item"; "Default APSD Item")
                {
                }
            }
            group(Control21)
            {
                Caption = 'Payment Information';
                field("Copyright Amount"; "Copyright Amount")
                {
                }
                field("Gen. Bus Posting Group"; "Gen. Bus Posting Group")
                {
                }
                field("Customer Posting Group"; "Customer Posting Group")
                {
                }
                field(Resource; Resource)
                {
                }
            }
            group(Control26)
            {
                Caption = 'Authorization';
                field("user id"; "user id")
                {
                    Caption = 'Authorizing User Id';
                }
            }
        }
    }
}
