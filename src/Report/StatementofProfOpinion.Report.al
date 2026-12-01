report 70012 "Statement of Prof. Opinion"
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
            LayoutFile = './src/Report/Layouts/StatementofProfOpinion.rdlc';
        }
    }
}
