page 56149 "ICT Leasing Vouchers"
{
    Editable = false;
    SourceTable = "ICT Issuance Voucher";
    SourceTableView = where(Type = const(Issuance), Posted = const(false), Status = filter(<> Released), "Leasing/Issuing" = const(Leasing));
    PageType = List;
    CardPageId = "ICT Leasing Voucher card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                }
                field("Issued To User ID"; "Issued To User ID")
                {
                }
                field("Issued To No."; "Issued To No.")
                {
                }
                field("Issued Date"; "Issued Date")
                {
                }
                field(Description; Description)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control10; Outlook)
            {
            }
            systempart(Control11; Notes)
            {
            }
            systempart(Control12; MyNotes)
            {
            }
            systempart(Control13; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(Print)
            {
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;

                trigger OnAction()
                begin
                    RESET;
                    SETRANGE("No.","No.");
                    REPORT.RUN(56242,TRUE,TRUE,Rec);
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        FILTERGROUP(2);
        SETFILTER("Issued To User ID",USERID);
        FILTERGROUP(0);
    end;
}
