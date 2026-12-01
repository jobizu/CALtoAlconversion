page 65013 "Research Output Category Card"
{
    SourceTable = "Research Output Categories";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(code; code)
                {
                }
                field(Description; Description)
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action7)
            {
                action("Research Output Sub-Categories")
                {
                    RunObject = page "Research Output Sublist";
                    RunPageLink = Category = field(code);
                    Promoted = true;
                    Image = OutputJournal;
                    PromotedCategory = Process;
                }
            }
        }
    }
}
