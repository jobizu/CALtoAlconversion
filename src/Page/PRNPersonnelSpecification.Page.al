page 75240 "PRN Personnel Specification"
{
    SourceTable = "PRN Personnel Specification";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Staff Role Code"; "Staff Role Code")
                {
                }
                field("Title/Designation Description"; "Title/Designation Description")
                {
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
        area(Navigation)
        {
            group(Action3)
            {
                Caption = 'Line';
                action("PRN Personnel Qualification")
                {
                    RunObject = page "PRN Personnel Qualification";
                    Caption = 'Qualification Requirements';
                    RunPageLink = "Document Type" = field("Document Type"), "Document No." = field("Document No."), "Staff Role Code" = field("Staff Role Code");
                    Promoted = true;
                    Image = PlanningWorksheet;
                }
                action("PRN Personnel Experience")
                {
                    RunObject = page "PRN Personnel Experience";
                    Caption = 'Experience Requirements';
                    RunPageLink = "Document Type" = field("Document Type"), "Document No." = field("Document No."), "Staff Role Code" = field("Staff Role Code");
                    Promoted = true;
                    Image = QualificationOverview;
                }
            }
        }
    }
}
