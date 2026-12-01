report 69125 "Training Participants"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("HR Training Participants"; "Training Participants")
        {
            column(TrainingCourseCode; "HR Training Participants"."Training Code")
            {
            }
            column(EmployeeCode; "HR Training Participants"."Employee Code")
            {
            }
            column(EmployeeName; "HR Training Participants"."Employee Name")
            {
            }
            column(Objectives; "HR Training Participants".Objectives)
            {
            }
            column(Dim1; "HR Training Participants"."Global Dimension 1 Code")
            {
            }
            column(Dim2; "HR Training Participants"."Global Dimension 2 Code")
            {
            }
            column(Description; Desc)
            {
            }

            trigger OnAfterGetRecord()
            begin
                TrainingNeeds.GET("HR Training Participants"."Training Code");
                  Desc := TrainingNeeds.Description;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/TrainingParticipants.rdlc';
        }
    }

    var
        Desc: Text;
        TrainingNeeds: Record "Training Needs";
}
