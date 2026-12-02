page 65078 "Project Contract Card"
{
    SourceTable = "Project Contract Header";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Project Contract No"; "Project Contract No")
                {
                    Editable = false;
                }
                field("Grant Application ID"; "Grant Application ID")
                {
                }
                field("External Contract No"; "External Contract No")
                {
                }
                field(Description; Description)
                {
                }
                field("Primary Contract Customer No"; "Primary Contract Customer No")
                {
                    Editable = false;
                }
                field("Contact No."; "Contact No.")
                {
                }
                field(Name; Name)
                {
                    Editable = false;
                }
                field(Address; Address)
                {
                    Editable = false;
                }
                field("Address 2"; "Address 2")
                {
                    Editable = false;
                }
                field("Post Code"; "Post Code")
                {
                    Editable = false;
                }
                field(City; City)
                {
                    Editable = false;
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                }
                field(Contact; Contact)
                {
                }
                field("Phone No."; "Phone No.")
                {
                    Editable = false;
                }
                field("Currency Code"; "Currency Code")
                {
                    Editable = false;
                }
                field(Email; Email)
                {
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                    Editable = false;
                }
                field("Principal Investigator"; "Principal Investigator")
                {
                    Editable = false;
                }
                field("Grant Administrator"; "Grant Administrator")
                {
                }
                field("Award Type"; "Award Type")
                {
                }
                field("Primary Funding Sponsor ID"; "Primary Funding Sponsor ID")
                {
                }
                field("Primary Sponsor Name"; "Primary Sponsor Name")
                {
                }
                field("Contract Start Date"; "Contract Start Date")
                {
                }
                field("Contract End Date"; "Contract End Date")
                {
                }
                field("Contract Status"; "Contract Status")
                {
                    Editable = false;
                }
                field("Approval Status"; "Approval Status")
                {
                    Editable = false;
                }
                field("Created By"; "Created By")
                {
                    Editable = false;
                }
                field("Created On"; "Created On")
                {
                    Editable = false;
                }
            }
            part(Control30; "Contract Funding Lines")
            {
                SubPageLink = "Project Contract No." = field("Project Contract No");
            }
            systempart(Control32; Links)
            {
                Visible = false;
            }
            systempart(Control31; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Creation)
        {
            separator(Action39)
            {
            }
            action("Print Project Contract")
            {
                Promoted = true;
                Image = Print;
                PromotedCategory = Category6;

                trigger OnAction()
                begin
                    SETRANGE("Project Contract No","Project Contract No");
                    REPORT.RUN(65019,TRUE,TRUE,Rec)
                end;
            }
            action("Notify Contract Award")
            {
                Promoted = true;
                Image = Email;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    MESSAGE('Nofity Team');
                end;
            }
            action("Si&gn Contract")
            {
                Caption = 'Si&gn Contract';
                ToolTip = 'Confirm the contract.';
                ApplicationArea = Service;
                Promoted = true;
                Image = Signature;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    SignServContractDoc: Codeunit SignServContractDoc;
                begin
                    "Contract Status":="Contract Status"::Signed;
                    "Approval Status":="Approval Status"::Released;
                    MODIFY;
                    MESSAGE('Contract Signed Successfully');
                end;
            }
            action("Cancel Contract")
            {
                Caption = 'Cancel Contract';
                ToolTip = 'Cancel  the contract.';
                ApplicationArea = Service;
                Promoted = true;
                Image = Signature;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    SignServContractDoc: Codeunit SignServContractDoc;
                begin
                    "Contract Status":="Contract Status"::Signed;
                    "Approval Status":="Approval Status"::Released;
                    MODIFY;
                    MESSAGE('Contract Signed Successfully');
                end;
            }
            action(Approvals)
            {
                Promoted = true;
                Visible = false;
                Image = Approval;
                PromotedCategory = Category5;

                trigger OnAction()
                begin
                    ApprovalsMgmt.OpenApprovalEntriesPage(RECORDID);
                end;
            }
            action("Send Approval Request")
            {
                Promoted = true;
                Visible = false;
                Image = SendApprovalRequest;
                PromotedCategory = Category5;

                trigger OnAction()
                var
                    ApprovalMgt: Codeunit "Approvals Mgmt.";
                begin
                    TESTFIELD("Approval Status","Approval Status"::Open);//status must be open.
                    //TESTFIELD("Created By",USERID); //control so that only the initiator of the document can send for approval
                     IF CustomApprovalsMgmt.CheckProjectContractApprovalsWorkflowEnabled(Rec) THEN
                      CustomApprovalsMgmt.OnSendProjectContractForApproval(Rec);
                end;
            }
            action("Cancel Approval Request")
            {
                Promoted = true;
                Visible = false;
                Image = CancelApprovalRequest;
                PromotedCategory = Category5;

                trigger OnAction()
                begin
                    TESTFIELD("Approval Status","Approval Status"::"Pending Approval");//status must be open.
                    //TESTFIELD("Created By",USERID); //control so that only the initiator of the document can send for approval
                    CustomApprovalsMgmt.OnCancelProjectContractApprovalRequest(Rec);
                end;
            }
            separator(Action35)
            {
            }
        }
    }

    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
}
