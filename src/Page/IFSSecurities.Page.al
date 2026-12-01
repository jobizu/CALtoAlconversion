page 75126 "IFS Securities"
{
    SourceTable = "IFS Securities";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("IFS Code"; "IFS Code")
                {
                }
                field("Form of Security"; "Form of Security")
                {
                }
                field("Security Type"; "Security Type")
                {
                }
                field("Required at Bid Submission"; "Required at Bid Submission")
                {
                }
                field(Description; Description)
                {
                }
                field("Security Amount (LCY)"; "Security Amount (LCY)")
                {
                }
                field("Bid Security Validity Expiry"; "Bid Security Validity Expiry")
                {
                }
            }
        }
    }
}
