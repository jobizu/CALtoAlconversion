report 70019 "Procurement Work Plan Consult"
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
            LayoutFile = './src/Report/Layouts/ProcurementWorkPlanConsult.rdlc';
        }
    }
}
