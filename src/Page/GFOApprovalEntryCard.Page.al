page 65030 "GFO Approval Entry Card"
{
    SourceTable = "GFO Approval Committee Entry";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("RAC ID"; "RAC ID")
                {
                }
                field("Grant Funding Application Id"; "Grant Funding Application Id")
                {
                }
                field("Final Approval Verdict"; "Final Approval Verdict")
                {
                }
                field("Final Approval Date"; "Final Approval Date")
                {
                }
                field("External Document No"; "External Document No")
                {
                }
                field(Comments; Comments)
                {
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            group(Action10)
            {
                action(Attachments)
                {
                    Promoted = true;
                    Image = Attach;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        LinkedRec: Record "Documents";
                    begin
                        LinkedRec.SetRange("Doc No.", Format(Rec."Entry No"));
                        Page.Run(Page::"Research Documents", LinkedRec);
                    end;
                }
            }
        }
    }
}
