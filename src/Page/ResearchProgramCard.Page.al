page 65009 "Research Program Card"
{
    SourceTable = "Research Program";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(Code; Code)
                {
                }
                field(Name; Name)
                {
                }
                field(Address; Address)
                {
                }
                field("Address 2"; "Address 2")
                {
                }
                field(City; City)
                {
                }
                field("Post Code"; "Post Code")
                {
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                }
                group("Program Overview Info")
                {
                    Caption = 'Program Overview Info';
                    field("Program Overview"; WorkDescription)
                    {
                        Caption = 'Program Overview';
                        MultiLine = true;

                        trigger OnValidate()
                        begin
                            SetWorkDescription(WorkDescription);
                        end;
                    }
                }
                field("Program Director"; "Program Director")
                {
                }
                field("Program Director Name"; "Program Director Name")
                {
                    Editable = false;
                }
                field(Blocked; Blocked)
                {
                }
                field(Contact; Contact)
                {
                }
            }
            group(Communication)
            {
                field("Phone No."; "Phone No.")
                {
                }
                field("Fax No."; "Fax No.")
                {
                }
                field("E-Mail"; "E-Mail")
                {
                }
                field("Home Page"; "Home Page")
                {
                }
            }
        }
        area(FactBoxes)
        {
            part(Control30; "Research Program Factbox")
            {
                SubPageLink = Code = field(Code);
            }
            systempart(Control29; Links)
            {
                Visible = false;
            }
            systempart(Control28; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action21)
            {
                Caption = '&Resp. Ctr.';
                Image = Dimensions;
                action("Copy Company Address")
                {
                    Promoted = true;
                    Image = Copy;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        IF Code='' THEN
                          ERROR(Text0001,Code);
                          CompInfo.GET();
                           Address:=CompInfo.Address;
                           "Address 2":=CompInfo."Address 2";
                           "Post Code":=CompInfo."Post Code";
                           City:=CompInfo.City;
                           "Country/Region Code":=CompInfo."Country/Region Code";
                           MODIFY;

                         MESSAGE(Text0002);
                    end;
                }
                action("Grants Profile")
                {
                    RunObject = page "Grant Funding Application List";
                    RunPageLink = "Primary Research Program ID" = field(Code);
                    Promoted = true;
                    Image = Grid;
                    PromotedCategory = Category4;
                }
                action("Project Profile")
                {
                    RunObject = page "Job List";
                    RunPageLink = "Research Program" = field(Code);
                    Promoted = true;
                    Image = Job;
                    PromotedCategory = Category4;
                }
                action("Project Areas")
                {
                    RunObject = page "Research Project Area List";
                    RunPageLink = "Research Program ID" = field(Code);
                    Promoted = true;
                    Image = Allocations;
                    PromotedCategory = Process;
                }
                action(Statistics)
                {
                    RunObject = page "Research Program Statistics";
                    Promoted = true;
                    Image = Statistics;
                    PromotedCategory = Category4;
                }
                action("Research Centers")
                {
                    RunObject = page "Research Center Programs List";
                    Caption = 'Research Centers';
                    RunPageLink = "Program Code" = field(Code);
                    Promoted = true;
                    Image = Allocations;
                    PromotedCategory = Process;
                }
            }
        }
    }

    var
        Text0001: Label 'Research Code %1 should not be blank';
        Text0002: Label 'Details updated successfully';
        CompInfo: Record "Company Information";
        WorkDescription: Text;

    trigger OnAfterGetRecord()
    begin
        WorkDescription := GetWorkDescription;
    end;
}
