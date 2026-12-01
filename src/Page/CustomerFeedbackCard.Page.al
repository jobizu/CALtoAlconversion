page 56201 "Customer Feedback Card"
{
    Caption = 'Customer Feedback';
    SourceTable = "Customer FeedbackS";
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
                field("Feedback Date"; "Feedback Date")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Date created"; "Date created")
                {
                }
                field("Time created"; "Time created")
                {
                }
                field(Gender; Gender)
                {
                }
                field(Age; Age)
                {
                }
                field(Organization; Organization)
                {
                }
                field(Email; Email)
                {
                }
                field("Phone No"; "Phone No")
                {
                }
                field(Reception; Reception)
                {
                }
                field("Prompt Services"; "Prompt Services")
                {
                }
                field("Reception Facilities"; "Reception Facilities")
                {
                }
                field(Professionalism; Professionalism)
                {
                }
                field("General Presentation"; "General Presentation")
                {
                }
                field(Efficiency; Efficiency)
                {
                }
                field(Quality; Quality)
                {
                }
                field(Knowledge; Knowledge)
                {
                }
                field("Recommendation Likelihood"; "Recommendation Likelihood")
                {
                }
                field("Services Sought"; "Services Sought")
                {
                }
                field("Any Problems"; "Any Problems")
                {
                }
                field("Overall satisfaction"; "Overall satisfaction")
                {
                }
                field(Comments; Comments)
                {
                    MultiLine = true;
                }
                field(Improvement; Improvement)
                {
                    MultiLine = true;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control12; Notes)
            {
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action(Action30)
            {
                Ellipsis = true;
                Caption = '&Print';
                Promoted = true;
                Image = Print;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    //DocPrint.PrintPurchHeader(Rec);


                    SETRANGE(No,No);
                    REPORT.RUN(56200,TRUE,TRUE,Rec)
                end;
            }
        }
    }
}
