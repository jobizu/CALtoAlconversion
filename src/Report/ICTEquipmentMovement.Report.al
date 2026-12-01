report 56243 "ICT Equipment Movement"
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
            column(authorizer; authorizer)
            {
            }
            column(depname; departname)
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
                column(ReceivingOfficer_ICTIssuanceVoucherLines; "ICT Issuance Voucher Lines"."Dpt Current Assigned")
                {
                }
                column(ReceivingOfficerName_ICTIssuanceVoucherLines; "ICT Issuance Voucher Lines"."Current Assigned Employee")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                ResponsibilityCenter.RESET;
                ResponsibilityCenter.SETRANGE(Code,"ICT Issuance Voucher".Department);
                IF ResponsibilityCenter.FINDSET THEN BEGIN
                  departname:=ResponsibilityCenter.Name;

                  END;
                  UserSetup.RESET;
                  UserSetup.SETRANGE("User ID","ICT Issuance Voucher"."Issued By");
                  IF UserSetup.FINDSET THEN BEGIN
                    authorizer:=UserSetup."Employee Name";
                    END;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/ICTEquipmentMovement.rdlc';
        }
    }

    var
        CompanyInfo: Record "Company Information";
        UserSetup: Record "User Setup";
        Employees: Record Employee;
        ResponsibilityCenter: Record "Responsibility Center";
        departname: Text[250];
        authorizer: Text[250];
        receiver: Text[250];

    trigger OnPreReport()
    begin
        CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(Picture);
    end;
}
