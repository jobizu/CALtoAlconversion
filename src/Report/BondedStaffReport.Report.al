report 69126 "Bonded Staff Report"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("HR Employees"; Employee)
        {
            column(EmpCode; "HR Employees"."No.")
            {
            }
            column(FirstName; "HR Employees"."First Name")
            {
            }
            column(MiddleName; "HR Employees"."Middle Name")
            {
            }
            column(LastName; "HR Employees"."Last Name")
            {
            }
            column(BondageEndDate; BondageEndDate)
            {
            }
            column(CourseTaken; TempTrainingTable."Course Title")
            {
            }
            column(CourseDescription; TempTrainingTable.Description)
            {
            }
            column(ActualStartDateforBonding; BondageStartDate)
            {
            }
            column(ActualEndDateforBonding; BondageEndDate)
            {
            }

            trigger OnAfterGetRecord()
            begin
                //Find employees records in Tranining participants
                Participants.RESET;
                Participants.SETRANGE(Participants."Employee Code","HR Employees"."No.");    //list of training records with this employees no.
                Participants.SETRANGE(Participants.Bonded,TRUE);
                IF Participants.FIND('-') THEN BEGIN

                    TempTrainingTable.RESET;
                    TempTrainingTable.DELETEALL;


                           //populate temporary table with trainings attended
                           Trainings.RESET;
                           Trainings.SETRANGE(Trainings."Course Title",Participants."Training Code");

                           Trainings.FIND('-');

                         REPEAT

                           TempTrainingTable.TRANSFERFIELDS(Trainings);
                           TempTrainingTable.INSERT;

                         UNTIL Trainings.NEXT = 0;
                           //sort temporary table
                            TempTrainingTable.SETCURRENTKEY(TempTrainingTable."Actual End Date");
                            TempTrainingTable.FIND('+');

                            BondageStartDate := TempTrainingTable."Actual End Date";
                            BondageEndDate := CALCDATE(TempTrainingTable."Bondage Period",BondageStartDate);
                            startDate := TempTrainingTable."Actual Start Date";
                            endDate := TempTrainingTable."Actual End Date";


                            //start processing to check if bondage date exceeds policy
                            //IF (TODAY > (CALCDATE('+2Y',BondageStartDate))) THEN CurrReport.SKIP;   //SKIP if employee does not meet bondage criteria
                END ELSE CurrReport.SKIP;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/BondedStaffReport.rdlc';
        }
    }

    var
        Participants: Record "Training Participants";
        Trainings: Record "Training Request";
        BondageStartDate: Date;
        BondageEndDate: Date;
        TempTrainingTable: Record "Training Requests" temporary;
        startDate: Date;
        endDate: Date;
}
