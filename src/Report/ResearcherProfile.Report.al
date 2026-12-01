report 65022 "Researcher Profile"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Resource; Resource)
        {
            RequestFilterFields = "No.";
            column(No_Resource; Resource."No.")
            {
            }
            column(Type_Resource; Resource.Type)
            {
            }
            column(Name_Resource; Resource.Name)
            {
            }
            column(SearchName_Resource; Resource."Search Name")
            {
            }
            column(Name2_Resource; Resource."Name 2")
            {
            }
            column(Address_Resource; Resource.Address)
            {
            }
            column(Address2_Resource; Resource."Address 2")
            {
            }
            column(City_Resource; Resource.City)
            {
            }
            column(SocialSecurityNo_Resource; Resource."Social Security No.")
            {
            }
            column(JobTitle_Resource; Resource."Job Title")
            {
            }
            column(Education_Resource; Resource.Education)
            {
            }
            column(ContractClass_Resource; Resource."Contract Class")
            {
            }
            column(EmploymentDate_Resource; Resource."Employment Date")
            {
            }
            column(ResourceGroupNo_Resource; Resource."Resource Group No.")
            {
            }
            column(GlobalDimension1Code_Resource; Resource."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_Resource; Resource."Global Dimension 2 Code")
            {
            }
            column(Comment_Resource; Resource.Comment)
            {
            }
            column(Blocked_Resource; Resource.Blocked)
            {
            }
            column(DateFilter_Resource; Resource."Date Filter")
            {
            }
            column(Picture_Resource; ResourceImage.Content)
            {
            }
            column(PostCode_Resource; Resource."Post Code")
            {
            }
            column(County_Resource; Resource.County)
            {
            }
            column(Image_Resource; Resource.Image)
            {
            }
            column(Admin_Resource; Resource.Admin)
            {
            }
            column(EmployeeNo_Resource; Resource."Employee No")
            {
            }
            column(EmployeeName_Resource; Resource."Employee Name")
            {
            }
            column(ResourceType_Resource; Resource."Resource Type")
            {
            }
            column(ExternalConsultant_Resource; Resource."External Consultant")
            {
            }
            column(Researchers_Major; Resource."Researcher's Major")
            {
            }
            column(Researcher_Biography; Resource."Researcher Biography")
            {
            }
            column(Gender; Gender)
            {
            }
            column(PhoneNo; PhoneNo)
            {
            }
            column(Email; Email)
            {
            }
            column(DOB; DOB)
            {
            }
            dataitem("Company Information"; "Company Information")
            {
                column(Name_CompanyInformation; "Company Information".Name)
                {
                }
                column(Name2_CompanyInformation; "Company Information"."Name 2")
                {
                }
                column(Address_CompanyInformation; "Company Information".Address)
                {
                }
                column(Address2_CompanyInformation; "Company Information"."Address 2")
                {
                }
                column(City_CompanyInformation; "Company Information".City)
                {
                }
                column(Picture_CompanyInformation; "Company Information".Picture)
                {
                }
                column(PostCode_CompanyInformation; "Company Information"."Post Code")
                {
                }
                column(County_CompanyInformation; "Company Information".County)
                {
                }
                column(CountryName; CountryName)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    Country.RESET;
                    Country.SETRANGE(Code, "Company Information"."Country/Region Code");
                    IF Country.FINDSET THEN
                      CountryName:=Country.Name;
                end;
            }
            dataitem("Employee Qualification"; "Employee Qualification")
            {
                DataItemLink = "Employee No." = field("Employee No");
                column(QualificationCode_EmployeeQualification; "Employee Qualification"."Qualification Code")
                {
                }
                column(Description_EmployeeQualification; "Employee Qualification".Description)
                {
                }
                column(InstitutionCompany_EmployeeQualification; "Employee Qualification"."Institution/Company")
                {
                }
            }
            dataitem(Job; Job)
            {
                DataItemLink = "Person Responsible" = field("No.");
                column(Project_ID; Job."No.")
                {
                }
                column(Project_Title; Job.Description)
                {
                }
                column(Project_Role; ProjectRole)
                {
                }
                column(Funding_Organization; FundingOrg)
                {
                }
                column(ProjectArea_Code; RPAreaCode)
                {
                }
                column(ProjectArea_Description; RPADescription)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    Grants.RESET;
                    Grants.SETRANGE("Application No", Job."Grant Applications ID");
                    IF Grants.FINDSET THEN
                      FundingOrg:=Grants."Grantor Name";

                    ProjectResearchTeam.RESET;
                    ProjectResearchTeam.SETRANGE("Researcher ID", Job."Person Responsible");
                    ProjectResearchTeam.SETRANGE("Job No", "No." );
                    IF ProjectResearchTeam.FIND('-') THEN
                      ProjectRole:=ProjectResearchTeam."Primary Role"
                      ELSE
                      ProjectRole:='';

                      IF Job.GET(Job."No.") THEN
                        ProjectArea:=Job."Research Project Area";
                        RProjectArea.RESET;
                        RProjectArea.SETRANGE(Code, ProjectArea);
                        IF RProjectArea.FINDSET THEN BEGIN
                          REPEAT
                          RPAreaCode:=RProjectArea.Code;
                          RPADescription:=RProjectArea."Project Area Description";
                        UNTIL RProjectArea.NEXT=0;
                        END;
                end;
            }
            dataitem("Research Output Register"; "Research Output Register")
            {
                DataItemLink = "Principle Investigator" = field("No.");
                column(No_ResearchOutputRegister; "Research Output Register".No)
                {
                }
                column(ResearchOutputTitle_ResearchOutputRegister; "Research Output Register"."Research Output Title")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                Clear(ResourceImage);
                if Resource.Image.HasValue() then
                    if ResourceImage.Get(Resource.Image.MediaId()) then
                        ResourceImage.CalcFields(Content);

                Emp.RESET;
                Emp.SETRANGE("No.", Resource."Employee No");
                IF Emp.FINDSET THEN
                  Gender:=Emp.Gender;
                  PhoneNo:=Emp."Phone No.";
                  Email:=Emp."Company E-Mail";
                  DOB:=Emp."Birth Date";
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/ResearcherProfile.rdlc';
        }
    }

    var
        ResourceImage: Record "Tenant Media";
        Country: Record "Country/Region";
        CountryName: Text[100];
        Emp: Record Employee;
        Gender: Option;
        PhoneNo: Text[100];
        Email: Code[100];
        DOB: Date;
        Grants: Record "Grant Funding Application";
        FundingOrg: Text[200];
        ProjectResearchTeam: Record "Project Research Team";
        ProjectRole: Code[50];
        RProjectArea: Record "Research Project Area";
        RPAreaCode: Code[50];
        RPADescription: Text[200];
        ProjectArea: Code[50];
}
