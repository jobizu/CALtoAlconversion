page 50000 Password
{
    PageType = StandardDialog;

    layout
    {
        area(Content)
        {
            field("Enter Password"; EnterPassword)
            {
            }
        }
    }

    var
        EnterPassword: Text;
        custCodeunit: Codeunit "Customer Mgt.";

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin

            IF custCodeunit.ValidateOTP(USERID, EnterPassword)
            THEN
                MESSAGE('Login Successful!'); //  ELSE
               // ERROR('Invalid ID Number!') ;


        //    Error('You Enter must OTP!Refresh the System!');

    end;
}
