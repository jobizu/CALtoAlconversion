page 69252 "HR Applicant Qualifications"
{
    Caption = 'Applicant Qualifications';
    SaveValues = true;
    SourceTable = "HR Applicant Qualifications";
    PageType = List;
    ShowFilter = true;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field("Qualification Type"; "Qualification Type")
                {
                    Importance = Promoted;
                }
                field("Qualification Code"; "Qualification Code")
                {
                }
                field("Qualification Description"; "Qualification Description")
                {
                    Importance = Promoted;
                }
                field("From Date"; "From Date")
                {
                }
                field("To Date"; "To Date")
                {
                }
                field(Type; Type)
                {
                }
                field("Institution/Company"; "Institution/Company")
                {
                    Importance = Promoted;
                }
                field("Score ID"; "Score ID")
                {
                    Importance = Promoted;
                }
            }
        }
    }
}
