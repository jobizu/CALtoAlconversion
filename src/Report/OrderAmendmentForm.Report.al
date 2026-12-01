report 70022 "Order Amendment Form"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/OrderAmendmentForm.rdlc';
        }
    }
}
