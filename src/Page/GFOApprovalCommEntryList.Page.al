page 65029 "GFO Approval Comm Entry List"
{
    Editable = false;
    SourceTable = "GFO Approval Committee Entry";
    PageType = List;
    CardPageId = "GFO Approval Entry Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("RAC ID"; "RAC ID")
                {
                }
                field("Grant Funding Application Id"; "Grant Funding Application Id")
                {
                    Caption = 'Grant Funding Application Id';
                }
                field("Final Approval Verdict"; "Final Approval Verdict")
                {
                }
                field("Final Approval Date"; "Final Approval Date")
                {
                }
                field("External Document No"; "External Document No")
                {
                }
                field(Comments; Comments)
                {
                }
            }
        }
    }
}
