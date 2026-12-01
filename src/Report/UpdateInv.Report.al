report 69018 "Update Inv"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Purchase Line"; "Purchase Line")
        {
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/UpdateInv.rdlc';
        }
    }
}
