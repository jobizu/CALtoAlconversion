report 56230 "CR1 Copyright Registaration"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Copyright Registration Table"; "Copyright Registration Table")
        {
            PrintOnlyIfDetail = false;
            RequestFilterFields = "No.", "Applicant Account";
            column(CompanyLogo; CompanyInfo.Picture)
            {
            }
            column(CompanyName; CompanyInfo.Name)
            {
            }
            column(CompanyAddress; CompanyInfo.Address)
            {
            }
            column(CompanyAddress2; CompanyInfo."Address 2")
            {
            }
            column(CompanyPostCode; CompanyInfo."Post Code")
            {
            }
            column(CompanyCity; CompanyInfo.City)
            {
            }
            column(CompanyPhone; CompanyInfo."Phone No.")
            {
            }
            column(CompanyFax; CompanyInfo."Fax No.")
            {
            }
            column(CompanyEmail; CompanyInfo."E-Mail")
            {
            }
            column(CompanyWebsite; CompanyInfo."Home Page")
            {
            }
            column(No_CopyrightRegistrations; "No.")
            {
            }
            column(Name_CopyrightRegistration; "Copyright Registration Table".Name)
            {
            }
            column(SearchName_CopyrightRegistration; "Search Name")
            {
            }
            column(Name2_CopyrightRegistration; "Name 2")
            {
            }
            column(Address_CopyrightRegistration; Address)
            {
            }
            column(Address2_CopyrightRegistration; "Address 2")
            {
            }
            column(City_CopyrightRegistration; City)
            {
            }
            column(Contact_CopyrightRegistration; Contact)
            {
            }
            column(PhoneNo_CopyrightRegistration; "Phone No.")
            {
            }
            column(TelexNo_CopyrightRegistration; "Telex No.")
            {
            }
            column(CustomerPostingGroup_CopyrightRegistration; "Customer Posting Group")
            {
            }
            column(CountryRegionCode_CopyrightRegistration; "Country/Region Code")
            {
            }
            column(GenBusPostingGroup_CopyrightRegistration; "Gen. Bus. Posting Group")
            {
            }
            column(PostCode_CopyrightRegistration; "Post Code")
            {
            }
            column(County_CopyrightRegistration; County)
            {
            }
            column(EMail_CopyrightRegistration; "E-Mail")
            {
            }
            column(NoSeries_CopyrightRegistration; "No. Series")
            {
            }
            column(VATBusPostingGroup_CopyrightRegistration; "VAT Bus. Posting Group")
            {
            }
            column(Type_CopyrightRegistration; Type)
            {
            }
            column(CustomerCategory_CopyrightRegistration; "Customer Category")
            {
            }
            column(CustomerType_CopyrightRegistration; "Customer Type")
            {
            }
            column(CompanyRegNo_CopyrightRegistration; "Company Reg No")
            {
            }
            column(IDNo_CopyrightRegistration; "ID. No.")
            {
            }
            column(PIN_CopyrightRegistration; "P.I.N")
            {
            }
            column(Title_CopyrightRegistration; Title)
            {
            }
            column(Status_CopyrightRegistration; Status)
            {
            }
            column(Capturedby_CopyrightRegistration; "Captured by")
            {
            }
            column(Created_CopyrightRegistration; Invoiced)
            {
            }
            column(RegistrationDate_CopyrightRegistration; "Registration Date")
            {
            }
            column(CreatedBy_CopyrightRegistration; "Created By")
            {
            }
            column(CopyrightTitle_CopyrightRegistration; "Copyright Title")
            {
            }
            column(CopyrightWorkCategory_CopyrightRegistration; "Copyright Work Category")
            {
            }
            column(CopyrightWorkSubCategory_CopyrightRegistration; "Copyright Work SubCategory")
            {
            }
            column(CopyrightCategoryDescription_CopyrightRegistration; "Copyright Category Description")
            {
            }
            column(CopyrightSubCategoryDesc_CopyrightRegistration; "Copyright SubCategory Desc")
            {
            }
            column(DateofFixationReduction_CopyrightRegistration; "Date of Fixation/Reduction")
            {
            }
            column(Language_CopyrightRegistration; Language)
            {
            }
            column(CopyrightWorkAbstract_CopyrightRegistration; ObjText)
            {
            }
            column(AgentFirstName_CopyrightRegistration; "Agent First Name")
            {
            }
            column(AgentSurname_CopyrightRegistration; "Agent Surname")
            {
            }
            column(AgentMiddleName_CopyrightRegistration; "Agent Middle Name")
            {
            }
            column(AgentAddress_CopyrightRegistration; "Agent Address")
            {
            }
            column(AgentAddress2_CopyrightRegistration; "Agent Address 2")
            {
            }
            column(AgentCity_CopyrightRegistration; "Agent City")
            {
            }
            column(AgentContact_CopyrightRegistration; "Agent Contact")
            {
            }
            column(AgentPhoneNo_CopyrightRegistration; "Agent Phone No.")
            {
            }
            column(AgentIDNo_CopyrightRegistration; "Agent ID. No.")
            {
            }
            column(AgentPIN_CopyrightRegistration; "Agent P.I.N")
            {
            }
            column(AuthorFirstName_CopyrightRegistration; "Author First Name")
            {
            }
            column(AuthorAgentSurname_CopyrightRegistration; "Author Surname")
            {
            }
            column(AuthorMiddleName_CopyrightRegistration; "Author Middle Name")
            {
            }
            column(AuthorAddress_CopyrightRegistration; "Author Postal Address")
            {
            }
            column(AuthorAddress2_CopyrightRegistration; "Author Physical Address")
            {
            }
            column(AuthorCity_CopyrightRegistration; "Author City")
            {
            }
            column(AuthorContact_CopyrightRegistration; "Author Contact")
            {
            }
            column(AuthorPhoneNo_CopyrightRegistration; "Author Phone No.")
            {
            }
            column(AuthorIDNo_CopyrightRegistration; "Author ID. No.")
            {
            }
            column(AuthorPIN_CopyrightRegistration; "Author P.I.N")
            {
            }
            column(ProdPubName_CopyrightRegistration; "Prod/Pub Name")
            {
            }
            column(ProdPubIDNoCompanyRegNo_CopyrightRegistration; "Prod/Pub ID No/Company Reg No")
            {
            }
            column(ProdPubPIN_CopyrightRegistration; "Prod/Pub P.I.N")
            {
            }
            column(AssignmentLicenseDate_CopyrightRegistration; "Assignment/License Date")
            {
            }
            column(V1stCountryofProduction_CopyrightRegistration; "1st Country of Production")
            {
            }
            column(ISBN_CopyrightRegistration; ISBN)
            {
            }
            column(ProductionCategory_CopyrightRegistration; "Production Category")
            {
            }
            column(ProdPubPhoneNo_CopyrightRegistration; "Prod/Pub Phone No.")
            {
            }
            column(ProdPubEmail_CopyrightRegistration; "Prod/Pub Email")
            {
            }
            column(BillingAccount_CopyrightRegistration; "Applicant Account")
            {
            }
            dataitem("Copyright Authors"; "Copyright Authors")
            {
                DataItemLink = "Copyright Reg No" = field("No.");
                column(AuthorFirstName_CopyrightAuthors; "Copyright Authors"."First Name")
                {
                }
                column(AuthorAgentSurname_CopyrightAuthors; "Copyright Authors".Surname)
                {
                }
                column(AuthorMiddleName_CopyrightAuthors; "Copyright Authors"."Middle Name")
                {
                }
                column(AuthorAddress_CopyrightAuthors; "Copyright Authors".Address)
                {
                }
                column(AuthorAddress2_CopyrightAuthors; "Copyright Authors"."Address 2")
                {
                }
                column(AuthorCity_CopyrightAuthors; '') // was: column(AuthorCity_CopyrightAuthors; "Copyright Authors"."Author City")
                {
                }
                column(AuthorContact_CopyrightAuthors; "Copyright Authors".Contact)
                {
                }
                column(AuthorPhoneNo_CopyrightAuthors; "Copyright Authors"."Phone No.")
                {
                }
                column(AuthorIDNo_CopyrightAuthors; "Copyright Authors"."ID. No.")
                {
                }
                column(AuthorPIN_CopyrightAuthors; "Copyright Authors"."P.I.N")
                {
                }
                column(AuthorPseudoName_CopyrightAuthors; "Copyright Authors"."Pseudo Name")
                {
                }
                column(AuthorPostalCode_CopyrightAuthors; '') // was: column(AuthorPostalCode_CopyrightAuthors; "Copyright Authors"."Author Postal Code")
                {
                }
                column(AuthorEmailAddress_CopyrightAuthors; "Copyright Authors"."Email Address")
                {
                }
            }

            trigger OnPreDataItem()
            begin
                //Payments.CALCFIELDS(Payments."Bank Name",Payments."Project Description");
            end;

            trigger OnAfterGetRecord()
            begin
                //Ushindi
                /*
                CheckReport.InitTextVariable();
                CheckReport.FormatNoText(NumberText,TTotal,'');
                */

                //Convert Project Objectives from BLOB to TXT
                CALCFIELDS("Copyright Registration Table"."Copyright Work Abstract");
                "Copyright Registration Table"."Copyright Work Abstract".CREATEINSTREAM(ObjInstr);
                Obj.READ(ObjInstr);
                ObjText:=FORMAT(Obj);

                IF ObjText<>FORMAT(Obj) THEN
                BEGIN
                 CLEAR("Copyright Registration Table"."Copyright Work Abstract");
                 CLEAR(Obj);
                 Obj.ADDTEXT(ObjText);
                "Copyright Registration Table"."Copyright Work Abstract".CREATEOUTSTREAM(ObjOutStr);
                 Obj.WRITE(ObjOutStr);
                END;

                //Approvals
                ApprovalEntries.RESET;
                ApprovalEntries.SETRANGE("Table ID",58000);
                ApprovalEntries.SETRANGE("Document No.","No.");
                ApprovalEntries.SETRANGE(Status,ApprovalEntries.Status::Approved);
                IF ApprovalEntries.FIND('-') THEN BEGIN
                   i:=0;
                 REPEAT
                 i:=i+1;
                IF i=1 THEN BEGIN
                Approver[1]:=ApprovalEntries."Sender ID";
                ApproverDate[1]:=ApprovalEntries."Date-Time Sent for Approval";
                 IF UserSetup.GET(Approver[1]) THEN
                    UserSetup.CALCFIELDS(Picture);

                Approver[2]:=ApprovalEntries."Approver ID";
                ApproverDate[2]:=ApprovalEntries."Last Date-Time Modified";
                 IF UserSetup1.GET(Approver[2]) THEN
                    UserSetup1.CALCFIELDS(Picture);
                END;
                IF i=2 THEN
                BEGIN
                Approver[3]:=ApprovalEntries."Approver ID";
                ApproverDate[3]:=ApprovalEntries."Last Date-Time Modified";
                 IF UserSetup2.GET(Approver[3]) THEN
                    UserSetup2.CALCFIELDS(Picture);
                END;
                IF i=3 THEN
                BEGIN
                Approver[4]:=ApprovalEntries."Approver ID";
                ApproverDate[4]:=ApprovalEntries."Last Date-Time Modified";
                 IF UserSetup3.GET(Approver[4]) THEN
                    UserSetup3.CALCFIELDS(Picture);
                END;
                UNTIL
                ApprovalEntries.NEXT=0;

                END;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/CR1CopyrightRegistaration.rdlc';
        }
    }

    var
        CompanyInfo: Record "Company Information";
        CheckReport: Report Check;
        NumberText: array[2] of Text[80];
        TTotal: Decimal;
        ApprovalEntries: Record "Approval Entry";
        Approver: array[10] of Code[20];
        ApproverDate: array[10] of DateTime;
        UserSetup: Record "User Setup";
        UserSetup1: Record "User Setup";
        UserSetup2: Record "User Setup";
        UserSetup3: Record "User Setup";
        i: Integer;
        Obj: BigText;
        ObjInstr: InStream;
        ObjOutStr: OutStream;
        ObjText: Text;

    trigger OnInitReport()
    begin
        //Ushindi Changes
        //Indicate Logo
        CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(CompanyInfo.Picture);
    end;

    trigger OnPreReport()
    begin
        //Ushindi Changes
        //Indicate Logo
        CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(CompanyInfo.Picture);
    end;
}
