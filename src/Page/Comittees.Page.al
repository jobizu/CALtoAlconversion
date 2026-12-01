page 69100 Comittees
{
    SourceTable = Committees;
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field(Description; Description)
                {
                }
                field(Comments; Comments)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000006; Notes)
            {
            }
            systempart(Control1000000007; MyNotes)
            {
            }
            systempart(Control1000000008; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1000000010)
            {
                Caption = 'M&embers';
                Image = Employee;
                action(Action1000000009)
                {
                    RunObject = page "Assigned Committee Members";
                    Caption = 'Assigned Committee Members';
                    RunPageLink = Committee = field(Code);
                    Promoted = true;
                    Image = Relatives;
                    PromotedCategory = Process;
                }
            }
        }
    }
}
