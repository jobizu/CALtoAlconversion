report 69122 "Training Applications"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("HR Training Applications"; "Training Requests")
        {
            DataItemTableView = sorting(Code);
            RequestFilterFields = Code;
            column(CourseTitle_HRTrainingApplications; "HR Training Applications"."Course Title")
            {
                IncludeCaption = true;
            }
            column(FromDate_HRTrainingApplications; "HR Training Applications"."Start DateTime")
            {
                IncludeCaption = true;
            }
            column(ToDate_HRTrainingApplications; "HR Training Applications"."End DateTime")
            {
                IncludeCaption = true;
            }
            column(DurationUnits_HRTrainingApplications; "HR Training Applications"."Duration Units")
            {
                IncludeCaption = true;
            }
            column(Duration_HRTrainingApplications; "HR Training Applications".Duration)
            {
                IncludeCaption = true;
            }
            column(CostOfTraining_HRTrainingApplications; "HR Training Applications".Cost)
            {
                IncludeCaption = true;
            }
            column(Location_HRTrainingApplications; "HR Training Applications".Location)
            {
                IncludeCaption = true;
            }
            column(ApplicationNo_HRTrainingApplications; "HR Training Applications".Code)
            {
                IncludeCaption = true;
            }
            column(EmployeeNo_HRTrainingApplications; "HR Training Applications"."Employee No.")
            {
                IncludeCaption = true;
            }
            column(EmployeeName_HRTrainingApplications; "HR Training Applications"."Employee Name")
            {
                IncludeCaption = true;
            }
            column(ApplicationDate_HRTrainingApplications; "HR Training Applications"."Application Date")
            {
                IncludeCaption = true;
            }
            column(EmployeeDepartment_HRTrainingApplications; "HR Training Applications"."Employee Department")
            {
                IncludeCaption = true;
            }
            column(Description_HRTrainingApplications; "HR Training Applications".Description)
            {
            }
            column(PurposeofTraining_HRTrainingApplications; "HR Training Applications"."Purpose of Training")
            {
            }
            column(Activity; "HR Training Applications"."Global Dimension 1 Code")
            {
            }
            column(Branch; "HR Training Applications"."Global Dimension 2 Code")
            {
            }
            column(Department; "HR Training Applications"."Employee Department")
            {
            }
            column(ResponsibilityCenter; "HR Training Applications"."Responsibility Center")
            {
            }
            column(Participants; "HR Training Applications"."No. of Participants")
            {
            }
            column(CI_Name; CI.Name)
            {
                IncludeCaption = true;
            }
            column(CI_Address; CI.Address)
            {
                IncludeCaption = true;
            }
            column(CI_Address2; CI."Address 2")
            {
                IncludeCaption = true;
            }
            column(CI_PhoneNo; CI."Phone No.")
            {
                IncludeCaption = true;
            }
            column(CI_Picture; CI.Picture)
            {
                IncludeCaption = true;
            }
            column(CI_City; CI.City)
            {
                IncludeCaption = true;
            }
            dataitem("Training Participants"; "Training Participants")
            {
                DataItemLink = "Training Code" = field("Course Title");
                column(EmployeeCode; "Training Participants"."Employee Code")
                {
                }
                column(EmployeeName; "Training Participants"."Employee Name")
                {
                }
                column(JobTitle; "Training Participants"."Job Title")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    //MESSAGE(FORMAT("Training Participants"."Employee Code"));
                end;
            }
            dataitem("Approval Comment Line"; "Approval Comment Line")
            {
                DataItemTableView = sorting("Table ID", "Document Type", "Document No.");
                DataItemLinkReference = "HR Training Applications";
                DataItemLink = "Document No." = field(Code);
                column(UserID_ApprovalCommentLine; "Approval Comment Line"."User ID")
                {
                    IncludeCaption = true;
                }
                column(Comment_ApprovalCommentLine; "Approval Comment Line".Comment)
                {
                    IncludeCaption = true;
                }
            }
            dataitem("Approval Entry"; "Approval Entry")
            {
                DataItemTableView = sorting("Table ID", "Document Type", "Document No.", "Sequence No.");
                DataItemLinkReference = "HR Training Applications";
                DataItemLink = "Document No." = field(Code);
                column(SenderID_ApprovalEntry; "Approval Entry"."Sender ID")
                {
                    IncludeCaption = true;
                }
                column(ApproverID_ApprovalEntry; "Approval Entry"."Approver ID")
                {
                    IncludeCaption = true;
                }
                column(DateTimeSentforApproval_ApprovalEntry; "Approval Entry"."Date-Time Sent for Approval")
                {
                    IncludeCaption = true;
                }
                dataitem("User Setup"; "User Setup")
                {
                    DataItemTableView = sorting("User ID");
                    DataItemLink = "User ID" = field("Approver ID");
                }

                trigger OnAfterGetRecord()
                begin
                    HREmp.RESET;
                    HREmp.SETRANGE(HREmp."User ID","Approval Entry"."Approver ID");
                    IF HREmp.FIND('-') THEN
                    ApproverName:=HREmp.FullName
                    ELSE
                    ApproverName:='';
                end;
            }
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/TrainingApplications.rdlc';
        }
    }

    var
        CI: Record "Company Information";
        HREmp: Record Employee;
        ApproverName: Text[30];
        HR_Training_ApplicationsCaptionLbl: Label 'HR Training Applications';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        P_O__BoxCaptionLbl: Label 'P.O. Box';
        Training_Application_FormCaptionLbl: Label 'Training Application Form';
        Name_of_Training_CourseCaptionLbl: Label 'Name of Training Course';
        From__Date_CaptionLbl: Label 'From (Date)';
        Duration_CaptionLbl: Label 'Duration ';
        To__Date_CaptionLbl: Label 'To (Date)';
        Cost_of_TrainingCaptionLbl: Label 'Cost of Training';
        How_the_Training_Course_Will_Complement_Enhance_my_Skills_in_Relation_to_the_Job_RequirementsCaptionLbl: Label 'How the Training Course Will Complement/Enhance my Skills in Relation to the Job Requirements';
        Brief_Description_of_Training_CourseCaptionLbl: Label 'Brief Description of Training Course';
        CommentsCaptionLbl: Label 'Comments';
        Comments_By_CaptionLbl: Label 'Comments By:';
        End_of_CommentsCaptionLbl: Label 'End of Comments';
        Approved_ByCaptionLbl: Label 'Approved By';
        ApprovalsCaptionLbl: Label 'Approvals';
        SignatureCaptionLbl: Label 'Signature';

    trigger OnPreReport()
    begin
        CI.GET();
        CI.CALCFIELDS(CI.Picture);
    end;
}
