table 69647 "Job Applicants Qualification"
{

    fields
    {
        field(1; "Candidate No."; Code[30])
        {
            TableRelation = Applicant;
            DataClassification = ToBeClassified;
        }
        field(2; "Line No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(3; "Qualification Category"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Academic,Professional,Skills & Competencies,Experience,Ethics & Integrity,Physical Attributes,Proffessional Bodies';
            OptionMembers = " ",Academic,Professional,"Skills & Competencies",Experience,"Ethics & Integrity","Physical Attributes","Proffessional Bodies";
        }
        field(4; "Qualification Code"; Code[100])
        {
            TableRelation = Qualification;
            DataClassification = ToBeClassified;
        }
        field(5; "Specialized Domain Area"; Code[30])
        {
            TableRelation = "Domain Area";
            DataClassification = ToBeClassified;
        }
        field(6; "From Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "To Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(8; Type; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Internal,External';
            OptionMembers = "Internal",External;
        }
        field(9; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Institution/Company"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(11; Cost; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Course Grade"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Job Applicant Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Active,Inactive';
            OptionMembers = Active,Inactive;
        }
        field(14; Comment; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Expiration Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Education Level"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Post Doctorate,PHD,Masters,Degree,Post Graduate Diploma,Diploma,Certificate';
            OptionMembers = " ","Post Doctorate",PHD,Masters,Degree,"Post Graduate Diploma",Diploma,Certificate;
        }
        field(17; Country; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Attained Score"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,First Class Hons,Second Class Upper,Second Class Lower,Destinction,Pass,Credit,Others';
            OptionMembers = " ","First Class Hons","Second Class Upper","Second Class Lower",Destinction,Pass,Credit,Others;
        }
        field(19; "Graduation Year"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(20; "Membership Registration No"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(21; "Membership Type"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(22; "Member Renewal Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(23; "Licensing Number"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(24; "Licensing Renewal Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(25; "Job Description/Designation"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(26; "Terms of Service"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Permanent and Pensionable,Contract,Casual,Internship';
            OptionMembers = " ","Permanent and Pensionable",Contract,Casual,Internship;
        }
        field(27; "Experience Years"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(28; "Duties and Resposibilities"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(29; "Duration(Days)"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(30; "Converted Full Years"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(31; "Converted Full Months"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(32; "Converted Full Days"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(33; "Proffessional Qualifications"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(34; "Submission Date"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Candidate No.", "Line No.")
        {
            Clustered = true;
        }
    }
}
