page 80024 "Strategy Framework"
{
    SourceTable = "Strategy Framework";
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
                field(Default; Default)
                {
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Framework Perspectives")
            {
                RunObject = page "Strategy Framework Perspective";
                RunPageLink = "Strategy Framework" = field(Code);
                Promoted = true;
                Image = CreateBins;
                PromotedCategory = Process;
            }
            action("Corporate Strategic Plan")
            {
                RunObject = page "Corporate Strategic Plans";
                RunPageLink = "Strategy Framework" = field(Code);
                Promoted = true;
                Image = Planning;
                PromotedCategory = Process;
            }
        }
    }
}
