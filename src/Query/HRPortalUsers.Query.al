query 50071 HRPortalUsers
{

    elements
    {
        dataitem(HRPortalUsers; HRPortalUsers)
        {
            column(code; code)
            {
            }
            column(employeeNo; employeeNo)
            {
            }
            column(IdNo; IdNo)
            {
            }
            column(password; password)
            {
            }
            column(changedPassword; changedPassword)
            {
            }
            dataitem(Employee; Employee)
            {
                DataItemLink = "No." = HRPortalUsers.employeeNo;
                column(First_Name; "First Name")
                {
                }
                column(Middle_Name; "Middle Name")
                {
                }
                column(Last_Name; "Last Name")
                {
                }
                column(ID_Number; "ID Number")
                {
                }
                dataitem(Hr_Jobs_Applicants; "Hr Jobs Applicants")
                {
                    DataItemLink = "ID Number" = HRPortalUsers.IdNo;
                    column(fName; "First Name")
                    {
                    }
                    column(mName; "Middle Name")
                    {
                    }
                    column(lName; "Last Name")
                    {
                    }
                    column(id; "ID Number")
                    {
                    }
                }
            }
        }
    }
}
