report 99000 "Update S11 Type"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Purchase Header"; "Purchase Header")
        {

            trigger OnAfterGetRecord()
            begin
                IF "Purchase Header"."Document Type"="Purchase Header"."Document Type"::"Store Requisition" THEN
                  "Purchase Header"."Requisition Type":="Purchase Header"."Requisition Type"::Project;
                "Purchase Header".MODIFY;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/UpdateS11Type.rdlc';
        }
    }
}
