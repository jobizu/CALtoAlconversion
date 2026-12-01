page 65051 "Funding Decision Reasons List"
{
    Editable = false;
    Caption = 'Funding Decision Reasons';
    SourceTable = "Funding Decision Reasons";
    PageType = List;
    CardPageId = "Funding Decision Reason Card";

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
