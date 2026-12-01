page 56076 "ICT Helpdesk Request"
{
    SourceTable = "ICT Helpdesk";
    SourceTableView = where(Status = filter(<> " "));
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
                field("Region Name"; "Region Name")
                {
                    Visible = false;
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    Caption = 'Region Name';
                    Editable = false;
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                    Caption = 'Constituency Name';
                    Visible = false;
                    Editable = false;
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
                field("Employee No"; "Employee No")
                {
                    Editable = false;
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
                field(EXT; EXT)
                {
                    Caption = 'Extension No';
                    Visible = false;
                    Editable = false;
                }
                field("ICT Issue Category"; "ICT Issue Category")
                {
                    Visible = false;
                }
                field("Request Date"; "Request Date")
                {
                    Editable = false;
                }
                field("Request Time"; "Request Time")
                {
                    Editable = false;
                }
                field(Status; Status)
                {
                    Editable = false;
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
                field("HelpDesk Category"; "HelpDesk Category")
                {
                }
                field("Shared Inventory"; "Shared Inventory")
                {
                }
                field("ICT Inventory"; "ICT Inventory")
                {
                    Caption = 'Asset Involved';
                    Visible = true;
                }
                field("ICT Inventory Name"; "ICT Inventory Name")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Description of the issue"; "Description of the issue")
                {
                    MultiLine = true;
                    ShowMandatory = true;
                }
                field("Assigned To"; "Assigned To")
                {
                    Editable = false;
                }
                field("Assigned Date"; "Assigned Date")
                {
                    Editable = false;
                }
                field("Expected Resolution"; "Expected Resolution")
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
                    TESTFIELD("HelpDesk Category");
                    TESTFIELD("Description of the issue");
                    IF CONFIRM('Are you sure you want to send ICT helpdesk issue?') =TRUE THEN
                    BEGIN
                     "Request Date":=TODAY;
                     "Request Time":=TIME;
                      Status:=Status::Assigned;
                      MODIFY;

                      Employee.RESET;
                      Employee.SETRANGE("No.","Assigned To EmpNo");
                      IF Employee.FIND('-')THEN
                      BEGIN
                        Employee.TESTFIELD("Company E-Mail");
                        Email2:=Employee."Company E-Mail";


                      CInfo.GET;


                      SetUp.GET();

                      Email:=SetUp."ICT Email";
                      Body:='<br>Kindly login to the ERP System and attend to the ICT Issue '+"Description of the issue"+' from '+"Requesting Officer Name"+'.'+'</br>';
                      Body:='<br>'+Body+' '+ 'Best Regards,'+'</br>';
                      Body:= Body+' '+'ERP AUTOMATIC MAILS';
                      SMTP.Create('draveljuma@dynasoft.co.ke', 'ICT Heldesk Notification', Body, TRUE);
                      MESSAGE(Email);
                      EmailHelper.AddRecipients(SMTP, Enum::"Email Recipient Type"::Cc, Email);
                      if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
                          Error(GetLastErrorText());
                      MESSAGE('ICT Issue notification sent successfully.');
                       END;

                      Employee.RESET;
                      Employee.SETRANGE(Employee."User ID","Requesting Officer");
                      IF Employee.FIND('-')THEN
                      BEGIN
                      //MESSAGE("Assigned To");
                        Email:=Employee."E-Mail";
                        "Requesting Officer Name":=Employee."First Name"+' '+Employee."Middle Name"+' '+Employee."Last Name";
                      END;
                      Email2:=CInfo."Administrator Email";
                      Body:='<br>Your issue has been received by ICT department Issue No. '+"Job No."+' Issue description  '+"Description of the issue"+ ' from '+"Requesting Officer Name"+'.'+'</br>';
                      Body:='<br>'+Body+' '+ 'Best Regards,'+'</br>';
                      Body:= Body+' '+'ERP AUTOMATIC MAILS';
                      SMTP.Create('draveljuma@dynasoft.co.ke', 'ICT Heldesk Notification', Body, TRUE);
                      MESSAGE(Email);
                      if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
                          Error(GetLastErrorText());
                      MESSAGE('ICT Issue notification sent successfully.');
                     END;

                     CurrPage.CLOSE;
                end;
            }
        }
    }

    var
        Employee: Record Employee;
        Body: Text[250];
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        Email2: Text[250];
        CInfo: Record "Company Information";
        Category: Record "ICT Helpdesk Category";
        Mapping: Record "ICT Officers Category Mapping";
        UserSetup: Record "User Setup";
        SetUp: Record "ICT Helpdesk Global Parameters";

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Status := Status::Open;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        VALIDATE("Job No.");
    end;
}
