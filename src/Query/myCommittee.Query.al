query 55036 myCommittee
{

    elements
    {
        dataitem(Committee_Board_Members; "Committee Board Members")
        {
            column(Committee; Committee)
            {
            }
            column(Code; Code)
            {
            }
            column(Names; Names)
            {
            }
            column(Designation; Designation)
            {
            }
            column(Remarks; Remarks)
            {
            }
            column(Role; Role)
            {
            }
            column(Director_No; "Director No")
            {
            }
            dataitem(Board_Committees; "Board Committees")
            {
                DataItemLink = Code = Committee_Board_Members.Committee;
                column(Description; Description)
                {
                }
                column(Comments; Comments)
                {
                }
                column(Status; Status)
                {
                }
            }
        }
    }
}
