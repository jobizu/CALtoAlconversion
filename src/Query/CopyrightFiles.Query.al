query 50060 "Copyright Files"
{

    elements
    {
        dataitem(Copyright_Files; "Copyright Files")
        {
            column(fileId; fileId)
            {
            }
            column(CopyrightNo; CopyrightNo)
            {
            }
            column(fileName; fileName)
            {
            }
            column(dateUploaded; dateUploaded)
            {
            }
            dataitem(Copyright_Registration_Table; "Copyright Registration Table")
            {
                DataItemLink = "No." = Copyright_Files.CopyrightNo;
                column(Applicant_Account; "Applicant Account")
                {
                }
                column(No; "No.")
                {
                }
            }
        }
    }
}
