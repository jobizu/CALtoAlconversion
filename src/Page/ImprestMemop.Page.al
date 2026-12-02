page 57042 "Imprest Memo-p"
{
    Editable = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTable = "Imprest Memo";
    SourceTableView = where(Status = const(Released), Posted = const(false));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group("Imprest Request Memo")
            {
                Editable = true;
                field("No."; "No.")
                {
                }
                field(Date; Date)
                {
                    Editable = false;
                }
                field(Project; Project)
                {
                    Importance = Promoted;
                    Visible = false;
                    Editable = NOT OpenApprovalEntriesExist;
                    ShowMandatory = true;
                }
                field("Project Description"; "Project Description")
                {
                    Visible = false;
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field(Subject; Subject)
                {
                }
                field(Objective; ObjText)
                {
                    Importance = Standard;
                    Editable = NOT OpenApprovalEntriesExist;
                    MultiLine = true;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CALCFIELDS(Objective);
                        Objective.CREATEINSTREAM(ObjInstr);
                        Obj.READ(ObjInstr);

                        IF ObjText<>FORMAT(Obj) THEN
                        BEGIN
                         CLEAR(Objective);
                         CLEAR(Obj);
                         Obj.ADDTEXT(ObjText);
                         Objective.CREATEOUTSTREAM(ObjOutStr);
                         Obj.WRITE(ObjOutStr);
                         //MODIFY;
                        END;
                    end;
                }
                field("Terms of Reference"; TORText)
                {
                    Importance = Standard;
                    Visible = false;
                    Editable = NOT OpenApprovalEntriesExist;
                    MultiLine = true;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin

                        CALCFIELDS("Terms of Reference");
                        "Terms of Reference".CREATEINSTREAM(Instr);
                        TOR.READ(Instr);

                        IF TORText<>FORMAT(TOR) THEN
                        BEGIN
                         CLEAR("Terms of Reference");
                         CLEAR(TOR);
                         TOR.ADDTEXT(TORText);
                         "Terms of Reference".CREATEOUTSTREAM(OutStr);
                         TOR.WRITE(OutStr);
                         //MODIFY;
                        END;
                    end;
                }
                field("User ID"; "User ID")
                {
                    Caption = 'Raised By';
                    Editable = false;
                }
                field(Requestor; Requestor)
                {
                    Editable = false;
                }
                field("Requestor Name"; "Requestor Name")
                {
                }
                field("Shortcut Dimension 5 Code"; "Shortcut Dimension 5 Code")
                {
                    Caption = 'Destination Code:';
                    Visible = false;
                }
                field("Destination Name"; "Destination Name")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Imprest Naration"; "Imprest Naration")
                {
                    Caption = 'Destination Narations';
                }
                field("No. of days"; "No. of days")
                {
                }
                field("Start Date"; "Start Date")
                {
                    Caption = 'Travel date';
                }
                field("Return Date"; "Return Date")
                {
                    Editable = true;
                }
                field("Total Subsistence Allowance"; "Total Subsistence Allowance")
                {
                }
                field("Total Fuel Costs"; "Total Fuel Costs")
                {
                }
                field("Total Maintenance Costs"; "Total Maintenance Costs")
                {
                }
                field("Total Casuals Cost"; "Total Casuals Cost")
                {
                }
                field("Total Other Costs"; "Total Other Costs")
                {
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field(Job; Job)
                {
                    Editable = false;
                }
                field("Job Name"; "Job Name")
                {
                    Editable = false;
                }
                field("Job  Task"; "Job  Task")
                {
                    Editable = false;
                }
                field("Job Task Name"; "Job Task Name")
                {
                    Editable = false;
                }
                field("Job Task Budget"; "Job Task Budget")
                {
                    Editable = false;
                }
                field("Job Task Remaining Amount"; "Job Task Remaining Amount")
                {
                    Editable = false;
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Directorate Code"; "Directorate Code")
                {
                }
                field("Department Name"; "Department Name")
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Shortcut Dimension 3 Code"; "Shortcut Dimension 3 Code")
                {
                }
                field("Project Name"; "Project Name")
                {
                }
                field("Shortcut Dimension 4 Code"; "Shortcut Dimension 4 Code")
                {
                    Visible = false;
                    Editable = true;
                }
                field("Division Name"; "Division Name")
                {
                }
                field("Project Budget"; "Project Budget")
                {
                    Visible = false;
                }
                field("Actual Project Costs"; "Actual Project Costs")
                {
                    Visible = false;
                }
                field("PO Commitments"; "PO Commitments")
                {
                    Visible = false;
                }
                field("Store Requisition Commitments"; "Store Requisition Commitments")
                {
                    Visible = false;
                }
                field("Imprest Application Commitment"; "Imprest Application Commitment")
                {
                    Visible = false;
                }
                field("Total Budget Commitments"; "Total Budget Commitments")
                {
                    Visible = false;
                }
            }
            group(Control1000000053)
            {
                Caption = 'Reasons';
                field("Reason to Reopen"; "Reason to Reopen")
                {
                    MultiLine = true;
                }
                field("Reopened by"; "Reopened by")
                {
                    Editable = false;
                }
            }
            group("Travel Details")
            {
                field(From; From)
                {
                }
                field(Destination; Destination)
                {
                }
                field("Time Out"; "Time Out")
                {
                }
                field("Journey Route"; "Journey Route")
                {
                }
            }
            part(Control1000000020; "Safari Team")
            {
                SubPageLink = "Imprest Memo No." = field("No."), Type = const(Person);
                Editable = NOT OpenApprovalEntriesExist;
            }
            part("Fuel/Maintenance"; Fuel)
            {
                SubPageLink = "Imprest Memo No." = field("No."), Type = const(Machine);
                Editable = NOT OpenApprovalEntriesExist;
            }
            part(Control1000000021; "Execution Plan")
            {
                SubPageLink = "Imprest Memo No." = field("No.");
                Visible = false;
                Editable = NOT OpenApprovalEntriesExist;
            }
            part(Control1000000022; Casuals)
            {
                SubPageLink = "Imprest Memo No." = field("No.");
                Editable = NOT OpenApprovalEntriesExist;
            }
            part(Control1000000023; "Other Costs")
            {
                SubPageLink = "Imprest Memo No." = field("No.");
                Editable = NOT OpenApprovalEntriesExist;
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000017; Notes)
            {
            }
            systempart(Control1000000018; MyNotes)
            {
            }
            systempart(Control1000000019; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(SendApprovalRequest)
            {
                Caption = 'Send A&pproval Request';
                Promoted = true;
                Visible = false;
                Enabled = NOT OpenApprovalEntriesExist;
                Image = SendApprovalRequest;
                PromotedCategory = Category9;

                trigger OnAction()
                begin
                    //Daudi
                    //check if the requester is part of the team
                    ProjectTeam.RESET;
                    ProjectTeam.SETRANGE(ProjectTeam."No.",Requestor);
                    IF ProjectTeam.FINDFIRST= FALSE THEN
                      ERROR(Text001);

                    IF CustomApprovalsMgmt.CheckImpMemoApprovalsWorkflowEnabled(Rec) THEN
                      CustomApprovalsMgmt.OnSendImpMemoForApproval(Rec);
                end;
            }
            action(CancelApprovalRequest)
            {
                Caption = 'Cancel Approval Re&quest';
                Promoted = true;
                Visible = false;
                Enabled = OpenApprovalEntriesExist;
                Image = Cancel;
                PromotedCategory = Category9;

                trigger OnAction()
                begin
                    CustomApprovalsMgmt.OnCancelImpMemoApprovalRequest(Rec);
                end;
            }
            action(Post)
            {
                Promoted = true;
                Visible = false;
                Enabled = Show;
                PromotedIsBig = true;
                Image = Post;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    PaymentPost.PostImprestMemo(Rec);
                end;
            }
            action(Print)
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = Report;
                PromotedCategory = Report;

                trigger OnAction()
                begin
                    //Ushindi changes
                    IF Status<>Status::Released THEN
                    ERROR(Text002);
                    IF Status=Status::Released THEN BEGIN
                     SETRANGE("No.","No.");
                     REPORT.RUN(57001,TRUE,TRUE,Rec);
                     RESET;
                     END;
                end;
            }
            action(DocAttach)
            {
                Caption = 'Attach Scope of Work';
                ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                ApplicationArea = All;
                Promoted = true;
                PromotedIsBig = true;
                Image = Attach;
                PromotedCategory = Category5;
                PromotedOnly = true;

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
            action("Create Voucher")
            {
                Caption = 'Create Voucher';
                Promoted = true;
                Image = CreateForm;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Usersetup.GET(USERID);
                    Usersetup.TESTFIELD(Usersetup."Process Claims",Usersetup."Process Claims"=TRUE);
                    CashMgt.GET();
                    IF CONFIRM(Text004,FALSE,"No.") THEN
                    BEGIN
                        Memoheaders.RESET;
                        Memoheaders.SETRANGE(Memoheaders."No.","No.");
                        IF Memoheaders.FIND('-') THEN
                          BEGIN
                              Noseries := CashMgt."Imprest Voucher Nos";
                              LineNo:=1000;
                              Imprestheaders.INIT;
                              Imprestheaders."No.":=NoSeriesMgt.GetNextNo(Noseries, Imprestheaders.Date);
                              Imprestheaders.Date:=TODAY;
                              Imprestheaders."Created By":=USERID;
                              Imprestheaders."Payment Type":= Imprestheaders."Payment Type"::"Warrant Voucher";
                              Imprestheaders."Document Type" := Imprestheaders."Document Type"::"Warrant Voucher";
                              Imprestheaders."Travel Date":=Imprestheaders."Travel Date";
                              Imprestheaders."Imprest Memo No" := "No.";
                              Imprestheaders."Payment Narration":=Subject;
                              Imprestheaders.Status:=Imprestheaders.Status::Open;
                              Imprestheaders."Directorate Code":="Directorate Code";
                              Imprestheaders."Department Code":="Department Code";
                    //          Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 1 Code","Global Dimension 1 Code");
                    //          Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 2 Code","Global Dimension 2 Code");
                    //          Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 3 Code","Shortcut Dimension 3 Code");
                    //          Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 4 Code","Shortcut Dimension 4 Code");
                              Imprestheaders."Shortcut Dimension 1 Code":=Memoheaders."Global Dimension 1 Code";
                              Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 1 Code");
                              Imprestheaders."Shortcut Dimension 2 Code":=Memoheaders."Global Dimension 2 Code";
                              Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 2 Code");
                              Imprestheaders."Shortcut Dimension 3 Code":=Memoheaders."Shortcut Dimension 3 Code";
                              Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 3 Code");
                              Imprestheaders."Shortcut Dimension 4 Code":=Memoheaders."Shortcut Dimension 4 Code";
                              Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 4 Code");

                    //JOBS
                              Imprestheaders.Job:=Memoheaders.Job;
                              Imprestheaders."Job Task No":=Memoheaders."Job  Task";
                              Imprestheaders."Job Task No.":=Memoheaders."Job  Task";
                              Imprestheaders."Job Task Name":=Memoheaders."Job Task Name";
                              //Imprestheaders.VALIDATE("Job Task No");
                              Imprestheaders.INSERT;
                                      SafariMembers.RESET;
                                      SafariMembers.SETRANGE("Imprest Memo No.",Memoheaders."No.");
                                      SafariMembers.SETRANGE(SafariMembers.Type,SafariMembers.Type::Person);
                                      IF SafariMembers.FINDSET THEN BEGIN
                                        REPEAT//Start of Imprest lines
                                          Imprestlines.INIT;
                                          Imprestlines."Line No":=LineNo+Imprestlines."Line No";
                                          Imprestlines.No := Imprestheaders."No.";
                                          Imprestlines."Account Type":=Imprestlines."Account Type"::Employee;
                                          Imprestlines."Account No.":=SafariMembers."No.";

                                          Imprestlines.Purpose:=Memoheaders.Subject;
                                          Imprestlines."Imprest Subsistence":=SafariMembers."Entitlement";
                                          IF SafariMembers."Transport Costs"<> 0 THEN
                                             Imprestlines."Imprest Transport":=SafariMembers."Transport Costs";
                                          IF SafariMembers."Project Lead" = TRUE THEN
                                            BEGIN
                                              FuelAmount:=0.0;
                                              ProjectTeam.RESET;
                                              ProjectTeam.SETRANGE(ProjectTeam."Imprest Memo No.","No.");
                                              ProjectTeam.SETRANGE(ProjectTeam.Type,ProjectTeam.Type::Machine);
                                              //fuel
                                              IF ProjectTeam.FINDSET THEN
                                              BEGIN
                                                REPEAT
                                                  FuelAmount+=ProjectTeam."Expected Maintenance Cost";
                                                UNTIL ProjectTeam.NEXT=0;
                                                Imprestlines."Imprest Fuel":=FuelAmount;
                                              END;
                                              //Casuals
                                              Casual.RESET;
                                              Casual.SETRANGE("Imprest Memo No.","No.");
                                              IF Casual.FINDSET THEN
                                                BEGIN
                                                  REPEAT
                                                    CasualsAmount+=Casual.Amount;
                                                  UNTIL Casual.NEXT=0;
                                                  Imprestlines."Imprest Casuals":=CasualsAmount;
                                                END;
                                              //Other Costs
                                              /*Othercost.RESET;
                                              Othercost.SETRANGE(Othercost."Imprest Memo No.","No.");
                                              Costs:=0.0;
                                              IF Othercost.FINDSET THEN
                                                BEGIN
                                                  REPEAT
                                                    Costs:=Costs+Othercost."Line Amount";
                                                  UNTIL Othercost.NEXT=0;
                                                Imprestlines."Imprest Other Costs":=Costs;
                                              END;*/

                                              END;
                                              Othercost.RESET;
                                              Othercost.SETRANGE("Employee No.",SafariMembers."No.");
                                              Othercost.SETRANGE(Othercost."Imprest Memo No.","No.");
                                              Costs:=0.0;
                                              IF Othercost.FINDSET THEN
                                                BEGIN
                                                  REPEAT

                                                    Costs:=Costs+Othercost."Line Amount";
                                                  UNTIL Othercost.NEXT=0;
                                                //Imprestlines."Imprest Other Costs":=Costs;
                                              END;




                                         Imprestlines.VALIDATE("Account No.");
                                         Imprestlines.INSERT;
                                         UNTIL SafariMembers.NEXT=0;
                                         END;
                                Othercost.RESET;
                                Othercost.SETRANGE(Othercost."Imprest Memo No.",Rec."No.");
                                IF Othercost.FIND('-') THEN BEGIN
                                  REPEAT
                                  IF Othercost."Employee No."<> '' THEN BEGIN
                                    Imprestlines.INIT;
                                    Imprestlines."Line No":=LineNo+Imprestlines."Line No";
                                    Imprestlines.No := Imprestheaders."No.";

                                   // Imprestlines."Account Type":= Imprestlines."Account Type"::"G/L Account";
                                   Imprestlines."Account Type":=Imprestlines."Account Type"::Employee;
                                   // Othercost.CALCFIELDS("No.");
                                    Imprestlines."Account No.":=Othercost."Employee No.";
                                    Imprestlines.VALIDATE("Account No.");
                                    Imprestlines."Account Name" := Othercost."Required For";

                                    Imprestlines."Imprest Other Costs"  := Othercost."Line Amount";
                                    Imprestlines.Amount := Othercost."Line Amount";
                                    Imprestlines.INSERT;
                                    END;
                                  UNTIL Othercost.NEXT=0;
                                END;
                                Memoheaders."Imprest Created":=TRUE;
                                Memoheaders."Date converted" := TODAY;
                                Memoheaders."Time converted" := TIME;
                                Memoheaders."Converted By" := USERID;
                                Memoheaders.Posted:=TRUE;
                                Imprestheaders.VALIDATE("Imprest Memo No");
                                Memoheaders.MODIFY;
                                MESSAGE('The Warrant Voucher has been created,kindly fill in the details and post it');

                              END;
                              PAGE.RUN(57049,Imprestheaders);
                              END;

                               //Commit Budget
                              /*ProcurementProcessing.FnCommitImprestMemoProjectMembers(Rec);
                              ProcurementProcessing.FnCommitImprestMemoOtherCosts(Rec);*/
                end;
            }
            action("Create Imprest")
            {
                Promoted = true;
                Visible = false;
                Image = CreateForm;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    //add pv from claims
                    //added on 27/04/2017
                    Usersetup.GET(USERID);
                    Usersetup.TESTFIELD(Usersetup."Process Claims",Usersetup."Process Claims"=TRUE);
                    IF CONFIRM(Text004,FALSE,"No.") THEN
                    BEGIN
                        Memoheaders.RESET;
                        Memoheaders.SETRANGE(Memoheaders."No.","No.");
                        IF Memoheaders.FIND('-') THEN
                        BEGIN

                          SafariMembers.RESET;
                          SafariMembers.SETRANGE("Imprest Memo No.",Memoheaders."No.");
                          SafariMembers.SETRANGE(SafariMembers.Type,SafariMembers.Type::Person);
                          IF SafariMembers.FIND('-') THEN
                          //BEGIN
                          //IF SafariMembers.Type = SafariMembers.Type::Person THEN
                          BEGIN
                            REPEAT
                              //get the no. series
                              CashMgt.RESET;
                              IF CashMgt.FIND('-') THEN
                              BEGIN
                                  Noseries := CashMgt."Imprest Nos";
                                  Email2 := CashMgt."Imprest Email";
                              END;

                              LineNo:=1000;
                              Imprestheaders.INIT;
                              Imprestheaders."No.":=NoSeriesMgt.GetNextNo(Noseries, Imprestheaders.Date);
                              Imprestheaders.Date:=TODAY;
                              Imprestheaders."Account Type" := Imprestheaders."Account Type"::Employee;
                              Imprestheaders."Account No." := SafariMembers."No.";
                              Imprestheaders."Account Name" := SafariMembers.Name;
                              Imprestheaders."Payment Type":= Imprestheaders."Payment Type"::Imprest;
                              Imprestheaders.Payee := SafariMembers.Name;
                              Imprestheaders."Imprest Bank Name":=SafariMembers."Bank Name";
                              Imprestheaders."Bank Code":=SafariMembers."Bank Branch";
                              Imprestheaders."Imprest Bank Branch Name":=SafariMembers."Bank Branch Name";
                              Imprestheaders."Imprest Bank Account Number":=SafariMembers."Bank Account Number";
                              Imprestheaders.Job:= Memoheaders.Job;
                              Imprestheaders.Status:= Imprestheaders.Status::Released;
                              Imprestheaders."Job Task No":= Memoheaders."Job  Task";
                              Imprestheaders."Job Task No.":=Memoheaders."Job  Task";
                              Imprestheaders."Currency Code":=SafariMembers."Currency Code";
                              Imprestheaders."Job Name":=Memoheaders."Job Name";
                              Imprestheaders."Job Task Name":=Memoheaders."Job Task Name";
                              //Imprestheaders."Reference No.":="No.";

                              Email1:='';
                              //add the userid of the safari members
                              /*Usersetup.RESET;
                              Usersetup.SETRANGE("Resource No",Imprestheaders."Account No.");
                              IF Usersetup.FIND('-') THEN
                              BEGIN
                              //  Usersetup.CALCFIELDS("E-Mail");
                                //MESSAGE('%1',Usersetup."E-Mail");
                                Imprestheaders."Created By":=Usersetup."User ID";
                                Email1 := Usersetup."E-Mail";
                              END;*/
                              EMp.RESET;
                              EMp.SETRANGE("No.",Imprestheaders."Account No.");
                              IF EMp.FINDSET THEN BEGIN
                                Imprestheaders."Created By":=USERID;
                                Email1 := EMp."Company E-Mail";
                                END;


                              Imprestheaders."Travel Date" := Memoheaders."Start Date";
                              Imprestheaders."Payment Narration":=Memoheaders.Subject;
                              Imprestheaders.VALIDATE(Imprestheaders."Travel Date");
                              Imprestheaders."Document Type" := Imprestheaders."Document Type"::Imprest;
                              Imprestheaders."Imprest Memo No" := Memoheaders."No.";
                              Imprestheaders."On behalf of":=SafariMembers.Name;
                              Imprestheaders."Shortcut Dimension 1 Code":=Memoheaders."Shortcut Dimension 1 Code";
                              Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 1 Code");
                              Imprestheaders."Shortcut Dimension 2 Code":=Memoheaders."Shortcut Dimension 2 Code";
                              Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 2 Code");

                             // Imprestheaders."Shortcut Dimension 1 Code":=Memoheaders."Global Dimension 1 Code"; commented by Morris
                              //Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 1 Code");
                             // Imprestheaders."Shortcut Dimension 2 Code":=Memoheaders."Global Dimension 2 Code"; commented by Morris
                              //Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 2 Code");
                              Imprestheaders."Shortcut Dimension 3 Code":=Memoheaders."Shortcut Dimension 3 Code";
                              //Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 3 Code");
                              Imprestheaders."Shortcut Dimension 4 Code":=Memoheaders."Shortcut Dimension 4 Code";
                              Imprestheaders."Dimension Set ID":=Memoheaders."Dimension Set ID";
                              //Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 4 Code");
                              Imprestheaders.INSERT;


                          //Start of Imprest lines
                              Imprestlines.INIT;
                              Imprestlines."Line No":=LineNo;
                              Imprestlines.No := Imprestheaders."No.";
                              Imprestlines."Account Type":=Imprestlines."Account Type"::"G/L Account";
                              SafariMembers.CALCFIELDS("G/L Account");
                              Imprestlines."Account No.":= SafariMembers."G/L Account";
                              Imprestlines.VALIDATE(Imprestlines."Account No.");
                              Imprestlines.Purpose := SafariMembers."Work Type";
                              Imprestlines."Daily Rate":=SafariMembers."Direct Unit Cost";
                              Imprestlines."No. of Days":=SafariMembers."Time Period";
                              Imprestlines.Amount:=SafariMembers."Entitlement";
                              Imprestlines."Currency Code":=SafariMembers."Currency Code";
                              Imprestlines.INSERT;
                              LineNo := LineNo+10;
                              IF SafariMembers."Transport Costs"<> 0 THEN
                                BEGIN
                                  Imprestlines.INIT;
                                  Imprestlines."Line No":=LineNo;
                                  Imprestlines.No := Imprestheaders."No.";
                                  Imprestlines."Account Type":=Imprestlines."Account Type"::"G/L Account";
                                  SafariMembers.CALCFIELDS("G/L Account");
                                  Imprestlines."Account No.":= SafariMembers."G/L Account";
                                  Imprestlines.VALIDATE(Imprestlines."Account No.");
                                  Imprestlines.Purpose := 'Transport Allowance';
                                  Imprestlines."Daily Rate":=SafariMembers."Direct Unit Cost";
                                  Imprestlines."No. of Days":=SafariMembers."Time Period";
                                  Imprestlines.Amount:=SafariMembers."Transport Costs";
                                  Imprestlines."Currency Code":=SafariMembers."Currency Code";
                                  Imprestlines."Global Dimension 1 Code":=Memoheaders."Shortcut Dimension 1 Code";
                                  Imprestlines.VALIDATE(Imprestlines."Global Dimension 1 Code");
                                  Imprestlines."Global Dimension 2 Code":=Memoheaders."Shortcut Dimension 2 Code";
                                  Imprestlines.VALIDATE(Imprestlines."Global Dimension 2 Code");


                                  Imprestlines.INSERT;
                                  LineNo := LineNo+10;
                                  END;

                              IF SafariMembers."Project Lead" = TRUE THEN
                              BEGIN
                                ProjectTeam.RESET;
                                ProjectTeam.SETRANGE(ProjectTeam."Imprest Memo No.","No.");
                                ProjectTeam.SETRANGE(ProjectTeam.Type,ProjectTeam.Type::Machine);
                                IF ProjectTeam.FIND('-') THEN
                                //IF ProjectTeam.Type = ProjectTeam.Type::Machine THEN
                                BEGIN
                                  REPEAT
                                    Imprestlines.INIT;
                                    Imprestlines."Line No":=LineNo;
                                    Imprestlines.No := Imprestheaders."No.";
                                    Imprestlines."Account Type":=Imprestlines."Account Type"::"G/L Account";
                                    SafariMembers.CALCFIELDS("G/L Account");
                                    Imprestlines."Account No.":= SafariMembers."G/L Account";
                                    Imprestlines.VALIDATE(Imprestlines."Account No.");
                                    Imprestlines.Purpose := ProjectTeam."Work Type";
                                    Imprestlines."Daily Rate":=SafariMembers."Direct Unit Cost";
                                    Imprestlines."No. of Days":=SafariMembers."Time Period";
                                    Imprestlines.Amount:=ProjectTeam."Expected Maintenance Cost";
                                    Imprestlines."Global Dimension 1 Code":=Memoheaders."Shortcut Dimension 1 Code";
                                    Imprestlines.VALIDATE(Imprestlines."Global Dimension 1 Code");
                                    Imprestlines."Global Dimension 2 Code":=Memoheaders."Shortcut Dimension 2 Code";
                                    Imprestlines.VALIDATE(Imprestlines."Global Dimension 2 Code");
                                    Imprestlines."Currency Code":=SafariMembers."Currency Code";

                                    Imprestlines.INSERT;
                                    LineNo := LineNo+10;

                                UNTIL ProjectTeam.NEXT=0;
                                END;


                              Othercost.RESET;
                              Othercost.SETRANGE(Othercost."Imprest Memo No.","No.");
                              IF Othercost.FIND('-') THEN
                              BEGIN
                                REPEAT
                                  Imprestlines.INIT;
                                  Imprestlines."Line No":=LineNo;
                                  Imprestlines.No := Imprestheaders."No.";

                                  Imprestlines."Account Type":=Imprestlines."Account Type"::"G/L Account";
                                  Othercost.CALCFIELDS("No.");
                                  Imprestlines."Account No.":= Othercost."No.";
                                  Imprestlines.VALIDATE(Imprestlines."Account No.");
                                  Imprestlines.Purpose := Othercost."Required For";
                                  Imprestlines."Daily Rate":=SafariMembers."Direct Unit Cost";
                                  Imprestlines."No. of Days":=SafariMembers."Time Period";
                                  Imprestlines.Amount:=Othercost."Line Amount";
                                  Imprestlines."Global Dimension 1 Code":=Memoheaders."Shortcut Dimension 1 Code";
                                  Imprestlines.VALIDATE(Imprestlines."Global Dimension 1 Code");
                                  Imprestlines."Global Dimension 2 Code":=Memoheaders."Shortcut Dimension 2 Code";
                                  Imprestlines.VALIDATE(Imprestlines."Global Dimension 2 Code");
                                  Imprestlines."Currency Code":=SafariMembers."Currency Code";
                                  Imprestlines.INSERT;
                                  LineNo := LineNo+10;

                                UNTIL Othercost.NEXT=0;
                              END;


                              Casual.RESET;
                              Casual.SETRANGE(Casual."Imprest Memo No.","No.");
                              IF Casual.FIND('-') THEN
                              BEGIN
                                REPEAT
                                  Imprestlines.INIT;
                                  Imprestlines."Line No":=LineNo;
                                  Imprestlines.No := Imprestheaders."No.";

                                  Imprestlines."Account Type":=Imprestlines."Account Type"::"G/L Account";
                                  Imprestlines."Account No.":= Casual."G/L Account";
                                  Imprestlines.VALIDATE(Imprestlines."Account No.");
                                  Imprestlines.Purpose := Casual.Activity;
                                  Imprestlines."Daily Rate":=Casual.Rate;
                                  Imprestlines."No. of Days":=Casual."No. of Days";
                                  Imprestlines.Amount:=Casual.Amount;
                                  Imprestlines."Global Dimension 1 Code":=Memoheaders."Shortcut Dimension 1 Code";
                                  Imprestlines.VALIDATE(Imprestlines."Global Dimension 1 Code");
                                  Imprestlines."Global Dimension 2 Code":=Memoheaders."Shortcut Dimension 2 Code";
                                  Imprestlines.VALIDATE(Imprestlines."Global Dimension 2 Code");
                                  Imprestlines."Currency Code":=SafariMembers."Currency Code";
                                  Imprestlines.INSERT;
                                  LineNo := LineNo+10;

                                UNTIL Casual.NEXT=0;
                              END;
                              END;

                     Imprestheaders.VALIDATE(Imprestheaders.Status);
                    //commented on 01/07/19
                    /*
                              //Function Create Transport Request..
                                IF (From<>'') AND (Destination<>'') THEN BEGIN
                                TransSetup.GET;
                                TravelNo:=NoSeriesMgt.GetNextNo(TransSetup."Transport Req No",TODAY,TRUE);
                                TransportReq.INIT;
                                TransportReq."Transport Requisition No":=TravelNo;
                                TransportReq.Commencement:=From;
                                TransportReq.Destination:=Destination;
                                TransportReq."Requested By":="User ID";
                                TransportReq.Department:="Responsibility Center";
                                TransportReq."Date of Request":=Date;
                                TransportReq."Date of Trip":="Start Date";
                                TransportReq."Time Requested":=TIME;
                                TransportReq."Time out":="Time Out";
                                TransportReq."Journey Route":="Journey Route";
                                TransportReq."Purpose of Trip":=Subject;
                                TransportReq.INSERT(TRUE);

                                SafariMembers.RESET;
                                SafariMembers.SETRANGE("Imprest Memo No.",Memoheaders."No.");
                                SafariMembers.SETRANGE(SafariMembers.Type,SafariMembers.Type::Person);
                                IF SafariMembers.FIND('-') THEN BEGIN
                                  REPEAT
                                   TravelStaff.INIT;
                                   TravelStaff."Req No":=TravelNo;
                                   TravelStaff."Employee No":=SafariMembers."No.";
                                   TravelStaff."Employee Name":=SafariMembers.Name;
                                   TravelStaff.Position:=SafariMembers."Job Title";
                                   TravelStaff.INSERT(TRUE);
                                  UNTIL SafariMembers.NEXT=0;
                                END;
                                END;

                               */



                              //End Create Transport Request


                              //send email to participants
                              /*IF EMp.GET(EMp."No.") THEN
                              Email1:=EMp."Company E-Mail";
                              Email2:='D365@nacosti.go.ke';
                              IF Email1<>'' THEN BEGIN
                              CashMgt.GET;
                              IF CashMgt."Send Email Notification" = TRUE THEN
                              BEGIN
                                Body:='Your imprest application no. '+ Imprestheaders."No." + ' has been created from memo no. '+"No."+
                                ' Kindly login to Microsoft Dynamics NAV to confirm and send it for approval.';

                                SMTP.CreateMessage('NACOSTI',Email2,
                                Email1,'Imprest '+'No: '+Imprestheaders."No.",
                                'Dear '+Imprestheaders.Payee+',<BR><BR>'+
                                'Your imprest application no. '+ Imprestheaders."No." + 'of amount '+FORMAT(SafariMembers.Entitlement)+''' has been created from memo no. '+"No."+
                                ' and has been fowarded to finance for processing.<BR><BR>',TRUE);

                                SMTP.AppendBody('<BR><BR>Kind Regards,'+'<BR><BR>Finance Department.<BR>'+'<BR>');
                                SMTP.Send();

                              END;
                              END;*/

                            UNTIL SafariMembers.NEXT = 0;
                          END;




                          Memoheaders."Imprest Created":=TRUE;
                          Memoheaders."Date converted" := TODAY;
                          Memoheaders."Time converted" := TIME;
                          Memoheaders."Converted By" := USERID;
                          Memoheaders.Posted:=TRUE;
                          Memoheaders.MODIFY;

                          END;
                         MESSAGE('Imprest (s) for the imprest memo No. %1 has been processed, Kindly send for approval',"No.");
                    END ELSE
                    ERROR('The payment for claim No. %1 has already been processed.',Memoheaders."No.");
                    //END;
                end;
            }
            action(Action1000000047)
            {
                Caption = 'Approvals';
                Promoted = true;
                PromotedIsBig = false;
                Image = Approvals;
                PromotedCategory = New;

                trigger OnAction()
                var
                    ApprovalEntries: Page "Approval Entries";
                begin

                    // ApprovalEntries.SetRecordFilters(DATABASE::"Imprest Memo","Approval Document Type"::"Imprest Memo","No.");
                    // ApprovalEntries.RUN;

                    ApprovalEntries.SetRecordFilters(DATABASE::"Imprest Memo","Approval Document Type"::"Return Order","No.");
                    ApprovalEntries.RUN;
                end;
            }
        }
        area(Navigation)
        {
            action(Action1000000051)
            {
                ShortcutKey = 'Ctrl+F9';
                Caption = 'Re&lease';
                Image = ReleaseDoc;

                trigger OnAction()
                var
                    ReleasePurchDoc: Codeunit "Release Purchase Document";
                begin
                    Releasememo.PerformManualRelease(Rec);
                end;
            }
            action(Action1000000050)
            {
                Caption = 'Re&open';
                Promoted = true;
                Image = ReOpen;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ReleasePurchDoc: Codeunit "Release Purchase Document";
                begin
                    //added on 20/04/2016
                    IF NOT CONFIRM('Are you sure you want to Re-Open this Document?', TRUE) THEN BEGIN
                      ERROR('Document not Re-Opened');
                      END;
                    Usersetup.GET(USERID);
                    Usersetup.TESTFIELD(Usersetup."Reopen Document",Usersetup."Reopen Document"=TRUE);
                    TESTFIELD("Reason to Reopen");
                      ReopenMemo.PerformManualReopen(Rec);
                    MESSAGE('Re-Opened Successfully');
                    //added on 20/04/2016
                    //increase frequency of reopening to be only once
                    IF "Frequency of Reopen" > 0 THEN
                    BEGIN
                      ERROR('The memo already reopened you can only reopen once');
                    END ELSE
                    BEGIN
                      "Frequency of Reopen" := 1;
                      "Reopened by" := USERID;
                      "Reopened Date" := CURRENTDATETIME;
                      MODIFY;
                    END;
                end;
            }
            action(Action44)
            {
                RunObject = page "Comment Sheet";
                Caption = 'Co&mments';
                RunPageLink = "Table Name" = const(56000), "No." = field("No.");
                Image = ViewComments;
            }
            action(Dimensions)
            {
                AccessByPermission = tabledata Dimension = R;
                ShortcutKey = 'Shift+Ctrl+D';
                Caption = 'Dimensions';
                ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                ApplicationArea = Dimensions;
                Promoted = true;
                Enabled = "No." <> '';
                Image = Dimensions;

                trigger OnAction()
                begin
                    ShowDocDim;
                    CurrPage.SAVERECORD;
                end;
            }
        }
    }

    var
        OpenApprovalEntriesExist: Boolean;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
        PaymentPost: Codeunit "Payments-Post";
        Show: Boolean;
        TOR: BigText;
        Instr: InStream;
        OutStr: OutStream;
        TORText: Text;
        Obj: BigText;
        ObjInstr: InStream;
        ObjOutStr: OutStream;
        ObjText: Text;
        ProjectTeam: Record "Project Members";
        Text001: Label 'The Requestor Must Be Part Of the Project  Team on The Memo';
        Text002: Label 'The Imprest Memo must be fully approved before printing';
        ReopenMemo: Codeunit "Imprest Memo";
        memo: Record "Imprest Memo";
        Releasememo: Codeunit "Imprest Memo";
        Usersetup: Record "User Setup";
        Imprestlines: Record "Imprest Voucher Lines";
        Imprestheaders: Record Payments;
        Memolines: Record "PV Lines";
        Memoheaders: Record "Imprest Memo";
        NoSeriesMgt: Codeunit "No. Series";
        CashMgt: Record "Cash Management Setup";
        Noseries: Code[20];
        Text004: Label 'Are you sure you want to create imprest for memo No. %1 and notify the team members?';
        SafariMembers: Record "Project Members";
        Othercost: Record "Other Costs";
        LineNo: Integer;
        Text005: Label 'Are you sure you want to create imprest for memo No. %1 and notify the team members?';
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        Body: Text[1024];
        Email1: Text[250];
        Email2: Text[250];
        CompInfo: Record "Company Information";
        Text006: Label 'your imprest No %1 of Amount %2 has been created,and is being processed';
        ImprestMessage: Text[80];
        TransportReq: Record "Transport Requisition";
        TransSetup: Record "Fleet Management Setup";
        TravelStaff: Record "Travel Requisition Staff";
        TravelNo: Code[50];
        EMp: Record Employee;
        Casual: Record Casuals;
        WorkType: Record "Work Type";
        ImprestOther: Decimal;
        Costs: Decimal;
        CasualsAmount: Decimal;
        FuelAmount: Decimal;
        ProcurementProcessing: Codeunit "Procurement Processing";

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
    begin
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
    end;

    procedure FnSendimprestEmail(EmpNo: Code[50]; ImprestAmount: Decimal)
    var
        SMTPMail: Codeunit "Email Message";
        smtpmailEmail: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        SMTPSetup: Record "Email Account" temporary;
        smtpsetupScenario: Codeunit "Email Scenario";
        FileName: Text[100];
        Attachment: Text[250];
        CompanyInfo: Record "Company Information";
        Email: Text[50];
        EmpRec: Record Employee;
    begin
        smtpsetupScenario.GetDefaultEmailAccount(SMTPSetup);

        EmpRec.RESET;
        EmpRec.SETRANGE(EmpRec."No.",EmpNo);
           IF EmpRec.FIND('-') THEN
             BEGIN

                 IF EmpRec."E-Mail"<>'' THEN
                   BEGIN
                       ImprestMessage:=Text006;
                       Email:=EmpRec."E-Mail";

                       SMTPMail.Create(Email, 'Imprest Application', '', TRUE);
                       SMTPMail.AppendToBody(STRSUBSTNO(ImprestMessage,"No.",ImprestAmount,USERID));
                       SMTPMail.AppendToBody(SMTPSetup.Name);
                       SMTPMail.AppendToBody('<br><br>');
                       EmailHelper.AddFileAttachment(SMTPMail, FileName, Attachment);
                       if not smtpmailEmail.Send(SMTPMail, Enum::"Email Scenario"::Default) then
                           Error(GetLastErrorText());
                 END;
                  END;
    end;

    trigger OnOpenPage()
    begin
        Show:=((Status=Status::Released));
        SetControlAppearance;
    end;

    trigger OnAfterGetRecord()
    begin
        Show:=((Status=Status::Released));
        SetControlAppearance;
        CALCFIELDS("Terms of Reference",Objective);
        "Terms of Reference".CREATEINSTREAM(Instr);
        TOR.READ(Instr);
        TORText:=FORMAT(TOR);


        Objective.CREATEINSTREAM(ObjInstr);
        Obj.READ(ObjInstr);
        ObjText:=FORMAT(Obj);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Document Type":="Document Type"::"Imprest Memo";
    end;
}
