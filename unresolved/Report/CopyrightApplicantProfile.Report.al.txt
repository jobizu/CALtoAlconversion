report 58001 "Copyright Applicant Profile"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Table58003; Table58003)
        {
            PrintOnlyIfDetail = false;
            RequestFilterFields = Field1;
            column(CompanyLogo; CompanyInfo.Picture)
            {
            }
            column(CompanyName; CompanyInfo.Name)
            {
            }
            column(CompanyAddress; CompanyInfo.Address)
            {
            }
            column(CompanyAddress2; CompanyInfo."Address 2")
            {
            }
            column(CompanyPostCode; CompanyInfo."Post Code")
            {
            }
            column(CompanyCity; CompanyInfo.City)
            {
            }
            column(CompanyPhone; CompanyInfo."Phone No.")
            {
            }
            column(CompanyFax; CompanyInfo."Fax No.")
            {
            }
            column(CompanyEmail; CompanyInfo."E-Mail")
            {
            }
            column(CompanyWebsite; CompanyInfo."Home Page")
            {
            }
            column(No_Applicant; Table58003."No.")
            {
            }
            column(Name_Applicant; Table58003.Name)
            {
            }
            column(Address_Applicant; Table58003.Address)
            {
            }
            column(Address2_Applicant; Table58003."Address 2")
            {
            }
            column(PostCode_Applicant; Table58003."Post Code")
            {
            }
            column(City_Applicant; Table58003.City)
            {
            }
            column(Country_Applicant; Table58003."Country/Region Code")
            {
            }
            column(PhoneNo_Applicant; Table58003."Phone No.")
            {
            }
            column(Email_Applicant; Table58003."E-Mail")
            {
            }
            column(PIN_Applicant; Table58003."P.I.N")
            {
            }
            column(IDNO_Applicant; Table58003."ID. No.")
            {
            }
            column(CompanyRegNo_Applicant; Table58003."Company Reg No")
            {
            }
            column(Type_Applicant; Table58003.Type)
            {
            }
            column(ApplicantCategory_Applicant; Table58003."Customer Category")
            {
            }

            trigger OnPreDataItem()
            begin
                //Payments.CALCFIELDS(Payments."Bank Name",Payments."Project Description");
            end;

            trigger OnAfterGetRecord()
            begin
                //Ushindi
                /*
                CheckReport.InitTextVariable();
                CheckReport.FormatNoText(NumberText,TTotal,'');
                */

                //Approvals
                ApprovalEntries.RESET;
                ApprovalEntries.SETRANGE("Table ID",58003);
                ApprovalEntries.SETRANGE("Document No.",Table58003."No.");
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
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/CopyrightApplicantProfile.rdlc';
        }
    }

    var
        CompanyInfo: Record "Company Information";
        CheckReport: Report Check;
        NumberText: array[2] of Text[80];
        TTotal: Decimal;
        ApprovalEntries: Record "Approval Entry";
        Approver: array[10] of Code[20];
        ApproverDate: array[10] of DateTime;
        UserSetup: Record "User Setup";
        UserSetup1: Record "User Setup";
        UserSetup2: Record "User Setup";
        UserSetup3: Record "User Setup";
        i: Integer;

    trigger OnInitReport()
    begin
        //Ushindi Changes
        //Indicate Logo
        CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(CompanyInfo.Picture);
    end;

    trigger OnPreReport()
    begin
        //Ushindi Changes
        //Indicate Logo
        CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(CompanyInfo.Picture);
    end;
}
