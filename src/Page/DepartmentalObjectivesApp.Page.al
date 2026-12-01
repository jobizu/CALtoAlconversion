page 56223 "Departmental Objectives App"
{
    Caption = 'Departmental Objectives';
    SourceTable = "Departmental ObjectisAppraisal";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Objectives; Objectives)
                {
                }
            }
        }
    }
}
