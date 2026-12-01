page 90002 "Board Member Card"
{
    SourceTable = "Board Of Directors";

    layout
    {
        area(Content)
        {
            group("General Details")
            {
                field(Code; Code)
                {
                }
                field(Title; Title)
                {
                }
                field(Surname; Surname)
                {
                    Caption = 'Name';
                }
                field("Other Names"; "Other Names")
                {
                }
                field(Gender; Gender)
                {
                }
                field("ID/Passport No."; "ID/Passport No.")
                {
                }
                field(Category; Category)
                {
                    Visible = false;
                }
                field(Ethnicity; Ethnicity)
                {
                }
                field("Date of Birth"; "Date of Birth")
                {
                }
                field("Telephone No"; "Telephone No")
                {
                }
                field("Postal Address"; "Postal Address")
                {
                }
                field("County of Residence"; "County of Residence")
                {
                    Caption = 'Country of Residence';
                }
                field(Nationality; Nationality)
                {
                }
                field(Email; Email)
                {
                }
                field("Ex-officio"; "Ex-officio")
                {
                }
                field(Remarks; Remarks)
                {
                }
                field(Status; Status)
                {
                }
            }
            group("Other Details")
            {
                Caption = 'Other Details';
                field("Board Position"; "Board Position")
                {
                }
                field("Nominating Body"; "Nominating Body")
                {
                }
                field("Appointment Category"; "Appointment Category")
                {
                }
                field("Appointing Body"; "Appointing Body")
                {
                }
                field("Gazzette Notice No."; "Gazzette Notice No.")
                {
                }
                field(Position; Position)
                {
                    Visible = false;
                }
                field("Appointment Date"; "Appointment Date")
                {
                }
                field("Term Expiry Date"; "Term Expiry Date")
                {
                }
                field("Area of Expertise"; "Area of Expertise")
                {
                }
                field("Highest Academic Qualification"; "Highest Academic Qualification")
                {
                }
                field(Disability; Disability)
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Category:=Category::Board_Member;
    end;

    trigger OnAfterGetRecord()
    begin
        Category:=Category::Board_Member;
    end;
}
