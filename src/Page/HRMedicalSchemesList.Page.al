page 69261 "HR Medical Schemes List"
{
    DeleteAllowed = false;
    SourceTable = "HR Medical Schemes";
    PageType = List;
    CardPageId = "HR Medical Schemes Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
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
                }
                field("Out-patient limit"; "Out-patient limit")
                {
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
}
