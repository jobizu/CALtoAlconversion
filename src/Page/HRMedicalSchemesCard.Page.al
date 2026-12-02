page 69260 "HR Medical Schemes Card"
{
    SourceTable = "HR Medical Schemes";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Scheme No"; "Scheme No")
                {
                }
                field("Medical Insurer"; "Medical Insurer")
                {
                }
                field("Scheme Name"; "Scheme Name")
                {
                }
                field("In-patient limit"; "In-patient limit")
                {
                    Visible = false;
                }
                field("Out-patient limit"; "Out-patient limit")
                {
                    Visible = false;
                }
                field(Dental; Dental)
                {
                }
                field(Optical; Optical)
                {
                }
                field("Maternity CS"; "Maternity CS")
                {
                }
                field("Maternity Normal"; "Maternity Normal")
                {
                }
                field("Area Covered"; "Area Covered")
                {
                    Visible = false;
                }
                field("Dependants Included"; "Dependants Included")
                {
                }
                field(Comments; Comments)
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action2)
            {
                Caption = '&Functions';
                // BC29: Page 'Missing Page 51516288' is missing
                // action(Action1)
                // {
                    // RunObject = page "Missing Page 51516288";
                    // Caption = 'Medical Scheme Members';
                    // Promoted = true;
                    // Image = PersonInCharge;
                    // PromotedCategory = Category4;
                // }
            }
        }
    }
}
