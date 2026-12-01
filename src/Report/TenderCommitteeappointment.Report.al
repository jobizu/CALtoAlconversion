report 70048 "Tender Committee appointment"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("IFS Tender Committee"; "IFS Tender Committee")
        {
            column(logo; corec.Picture)
            {
            }
            column(name; UPPERCASE(corec.Name))
            {
            }
            column(acT; Regulation)
            {
            }
            column(DocumentNo_IFSTenderCommittee; "IFS Tender Committee"."Document No.")
            {
            }
            column(CommitteeType_IFSTenderCommittee; "IFS Tender Committee"."Committee Type")
            {
            }
            column(Description_IFSTenderCommittee; "IFS Tender Committee".Description)
            {
            }
            column(AppointmentEffectiveDate_IFSTenderCommittee; "IFS Tender Committee"."Appointment Effective Date")
            {
            }
            column(AppointingAuthority_IFSTenderCommittee; "IFS Tender Committee"."Appointing Authority")
            {
            }
            column(Location_IFSTenderCommittee; "IFS Tender Committee".Location)
            {
            }
            column(OpeningTime_IFSTenderCommittee; "IFS Tender Committee"."Opening Time")
            {
            }
            column(TenderName_IFSTenderCommittee; "IFS Tender Committee"."Tender Name")
            {
            }
            column(ApprovalStatus_IFSTenderCommittee; "IFS Tender Committee"."Approval Status")
            {
            }
            column(PrimaryRegion_IFSTenderCommittee; "IFS Tender Committee"."Primary Region")
            {
            }
            column(PrimaryDirectorate_IFSTenderCommittee; "IFS Tender Committee"."Primary Directorate")
            {
            }
            column(PrimaryDepartment_IFSTenderCommittee; "IFS Tender Committee"."Primary Department")
            {
            }
            column(Blocked_IFSTenderCommittee; "IFS Tender Committee".Blocked)
            {
            }
            column(NoSeries_IFSTenderCommittee; "IFS Tender Committee"."No. Series")
            {
            }
            column(CreatedBy_IFSTenderCommittee; "IFS Tender Committee"."Created By")
            {
            }
            column(CreatedDate_IFSTenderCommittee; "IFS Tender Committee"."Created Date")
            {
            }
            column(CreatedTime_IFSTenderCommittee; "IFS Tender Committee"."Created Time")
            {
            }
            column(IFSCode_IFSTenderCommittee; "IFS Tender Committee"."IFS Code")
            {
            }
            column(DocumentDate_IFSTenderCommittee; "IFS Tender Committee"."Document Date")
            {
            }
            column(DocumentStatus_IFSTenderCommittee; "IFS Tender Committee"."Document Status")
            {
            }
            column(ContractNo_IFSTenderCommittee; "IFS Tender Committee"."Contract No.")
            {
            }
            column(ExternalDocumentNo_IFSTenderCommittee; "IFS Tender Committee"."External Document No")
            {
            }
            column(RaisedBy_IFSTenderCommittee; "IFS Tender Committee"."Raised By")
            {
            }
            column(Name_IFSTenderCommittee; "IFS Tender Committee".Name)
            {
            }
            column(StaffId_IFSTenderCommittee; "IFS Tender Committee"."Staff Id")
            {
            }
            column(Designation_IFSTenderCommittee; "IFS Tender Committee".Designation)
            {
            }
            column(MinRequiredNoofMembers_IFSTenderCommittee; "IFS Tender Committee"."Min Required No. of Members")
            {
            }
            column(ActualNoofCommitteeMemb_IFSTenderCommittee; "IFS Tender Committee"."Actual No. of Committee Memb")
            {
            }
            column(ReferenceNumber_IFSTenderCommittee; "IFS Tender Committee"."Reference Number")
            {
            }
            column(IFSDates; IFSDates)
            {
            }
            column(IFSTime; IFSTime)
            {
            }
            column(PreparedBy; UserSetup."Employee Name")
            {
            }
            column(DatePrepared; ApproverDate[1])
            {
            }
            column(PreparedBy_Signature; UserSetup.Picture)
            {
            }
            column(ExaminedBy; UserSetup1."Employee Name")
            {
            }
            column(DateExamined; ApproverDate[2])
            {
            }
            column(ExaminedBy_Signature; UserSetup1.Picture)
            {
            }
            column(VBC; UserSetup2."Employee Name")
            {
            }
            column(VBCDate; ApproverDate[3])
            {
            }
            column(VBC_Signature; UserSetup2.Picture)
            {
            }
            column(Authorizer; UserSetup3."Employee Name")
            {
            }
            column(DateAuthorized; ApproverDate[4])
            {
            }
            column(Authorizer_Signature; UserSetup3.Picture)
            {
            }
            column(Chairman; Chairman)
            {
            }
            dataitem("IFS Tender Committee Member"; "IFS Tender Committee Member")
            {
                DataItemLink = "Document No." = field("Document No.");
                column(DocumentNo_IFSTenderCommitteeMember; "IFS Tender Committee Member"."Document No.")
                {
                }
                column(CommitteeType_IFSTenderCommitteeMember; "IFS Tender Committee Member"."Committee Type")
                {
                }
                column(LineNo_IFSTenderCommitteeMember; "IFS Tender Committee Member"."Line No")
                {
                }
                column(Role_IFSTenderCommitteeMember; "IFS Tender Committee Member".Role)
                {
                }
                column(MemberNo_IFSTenderCommitteeMember; "IFS Tender Committee Member"."Member No.")
                {
                }
                column(MemberName_IFSTenderCommitteeMember; "IFS Tender Committee Member"."Member Name")
                {
                }
                column(Designation_IFSTenderCommitteeMember; "IFS Tender Committee Member".Designation)
                {
                }
                column(IDPassportNo_IFSTenderCommitteeMember; "IFS Tender Committee Member"."ID/Passport No")
                {
                }
                column(TaxRegistrationPINNo_IFSTenderCommitteeMember; "IFS Tender Committee Member"."Tax Registration (PIN) No.")
                {
                }
                column(MemberEmail_IFSTenderCommitteeMember; "IFS Tender Committee Member"."Member Email")
                {
                }
                column(TelephoneNo_IFSTenderCommitteeMember; "IFS Tender Committee Member"."Telephone No.")
                {
                }
                column(StaffNo_IFSTenderCommitteeMember; "IFS Tender Committee Member"."Staff  No.")
                {
                }
                column(IFSCode_IFSTenderCommitteeMember; "IFS Tender Committee Member"."IFS Code")
                {
                }
                column(NotifiedonEmail_IFSTenderCommitteeMember; "IFS Tender Committee Member"."Notified on Email")
                {
                }
                column(DateTimeNotified_IFSTenderCommitteeMember; "IFS Tender Committee Member"."Date/Time Notified")
                {
                }
            }

            trigger OnPreDataItem()
            begin
                corec.GET;
                corec.CALCFIELDS(Picture);
            end;

            trigger OnAfterGetRecord()
            begin
                IFS.RESET;
                IFS.SETRANGE(Code,"IFS Tender Committee"."IFS Code");
                IF IFS.FINDSET THEN BEGIN
                  IFSDates:=IFS."Bid Opening Date";
                  IFSTime:=IFS."Bid Opening Time";
                  END;
                  IF ("IFS Tender Committee"."Committee Type"='TOC') THEN BEGIN
                    Regulation:='Reg. 91 (a)';
                    END;
                  IF ("IFS Tender Committee"."Committee Type"='TEC') THEN BEGIN
                    Regulation:='Reg. 91 (b)';
                    END;
                //MESSAGE('%1',"IFS Tender Committee"."Committee Type");

                 /*IFSTenderCommittee.RESET;
                 IFSTenderCommittee.SETRANGE("IFS Code",IFS.Code);
                 IFSTenderCommittee.SETRANGE("Document No.",IFS."Bid Opening Committe");
                 IF IFSTenderCommittee.FINDSET THEN BEGIN
                    Regulation:=Openingtext;
                    END;
                 IFSTenderCommittee.RESET;
                 IFSTenderCommittee.SETRANGE("IFS Code",IFS.Code);
                 IFSTenderCommittee.SETRANGE("Document No.",IFS."Bid Evaluation Committe");
                 IF IFSTenderCommittee.FINDSET THEN BEGIN
                    Regulation:=Evaluationtext;
                    //END ELSE BEGIN
                      //Regulation:='Reg.91';
                  END;
                  END;*/
                  //Approvals
                ApprovalEntries.RESET;
                ApprovalEntries.SETRANGE("Table ID",70141);
                ApprovalEntries.SETRANGE("Document No.","IFS Tender Committee"."Document No.");
                ApprovalEntries.SETRANGE(Status,ApprovalEntries.Status::Approved);
                IF ApprovalEntries.FIND('-') THEN BEGIN
                   i:=0;
                 REPEAT
                 i:=i+1;
                IF i=1 THEN BEGIN
                Approver[1]:=ApprovalEntries."Sender ID";
                ApproverDate[1]:=ApprovalEntries."Date-Time Sent for Approval";
                 IF UserSetup.GET(Approver[1]) THEN
                    UserSetup.CALCFIELDS(Picture);

                Approver[2]:=ApprovalEntries."Approver ID";
                ApproverDate[2]:=ApprovalEntries."Last Date-Time Modified";
                 IF UserSetup1.GET(Approver[2]) THEN
                    UserSetup1.CALCFIELDS(Picture);
                END;
                IF i=2 THEN
                BEGIN
                Approver[3]:=ApprovalEntries."Approver ID";
                ApproverDate[3]:=ApprovalEntries."Last Date-Time Modified";
                 IF UserSetup2.GET(Approver[3]) THEN
                    UserSetup2.CALCFIELDS(Picture);
                END;
                IF i=3 THEN
                BEGIN
                Approver[4]:=ApprovalEntries."Approver ID";
                ApproverDate[4]:=ApprovalEntries."Last Date-Time Modified";
                 IF UserSetup3.GET(Approver[4]) THEN
                    UserSetup3.CALCFIELDS(Picture);
                END;
                UNTIL
                ApprovalEntries.NEXT=0;

                END;

                IFSTenderCommitteeMember.RESET;
                IFSTenderCommitteeMember.SETRANGE(IFSTenderCommitteeMember."Document No.","IFS Tender Committee"."Document No.");
                IFSTenderCommitteeMember.SETRANGE(IFSTenderCommitteeMember.Role,IFSTenderCommitteeMember.Role::Chairperson);
                IF IFSTenderCommitteeMember.FINDSET THEN BEGIN
                    Chairman:=IFSTenderCommitteeMember."Member Name";
                    END;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/TenderCommitteeappointment.rdlc';
        }
    }

    var
        corec: Record "Company Information";
        SerialNo: Integer;
        Chairman: Text[70];
        IFSDates: Date;
        IFS: Record "Standard Purchase Code";
        IFSTime: Time;
        ApprovalEntries: Record "Approval Entry";
        Approver: array[10] of Code[50];
        ApproverDate: array[10] of DateTime;
        UserSetup: Record "User Setup";
        UserSetup1: Record "User Setup";
        UserSetup2: Record "User Setup";
        UserSetup3: Record "User Setup";
        i: Integer;
        Regulation: Text[250];
        IFSTenderCommittee: Record "IFS Tender Committee";
        Openingtext: Label 'Reg. 91 (a)';
        Evaluationtext: Label 'Reg. 91 (b)';
        IFSTenderCommitteeMember: Record "IFS Tender Committee Member";

    trigger OnPreReport()
    begin
        corec.GET;
        corec.CALCFIELDS(Picture);
    end;
}
