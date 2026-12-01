page 59131 "File Allocation Entry"
{
    SourceTable = "File Allocation Entries";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("File No"; "File No")
                {
                }
                field("File Name"; "File Name")
                {
                }
                field("Folio Name"; "Folio Name")
                {
                }
                field("Employee No"; "Employee No")
                {
                }
                field("Assign User ID"; "Assign User ID")
                {
                }
                field("Employee Name"; "Employee Name")
                {
                }
                field(Remarks; Remarks)
                {
                    MultiLine = true;
                }
                field(Posted; Posted)
                {
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control16; Outlook)
            {
            }
            systempart(Control17; Notes)
            {
            }
            systempart(Control18; MyNotes)
            {
            }
            systempart(Control19; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Assign)
            {
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    //TESTFIELD("Nature of Receipt");
                    TESTFIELD("Assign User ID");
                    TESTFIELD("Employee No");
                    FileReceivingHeader.RESET;
                    FileReceivingHeader.SETRANGE(No,"Document No");
                    IF FileReceivingHeader.FINDSET THEN BEGIN
                     FileReceivingHeader."Assigned To":="Assign User ID";
                     FileReceivingHeader."Assigned To Name":="Employee Name";
                     FileReceivingHeader."Assigned to Employee No":="Employee No";
                     FileReceivingHeader.Remarks:=Remarks;
                     //FileReceivingHeader."Assigned Employee Email":=e
                     //CaseRegister."Nature of Receipt":="Nature of Receipt";
                    // CaseRegister."Under Protest Details":="Under Protest Details";
                     FileReceivingHeader.Status:=FileReceivingHeader.Status::Assigned;
                     IF FileReceivingHeader.MODIFY(TRUE) THEN BEGIN
                       Posted:=TRUE;
                       "Posted By":=USERID;
                       "Posted On":=CURRENTDATETIME;
                       MODIFY(TRUE);
                       END;
                     END;

                    smtpmailsetupScenario.GetDefaultEmailAccount(SMTPMailSetup);
                    Email2:= SMTPMailSetup."Email Address";
                    UserSetup.GET(USERID);
                    Employee.RESET;
                    Employee.SETRANGE("No.",Rec."Employee No");
                    IF Employee.FINDSET THEN
                    SMTP.Create(Employee."Company E-Mail", 'File Management', 'Dear '+"Employee Name"+' ,<BR><BR>'+
                     'Kindly note that File No '+ "File No"+' :<b>'+"File Name"+'</b> has been marked to you <BR>'+
                    'Kindly take the necessary action.', TRUE);
                    SMTP.AppendToBody('<BR><BR>Kind Regards,'+'<BR><BR>NACOSTI<BR>'+
                    '<BR>[THIS IS AN AUTOMATED MESSAGE - PLEASE DO NOT REPLY DIRECTLY TO THIS EMAIL]<BR>');
                    if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
                        Error(GetLastErrorText());


                    MESSAGE('Assigned Successfully');
                    CurrPage.CLOSE;
                end;
            }
        }
    }

    var
        FileReceivingHeader: Record "File Receiving Header";
        CrmGeneralSetup: Record "Crm General Setup.";
        legalEmail: Text;
        Email2: Text;
        CompanyInformation: Record "Company Information";
        UserSetup: Record "User Setup";
        Body: Text;
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        FileAllocationEntries: Record "File Allocation Entries";
        FileAllocationEntries1: Record "File Allocation Entries";
        SMTPMailSetup: Record "Email Account" temporary;
        smtpmailsetupScenario: Codeunit "Email Scenario";
        Employee: Record Employee;
}
