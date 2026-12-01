page 69272 "Medical Claim Header List"
{
    SourceTable = "Medical Claim Header1";
    PageType = List;
    CardPageId = "Medical Claim Header";

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field("Claim No"; "Claim No")
                {
                }
                field("Claim Date"; "Claim Date")
                {
                }
                field("Service Provider"; "Service Provider")
                {
                }
                field("Service Provider Name"; "Service Provider Name")
                {
                }
                field("No. Series"; "No. Series")
                {
                }
                field(Claimant; Claimant)
                {
                }
                field(Amount; Amount)
                {
                }
                field(Settled; Settled)
                {
                }
                field("Cheque No"; "Cheque No")
                {
                }
            }
        }
    }
}
