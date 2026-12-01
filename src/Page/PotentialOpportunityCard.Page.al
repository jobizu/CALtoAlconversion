page 69513 "Potential Opportunity Card"
{
    Editable = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = true;
    SourceTable = "Lead Management";
    SourceTableView = where(status = filter(Opportunity));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; "No.")
                {
                    Editable = false;
                }
                field("First Name"; "First Name")
                {
                    Editable = false;
                }
                field(Surname; Surname)
                {
                    Editable = false;
                }
                field("Middle Name"; "Middle Name")
                {
                    Editable = false;
                }
                field(Name; Name)
                {
                }
                field(Address; Address)
                {
                }
                field(City; City)
                {
                }
                field("Phone No."; "Phone No.")
                {
                }
                field("Lead Status"; "Lead Status")
                {
                    Editable = false;
                }
            }
            group(Control22)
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
            group(Control5)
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
            group(Dates)
            {
                field("Date Filter"; "Date Filter")
                {
                }
                field("Next Action Date"; "Next Action Date")
                {
                    Caption = 'Next Action Date';
                }
                field("Last Date Attempted"; "Last Date Attempted")
                {
                }
                field("Date of Last Interaction"; "Date of Last Interaction")
                {
                }
            }
            group("Opportunity details")
            {
                field(Type; Type)
                {
                }
                field("Lost Reasons"; "Lost Reasons")
                {
                }
                field("Company No."; "Company No.")
                {
                }
                field("Company Name"; "Company Name")
                {
                }
                field("Job Title"; "Job Title")
                {
                }
                field("ID No"; "ID No")
                {
                }
                field("Duration (Min.)"; "Duration (Min.)")
                {
                }
                field("No. of Opportunities"; "No. of Opportunities")
                {
                }
                field(status; status)
                {
                }
                field("Lead Type"; "Lead Type")
                {
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Create Opportunity")
            {
                Promoted = true;
                Image = ChangeTo;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    IF Type=Type::Person THEN BEGIN
                      /*MembApp.INIT;
                      MembApp."No.":="No.";
                      MembApp."First Name":="First Name";
                      MembApp."Middle Name":="Middle Name";
                      MembApp."Last Name":=Surname;
                      MembApp.Name:="First Name"+' '+"Middle Name"+' '+Surname;
                      MembApp.Address:=Address;
                      MembApp."ID No.":="ID No";
                      MembApp."Customer Posting Group":='MEMBER';
                      MembApp."Customer Type":=MembApp."Customer Type"::Member;
                      MembApp.City:=City;
                      MembApp."Recruited By":=USERID;
                      MembApp."Registration Date":=TODAY;
                      MembApp."Employment Info":="Employment Info";
                      MembApp."Employer Code":="Employer Code";
                      MembApp."Employer Name":="Employer Name";
                      MembApp."Nature Of Business":="Nature Of Business";
                      MembApp."Business Name":="Business Name";
                      MembApp."Physical Business Location":="Physical Business Location";
                      MembApp."Terms of Employment":="Terms of Employment";
                      MembApp."Referee Member No":="Referee Member No";
                      MembApp."Referee Name":="Referee Name";
                      MembApp."Referee Mobile Phone No":="Referee Mobile Phone No";
                      MembApp."Referee ID No":="Referee ID No";
                      MembApp.INSERT(TRUE);
                      Converted:=TRUE;

                       MODIFY;*/
                      MESSAGE('Opportunity Customer Successfully Generated');

                      END;
                      IF Type=Type::Company THEN BEGIN
                        /*Employer.INIT;
                        Employer.Code:="Company No.";
                        Employer.Description:="Company Name";
                        Employer."Join Date":=TODAY;
                        Employer.INSERT(TRUE);
                        Converted:=TRUE;
                        MODIFY;*/
                        MESSAGE('Opportunity Organizations Successfully Generated');
                    END;
                    // LOAN FORM
                end;
            }
            action("Meetings Schedule")
            {
                RunObject = page "Meetings Schedule";
                RunPageLink = "Lead No" = field("No.");
                Promoted = true;
                Image = FORM;
                PromotedCategory = Process;
            }
        }
    }

    var
        CustCare: Record "General Equiries.";
        CQuery: Record "General Equiries.";
        LeadM: Record "Lead Management";
        Entry: Integer;
        Vend: Record Vendor;
        CASEM: Record "Cases Management";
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
