page 56227 "Rating Appraisal"
{
    Caption = 'Rating Appraisal';
    SourceTable = "Departmental ObjectisAppraisal";
    SourceTableView = where(Rate = filter(true));
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Description; Description)
                {
                }
                field(Rating; Rating)
                {
                }
                field("Rating %"; "Rating %")
                {
                }
            }
        }
    }
}
