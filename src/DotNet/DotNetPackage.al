dotnet
{
    assembly("Microsoft.VisualBasic")
    {
        type("Microsoft.VisualBasic.Interaction"; "Microsoft.VisualBasic.Interaction")
        {
        }
    }
    assembly("System.Data")
    {
        type("System.Data.SqlClient.SqlCommand"; "System.Data.SqlClient.SqlCommand")
        {
        }
        type("System.Data.SqlClient.SqlConnection"; "System.Data.SqlClient.SqlConnection")
        {
        }
        type("System.Data.SqlClient.SqlDataReader"; "System.Data.SqlClient.SqlDataReader")
        {
        }
    }
    assembly("System.Xml")
    {
        type("System.Xml.XmlTextWriter"; "System.Xml.XmlTextWriter")
        {
        }
    }
    assembly(mscorlib)
    {
        type("System.Char"; "System.Char")
        {
        }
        type("System.Convert"; "System.Convert")
        {
        }
        type("System.IO.BinaryReader"; "System.IO.BinaryReader")
        {
        }
        type("System.IO.BinaryWriter"; "System.IO.BinaryWriter")
        {
        }
        type("System.IO.File"; "System.IO.File")
        {
        }
        type("System.IO.FileAccess"; "System.IO.FileAccess")
        {
        }
        type("System.IO.FileInfo"; "System.IO.FileInfo")
        {
        }
        type("System.IO.FileMode"; "System.IO.FileMode")
        {
        }
        type("System.IO.FileStream"; "System.IO.FileStream")
        {
        }
        type("System.IO.MemoryStream"; "System.IO.MemoryStream")
        {
        }
        type("System.IO.Path"; "System.IO.Path")
        {
        }
        type("System.Text.Encoding"; "System.Text.Encoding")
        {
        }
    }
}
