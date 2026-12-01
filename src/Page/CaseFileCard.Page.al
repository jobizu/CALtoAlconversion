page 56038 "Case File Card"
{
    SourceTable = "Case File";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Case ID"; "Case ID")
                {
                }
                field("Court Case no"; "Court Case no")
                {
                }
                field("Case Title"; "Case Title")
                {
                }
                field("Case Brief"; "Case Brief")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Year of the Case"; "Year of the Case")
                {
                }
                field("Accused Name"; "Accused Name")
                {
                }
                field("Accused Address"; "Accused Address")
                {
                }
                field("Accused Phone No"; "Accused Phone No")
                {
                }
                field("Complainant Name"; "Complainant Name")
                {
                }
                field("Complainant Address"; "Complainant Address")
                {
                }
                field("Complainant Phone No"; "Complainant Phone No")
                {
                }
                field("Court Station"; "Court Station")
                {
                }
                field("Court Rank"; "Court Rank")
                {
                }
                field("Main Investigator No"; "Main Investigator No")
                {
                }
                field("Main Investigator Name"; "Main Investigator Name")
                {
                }
                field("Arresting Officer No"; "Arresting Officer No")
                {
                }
                field("Arresting Officer Name"; "Arresting Officer Name")
                {
                }
                field(Status; Status)
                {
                }
                field("Case Types"; "Case Types")
                {
                }
                field("Exhibit No"; "Exhibit No")
                {
                }
                field("Serial No"; "Serial No")
                {
                }
                field("Exhibit Details"; "Exhibit Details")
                {
                }
                field("Current Case File Location"; "Current Case File Location")
                {
                }
                field("Nature of Offence"; "Nature of Offence")
                {
                }
                field("Nature of cause of action"; "Nature of cause of action")
                {
                }
                field("Case Outcome"; "Case Outcome")
                {
                }
                field("Exhibit Disposed"; "Exhibit Disposed")
                {
                }
                field("Date Created"; "Date Created")
                {
                }
                field("Time Created"; "Time Created")
                {
                }
                field("Created By"; "Created By")
                {
                }
            }
            group(Control25)
            {
                Caption = 'Payments';
                field("Decretal Amount"; "Decretal Amount")
                {
                }
                field("Awarded Amount"; "Awarded Amount")
                {
                }
                field("Payment Status"; "Payment Status")
                {
                }
                field("Payment Amount"; "Payment Amount")
                {
                }
                field("Outstanding Amount"; "Outstanding Amount")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control31; Outlook)
            {
            }
            systempart(Control32; Notes)
            {
            }
            systempart(Control33; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(Action35)
            {
                RunObject = page "Investigators Listing";
                Caption = 'Investigators';
                RunPageLink = "Case No" = field("Case ID");
                Promoted = true;
                PromotedIsBig = true;
                Image = Agreement;
                PromotedOnly = true;
            }
            action(Action46)
            {
                RunObject = page Witnesses;
                Caption = 'Witnesses';
                RunPageLink = "Case No" = field("Case ID");
                Promoted = true;
                PromotedIsBig = true;
                Image = PostingEntries;
                PromotedOnly = true;
            }
            action(Action24)
            {
                RunObject = page "Document Registration List";
                Caption = 'Registered Documents';
                RunPageLink = "Case ID" = field("Case ID");
                Promoted = true;
                PromotedIsBig = true;
                Image = Database;
                PromotedCategory = Process;
            }
        }
    }
}
