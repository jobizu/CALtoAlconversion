page 59120 "File Issuance Card"
{
    SourceTable = "Registry File  Entry";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("File No"; "File No")
                {
                    Editable = false;
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field(Custody; Custody)
                {
                }
                field("Employee Name"; "Employee Name")
                {
                }
                field("Assigned Employee"; "Assigned Employee")
                {
                    Caption = 'User ID';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Issue File")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = Allocate;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    TESTFIELD("Global Dimension 1 Code");
                    TESTFIELD(Custody);
                    TESTFIELD("File No");
                    RecordCreation.RESET;
                    RecordCreation.SETRANGE("File No","File No");
                    IF RecordCreation.FINDSET THEN BEGIN
                      RecordCreation."Global Dimension 1 Code":="Global Dimension 1 Code";
                      RecordCreation.Custody:=Custody;
                      RecordCreation."Employee Name":="Employee Name";
                      RecordCreation."Assigned Employee":="Assigned Employee";
                      RecordCreation.Status:=RecordCreation.Status::Assigned;
                     IF  RecordCreation.MODIFY(TRUE) THEN BEGIN
                    Email2:=CompanyInfo."Administrator Email";
                    Usersetup.RESET;
                    Usersetup.SETRANGE("User ID","Assigned Employee");
                    IF Usersetup.FIND('-') THEN BEGIN
                         Body:= 'You have been assigned File Number '+"File No"+' Kindly login to Microsoft Dynamics NAV to Action.';

                                SMTP.Create(Usersetup."E-Mail", 'Registry File Allocation ', 'Dear '+"Employee Name"+',<BR><BR>'+
                                 Body, TRUE);

                                SMTP.AppendToBody('<BR><BR>Kind Regards.'+'<BR>');
                                if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
                                    Error(GetLastErrorText());
                    END;

                    MESSAGE('Notified Successfully');

                    END;
                      END;
                    Posted:=TRUE;
                    "Posted By":=USERID;
                    "Posted On":=CREATEDATETIME(TODAY,TIME);
                    MODIFY(TRUE);
                    MESSAGE('File Issued Successfully to %1',"Employee Name");
                    CurrPage.CLOSE;
                end;
            }
        }
    }

    var
        RecordCreation: Record "Record Creation";
        Usersetup: Record "User Setup";
        Body: Code[150];
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        CompanyInfo: Record "Company Information";
        Email2: Code[50];
}
