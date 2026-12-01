page 65052 "Funding Decision Reason Card"
{
    SourceTable = "Funding Decision Reasons";
    PageType = Card;
    CardPageId = "Funding Decision Reason Card";

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(Code; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("No. of Grant Applications"; "No. of Grant Applications")
                {
                }
                field(Type; Type)
                {
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Funding Decision Details")
            {
                RunObject = page "Funding Decision List";
                RunPageLink = Code = field(Code);
                Promoted = true;
                Image = SetPriorities;
            }
        }
    }
}
