page 69118 "Employee Card-HR"
{
    Caption = 'Employee Card';
    DeleteAllowed = false;
    SourceTable = Employee;
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(Control1)
            {
                Caption = 'General';
                field("No."; "No.")
                {

                    trigger OnAssistEdit()
                    begin
                        /*IF AssistEdit(xRec) THEN
                          CurrPage.UPDATE;
                          */
                    end;
                }
                field(Picture; Image)
                {
                }
                field("First Name"; "First Name")
                {
                }
                field("Last Name"; "Last Name")
                {
                }
                field("Middle Name"; "Middle Name")
                {
                    Caption = 'Middle Name/Initials';
                }
                field(Initials; Initials)
                {
                }
                field(Position; Position)
                {
                    Importance = Promoted;
                }
                field("Job ID"; "Job ID")
                {
                }
                field("Job Title"; "Job Title")
                {
                    Visible = false;
                }
                field(Address; Address)
                {
                }
                field("Address 2"; "Address 2")
                {
                }
                field("Post Code"; "Post Code")
                {
                }
                field(City; City)
                {
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                }
                field(County; County)
                {
                }
                field("Phone No."; "Phone No.")
                {
                }
                field("Search Name"; "Search Name")
                {
                }
                field(Gender; Gender)
                {
                }
                field("Marital Status"; "Marital Status")
                {
                }
                field(Religion; Religion)
                {
                }
                field("Ethnic Origin"; "Ethnic Origin")
                {
                }
                field("Last Date Modified"; "Last Date Modified")
                {
                }
                field(Rank; Rank)
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Department Name"; "Department Name")
                {
                }
                field(HR; HR)
                {
                }
                field(DG; DG)
                {
                }
                field(DCS; DCS)
                {
                }
                field(HOD; HOD)
                {
                }
                field("User ID"; "User ID")
                {
                }
            }
            group("Organization Units")
            {
                field("Directorate Code"; "Directorate Code")
                {
                }
                field("Department Code"; "Department Code")
                {
                }
                field(Division; Division)
                {
                }
            }
            group(Control1902768601)
            {
                Caption = 'Communication';
                field(Extension; Extension)
                {
                }
                field("Mobile Phone No."; "Mobile Phone No.")
                {
                }
                field(Pager; Pager)
                {
                }
                field("Phone No.2"; "Phone No.")
                {
                }
                field("E-Mail"; "E-Mail")
                {
                }
                field("Company E-Mail"; "Company E-Mail")
                {
                }
                field("Alt. Address Code"; "Alt. Address Code")
                {
                }
                field("Alt. Address Start Date"; "Alt. Address Start Date")
                {
                }
                field("Alt. Address End Date"; "Alt. Address End Date")
                {
                }
                field("Work Phone Number"; "Work Phone Number")
                {
                }
                field("Ext."; "Ext.")
                {
                }
            }
            group(Control1900121501)
            {
                Caption = 'Administration';
                field("Date Of Birth"; "Date Of Birth")
                {
                }
                field("Employment Date"; "Employment Date")
                {
                }
                field("End Of Probation Date"; "End Of Probation Date")
                {
                }
                field("Pension Scheme Join"; "Pension Scheme Join")
                {
                    Caption = 'Pension Scheme Join Date';
                }
                field("Medical Scheme Join"; "Medical Scheme Join")
                {
                    Caption = 'Medical Scheme Join Date';
                }
                field("Full / Part Time"; "Full / Part Time")
                {
                }
                field("Contract End Date"; "Contract End Date")
                {
                }
                field("Notice Period"; "Notice Period")
                {
                }
                field("Send Alert to"; "Send Alert to")
                {
                }
                field(Status; Status)
                {
                }
                field("Inactive Date"; "Inactive Date")
                {
                }
                field("Cause of Inactivity Code"; "Cause of Inactivity Code")
                {
                }
                field("Emplymt. Contract Code"; "Emplymt. Contract Code")
                {
                }
                field("Statistics Group Code"; "Statistics Group Code")
                {
                }
                field("Resource No."; "Resource No.")
                {
                }
                field("Salespers./Purch. Code"; "Salespers./Purch. Code")
                {
                }
                field("Union Code"; "Union Code")
                {
                }
                field("Union Membership No."; "Union Membership No.")
                {
                }
                field("Claim Limit"; "Claim Limit")
                {
                }
            }
            group("Separation Details")
            {
                field("Reason for termination Code"; "Grounds for Term. Code")
                {
                }
                field("Reason for termination"; "Reason for termination")
                {
                }
                field("Termination Date"; "Termination Date")
                {
                }
                field("Date Of Leaving"; "Date Of Leaving")
                {
                }
                field("Exit Interview Conducted"; "Exit Interview Conducted")
                {
                }
                field("Exit Interview Date"; "Exit Interview Date")
                {
                    Editable = ExitDateEditable;
                }
                field("Exit Interview Done by"; "Exit Interview Done by")
                {
                    Editable = ExitByEditable;
                }
                field("Allow Re-Employment In Future"; "Allow Re-Employment In Future")
                {
                }
            }
            group(Control1901160401)
            {
                Caption = 'Payroll Details';
                field("Pays tax?"; "Pays tax?")
                {
                }
                field("Pay Wages"; "Pay Wages")
                {
                }
                field("Pay Mode"; "Pay Mode")
                {
                }
                field("Bank Account Number"; "Bank Account Number")
                {
                }
                field("Employee's Bank"; "Employee's Bank")
                {
                }
                field("Bank Name"; "Bank Name")
                {
                }
                field("Bank Branch"; "Bank Branch")
                {
                }
                field("Bank Branch Name"; "Bank Branch Name")
                {
                }
                field("P.I.N"; "P.I.N")
                {
                }
                field("N.H.I.F No"; "N.H.I.F No")
                {
                }
                field("Social Security No."; "Social Security No.")
                {
                    Caption = 'N.S.S.F No.';
                }
                field("ID Number"; "ID Number")
                {
                }
                field("Employee Posting Group"; "Employee Posting Group")
                {
                }
                field("Posting Group"; "Posting Group")
                {
                }
            }
            group(Control51)
            {
                Caption = 'Job Details';
                field("Salary Scale"; "Salary Scale")
                {
                    Importance = Promoted;
                }
            }
            group(Control33)
            {
                Caption = 'Leave Details';
                field("Leave Days B/F"; "Reimbursed Leave Days")
                {
                    Caption = 'Leave Days B/F';
                    Importance = Promoted;
                }
                field("Allocated Leave Days"; "Allocated Leave Days")
                {
                    Importance = Promoted;
                }
                field("Total (Leave Days)"; "Total (Leave Days)")
                {
                    Importance = Promoted;
                }
                field("Total Leave Taken"; "Total Leave Taken")
                {
                    Importance = Promoted;
                    Editable = false;
                }
                field("Leave Outstanding Bal"; "Leave Outstanding Bal")
                {
                }
                field("Leave Balance"; "Leave Balance")
                {
                    Importance = Promoted;
                    Enabled = false;
                }
                field("Acrued Leave Days"; "Acrued Leave Days")
                {
                    Importance = Promoted;
                }
                field("Cash per Leave Day"; "Cash per Leave Day")
                {
                    Importance = Promoted;
                }
                field("Cash - Leave Earned"; "Cash - Leave Earned")
                {
                    Importance = Promoted;
                }
                field("Leave Status"; "Leave Status")
                {
                    Importance = Promoted;
                }
                field("Leave Type Filter"; "Leave Type Filter")
                {
                    Importance = Promoted;
                }
                field("Leave Period Filter"; "Leave Period Filter")
                {
                    Importance = Promoted;
                }
                field("On Leave"; "On Leave")
                {
                }
            }
        }
        area(FactBoxes)
        {
            part(Control35; "HR Employees Factbox")
            {
                SubPageLink = "No." = field("No.");
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action19)
            {
                Caption = 'E&mployee';
                Image = Employee;
                action(Action81)
                {
                    RunObject = page "Human Resource Comment Sheet";
                    Caption = 'Co&mments';
                    RunPageLink = "Table Name" = const(Employee), "No." = field("No.");
                    Image = ViewComments;
                }
                action(Action184)
                {
                    RunObject = page "Default Dimensions";
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    RunPageLink = "Table ID" = const(5200), "No." = field("No.");
                    Image = Dimensions;
                }
                action(Action76)
                {
                    RunObject = page "Employee Picture";
                    Caption = '&Picture';
                    RunPageLink = "No." = field("No.");
                    Image = Picture;
                }
                action(Action75)
                {
                    RunObject = page "Alternative Address List";
                    Caption = '&Alternative Addresses';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Addresses;
                }
                action(Action83)
                {
                    RunObject = page "Employee Relatives";
                    Caption = '&Relatives';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Relatives;
                }
                action(Action1000000059)
                {
                    RunObject = page "Next Of Kin";
                    Caption = '&Next Of Kin';
                    RunPageLink = "Employee Code" = field("No.");
                    Image = Relatives;
                }
                action(Action1000000060)
                {
                    RunObject = page Dependants;
                    Caption = '&Dependants';
                    RunPageLink = "Employee Code" = field("No.");
                    Image = Relatives;
                }
                // BC29: Page 'Emergency Contacts' is missing
                // action(Action1000000058)
                // {
                    // RunObject = page "Emergency Contacts";
                    // Caption = '&Emergency Contacts';
                    // RunPageLink = Field1 = field("No.");
                    // Image = ContactPerson;
                // }
                action(Action84)
                {
                    RunObject = page "Misc. Article Information";
                    Caption = 'Mi&sc. Article Information';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Filed;
                }
                action(Action88)
                {
                    RunObject = page "Confidential Information";
                    Caption = '&Confidential Information';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Lock;
                }
                action(Action1000000062)
                {
                    RunObject = page "Medical Info";
                    Caption = '&Medical Info';
                    RunPageLink = "Employee No" = field("No.");
                    Visible = false;
                    Image = Lock;
                }
                action(Action1000000056)
                {
                    RunObject = page Responsibilities;
                    Caption = 'R&esponsibilities';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Position;
                }
                action(Action41)
                {
                    RunObject = page "Employee Qualifications";
                    Caption = 'Q&ualifications';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Certificate;
                }
                action(Action1000000055)
                {
                    RunObject = page "Employment History";
                    Caption = 'Employment H&istory';
                    RunPageLink = "Employee No." = field("No.");
                    Image = History;
                }
                action(Action1000000057)
                {
                    RunObject = page "Appointment Checklist";
                    Caption = 'I&tems Assigned';
                    RunPageLink = "Employee No." = field("No.");
                    Image = CheckList;
                }
                action(Action87)
                {
                    RunObject = page "Confidential Info";
                    Caption = 'C&onfidential Info';
                    RunPageLink = "Employee No." = field("No.");
                    Image = ConfidentialOverview;
                }
                action(Action1000000061)
                {
                    RunObject = page "Employee Absences";
                    Caption = 'A&bsences';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Absence;
                }
                separator(Action23)
                {
                }
                action(Action95)
                {
                    RunObject = page "Empl. Absences by Categories";
                    Caption = 'Absences by Ca&tegories';
                    RunPageLink = "No." = field("No."), "Employee No. Filter" = field("No.");
                    Image = AbsenceCategory;
                }
                action(Action70)
                {
                    RunObject = page "Misc. Articles Overview";
                    Caption = 'Misc. Articles &Overview';
                    Image = FiledOverview;
                }
                action(Action71)
                {
                    RunObject = page "Confidential Info. Overview";
                    Caption = 'Co&nfidential Info. Overview';
                    Image = ConfidentialOverview;
                }
                separator(Action61)
                {
                }
                action(Action62)
                {
                    Caption = 'Online Map';
                    Image = Map;

                    trigger OnAction()
                    begin
                        DisplayMap;
                    end;
                }
                action("Create Customer Imprest A/C")
                {
                    Promoted = true;
                    Enabled = ShowCust;
                    Image = Customer;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        Cust: Record Customer;
                    begin
                        IF CreateCustomer THEN
                          MESSAGE(Text000,'Imprest A/C')
                        ELSE
                          MESSAGE(Text001,'Imprest A/C');
                    end;
                }
                action("Create Resource A/C")
                {
                    Promoted = true;
                    Enabled = ShowResource;
                    Image = Resource;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        IF CreateResource THEN
                          MESSAGE(Text000,'Resource')
                        ELSE
                          MESSAGE(Text001,'Resource');
                    end;
                }
                action(Action39)
                {
                    RunObject = page "Employee Documents";
                    Caption = 'Attachments';
                    RunPageLink = "Doc No." = field("No.");
                    Promoted = true;
                    Visible = false;
                    Image = Attachments;
                    PromotedCategory = Category6;
                }
                action(DocAttach)
                {
                    Caption = 'Attachments';
                    ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                    ApplicationArea = All;
                    Promoted = true;
                    Image = Attach;
                    PromotedCategory = Category8;

                    trigger OnAction()
                    var
                        DocumentAttachmentDetails: Page "Document Attachment Details";
                        RecRef: RecordRef;
                    begin
                        RecRef.GETTABLE(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUNMODAL;
                    end;
                }
            }
        }
    }

    var
        MapPointVisible: Boolean;
        ShowCust: Boolean;
        ShowResource: Boolean;
        Text000: Label '%1 has been created successully';
        Text001: Label '%1 already exists';
        ExitDateEditable: Boolean;
        ExitByEditable: Boolean;

    procedure Updatecontrols()
    begin

        IF "Exit Interview Conducted" ="Exit Interview Conducted"::Yes THEN
        BEGIN
          ExitByEditable :=TRUE;
          ExitDateEditable :=TRUE;
        END ELSE
        BEGIN
          ExitByEditable :=FALSE;
          ExitDateEditable :=FALSE;
        END;
    end;

    trigger OnInit()
    begin
        MapPointVisible := TRUE;
        ExitDateEditable := TRUE;
        ExitByEditable := TRUE;
    end;

    trigger OnOpenPage()
    var
        MapMgt: Codeunit "Online Map Management";
    begin
        ShowCust:=CreateCustomer;
        ShowResource:=CreateResource;
    end;

    trigger OnAfterGetRecord()
    begin
        ShowCust:=CreateCustomer;
        ShowResource:=CreateResource;
    end;
}
