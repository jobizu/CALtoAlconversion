page 65017 "Research Output Register Card"
{
    SourceTable = "Research Output Register";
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
                field("Document Date"; "Document Date")
                {
                }
                field("Created By"; "Created By")
                {
                    Editable = false;
                }
                field("Research Project Id"; "Research Project Id")
                {
                }
                field("Research Program Id"; "Research Program Id")
                {
                    Editable = false;
                }
                field("Principle Investigator"; "Principle Investigator")
                {
                    Editable = false;
                }
                field("Research Output Category"; "Research Output Category")
                {
                }
                field("Research Output SubCategory"; "Research Output SubCategory")
                {
                }
                field("Research Output Title"; "Research Output Title")
                {
                }
                field(Abstract; Abstract)
                {
                }
                group("Comments Info")
                {
                    Caption = 'Comments Info';
                    field(Comments; WorkDescription)
                    {
                        Caption = 'Comments';
                        MultiLine = true;

                        trigger OnValidate()
                        begin
                            SetWorkDescription(WorkDescription);
                        end;
                    }
                }
                field("Publication Status"; "Publication Status")
                {
                }
                field("Visibilty Category"; "Visibilty Category")
                {
                }
                field("Approval Status"; "Approval Status")
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action18)
            {
                action(Authors)
                {
                    RunObject = page "Research Authorship List";
                    RunPageLink = "Research Output Id" = field(No);
                    Image = User;
                    PromotedCategory = Process;
                }
                action("Collaborations/Affiliations")
                {
                    RunObject = page "Research Collaboration List";
                    RunPageLink = "Research Output ID" = field(No);
                    Image = ContactPerson;
                    PromotedCategory = Process;
                }
                action("Events && Activities")
                {
                    RunObject = page "Research Activities List";
                    RunPageLink = "Research Output ID" = field(No);
                    Image = Event;
                    PromotedCategory = Process;
                }
            }
        }
    }

    var
        WorkDescription: Text;

    trigger OnAfterGetRecord()
    begin
        WorkDescription := GetWorkDescription;
    end;
}
