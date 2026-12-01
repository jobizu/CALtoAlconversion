page 69228 "Training Bonding List"
{
    SourceTable = "Training Bonding Conditions";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Training Bonding Code"; "Training Bonding Code")
                {
                }
                field("Condition Type"; "Condition Type")
                {

                    trigger OnValidate()
                    begin
                        HRTrainingNeeds.RESET;
                        IF HRTrainingNeeds.GET("Training Bonding Code") THEN
                        BEGIN
                            HRTrainingNeeds.TESTFIELD(HRTrainingNeeds."Early Bonded Exit?",TRUE);
                        END;
                    end;
                }
                field("Condition Description"; "Condition Description")
                {
                }
                field("Minimum Amount"; "Minimum Amount")
                {
                }
                field("Maximum Amount"; "Maximum Amount")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000008; Outlook)
            {
            }
            systempart(Control1000000009; Notes)
            {
            }
        }
    }

    var
        HRTrainingNeeds: Record "Training Needs";
}
