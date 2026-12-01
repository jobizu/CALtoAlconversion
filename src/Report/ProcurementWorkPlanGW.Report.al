report 70018 "Procurement Work Plan G&W"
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
            LayoutFile = './src/Report/Layouts/ProcurementWorkPlanGW.rdlc';
        }
    }
}
