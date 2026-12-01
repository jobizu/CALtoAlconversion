report 56237 "Internal Memo"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Memo; "Internal Memos")
        {
            column(From_Memo; Memo.From)
            {
            }
            column(ToCEO_Memo; Memo."To CEO")
            {
            }
            column(Through_Memo; Memo.Through)
            {
            }
            column(Date_Memo; FORMAT(Date,0,4))
            {
            }
            column(RE_Memo; Memo.RE)
            {
            }
            column(Title_Memo; Memo.Title)
            {
            }
            column(Paragraph1_Memo; Memo."Paragraph 1")
            {
            }
            column(Paragraph2_Memo; Memo."Paragraph 2")
            {
            }
            column(CEOComments_Memo; Memo."CEO Comments")
            {
            }
            column(logo; CompanyInfo.Picture)
            {
            }
            column(PreparedByDate; FORMAT("Prepared By Date",0,4))
            {
            }
            column(ApprovedByDate; FORMAT("Approved By Date",0,4))
            {
            }
            column(CEOApprovalDate; FORMAT("CEO Approval Date",0,4))
            {
            }
            dataitem("Memo Lines"; "Memo Lines")
            {
                DataItemLink = Code = field(Code);
                column(Code_MemoLines; "Memo Lines".Code)
                {
                }
                column(LineNo_MemoLines; "Memo Lines"."Line No.")
                {
                }
                column(Description_MemoLines; "Memo Lines".Description)
                {
                }
                column(Quantity_MemoLines; "Memo Lines".Quantity)
                {
                }
                column(Rate_MemoLines; "Memo Lines".Rate)
                {
                }
                column(Totalamount_MemoLines; "Memo Lines"."Total amount")
                {
                }
                column(Vote_MemoLines; "Memo Lines".Vote)
                {
                }
                column(Budget_MemoLines; "Memo Lines".Budget)
                {
                }
                column(Balance_MemoLines; "Memo Lines".Balance)
                {
                }
                column(Commitment_MemoLines; "Memo Lines".Commitment)
                {
                }
                column(VoteName_MemoLines; "Memo Lines"."Vote Name")
                {
                }
                column(BalanceAfterCommitment_MemoLines; "Memo Lines"."Balance After Commitment")
                {
                }
                column(Expenses_MemoLines; "Memo Lines".Expenses)
                {
                }
            }

            trigger OnPreDataItem()
            begin
                IF CompanyInfo.GET() THEN
                CompanyInfo.CALCFIELDS(CompanyInfo.Picture);
            end;

            trigger OnAfterGetRecord()
            begin
                Employee.RESET;
                Employee.SETRANGE(Employee."User ID",Memo."Employee UserID");
                IF Employee.FIND('-') THEN
                BEGIN
                  Employee.GET(Employee."No.");
                  //Employee.CALCFIELDS(Employee.Signature);
                END;

                EmployeeUser.RESET;
                EmployeeUser.SETRANGE(EmployeeUser."User ID",Memo."Approved By");
                IF EmployeeUser.FIND('-') THEN
                BEGIN
                  EmployeeUser.GET(EmployeeUser."No.");
                  //EmployeeUser.CALCFIELDS(EmployeeUser.Signature);
                END;

                EmployeeCEO.RESET;
                EmployeeCEO.SETRANGE(EmployeeCEO."User ID",Memo."CEO Approval");
                IF EmployeeCEO.FIND('-') THEN
                BEGIN
                  EmployeeCEO.GET(EmployeeCEO."No.");
                  //EmployeeCEO.CALCFIELDS(EmployeeCEO.Signature);
                END;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/InternalMemo.rdlc';
        }
    }

    var
        Employee: Record Employee;
        EmployeeUser: Record Employee;
        EmployeeCEO: Record Employee;
        CompanyInfo: Record "Company Information";
}
