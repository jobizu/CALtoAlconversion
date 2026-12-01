page 75105 "Project Staff Template Line"
{
    SourceTable = "Project Staff Template Line";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Project Role Code"; "Project Role Code")
                {
                }
                field(Description; Description)
                {
                    Caption = 'Title Designation Description';
                }
                field("Staff Category"; "Staff Category")
                {
                }
                field("Min No. of Recomm Staff"; "Min No. of Recomm Staff")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action3)
            {
                Caption = 'Line';
                action("Project Staff Template Exp")
                {
                    RunObject = page "Project Staff Template Exp";
                    Caption = 'Required Qualification';
                    RunPageLink = "Key Staff Template ID" = field("Key Staff Template ID"), "Project Role Code" = field("Project Role Code");
                    Promoted = true;
                    Image = PlanningWorksheet;
                }
                action("Project Staff Template Qualif")
                {
                    RunObject = page "Project Staff Template Qualif";
                    Caption = 'Required Experience';
                    Promoted = true;
                    Image = QualificationOverview;
                }
            }
        }
    }
}
