page 56211 "Training & Development Needs"
{
    SourceTable = "Staff Training Appraisal";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Appraisal No"; "Appraisal No")
                {
                    Editable = false;
                }
                field("Line No."; "Line No.")
                {
                    Editable = false;
                }
                field("Training & Development Need"; "Training & Development Need")
                {
                    TableRelation = "Training Needs".Description;
                }
                field("Duration of training"; "Duration of training")
                {
                }
                field("Comments by Appraisee"; "Comments by Appraisee")
                {
                }
                field("Comments by supervisor"; "Comments by supervisor")
                {
                }
            }
        }
    }
}
