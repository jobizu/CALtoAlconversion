report 99098 "Vendor Report"
{
    Caption = 'Vendor Report';
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Vendor; Vendor)
        {
            RequestFilterFields = "No.", "onboarded Year", "Supplier Category";
            column(No_Vendor; Vendor."No.")
            {
            }
            column(Name_Vendor; Vendor.Name)
            {
            }
            column(Balance_Vendor; Vendor.Balance)
            {
            }
            column(BalanceLCY_Vendor; Vendor."Balance (LCY)")
            {
            }
            column(SupplierCategory_Vendor; Vendor."Supplier Category")
            {
            }
            column(onboardedYear_Vendor; Vendor."onboarded Year")
            {
            }
            column(Status_Vendor; Vendor.Status)
            {
            }
            column(SpecialCategory_Vendor; Vendor."Special Category")
            {
            }
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/VendorReport.rdlc';
        }
    }
}
