page 69241 "HR Job Qualifications"
{
    SourceTable = "HR Job Qualifications";
    PageType = List;
    PromotedActionCategories = 'New,Process,Reports,Qualifications';

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("Qualification Type"; "Qualification Type")
                {
                }
                field(Code; Code)
                {
                }
                field(Description; Description)
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action11)
            {
                Caption = 'Qualification';
                action(Action12)
                {
                    RunObject = page "Qualification Overview";
                    Caption = 'Q&ualification Overview';
                    Promoted = true;
                    Image = QualificationOverview;
                    PromotedCategory = Category4;
                }
            }
        }
    }
}
