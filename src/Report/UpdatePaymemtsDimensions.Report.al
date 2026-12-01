report 57090 "Update Paymemts Dimensions"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Payments; Payments)
        {
            DataItemTableView = where("Payment Type" = const(Imprest));

            trigger OnAfterGetRecord()
            begin
                Payments.VALIDATE(Payments."Shortcut Dimension 1 Code");
                Payments.VALIDATE(Payments."Shortcut Dimension 2 Code");
                Payments.VALIDATE(Payments."Shortcut Dimension 3 Code");
                //,Payments."Shortcut Dimension 2 Code",Payments."Shortcut Dimension 3 Code");
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/UpdatePaymemtsDimensions.rdlc';
        }
    }
}
