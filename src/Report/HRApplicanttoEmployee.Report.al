report 69129 "HR Applicant to Employee"
{
    ProcessingOnly = true;
    UseRequestPage = false;
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("HR Job Applications"; "HR Job Applications")
        {
            RequestFilterFields = "Application No", Qualified;
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY,0,4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(USERID; USERID)
            {
            }
            column(HR_Job_Applications__Application_No_; "Application No")
            {
            }
            column(HR_Job_Applications__FullName; FullName)
            {
            }
            column(HR_Job_Applications__Postal_Address_; "Postal Address")
            {
            }
            column(HR_Job_Applications_City; City)
            {
            }
            column(HR_Job_Applications__Post_Code_; "Post Code")
            {
            }
            column(HR_Job_ApplicationsCaption; HR_Job_ApplicationsCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(HR_Job_Applications__Application_No_Caption; FIELDCAPTION("Application No"))
            {
            }
            column(NameCaption; NameCaptionLbl)
            {
            }
            column(HR_Job_Applications__Postal_Address_Caption; FIELDCAPTION("Postal Address"))
            {
            }
            column(HR_Job_Applications_CityCaption; FIELDCAPTION(City))
            {
            }
            column(HR_Job_Applications__Post_Code_Caption; FIELDCAPTION("Post Code"))
            {
            }

            trigger OnPreDataItem()
            begin
                IF JopAppNo='' THEN BEGIN
                //UPLOAD ALL QUALIFIED APPLICANTS WHO HAVE NOT ALREADY BEEN EMPLOYED
                RESET;
                SETRANGE(Qualified,TRUE);
                //"HR Job Applications".SETRANGE("HR Job Applications"."Employee No",'<>%1','');

                END ELSE BEGIN
                //UPLOAD THE SELECTED APPLICANT
                RESET;
                SETRANGE("Application No",JopAppNo);
                END;
            end;

            trigger OnPostDataItem()
            begin
                mLineNo:=0;

                IF FIND('-') THEN BEGIN

                         IF CONFIRM('Are you sure you want to upload qualified applicants information to the Employee card?',TRUE)=FALSE THEN EXIT;
                         BEGIN
                            REPEAT
                                IF "Employee No"='' THEN
                                HRSetup.GET;
                                HRSetup.TESTFIELD("Employee Nos.");

                                objEmReq.RESET;
                                objEmReq.SETRANGE(objEmReq."Requisition No.","Employee Requisition No");
                                IF objEmReq.FIND('-') THEN
                                 BEGIN
                                  IF Expatriate=FALSE THEN BEGIN
                                   objNoSeries.RESET;
                                   objNoSeries.SETRANGE(objNoSeries.Code,HRSetup."Employee Nos.");
                                 //  objNoSeries.SETRANGE(objNoSeries."Series Filter",objEmReq."Global Dimension 2 Code");
                                   IF objNoSeries.FIND('-') THEN BEGIN
                                    if "Employee No" = '' then begin
                                        "No. Series" := objNoSeries."Series Code";
                                        if NoSeriesMgt.AreRelated(objNoSeries."Series Code", "No. Series") then
                                            "No. Series" := "No. Series";
                                        "Employee No" := NoSeriesMgt.GetNextNo("No. Series", 0D);
                                    end else
                                        NoSeriesMgt.TestManual(objNoSeries."Series Code");
                                   END
                                  ELSE
                                  BEGIN
                                    // NoSeriesMgt.InitSeries(objNoSeries."Series Code","HR Job Applications"."No. Series",0D,"Employee No","No. Series");
                                    if "Employee No" = '' then begin
                                        "No. Series" := 'HREXPAT';
                                        if NoSeriesMgt.AreRelated('HREXPAT', "No. Series") then
                                            "No. Series" := "No. Series";
                                        "Employee No" := NoSeriesMgt.GetNextNo("No. Series", 0D);
                                    end else
                                        NoSeriesMgt.TestManual('HREXPAT');
                                    END
                                  END;

                                 END;

                                HREmp.INIT;
                                HREmp."No.":="Employee No";
                                HREmp."First Name":="First Name";
                                HREmp."Middle Name":="Middle Name";
                                HREmp."Last Name":="Last Name";
                                HREmp."Search Name":="Search Name";
                                HREmp."Postal Address":="Postal Address";
                                HREmp."Residential Address":="Residential Address";
                                HREmp.City:=City;
                                HREmp."Post Code":="Post Code";
                                HREmp.County:=County;
                                HREmp."Home Phone Number":="Home Phone Number";
                                //HREmp."Cell Phone Number":="Cell Phone Number";
                                HREmp."Work Phone Number":="Work Phone Number";
                                HREmp."Ext.":="Ext.";
                                HREmp."E-Mail":="E-Mail";
                                HREmp."ID Number":="ID Number";
                                HREmp.Gender:=Gender;
                                HREmp.Citizenship:="Country Code";
                                HREmp."Fax Number":="Fax Number";
                                HREmp."Marital Status":="Marital Status";
                                HREmp."Ethnic Origin":="Ethnic Origin";
                                HREmp."First Language (R/W/S)":="First Language (R/W/S)";
                                //HREmp."Has Driving Licence":=HREmp."Has Driving Licence"::"Driving Licence";
                               // HREmp.Disabled:=Disabled;
                                //HREmp."Health Assesment?:="Health Assesment?";
                                //HREmp."Health Assesment Date":="Health Assesment Date";
                                HREmp."Date Of Birth":="Date Of Birth";
                                HREmp.Age:=Age;
                                HREmp."Second Language (R/W/S)":="Second Language (R/W/S)";
                                HREmp."Additional Language":="Additional Language";
                               // HREmp."Postal Address 2":="Postal Address2";
                               // HREmp."Postal Address 3":="Postal Address3";
                               // HREmp."Residential Address 2":="Residential Address2";
                               // HREmp."Residential Address 3":="Residential Address3";
                               // HREmp."Post Code 2":="Post Code2";
                                HREmp.Citizenship:=Citizenship;
                                HREmp."Passport Number":="Passport Number";
                                //HREmp."First Language Read":="First Language Read";
                                //HREmp."First Language Write":="First Language Write";
                                // HREmp."First Language Speak":="First Language Speak";
                                //HREmp."Second Language Read":="Second Language Read";
                                //HREmp."Second Language Write":="Second Language Write";
                                 //HREmp."Second Language Speak":="Second Language Speak";
                               // HREmp."PIN No.":=;
                                MODIFY;
                                HREmp.INSERT;

                               //Fill the Qualifications************************************* HREmp."No."
                               EmpQualifications.RESET;
                               EmpQualifications.SETRANGE(EmpQualifications."Line No.");
                               IF EmpQualifications.FIND('+') THEN mLineNo:=EmpQualifications."Line No.";

                               mLineNo:=mLineNo+1;
                               AppQualification.RESET;
                               AppQualification.SETRANGE(AppQualification."Application No","Application No");
                               IF AppQualification.FIND('-') THEN REPEAT
                                EmpQualifications.INIT;
                                EmpQualifications."Employee No.":= "Employee No";
                                EmpQualifications."From Date":=EmpQualifications."From Date";
                                EmpQualifications."To Date":=EmpQualifications."To Date";
                                EmpQualifications."Line No.":=mLineNo;
                                EmpQualifications.Type:=EmpQualifications.Type ;
                                EmpQualifications.Description  := EmpQualifications.Description;
                                EmpQualifications."Institution/Company":=EmpQualifications."Institution/Company";
                                EmpQualifications."Qualification Type":= AppQualification."Qualification Type";
                                EmpQualifications."Qualification Code":=AppQualification."Qualification Code";
                                EmpQualifications."Qualification Description":=AppQualification."Qualification Description";
                                EmpQualifications.INSERT;
                                mLineNo:=mLineNo+1;
                               UNTIL AppQualification.NEXT=0;

                              UNTIL NEXT=0;


                              MESSAGE('Applicants Information successfully uploaded.');
                          END;

                END ELSE BEGIN
                MESSAGE('No qualified applicants were found');
                END;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/HRApplicanttoEmployee.rdlc';
        }
    }

    var
        HREmp: Record Employee;
        HRSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        JopAppNo: Code[10];
        HR_Job_ApplicationsCaptionLbl: Label 'HR Job Applications';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        NameCaptionLbl: Label 'Name';
        EmpQualifications: Record "HR Employee Qualifications";
        AppQualification: Record "HR Applicant Qualifications";
        mLineNo: Integer;
        objNoSeries: Record "No. Series Relationship";
        objEmReq: Record "Employee Requisitions";

    trigger OnPreReport()
    begin
        JopAppNo:="HR Job Applications".GETFILTER("HR Job Applications"."Application No");
    end;
}
