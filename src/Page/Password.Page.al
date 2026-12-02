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
        BC14Compatibility: Codeunit "BC14 Compatibility";

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin

            IF BC14Compatibility.ValidateOTP(USERID, EnterPassword)
            THEN
                MESSAGE('Login Successful!'); //  ELSE
               // ERROR('Invalid ID Number!') ;


        //    Error('You Enter must OTP!Refresh the System!');

    end;
}
