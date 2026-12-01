report 70011 "Interim Inspection Certificate"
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
            LayoutFile = './src/Report/Layouts/InterimInspectionCertificate.rdlc';
        }
    }
}
