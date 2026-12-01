page 75024 "Procurement Template Card"
{
    SourceTable = "Procurement Document Template";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Template ID"; "Template ID")
                {
                }
                field(Description; Description)
                {
                }
                field("Procurement Type"; "Procurement Type")
                {
                }
                field("Effective Date"; "Effective Date")
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
            part(Control11; "Procurement Doc Template Line")
            {
                SubPageLink = "Template ID" = field("Template ID");
            }
        }
        area(FactBoxes)
        {
            systempart(Control7; Outlook)
            {
            }
            systempart(Control8; Notes)
            {
            }
            systempart(Control9; MyNotes)
            {
            }
            systempart(Control10; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action21)
            {
                action(Registration)
                {
                    RunObject = page "Procurement Doc Template Line";
                    RunPageLink = "Template ID" = field("Template ID"), "Procurement Process" = filter(Registration);
                    Promoted = true;
                    Image = RegisteredDocs;
                    PromotedCategory = Process;
                }
                action(Prequalification)
                {
                    RunObject = page "Procurement Doc Template Line";
                    RunPageLink = "Template ID" = field("Template ID"), "Procurement Process" = filter(Prequalification);
                    Promoted = true;
                    Image = QualificationOverview;
                    PromotedCategory = Process;
                }
                action("EOI-Response")
                {
                    RunObject = page "Procurement Doc Template Line";
                    RunPageLink = "Template ID" = field("Template ID"), "Procurement Process" = filter("EOI Response");
                    Promoted = true;
                    Image = Return;
                    PromotedCategory = Process;
                }
                action("RFQ-Response")
                {
                    RunObject = page "Procurement Doc Template Line";
                    RunPageLink = "Template ID" = field("Template ID"), "Procurement Process" = filter("RFQ Response");
                    Promoted = true;
                    Image = Quote;
                    PromotedCategory = Process;
                }
                action("ITT Response")
                {
                    RunObject = page "Procurement Doc Template Line";
                    RunPageLink = "Template ID" = field("Template ID"), "Procurement Process" = filter("ITT Response");
                    Promoted = true;
                    Image = BlanketOrder;
                    PromotedCategory = Process;
                }
                action("Contract Issuance")
                {
                    RunObject = page "Procurement Doc Template Line";
                    RunPageLink = "Template ID" = field("Template ID"), "Procurement Process" = filter("Contract Issuance");
                    Promoted = true;
                    Image = ContractPayment;
                    PromotedCategory = Process;
                }
                action(Transactional)
                {
                    RunObject = page "Procurement Doc Template Line";
                    RunPageLink = "Template ID" = field("Template ID"), "Procurement Process" = filter(Transactional);
                    Promoted = true;
                    Image = TransferFunds;
                    PromotedCategory = Process;
                }
            }
        }
    }
}
