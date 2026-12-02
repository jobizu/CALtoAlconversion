table 69646 "Job Applications"
{

    fields
    {
        field(1; "Candidate No."; Code[50])
        {
            TableRelation = Applicant;
            Caption = 'Candidate No.';

            trigger OnValidate()
            begin
                IF Applicant.GET("Candidate No.") THEN  BEGIN
                   "First Name":=Applicant."First Name";
                   "Middle Name":=Applicant."Middle Name";
                   "E-Mail":=Applicant."E-Mail";
                   "Last Name":=Applicant."Last Name";

                    Address:=Applicant.Address;
                   "Country/Region Code":=Applicant."Country/Region Code";
                   "Birth Date":=Applicant."Birth Date";
                   "Post Code":=Applicant."Post Code";
                   City:=Applicant.City;
                   "Ethnic Group":=Applicant."Ethnic Group";
                    Gender:=Applicant.Gender;
                   "Marital Status":=Applicant."Marital Status";
                    Nationality:=Applicant.Nationality;
                    "Mobile Phone No.":=Applicant."Mobile Phone No.";
                    "Phone No.":=Applicant."Phone No.";
                    "County of Birth":=Applicant."County of Birth";
                    "ID Number":=Applicant."ID Number";
                    "Management Experience (Years)":=Applicant."Management Experience (Years)";
                    "Work Experience (Years)":=Applicant."Work Experience (Years)";
                    "Disability Certificate No":=Applicant."Disability Certificate No";
                    "Disability Description":=Applicant."Disability Description";
                     Disabled:=Applicant.Disabled;
                     "Highest Academic Qualification":=Applicant."Highest Academic Qualification";
                     "Phone No.":=Applicant."Mobile Phone No.";
                     "Skills & Competences":=Applicant."Skills & Competences";

                    END;
            end;
        }
        field(2; "First Name"; Text[50])
        {
            Caption = 'First Name';
        }
        field(3; "Middle Name"; Text[50])
        {
            Caption = 'Middle Name';
        }
        field(4; "Last Name"; Text[50])
        {
            Caption = 'Last Name';
        }
        field(5; "Full Names"; Text[200])
        {
            Caption = 'Initials';
        }
        field(6; "Employee No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Skills & Competences"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(8; Address; Text[50])
        {
            Caption = 'Address';
        }
        field(9; "Address 2"; Text[50])
        {
            Caption = 'Address 2';
        }
        field(10; City; Text[50])
        {
            TableRelation = if ("Country/Region Code" = const('')) "Post Code".City else if ("Country/Region Code" = filter(<> '')) "Post Code".City where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            Caption = 'City';

            trigger OnValidate()
            begin
                PostCode.ValidateCity(City,"Post Code","County of Birth",Nationality,(CurrFieldNo <> 0) AND GUIALLOWED);
            end;

            trigger OnLookup()
            begin
                PostCode.LookupPostCode(City,"Post Code","County of Birth",Nationality);
            end;
        }
        field(11; "Post Code"; Code[50])
        {
            TableRelation = if ("Country/Region Code" = const('')) "Post Code" else if ("Country/Region Code" = filter(<> '')) "Post Code" where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            Caption = 'Post Code';

            trigger OnValidate()
            begin
                PostCode.ValidatePostCode(City,"Post Code","County of Birth",Nationality,(CurrFieldNo <> 0) AND GUIALLOWED);
            end;

            trigger OnLookup()
            begin
                PostCode.LookupPostCode(City,"Post Code","County of Birth",Nationality);
            end;
        }
        field(12; "County of Birth"; Text[100])
        {
            Caption = 'County';
        }
        field(13; "Phone No."; Text[15])
        {
            ExtendedDatatype = PhoneNo;
            Caption = 'Phone No.';
        }
        field(14; "Mobile Phone No."; Text[15])
        {
            ExtendedDatatype = PhoneNo;
            Caption = 'Mobile Phone No.';
        }
        field(15; "E-Mail"; Text[50])
        {
            ExtendedDatatype = EMail;
            Caption = 'Email';

            trigger OnValidate()
            var
                MailManagement: Codeunit "Mail Management";
            begin
                MailManagement.ValidateEmailAddressField("E-Mail");
            end;
        }
        field(16; Picture; Media)
        {
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by Image field';
            Caption = 'Picture';
        }
        field(17; "Birth Date"; Date)
        {
            Caption = 'Birth Date';
        }
        field(18; Gender; Option)
        {
            Caption = 'Gender';
            OptionCaption = ',Male,Female,Both';
            OptionMembers = " ",Male,Female,Both;
        }
        field(19; "Country/Region Code"; Code[50])
        {
            TableRelation = "Country/Region";
            Caption = 'Country/Region Code';

            trigger OnValidate()
            begin
                PostCode.CheckClearPostCodeCityCounty(City,"Post Code","County of Birth",Nationality,xRec.Nationality);
            end;
        }
        field(20; "ID Number"; Integer)
        {
        }
        field(21; "Passport No."; Code[50])
        {
            ExtendedDatatype = EMail;

            trigger OnValidate()
            var
                MailManagement: Codeunit "Mail Management";
            begin
            end;
        }
        field(22; "Marital Status"; Option)
        {
            OptionCaption = ' ,Single,Married,Widowed,Separated,Divorced';
            OptionMembers = " ",Single,Married,Widowed,Separated,Divorced;
        }
        field(23; Religion; Code[50])
        {
        }
        field(24; "Ethnic Group"; Code[50])
        {
            // BC29: Table 'Missing Table 69150' is missing
            // TableRelation = "Missing Table 69150";
        }
        field(25; Nationality; Code[50])
        {
        }
        field(26; "Specialization Area"; Code[100])
        {
            TableRelation = "Domain Area";
            DataClassification = ToBeClassified;
        }
        field(27; "Highest Academic Qualification"; Code[50])
        {

            trigger OnValidate()
            begin
                IF Qualification.GET("Highest Academic Qualification") THEN
                  "Qualification Name":=Qualification.Description;
            end;
        }
        field(28; "Qualification Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(29; "Work Experience (Years)"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(30; "Management Experience (Years)"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(31; "Disability Code"; Code[50])
        {
            // BC29: Table 'Missing Table 69642' is missing
            // TableRelation = "Missing Table 69642";
            DataClassification = ToBeClassified;
        }
        field(32; Disabled; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(33; "Disability Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(34; "Disability Certificate No"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(35; "Position Id"; Code[50])
        {
            // BC29: Table 'Missing Table 69616' is missing
            // TableRelation = "Missing Table 69616".Field2;
            DataClassification = ToBeClassified;
        }
        field(36; "Job Title/Designation"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(37; "Duty Station ID"; Code[50])
        {
            // BC29: Table 'Missing Table 69606' is missing
            // TableRelation = "Missing Table 69606";
            DataClassification = ToBeClassified;
        }
        field(38; "Work Location Details"; Text[300])
        {
            DataClassification = ToBeClassified;
        }
        field(39; "No. of Openings"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(40; "Target Candidate Source"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Limited-Internal Staff,Limited-External Staff';
            OptionMembers = Open,"Limited-Internal Staff","Limited-External Staff";
        }
        field(41; Directorate; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = filter(Directorate));
            DataClassification = ToBeClassified;
        }
        field(42; Department; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = filter(Department));
            DataClassification = ToBeClassified;
        }
        field(43; "Region ID"; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = filter(Region));
            DataClassification = ToBeClassified;
        }
        field(44; "Seniority Level"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Entry-Level,Mid-Level,Senior-Level,Executive';
            OptionMembers = " ","Entry-Level","Mid-Level","Senior-Level",Executive;
        }
        field(45; "Terms of Service Code"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(46; "Employment Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Permanent,Contract,Casual,Internship,Attachment';
            OptionMembers = Permanent,Contract,Casual,Internship,Attachment;
        }
        field(47; "Vacancy Id"; Code[50])
        {
            TableRelation = "Recruitment Requisition Header";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF RecruitmentRequisition.GET("Vacancy Id") THEN
                  BEGIN
                    "Position Id":=RecruitmentRequisition."Position ID";
                    "Terms of Service Code":=RecruitmentRequisition."Default Terms of Service Code";
                    "Work Location Details":=RecruitmentRequisition."Work Location Details";
                    "Seniority Level":=RecruitmentRequisition."Seniority Level";
                    "Employment Type":=RecruitmentRequisition."Seniority Level";
                    "Region ID":=RecruitmentRequisition.Region;
                    Department:=RecruitmentRequisition.Department;
                   Directorate:=RecruitmentRequisition.Directorate;
                   "Job Title/Designation":=RecruitmentRequisition."Job Title/Designation";
                   "Target Candidate Source":=RecruitmentRequisition."Target Candidate Source";
                   "No. of Openings":=RecruitmentRequisition."No of Openings";
                  END
            end;
        }
        field(48; "Application No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(49; "Application Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,System Shortlisting,Oral Interview,Written Interview,Closed,Verified';
            OptionMembers = Open,"System Shortlisting","Oral Interview","Written Interview",Closed,Verified;
        }
        field(50; "No. Series"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(51; "PIN Registration"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(52; "Applications Closing Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(53; "Applications Closing Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(54; "Pre-Screening Template ID"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(55; "Current Employment Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Public Service,Private Sector,Unemployed';
            OptionMembers = "Public Service","Private Sector",Unemployed;
        }
        field(56; "Employer Name"; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(57; Station; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(58; "Personal No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(59; "Present Substantive Post"; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(60; "Job Grade"; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(61; "Secondment Organization"; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(62; "Secondment Designation"; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(63; "Secondment Job Group"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(64; "Gross Salary"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(65; "Background Checks Pass"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(66; "Referee Checks Pass"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(67; "Medical Checks Pass"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(68; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'In Progress,Shortlisted,Not Successful';
            OptionMembers = "In Progress",Shortlisted,"Not Successful";
        }
    }
    keys
    {
        key(Key1; "Application No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Application No.", "First Name", "E-Mail")
        {
        }
    }

    var
        PostCode: Record "Post Code";
        RecruitmentRequisition: Record "Recruitment Requisition Header";
        Applicant: Record Applicant;
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        Qualification: Record Qualification;

    trigger OnInsert()
    begin
        HumanResourcesSetup.GET;
          HumanResourcesSetup.TESTFIELD("Job Application Nos");
          IF "Application No."='' THEN
          if "Application No." = '' then begin
              "No. Series" := HumanResourcesSetup."Job Application Nos";
              if NoSeriesMgt.AreRelated(HumanResourcesSetup."Job Application Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "Application No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(HumanResourcesSetup."Job Application Nos");
    end;
}
