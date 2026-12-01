page 69515 "Lead card"
{
    DeleteAllowed = false;
    SourceTable = "General Equiries.";
    SourceTableView = where(Send = const(false));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(No; No)
                {
                    Editable = false;
                }
                field("Equiring As"; "Calling As")
                {
                    Caption = 'Equiring As';
                    OptionCaption = ',As Non Customer,As Others';
                }
                field("<Equiring For>"; "Calling For")
                {
                    Caption = 'Log Type';
                }
                field("Contact Mode"; "Contact Mode")
                {
                }
                field("Physical Meeting Location"; "Physical Meeting Location")
                {
                }
                field("Lead Status"; "Lead Status")
                {
                    Editable = false;
                }
                field("Lead Region"; "Lead Region")
                {
                }
                field("Captured By"; "Captured By")
                {
                    Editable = false;
                }
                field("Captured On"; "Captured On")
                {
                    Editable = false;
                }
            }
            group("Lead Details")
            {
                field("First Name"; "First Name")
                {
                }
                field(SurName; SurName)
                {
                    Caption = 'Surname';
                }
                field("Last Name"; "Last Name")
                {
                }
                field("Phone No"; "Phone No")
                {
                    Caption = 'Mobile No';
                }
                field(Email; Email)
                {
                }
                field(Address; Address)
                {
                }
                field("Id Number"; "Passport No")
                {
                    Caption = 'ID No';
                }
            }
            group(Control17)
            {
                Caption = 'Employment Info';
                field("Employment Info"; "Employment Info")
                {
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        IF "Employment Info"="Employment Info"::Employed THEN BEGIN
                          EmployerCodeEditable:=TRUE;
                          DepartmentEditable:=TRUE;
                          TermsofEmploymentEditable:=TRUE;
                          ContractingEditable:=FALSE;
                          EmployedEditable:=FALSE;
                          OccupationEditable:=FALSE;
                          PositionHeldEditable:=TRUE;
                          EmploymentDateEditable:=TRUE;
                          EmployerAddressEditable:=TRUE;
                          NatureofBussEditable:=FALSE;
                          IndustryEditable:=FALSE;
                          BusinessNameEditable:=FALSE;
                          PhysicalBussLocationEditable:=FALSE;
                          YearOfCommenceEditable:=FALSE;



                          END ELSE
                          IF "Employment Info"="Employment Info"::Contracting THEN BEGIN
                          ContractingEditable:=TRUE;
                          EmployerCodeEditable:=FALSE;
                          DepartmentEditable:=FALSE;
                          TermsofEmploymentEditable:=FALSE;
                          OccupationEditable:=FALSE;
                          PositionHeldEditable:=FALSE;
                          EmploymentDateEditable:=FALSE;
                          EmployerAddressEditable:=FALSE;
                          NatureofBussEditable:=FALSE;
                          IndustryEditable:=FALSE;
                          BusinessNameEditable:=FALSE;
                          PhysicalBussLocationEditable:=FALSE;
                          YearOfCommenceEditable:=FALSE;
                          END ELSE
                          IF "Employment Info"="Employment Info"::Others THEN BEGIN
                          OthersEditable:=TRUE;
                          ContractingEditable:=FALSE;
                          EmployerCodeEditable:=FALSE;
                          DepartmentEditable:=FALSE;
                          TermsofEmploymentEditable:=FALSE;
                          OccupationEditable:=FALSE;
                          PositionHeldEditable:=FALSE;
                          EmploymentDateEditable:=FALSE;
                          EmployerAddressEditable:=FALSE
                          END ELSE
                          IF "Employment Info"="Employment Info"::"Self-Employed" THEN BEGIN
                          OccupationEditable:=TRUE;
                          EmployerCodeEditable:=FALSE;
                          DepartmentEditable:=FALSE;
                          TermsofEmploymentEditable:=FALSE;
                          ContractingEditable:=FALSE;
                          EmployedEditable:=FALSE;
                          NatureofBussEditable:=TRUE;
                          IndustryEditable:=TRUE;
                          BusinessNameEditable:=TRUE;
                          PhysicalBussLocationEditable:=TRUE;
                          YearOfCommenceEditable:=TRUE;
                          PositionHeldEditable:=FALSE;
                          EmploymentDateEditable:=FALSE;
                          EmployerAddressEditable:=FALSE

                        END;




                        /*IF "Identification Document"="Identification Document"::"Nation ID Card" THEN BEGIN
                          PassportEditable:=FALSE;
                          IDNoEditable:=TRUE
                          END ELSE
                          IF "Identification Document"="Identification Document"::"Passport Card" THEN BEGIN
                          PassportEditable:=TRUE;
                          IDNoEditable:=FALSE
                          END ELSE
                          IF "Identification Document"="Identification Document"::"Aliens Card" THEN BEGIN
                          PassportEditable:=TRUE;
                          IDNoEditable:=TRUE;
                        END;*/
                    end;
                }
                field("Employer Code"; "Employer Code")
                {
                    Editable = EmployerCodeEditable;
                    ShowMandatory = true;
                }
                field("Employer Name"; "Employer Name")
                {
                    Editable = EmployedEditable;
                }
                field("Employer Address"; "Employer Address")
                {
                    Editable = EmployerAddressEditable;
                }
                field(Department; Department)
                {
                    Caption = 'WorkStation / Depot';
                    Editable = DepartmentEditable;
                }
                field("Terms of Employment"; "Terms of Employment")
                {
                    Editable = TermsofEmploymentEditable;
                    ShowMandatory = true;
                }
                field("Date of Employment"; "Date of Employment")
                {
                    Editable = EmploymentDateEditable;
                }
                field("Position Held"; "Position Held")
                {
                    Editable = PositionHeldEditable;
                }
                field("Expected Monthly Income"; "Expected Monthly Income")
                {
                    Editable = MonthlyIncomeEditable;
                }
                field("Nature Of Business"; "Nature Of Business")
                {
                    Editable = NatureofBussEditable;
                }
                field(Industry; Industry)
                {
                    Editable = IndustryEditable;
                }
                field("Business Name"; "Business Name")
                {
                    Editable = BusinessNameEditable;
                }
                field("Physical Business Location"; "Physical Business Location")
                {
                    Editable = PhysicalBussLocationEditable;
                }
                field("Year of Commence"; "Year of Commence")
                {
                    Editable = YearOfCommenceEditable;
                }
                field(Occupation; Occupation)
                {
                    Editable = OccupationEditable;
                }
                field("Others Details"; "Others Details")
                {
                    Editable = OthersEditable;
                }
            }
            group(Control18)
            {
                Caption = 'Referee Details';
                field("Referee Member No"; "Referee Member No")
                {
                }
                field("Referee Name"; "Referee Name")
                {
                    Editable = false;
                }
                field("Referee ID No"; "Referee ID No")
                {
                    Editable = false;
                }
                field("Referee Mobile Phone No"; "Referee Mobile Phone No")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Detailed Member Page")
            {
                Promoted = true;
                PromotedCategory = New;
            }
            action("[Create ]")
            {
                Caption = 'Create Lead';
                Promoted = true;
                Image = Change;
                PromotedCategory = Process;

                trigger OnAction()
                begin



                    //ERROR("Calling As");
                    //IF ("Calling As"="Calling As"::"As Non Member")OR ("Calling As"="Calling As"::"As Others") THEN BEGIN
                      ok:=CONFIRM('Create a lead  for '+"First Name"+SurName +'.The lead will be allocated a new lead Number. Continue?');
                      IF ok THEN BEGIN
                          //Create Invest Account
                          IF LeadSetup.GET THEN BEGIN
                            LeadSetup.TESTFIELD(LeadSetup."Lead Nos");
                             LeadNo:=NoSeriesMgt.GetNextNo(LeadSetup."Lead Nos", 0D);
                             IF LeadNo<>'' THEN BEGIN
                          LeadM.INIT;
                          LeadM."No.":=LeadNo;
                          LeadM."First Name":="First Name";
                          LeadM."Middle Name":=SurName;
                          LeadM.Surname:="Last Name";
                          LeadM."member no":="Member No";
                          LeadM.Name:="Member Name";
                          LeadM.Address:=Address;
                          LeadM.City:=City;
                          LeadM."Phone No.":="Phone No";
                          LeadM."Company No.":="Company No";
                          LeadM."Company Name":="Company Name";
                          LeadM.Name:="First Name"+ ' ' +SurName+' ' + ' '+"Last Name";
                          LeadM.Type:="Calling As";
                          LeadM."ID No":="ID No";
                          LeadM."Receive date":=TODAY;
                          LeadM."Receive Time":=TIME;
                          LeadM."Received From":=USERID;
                          LeadM."Sent By":=USERID;
                          LeadM."Caller Reffered To":="Caller Reffered To";
                          LeadM.Description:=Description;
                          LeadM.status:=LeadM.status::Opportunity;
                          LeadM."Employment Info":="Employment Info";
                          LeadM."Employer Code":="Employer Code";
                          LeadM."Employer Name":="Employer Name";
                          LeadM."Employer Address":="Employer Address";
                          LeadM."Employer Type":="Employer Type";
                          LeadM."Employment Terms":="Employment Terms";
                          LeadM."Business Name":="Business Name";
                          LeadM.Industry:=Industry;
                          LeadM.Department:=Department;
                          LeadM."Year of Commence":="Year of Commence";
                          LeadM."Position Held":="Position Held";
                          LeadM."Expected Monthly Income":="Expected Monthly Income";
                          LeadM."Date of Employment":="Date of Employment";
                          LeadM."Physical Business Location":="Physical Business Location";
                          LeadM."Others Details":="Others Details";
                          LeadM."Nature Of Business":="Nature Of Business";
                          LeadM."Referee Member No":="Referee Member No";
                          LeadM."Referee ID No":="Referee ID No";
                          LeadM."Referee Name":="Referee Name";
                          LeadM."Referee Mobile Phone No":="Referee Mobile Phone No";
                          LeadM."Lead Status":=LeadM."Lead Status"::"Converted to Opportunity";
                          LeadM.INSERT(TRUE);
                          //Send:=TRUE;
                          LeadM.Converted:=TRUE;
                          MODIFY;
                          MESSAGE('Opportunity successfully generated');
                    END;
                    END;
                    END;

                    //categories lead
                end;
            }
        }
    }

    var
        Cust: Record Customer;
        CustCare: Record "General Equiries.";
        CQuery: Record "General Equiries.";
        LeadM: Record "Lead Management";
        entry: Integer;
        vend: Record Vendor;
        CASEM: Record "Cases Management";
        AsEmployer: Boolean;
        Asmember: Boolean;
        AsNonmember: Boolean;
        Asother: Boolean;
        Ascase: Boolean;
        Leadacc: Record "Lead Management";
        LeadAcc2: Record "Lead Management";
        ok: Boolean;
        LeadSetup: Record "Crm General Setup.";
        LeadNo: Code[20];
        NoSeriesMgt: Codeunit "No. Series";
        CaseNO: Code[20];
        CaseSetup: Record "Crm General Setup.";
        sure: Boolean;
        Yah: Boolean;
        EmploymentInfoEditable: Boolean;
        EmployedEditable: Boolean;
        ContractingEditable: Boolean;
        NatureofBussEditable: Boolean;
        IndustryEditable: Boolean;
        BusinessNameEditable: Boolean;
        PhysicalBussLocationEditable: Boolean;
        YearOfCommenceEditable: Boolean;
        PositionHeldEditable: Boolean;
        EmploymentDateEditable: Boolean;
        EmployerAddressEditable: Boolean;
        EmployerCodeEditable: Boolean;
        DepartmentEditable: Boolean;
        TermsofEmploymentEditable: Boolean;
        OccupationEditable: Boolean;
        OthersEditable: Boolean;
        MonthlyIncomeEditable: Boolean;

    trigger OnOpenPage()
    begin
        AsEmployer:=FALSE;
        Asmember:=FALSE;
        AsNonmember:=FALSE;
        Asother:=FALSE;
        Ascase:=FALSE;

          IF "Calling As"="Calling As"::"As Non Member" THEN BEGIN
            AsNonmember:=TRUE;
             Asother:=TRUE;
            END;


        IF "Employment Info"="Employment Info"::Employed THEN BEGIN
          EmployerCodeEditable:=TRUE;
          DepartmentEditable:=TRUE;
          TermsofEmploymentEditable:=TRUE;
          ContractingEditable:=FALSE;
          EmployedEditable:=FALSE;
          OccupationEditable:=FALSE;
          PositionHeldEditable:=TRUE;
          EmploymentDateEditable:=TRUE;
          EmployerAddressEditable:=TRUE;
          NatureofBussEditable:=FALSE;
          IndustryEditable:=FALSE;
          BusinessNameEditable:=FALSE;
          PhysicalBussLocationEditable:=FALSE;
          YearOfCommenceEditable:=FALSE;



          END ELSE
          IF "Employment Info"="Employment Info"::Contracting THEN BEGIN
          ContractingEditable:=TRUE;
          EmployerCodeEditable:=FALSE;
          DepartmentEditable:=FALSE;
          TermsofEmploymentEditable:=FALSE;
          OccupationEditable:=FALSE;
          PositionHeldEditable:=FALSE;
          EmploymentDateEditable:=FALSE;
          EmployerAddressEditable:=FALSE;
          NatureofBussEditable:=FALSE;
          IndustryEditable:=FALSE;
          BusinessNameEditable:=FALSE;
          PhysicalBussLocationEditable:=FALSE;
          YearOfCommenceEditable:=FALSE;
          END ELSE
          IF "Employment Info"="Employment Info"::Others THEN BEGIN
          OthersEditable:=TRUE;
          ContractingEditable:=FALSE;
          EmployerCodeEditable:=FALSE;
          DepartmentEditable:=FALSE;
          TermsofEmploymentEditable:=FALSE;
          OccupationEditable:=FALSE;
          PositionHeldEditable:=FALSE;
          EmploymentDateEditable:=FALSE;
          EmployerAddressEditable:=FALSE
          END ELSE
          IF "Employment Info"="Employment Info"::"Self-Employed" THEN BEGIN
          OccupationEditable:=TRUE;
          EmployerCodeEditable:=FALSE;
          DepartmentEditable:=FALSE;
          TermsofEmploymentEditable:=FALSE;
          ContractingEditable:=FALSE;
          EmployedEditable:=FALSE;
          NatureofBussEditable:=TRUE;
          IndustryEditable:=TRUE;
          BusinessNameEditable:=TRUE;
          PhysicalBussLocationEditable:=TRUE;
          YearOfCommenceEditable:=TRUE;
          PositionHeldEditable:=FALSE;
          EmploymentDateEditable:=FALSE;
          EmployerAddressEditable:=FALSE

        END;
    end;

    trigger OnAfterGetRecord()
    begin
        AsEmployer:=FALSE;
        Asmember:=FALSE;
        AsNonmember:=FALSE;
        Asother:=FALSE;
        Ascase:=FALSE;
        IF "Calling As"="Calling As"::"As Member" THEN BEGIN
          Asmember:=TRUE;
          AsEmployer:=TRUE;
          Ascase:=TRUE;
          END;
          IF "Calling As"="Calling As"::"As Non Member" THEN BEGIN
            AsNonmember:=TRUE;
             Asother:=TRUE;
            END;
            IF "Calling As"="Calling As"::"As Employer" THEN BEGIN
              AsEmployer:=TRUE;
              Asother:=TRUE;
              Ascase:=TRUE;
              END;

        IF "Employment Info"="Employment Info"::Employed THEN BEGIN
          EmployerCodeEditable:=TRUE;
          DepartmentEditable:=TRUE;
          TermsofEmploymentEditable:=TRUE;
          ContractingEditable:=FALSE;
          EmployedEditable:=FALSE;
          OccupationEditable:=FALSE;
          PositionHeldEditable:=TRUE;
          EmploymentDateEditable:=TRUE;
          EmployerAddressEditable:=TRUE;
          NatureofBussEditable:=FALSE;
          IndustryEditable:=FALSE;
          BusinessNameEditable:=FALSE;
          PhysicalBussLocationEditable:=FALSE;
          YearOfCommenceEditable:=FALSE;



          END ELSE
          IF "Employment Info"="Employment Info"::Contracting THEN BEGIN
          ContractingEditable:=TRUE;
          EmployerCodeEditable:=FALSE;
          DepartmentEditable:=FALSE;
          TermsofEmploymentEditable:=FALSE;
          OccupationEditable:=FALSE;
          PositionHeldEditable:=FALSE;
          EmploymentDateEditable:=FALSE;
          EmployerAddressEditable:=FALSE;
          NatureofBussEditable:=FALSE;
          IndustryEditable:=FALSE;
          BusinessNameEditable:=FALSE;
          PhysicalBussLocationEditable:=FALSE;
          YearOfCommenceEditable:=FALSE;
          END ELSE
          IF "Employment Info"="Employment Info"::Others THEN BEGIN
          OthersEditable:=TRUE;
          ContractingEditable:=FALSE;
          EmployerCodeEditable:=FALSE;
          DepartmentEditable:=FALSE;
          TermsofEmploymentEditable:=FALSE;
          OccupationEditable:=FALSE;
          PositionHeldEditable:=FALSE;
          EmploymentDateEditable:=FALSE;
          EmployerAddressEditable:=FALSE
          END ELSE
          IF "Employment Info"="Employment Info"::"Self-Employed" THEN BEGIN
          OccupationEditable:=TRUE;
          EmployerCodeEditable:=FALSE;
          DepartmentEditable:=FALSE;
          TermsofEmploymentEditable:=FALSE;
          ContractingEditable:=FALSE;
          EmployedEditable:=FALSE;
          NatureofBussEditable:=TRUE;
          IndustryEditable:=TRUE;
          BusinessNameEditable:=TRUE;
          PhysicalBussLocationEditable:=TRUE;
          YearOfCommenceEditable:=TRUE;
          PositionHeldEditable:=FALSE;
          EmploymentDateEditable:=FALSE;
          EmployerAddressEditable:=FALSE

        END;
    end;
}
