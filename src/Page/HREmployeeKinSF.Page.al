page 69268 "HR Employee Kin SF"
{
    Caption = 'HR Employee Kin & Beneficiaries';
    SourceTable = "HR Employee Kin";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field(Type; Type)
                {
                }
                field(Relationship; Relationship)
                {
                }
                field(SurName; SurName)
                {
                }
                field("Other Names"; "Other Names")
                {
                }
                field("ID No/Passport No"; "ID No/Passport No")
                {
                }
                field("Date Of Birth"; "Date Of Birth")
                {
                }
                field(Occupation; Occupation)
                {
                }
                field(Address; Address)
                {
                }
                field("E-mail"; "E-mail")
                {
                }
                field("Office Tel No"; "Office Tel No")
                {
                }
                field("Home Tel No"; "Home Tel No")
                {
                }
                field(Comment; Comment)
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1102755002)
            {
                Caption = '&Next of Kin';
                action(Action1102755003)
                {
                    RunObject = page "Human Resource Comment Sheet";
                    Caption = 'Co&mments';
                    RunPageLink = "Table Name" = const("Employee Relative"), "No." = field("Employee Code"), "Table Line No." = field("Line No.");
                }
            }
        }
    }

    var
        D: Date;
}
