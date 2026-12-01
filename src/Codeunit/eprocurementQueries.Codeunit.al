codeunit 57007 eprocurementQueries
{

    trigger OnRun()
    begin
    end;

    var
        DynasoftPortalUsers: Record "Dynasoft Portal User";

    procedure fnDynasoftPortalUsers(email: Text; password: Text) status: Text
    begin
        DynasoftPortalUsers.RESET;
        DynasoftPortalUsers.SETRANGE("Authentication Email",email);
        DynasoftPortalUsers.SETRANGE("Password Value",password);
        IF DynasoftPortalUsers.FINDFIRST THEN BEGIN
          status:='Success*Login successfully';
           END ELSE BEGIN
           status:='Danger*Could not login, kindly contact system administrator';
            END
    end;
}
