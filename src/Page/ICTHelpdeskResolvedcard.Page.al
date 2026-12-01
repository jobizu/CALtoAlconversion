page 56221 "ICT Helpdesk Resolved card"
{
    Editable = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTable = "ICT Helpdesk";
    SourceTableView = where(Status = filter(Resolved));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group("Part 1: User Information.")
            {
                Editable = true;
                field("Job No."; "Job No.")
                {
                    Editable = false;
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    Caption = 'Region Name';
                    Editable = false;
                }
                field("Region Name"; "Region Name")
                {
                    Visible = false;
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                    Caption = 'Constituency Name';
                    Visible = false;
                    Editable = false;
                }
                field("Constituency Name"; "Constituency Name")
                {
                    Visible = false;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Caption = 'Department Name';
                    Editable = false;
                }
                field("Department Name"; "Department Name")
                {
                    Visible = false;
                }
                field("Requesting Officer"; "Requesting Officer")
                {
                    Editable = false;
                }
                field("Requesting Officer Name"; "Requesting Officer Name")
                {
                    Editable = false;
                }
                field(Phone; Phone)
                {
                    Editable = false;
                }
                field(Email; Email)
                {
                    Editable = false;
                }
                field("Request Date"; "Request Date")
                {
                    Editable = false;
                }
                field("Request Time"; "Request Time")
                {
                    Editable = false;
                }
                field("Attended Time"; "Attended Time")
                {
                    Enabled = false;
                }
                field("ICT Issue Category"; "ICT Issue Category")
                {
                    Editable = false;
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Requester Feedback"; "Requester Feedback")
                {
                    ShowMandatory = true;
                }
            }
            group("Part 2:1 Hardware Issues")
            {
                Visible = false;
                field("Computer not Starting up"; "Computer not Starting up")
                {
                }
                field("Keyboard, Mouse Failure"; "Keyboard, Mouse Failure")
                {
                }
                field("Printer Failure"; "Printer Failure")
                {
                }
                field("UPS Failure"; "UPS Failure")
                {
                }
                field("LCD /Monitor Failure"; "LCD /Monitor Failure")
                {
                }
                field("Storage Device Failure"; "Storage Device Failure")
                {
                }
                field("Hardware Installation"; "Hardware Installation")
                {
                }
                field("Others, specify HW"; "Others, specify HW")
                {
                }
            }
            group("Part 2:2 Software Issues")
            {
                Visible = false;
                field("Computer Running /Loading Slow"; "Computer Running /Loading Slow")
                {
                }
                field("Network Access Problems"; "Network Access Problems")
                {
                }
                field("Antivirus Inefficiency"; "Antivirus Inefficiency")
                {
                }
                field(Applications; Applications)
                {
                    Caption = 'Applications Software (MS Word, MS Excel, MS Access, MS PowerPoint etc)';
                }
                field("Software Installation"; "Software Installation")
                {
                }
                field("Others, specify SW"; "Others, specify SW")
                {
                }
            }
            group("Please describe the issue here:")
            {
                Editable = false;
                field("Description of the issue"; "Description of the issue")
                {
                    MultiLine = true;
                    ShowMandatory = true;
                }
                field("Action Taken"; "Action Taken")
                {
                    Editable = false;
                }
                field("Attended By"; "Attended By")
                {
                    Editable = false;
                }
                field("Attended Date"; "Attended Date")
                {
                    Editable = false;
                }
            }
            group(Control46)
            {
                Caption = 'Assigned';
                Editable = false;
                field("Assigned To"; "Assigned To")
                {
                }
                field("Assigned Date"; "Assigned Date")
                {
                    Visible = false;
                    Editable = false;
                }
            }
            group(Control43)
            {
                Caption = 'Escalation Details';
                Editable = false;
                field("Escalated To"; "Escalated To")
                {
                }
                field("Escalated By"; "Escalated By")
                {
                    Visible = false;
                }
                field("Escalated Date"; "Escalated Date")
                {
                    Visible = false;
                }
                field("Escalated Time"; "Escalated Time")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Send Request")
            {
                Promoted = true;
                Image = SendApprovalRequest;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    TESTFIELD("ICT Issue Category");
                    TESTFIELD("Description of the issue");
                    IF CONFIRM('Are you sure you want to send ICT helpdesk issue?') =TRUE THEN
                    BEGIN
                     "Request Date":=TODAY;
                      "Request Time":=TIME;
                      Status:=Status::Assigned;
                      MODIFY;

                    Category.RESET;
                    Category.SETRANGE(Category.Code,"ICT Issue Category");
                    IF Category.FINDSET THEN BEGIN
                      Mapping.RESET;
                      Mapping.SETRANGE(Mapping."Help Desk Category","ICT Issue Category");
                      IF Mapping.FINDSET THEN BEGIN
                        "Assigned To":=Mapping.UserName;
                        "Assigned Date":=TODAY;
                        "Assigned Time":=TIME;
                        MODIFY;
                        END;
                      END;

                    /*
                      Employee.RESET;
                      Employee.SETRANGE(Employee.Position,'JOB002');
                      IF Employee.FIND('-')THEN
                      BEGIN
                        Email2:=Employee."Company E-Mail";
                      END;
                      */
                      CInfo.GET;
                      Employee.RESET;
                      Employee.SETRANGE(Employee."User ID","Assigned To");
                      IF Employee.FIND('-')THEN
                      BEGIN
                      //MESSAGE("Assigned To");
                        Email:=Employee."E-Mail";
                        "Requesting Officer Name":=Employee."First Name"+' '+Employee."Middle Name"+' '+Employee."Last Name";
                      END;


                      Email2:=CInfo."Administrator Email";
                      Body:='<br>Kindly login to the ERP System and attend to the ICT Issue No. '+"Job No."+' from '+"Requesting Officer Name"+'.'+'</br>';
                      Body:='<br>'+Body+' '+ 'Best Regards,'+'</br>';
                      Body:= Body+' '+'ERP AUTOMATIC MAILS';
                      SMTP.Create(Email, 'ICT Heldesk Notification', Body, TRUE);
                      if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
                          Error(GetLastErrorText());
                      MESSAGE('ICT Issue notification sent successfully.');
                     END;

                     CurrPage.CLOSE;
                end;
            }
            action(Ascertain)
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = PostApplication;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    IF NOT CONFIRM('Are you ascertaining that your request'+' '+"Job No."+' '+'has been resolved?') THEN
                      EXIT;
                    TESTFIELD("Requester Feedback");
                    Status:=Status::Closed;
                    "Closed Date":=TODAY;
                     "Closed Time":=TIME;
                    MODIFY(TRUE);

                    //Release the Officer
                      Mapping.RESET;
                      Mapping.SETRANGE(Mapping.UserName,"Assigned To");
                      Mapping.SETRANGE(Mapping."Help Desk Category","ICT Issue Category");
                      IF Mapping.FINDSET THEN BEGIN
                         Mapping.Assigned:=FALSE;
                        Mapping.MODIFY;
                        END;
                    //End Release the Officer
                end;
            }
            action(Reopen)
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = OpenJournal;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    IF NOT CONFIRM('Are you quoke sure you want to reopen this ICT Helpdesk issue?'+ ' '+"Job No.") THEN
                      EXIT;
                    TESTFIELD("Requester Feedback");
                    Status:=Status::Open;
                    Reopened:=TRUE;
                    "Reopened By":=UPPERCASE(USERID);
                    "Assigned To":='';
                    "Attended By":='';
                    "Assigned Date":=0D;
                    "Assigned Time":=0T;
                    "Attended by Name":='';
                    "Attended Date":=0D;
                    "Attended Time":=0T;
                    MODIFY;
                end;
            }
        }
    }

    var
        Employee: Record Employee;
        Body: Text[250];
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        Email2: Text[250];
        CInfo: Record "Company Information";
        Category: Record "ICT Helpdesk Category";
        Mapping: Record "ICT Officers Category Mapping";
        UserSetup: Record "User Setup";

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Status := Status::Open;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        VALIDATE("Job No.");
    end;
}
