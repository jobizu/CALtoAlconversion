report 70020 "Procurement IAC Certificate"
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
            LayoutFile = './src/Report/Layouts/ProcurementIACCertificate.rdlc';
        }
    }
}
