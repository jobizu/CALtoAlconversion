page 70011 "Procurement Financial Ceilings"
{
    SourceTable = "Procurement Financial ceilings";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Method of Procurement"; "Method of Procurement")
                {
                }
                field("Procurement Type"; "Procurement Type")
                {
                }
                field("Minimum Ceiling"; "Minimum Ceiling")
                {
                }
                field("Maximum Ceiling"; "Maximum Ceiling")
                {
                }
                field("Procument Description"; "Procument Description")
                {
                }
                field("Procurement Class"; "Procurement Class")
                {
                }
                field(Blocked; Blocked)
                {
                }
                field("Effective date"; "Effective date")
                {
                    Caption = 'Effective Date';
                }
            }
        }
    }
}
