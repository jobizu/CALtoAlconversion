page 56066 "Internal Memo"
{
    SourceTable = "Internal Memos";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(Code; Code)
                {
                }
                field(RE; RE)
                {
                }
                field("Employee UserID"; "Employee UserID")
                {
                }
                field(From; From)
                {
                }
                field("To CEO"; "To CEO")
                {
                }
                field(Through; Through)
                {
                }
                field("Paragraph 1"; "Paragraph 1")
                {
                }
                field("Paragraph 2"; "Paragraph 2")
                {
                }
                field("Prepared By Date"; "Prepared By Date")
                {
                }
                field("Approved By"; "Approved By")
                {
                }
                field("CEO Approval"; "CEO Approval")
                {
                }
                field("Approved By Date"; "Approved By Date")
                {
                }
                field("CEO Approval Date"; "CEO Approval Date")
                {
                }
                field(Status; Status)
                {
                }
                field(Title; Title)
                {
                }
                field(Date; Date)
                {
                }
                field("CEO Comments"; "CEO Comments")
                {
                }
                field("HOD ID"; "HOD ID")
                {
                }
            }
            part(Control21; "Memo Lines")
            {
                SubPageLink = Code = field(Code);
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action(Print)
            {
                Promoted = true;
                Image = PrintReport;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    SETRANGE(Code,Code);
                    REPORT.RUN(56237,TRUE,TRUE,Rec);
                end;
            }
        }
    }
}
