page 70102 "Asset Disposals List"
{
    SourceTable = "Asset Disposal";
    PageType = List;
    CardPageId = "Asset Disposal Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Disposal No"; "Disposal No")
                {
                }
                field(Description; Description)
                {
                }
                field("Asset Code"; "Asset Code")
                {
                }
                field("Language Code (Default)"; "Language Code (Default)")
                {
                }
                field(Attachement; Attachement)
                {
                }
                field("No. Series"; "No. Series")
                {
                }
                field("Committee Code"; "Committee Code")
                {
                }
                field(Status; Status)
                {
                }
                field("Asset Name"; "Asset Name")
                {
                }
                field("Valuation Amount"; "Valuation Amount")
                {
                }
                field("Committee Recommendations"; "Committee Recommendations")
                {
                }
            }
        }
    }
}
