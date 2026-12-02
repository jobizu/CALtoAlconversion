table 69619 "Recruitment Requisition Header"
{

    fields
    {
        field(1; "Document No."; Code[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(2; "Document Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(3; "Recruitment Plan ID"; Code[30])
        {
            // BC29: Table 'Missing Table 69613' is missing
            // TableRelation = "Missing Table 69613" where(Field19 = field("Recruitment Plan Type"));
            DataClassification = ToBeClassified;
        }
        field(4; "Recruitment Plan Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Annual HR Plan,Special Recruitment,Project Recruitment';
            OptionMembers = "Annual HR Plan","Special Recruitment","Project Recruitment";
        }
        field(5; "Position ID"; Code[30])
        {
            // BC29: Table 'Missing Table 69616' is missing
            // TableRelation = if ("Recruitment Plan Type" = const("Annual HR Plan")) "Missing Table 69616".Field2 where(Field1 = field("Recruitment Plan ID"), Field42 = const(0));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                CompanyPositions.RESET;
                CompanyPositions.SETRANGE("Position ID","Position ID");
                IF CompanyPositions.FINDFIRST THEN BEGIN
                  "Hierarchically Reports To":=CompanyPositions."Directly Reports To";
                  "Functionally  Reports To":=CompanyPositions."Indirectly Reports To";
                  "Job Grade ID":=CompanyPositions."Job Grade ID";
                  "Job Title/Designation":=CompanyPositions."Job Title";
                  "Duty Station ID":=CompanyPositions."Default Duty Station";
                  "Overall Appointment Authority":=CompanyPositions."Overall Appointment Authority";
                  "Seniority Level":=CompanyPositions."Seniority Level";
                  Department:=CompanyPositions.Department;
                  Directorate:=CompanyPositions.Directorate;
                  "Default Terms of Service Code":=CompanyPositions."Default Terms of Service";
                  "Current Headcount":=CompanyPositions."No of Active Contracts";
                 "Staff Establishment":=CompanyPositions."Approved Establishment";
                END;
                // BC29: Table 69616 (Recruitment Planning Line) is missing
                // PlanningLine.RESET;
                // PlanningLine.SETRANGE("Position ID","Position ID");
                // IF PlanningLine.FINDSET THEN BEGIN
                  // "No of Openings":=PlanningLine."No. of Planned New Hires";
                  // "Sourcing Method":=PlanningLine."Sourcing Method";
                  // "Recruitment Cycle Type":=PlanningLine."Recruitment Cycle Type";
                  // "Recruitment Justification":=PlanningLine."Recruitment Justification";
                  // "Recruitment Lead Time":=PlanningLine."Recruitment Lead Time";
                  // "Recruitment Line Budget Cost":=PlanningLine."Recruitment Line Budget Cost";
                  // "Planned Recruitment Start Date":=PlanningLine."Planned Employment Start Date";
                  // "Planned Recruitment End Date":=PlanningLine."Planned Employment End Date";
                  // Department:=PlanningLine.Department;
                  // Directorate:=PlanningLine.Directorate;
                  // Region:=PlanningLine."Region ID";
                  // "Estimate Annual Salary":=PlanningLine."Estimate Annual Salary";
                  // "Job No.":=PlanningLine."Job No.";
                  // "Job Task No.":=PlanningLine."Job Task No.";
                  // "Funding Source ID":=PlanningLine."Funding Source ID";

                // END
            end;
        }
        field(6; "Requester ID"; Code[30])
        {
            TableRelation = "User Setup";
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(7; "Requester Staff No"; Code[30])
        {
            TableRelation = Employee;
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(8; "Requester Name"; Text[30])
        {
            TableRelation = Employee;
            ValidateTableRelation = false;
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(9; Directorate; Code[30])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = filter(Directorate));
            DataClassification = ToBeClassified;
        }
        field(10; Department; Code[30])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = filter(Department));
            DataClassification = ToBeClassified;
        }
        field(11; Region; Code[30])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = filter(Region));
            DataClassification = ToBeClassified;
        }
        field(12; "Finacial Year Code"; Code[30])
        {
            TableRelation = "Financial Year Code";
            DataClassification = ToBeClassified;
        }
        field(13; "Approval Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Pending Approval,Released';
            OptionMembers = Open,"Pending Approval",Released;
        }
        field(14; "Created By"; Code[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(15; "Created On"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(16; "Created Time"; Time)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(17; "Staff Establishment"; Integer)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(18; "Current Headcount"; Integer)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(19; "No of Openings"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(20; "Primary Recruitment Reason"; Code[30])
        {
            // BC29: Table 'Missing Table 69612' is missing
            // TableRelation = "Missing Table 69612";
            DataClassification = ToBeClassified;
        }
        field(21; "Recruitment Justification"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(22; "Target Candidate Source"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Limited-Internal Staff,Limited-External Staff';
            OptionMembers = Open,"Limited-Internal Staff","Limited-External Staff";
        }
        field(23; "Sourcing Method"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Recruitment Agency,Direct Hire';
            OptionMembers = " ","Recruitment Agency","Direct Hire";
        }
        field(24; "Recruitment Cycle Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Standard,Expedited';
            OptionMembers = Standard,Expedited;
        }
        field(25; "Recruitment Lead Time"; DateFormula)
        {
            DataClassification = ToBeClassified;
        }
        field(26; "Planned Recruitment Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(27; "Planned Recruitment End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(28; "Planned Employment Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(29; "Planned Employment End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(30; "Job No."; Code[30])
        {
            TableRelation = Job;
            DataClassification = ToBeClassified;
        }
        field(31; "Job Task No."; Code[30])
        {
            TableRelation = "Job Task"."Job Task No." where("Job No." = field("Job No."));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Job.RESET;
                Job.SETRANGE("Job No.","Job No.");
                Job.SETRANGE("Job Task No.","Job Task No.");
                IF Job.FINDFIRST THEN ;
                  //"Funding Source ID":=Job."Funding Source";
            end;
        }
        field(32; "Funding Source ID"; Code[30])
        {
            TableRelation = "Dimension Value"."Dimension Code";
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(33; "Recruitment Line Budget Cost"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Recruitment Line Budget Cost(LCY)';
        }
        field(34; "Average Cost/Hire"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(35; "Estimate Annual Salary"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(36; "Hierarchically Reports To"; Code[30])
        {
            TableRelation = "Company Positions";
            DataClassification = ToBeClassified;
        }
        field(37; "Functionally  Reports To"; Code[30])
        {
            TableRelation = "Company Positions";
            DataClassification = ToBeClassified;
        }
        field(38; "Job Grade ID"; Code[30])
        {
            TableRelation = "Salary Scales";
            DataClassification = ToBeClassified;
        }
        field(39; "Overall Appointment Authority"; Code[30])
        {
            TableRelation = "Responsibility Center";
            DataClassification = ToBeClassified;
        }
        field(40; "Seniority Level"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Entry-Level,Mid-Level,Senior-Level,Executive';
            OptionMembers = " ","Entry-Level","Mid-Level","Senior-Level",Executive;
        }
        field(41; "Default Terms of Service Code"; Code[30])
        {
            // BC29: Table 'Missing Table 69617' is missing
            // TableRelation = "Missing Table 69617";
            DataClassification = ToBeClassified;
        }
        field(42; "Employment Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Permanent,Contract,Casual,Internship,Attachment';
            OptionMembers = Permanent,Contract,Casual,Internship,Attachment;
        }
        field(43; "Dimension Set ID"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(44; "Vacancy No"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(45; "Vacancy Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Draft,Published,Evaluation,Closed,Cancelled';
            OptionMembers = Draft,Published,Evaluation,Closed,Cancelled;
        }
        field(46; "Vacancy Announcement ID"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(47; "Date Published"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(48; "Application Closing Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(49; "Application Closing Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(50; "No. of Applications"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Job Applications" where("Vacancy Id" = field("Document No.")));
            Editable = false;
        }
        field(51; "No of Filled Posts"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(52; "Job Title/Designation"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(53; "Duty Station ID"; Code[30])
        {
            // BC29: Table 'Missing Table 69606' is missing
            // TableRelation = "Missing Table 69606";
            DataClassification = ToBeClassified;
        }
        field(54; "Work Location Details"; Text[300])
        {
            DataClassification = ToBeClassified;
        }
        field(55; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Recruitment Requisition,Job Vacancy';
            OptionMembers = "Recruitment Requisition","Job Vacancy";
        }
        field(56; Published; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(57; "No. Series"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(58; "Vacancy Created"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(59; "Requisition ID"; Code[30])
        {
            TableRelation = "Recruitment Requisition Header" where("Document Type" = filter("Recruitment Requisition"));
            DataClassification = ToBeClassified;
        }
        field(60; "Position Category"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Employee,Resource';
            OptionMembers = Employee,Resource;
        }
    }
    keys
    {
        key(Key1; "Document No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Document No.", "Job Title/Designation", Department, "Planned Employment Start Date")
        {
        }
    }

    var
        UserSetup: Record "User Setup";
        Employee: Record Employee;
        // BC29: Table 'Missing Table 69616' is missing
        // PlanningLine: Record "Missing Table 69616";
        CompanyPositions: Record "Company Positions";
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        Job: Record "Job Task";

    trigger OnInsert()
    begin
        IF "Document Type"="Document Type"::"Job Vacancy" THEN BEGIN
          HumanResourcesSetup.GET;
          HumanResourcesSetup.TESTFIELD("Applicant Template Nos.");
          IF "Document No."='' THEN
          if "Document No." = '' then begin
              "No. Series" := HumanResourcesSetup."Applicant Template Nos.";
              if NoSeriesMgt.AreRelated(HumanResourcesSetup."Applicant Template Nos.", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "Document No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(HumanResourcesSetup."Applicant Template Nos.");

        END;

          IF "Document Type"="Document Type"::"Recruitment Requisition" THEN BEGIN
            HumanResourcesSetup.GET;
          HumanResourcesSetup.TESTFIELD("Recruitment Requsition Nos.");
          IF "Document No."='' THEN
          if "Document No." = '' then begin
              "No. Series" := HumanResourcesSetup."Recruitment Requsition Nos.";
              if NoSeriesMgt.AreRelated(HumanResourcesSetup."Recruitment Requsition Nos.", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "Document No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(HumanResourcesSetup."Recruitment Requsition Nos.");

        END;


        UserSetup.RESET;
        IF UserSetup.GET(USERID) THEN BEGIN
          UserSetup.TESTFIELD("User Employee No.");
          Employee.RESET;
          Employee.SETRANGE("No.",UserSetup."User Employee No.");
          IF Employee.FINDFIRST THEN BEGIN
            "Requester Name":=Employee."First Name"+' '+Employee."Middle Name"+' '+Employee."Last Name";
             "Requester Staff No":=Employee."No.";
             Department:=Employee."Department Code";
             Directorate:=Employee."Directorate Code";

          END;
        END;
        "Requester ID":=USERID;
        "Created On":=TODAY;
        "Created Time":=TIME;
        "Created By":=USERID;
        "Document Date":=TODAY;
    end;
}
