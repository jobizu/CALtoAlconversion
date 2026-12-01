report 70007 "Prequalification Category"
{
    ProcessingOnly = true;
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Procurement Category Header"; "Procurement Category Header")
        {
            DataItemTableView = sorting("Fiscal Year", Category);

            trigger OnAfterGetRecord()
            begin

                SupplierCategory.RESET;
                 IF SupplierCategory.FIND('-') THEN
                  REPEAT
                   ProcCategory.INIT;
                   ProcCategory."Fiscal Year":=FiscalYear;
                   ProcCategory.Category:=SupplierCategory."Category Code";
                   ProcCategory.VALIDATE(Category);
                    IF NOT ProcCategory.GET(ProcCategory."Fiscal Year",ProcCategory.Category) THEN
                    ProcCategory.INSERT;
                  UNTIL
                   SupplierCategory.NEXT=0;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group("Specify Fiscal Year")
                {
                    field("Fiscal Year"; FiscalYear)
                    {
                        TableRelation = "G/L Budget Name";
                    }
                }
            }
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/PrequalificationCategory.rdlc';
        }
    }

    var
        SupplierCategory: Record "Supplier Category";
        ProcCategory: Record "Procurement Category Header";
        Text000: Label 'Please specify the fiscal year';
        FiscalYear: Code[20];

    trigger OnPreReport()
    begin
        IF FiscalYear='' THEN
        ERROR(Text000);
    end;
}
