page 69214 "HR Leave Jnl. Template List"
{
    Editable = true;
    Caption = 'Leave Jnl. Template List';
    SourceTable = "HR Leave Journal Template";
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Template';

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field(Name; Name)
                {
                }
                field(Description; Description)
                {
                }
                field("Source Code"; "Source Code")
                {
                }
                field("Reason Code"; "Reason Code")
                {
                    Visible = true;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1102755000)
            {
                Caption = 'Template';
                action(Action1102755001)
                {
                    RunObject = page "HR Leave Batches";
                    Caption = '&Batches';
                    RunPageLink = "Journal Template Name" = field(Name);
                    Promoted = true;
                    Image = ChangeBatch;
                    PromotedCategory = Category4;
                }
            }
        }
    }
}
