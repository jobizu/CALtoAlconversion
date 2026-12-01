query 55011 Casuals
{

    elements
    {
        dataitem(Casuals; Casuals)
        {
            column(Imprest_Memo_No; "Imprest Memo No.")
            {
            }
            column(Type; Type)
            {
            }
            column(No_Required; "No. Required")
            {
            }
            column(Work_Type; "Work Type")
            {
            }
            column(No_of_Days; "No. of Days")
            {
            }
            column(Rate; Rate)
            {
            }
            column(Amount; Amount)
            {
            }
            column(Activity; Activity)
            {
            }
            column(Resource_No; "Resource No.")
            {
            }
            column(Posted; Posted)
            {
            }
            column(Linked; Linked)
            {
            }
            column(Project; Project)
            {
            }
            column(Task_No; "Task No.")
            {
            }
            column(Actual_No_of_Days; "Actual No. of Days")
            {
            }
            column(Surrendered; Surrendered)
            {
            }
            column(Job_Task_Description; "Job Task Description")
            {
            }
            column(Actual_Rate; "Actual Rate")
            {
            }
            column(Actual_Amount; "Actual Amount")
            {
            }
            dataitem(Imprest_Memo; "Imprest Memo")
            {
                DataItemLink = "No." = Casuals."Imprest Memo No.";
                column(No; "No.")
                {
                }
                column(Requestor; Requestor)
                {
                }
                dataitem(Resource; Resource)
                {
                    DataItemLink = "No." = Casuals."Resource No.";
                    column(ResourceNo; "No.")
                    {
                    }
                    column(ResourceName; Name)
                    {
                    }
                }
            }
        }
    }
}
