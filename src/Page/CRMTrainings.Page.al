page 69517 "CRM Trainings"
{
    Editable = false;
    SourceTable = "CRM Trainings";
    PageType = List;
    CardPageId = "CRM Training Card";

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
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field(Location; Location)
                {
                }
                field(Provider; Provider)
                {
                }
                field("Need Source"; "Need Source")
                {
                }
                field(Closed; Closed)
                {
                }
            }
        }
    }
}
