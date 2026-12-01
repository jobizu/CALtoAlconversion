page 69224 "Training Evaluation List"
{
    DeleteAllowed = false;
    SourceTable = "Training Evaluation Header";
    PageType = List;
    CardPageId = "Training Evaluation Page";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(No; No)
                {
                }
                field(Name; Name)
                {
                }
                field("Department Code"; "Department Code")
                {
                }
                field("Training Code"; "Training Code")
                {
                }
                field("Training Description"; "Training Description")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000008; Links)
            {
            }
            systempart(Control1000000009; Notes)
            {
            }
        }
    }
}
