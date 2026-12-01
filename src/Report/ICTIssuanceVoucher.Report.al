report 56242 "ICT Issuance Voucher"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("ICT Issuance Voucher"; "ICT Issuance Voucher")
        {
            column(COMPANY; CompanyInfo.Name)
            {
            }
            column(logo; CompanyInfo.Picture)
            {
            }
            column(PostCode; CompanyInfo."Post Code")
            {
            }
            column(City; CompanyInfo.City)
            {
            }
            column(Address; CompanyInfo.Address)
            {
            }
            column(Address2; CompanyInfo."Address 2")
            {
            }
            column(No_ICTIssuanceVoucher; "ICT Issuance Voucher"."No.")
            {
            }
            column(IssuedToUserID_ICTIssuanceVoucher; "ICT Issuance Voucher"."Issued To User ID")
            {
            }
            column(IssuedToNo_ICTIssuanceVoucher; "ICT Issuance Voucher"."Issued To No.")
            {
            }
            column(Name_ICTIssuanceVoucher; "ICT Issuance Voucher".Name)
            {
            }
            column(IssuedDate_ICTIssuanceVoucher; "ICT Issuance Voucher"."Issued Date")
            {
            }
            column(Description_ICTIssuanceVoucher; "ICT Issuance Voucher".Description)
            {
            }
            column(BranchesCode_ICTIssuanceVoucher; "ICT Issuance Voucher"."Branches Code")
            {
            }
            column(Directorate_ICTIssuanceVoucher; "ICT Issuance Voucher".Directorate)
            {
            }
            column(Department_ICTIssuanceVoucher; "ICT Issuance Voucher".Department)
            {
            }
            column(DivisionUnit_ICTIssuanceVoucher; "ICT Issuance Voucher"."Division/Unit")
            {
            }
            column(Status_ICTIssuanceVoucher; "ICT Issuance Voucher".Status)
            {
            }
            column(LocationCode_ICTIssuanceVoucher; "ICT Issuance Voucher"."Location Code")
            {
            }
            column(IssuedBy_ICTIssuanceVoucher; "ICT Issuance Voucher"."Issued By")
            {
            }
            column(NoSeries_ICTIssuanceVoucher; "ICT Issuance Voucher"."No.Series")
            {
            }
            column(Issuedto_Signature; UserSetup.Picture)
            {
            }
            column(issuedBy_Signature; UserSetup1.Picture)
            {
            }
            dataitem("ICT Issuance Voucher Lines"; "ICT Issuance Voucher Lines")
            {
                DataItemLink = "No." = field("No.");
                column(No_ICTIssuanceVoucherLines; "ICT Issuance Voucher Lines"."No.")
                {
                }
                column(Code_ICTIssuanceVoucherLines; "ICT Issuance Voucher Lines".Code)
                {
                }
                column(Description_ICTIssuanceVoucherLines; "ICT Issuance Voucher Lines".Description)
                {
                }
                column(SerialNo_ICTIssuanceVoucherLines; "ICT Issuance Voucher Lines"."Serial No.")
                {
                }
                column(DurationofUsestartdate_ICTIssuanceVoucherLines; "ICT Issuance Voucher Lines"."Duration of Use start date")
                {
                }
                column(DurationofUseenddate_ICTIssuanceVoucherLines; "ICT Issuance Voucher Lines"."Duration of Use end date")
                {
                }
                column(DurationofUse_ICTIssuanceVoucherLines; "ICT Issuance Voucher Lines"."Duration of Use")
                {
                }
                column(FANo_ICTIssuanceVoucherLines; "ICT Issuance Voucher Lines"."FA No")
                {
                }
                column(ReasonForMovement_ICTIssuanceVoucherLines; "ICT Issuance Voucher Lines"."Reason For Movement")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                UserSetup.RESET;
                UserSetup.SETRANGE("User ID","ICT Issuance Voucher"."Issued To User ID");
                IF UserSetup.FINDSET THEN BEGIN
                  UserSetup.CALCFIELDS(Picture);
                  END;

                UserSetup1.RESET;
                UserSetup1.SETRANGE("User ID","ICT Issuance Voucher"."Issued By");
                IF UserSetup1.FINDSET THEN BEGIN
                  UserSetup1.CALCFIELDS(Picture);
                  END
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/ICTIssuanceVoucher.rdlc';
        }
    }

    var
        CompanyInfo: Record "Company Information";
        UserSetup: Record "User Setup";
        UserSetup1: Record "User Setup";

    trigger OnPreReport()
    begin
        CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(Picture);
    end;
}
