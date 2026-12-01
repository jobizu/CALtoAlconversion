page 69504 "Opportunity card."
{
    SourceTable = "Lead Management";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; "No.")
                {
                }
                field("First Name"; "First Name")
                {
                }
                field(Surname; Surname)
                {
                }
                field("Middle Name"; "Middle Name")
                {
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
            }
            group(Dates)
            {
                field("Date Filter"; "Date Filter")
                {
                }
                field("Next Action Date"; "Next Action Date")
                {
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
                field("External ID"; "External ID")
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
                field("member no"; "member no")
                {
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
            action("Create Opportunity")
            {
                Promoted = true;
                Image = ChangeTo;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                      IF Type=Type::Person THEN BEGIN
                        ok:=CONFIRM('Create an lead  for '+"First Name"+Surname +'.The inquiry will be given a new lead Number. Continue?');
                      IF ok THEN BEGIN
                          //Create Invest Account
                          IF OppSetup.GET THEN BEGIN
                            OppSetup.TESTFIELD(OppSetup."Customer App Nos");
                             OppNo:=NoSeriesMgt.GetNextNo(OppSetup."Customer App Nos", 0D);
                             IF OppNo<>'' THEN BEGIN
                    /*membApp.INIT;
                        membApp."No.":="No.";
                        //membApp."First member name":="First Name";
                        membApp.Name:=Name;
                        membApp.Address:=Address;
                        membApp."ID No.":="ID No";
                        membApp."Customer Posting Group":='MEMBER';
                        //membApp."Customer Type":=membApp."Customer Type"::Member;
                        membApp.City:=City;
                        membApp."Recruited By":=USERID;
                        membApp."Registration Date":=TODAY;
                        membApp."Mobile Phone No":="Phone No.";
                        membApp.INSERT(TRUE);
                        Converted:=TRUE;
                        MODIFY;*/
                        MESSAGE('opportunity members successfully generated');
                        END;
                        END;
                        END;
                        END;
                        IF Type=Type::Company THEN BEGIN
                      /*employer.INIT;
                      employer.Code:="Company No.";
                      employer.Description:="Company Name";
                      employer."Join Date":=TODAY;
                      employer.INSERT(TRUE);
                      Converted:=TRUE;
                      MODIFY;*/
                      MESSAGE('opportunity organizations successfully generated');
                      END;
                      // LOAN FORM
                end;
            }
        }
    }

    var
        CustCare: Record "General Equiries.";
        CQuery: Record "General Equiries.";
        LeadM: Record "Lead Management";
        entry: Integer;
        vend: Record Vendor;
        CASEM: Record "Cases Management";
        ok: Boolean;
        OppSetup: Record "Crm General Setup.";
        OppNo: Code[10];
        NoSeriesMgt: Codeunit "No. Series";
}
