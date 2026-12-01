page 75219 "EOI Response Card"
{
    SourceTable = "RFI Response";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Document No."; "Document No.")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Vendor Name"; "Vendor Name")
                {
                }
                field("RFI Document No."; "RFI Document No.")
                {
                }
                field("Vendor Representative Name"; "Vendor Representative Name")
                {
                }
                field("Vendor Repr Designation"; "Vendor Repr Designation")
                {
                }
                field("Vendor Address"; "Vendor Address")
                {
                }
                field("Vendor Address 2"; "Vendor Address 2")
                {
                }
                field(City; City)
                {
                }
                field("Phone No."; "Phone No.")
                {
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                }
                field("Post Code"; "Post Code")
                {
                }
                field(County; County)
                {
                }
                field("E-Mail"; "E-Mail")
                {
                }
                field("Special Group Vendor"; "Special Group Vendor")
                {
                }
                field("Special Group Category"; "Special Group Category")
                {
                }
                field("Final Evaluation Score"; "Final Evaluation Score")
                {
                }
                field("Document Status"; "Document Status")
                {
                }
                field("Date Submitted"; "Date Submitted")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Created Date"; "Created Date")
                {
                }
                field("Created Time"; "Created Time")
                {
                }
            }
            part(Control31; "RFI Response Line")
            {
                SubPageLink = "Document Type" = field("Document Type"), "Document No." = field("Document No.");
            }
        }
        area(FactBoxes)
        {
            systempart(Control27; Outlook)
            {
            }
            systempart(Control28; Notes)
            {
            }
            systempart(Control29; MyNotes)
            {
            }
            systempart(Control30; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action34)
            {
                Caption = 'IFP';
                Image = Order;
                action(DocAttach)
                {
                    Caption = 'Attachments';
                    ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                    ApplicationArea = All;
                    Promoted = true;
                    Image = Attach;
                    PromotedCategory = Category8;

                    trigger OnAction()
                    var
                        DocumentAttachmentDetails: Page "Document Attachment Details";
                        RecRef: RecordRef;
                    begin
                        RecRef.GETTABLE(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUNMODAL;
                    end;
                }
                action("Filed Documents")
                {
                    RunObject = page "RFI Response Filed Document";
                    RunPageLink = "Document No" = field("Document No.");
                    Promoted = true;
                    Image = Filed;
                    PromotedCategory = Category4;
                }
            }
        }
    }
}
