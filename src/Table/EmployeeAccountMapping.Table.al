table 69050 "Employee Account Mapping"
{

    fields
    {
        field(1; "Employee No."; Code[20])
        {
            TableRelation = Employee;
        }
        field(2; "Loan Type"; Code[20])
        {
            TableRelation = "Loan Product Type";
        }
        field(3; "Customer A/c"; Code[20])
        {
            TableRelation = Customer;
        }
    }
    keys
    {
        key(Key1; "Employee No.")
        {
            Clustered = true;
        }
    }
}
