report 75000 "Update Purchase status"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Purchase Header"; "Purchase Header")
        {
            RequestFilterFields = "Document Type", "No.";

            trigger OnPreDataItem()
            begin
                "Purchase Header".Status:="Purchase Header".Status::Open;
                "Purchase Header".MODIFY;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/UpdatePurchasestatus.rdlc';
        }
    }
}
