page 80026 "Strategy Core Value"
{
    SourceTable = "Strategy Core Value";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Strategic Plan ID"; "Strategic Plan ID")
                {
                }
                field("Core Value"; "Core Value")
                {
                }
                field(Description; Description)
                {
                }
            }
        }
    }
}
