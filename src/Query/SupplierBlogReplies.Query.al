query 55049 SupplierBlogReplies
{

    elements
    {
        dataitem(BlogVendors_Replies; BlogVendors_Replies)
        {
            column(Entry_Id; "Entry Id")
            {
            }
            column(BlogIdCode; BlogIdCode)
            {
            }
            column(Blog_Reply; "Blog Reply")
            {
            }
            column(Replier_Name; "Replier Name")
            {
            }
            column(Replier_VendorNo; "Replier VendorNo")
            {
            }
            column(Date_Replied; "Date Replied")
            {
            }
            column(Time_Replied; "Time Replied")
            {
            }
            dataitem(Blog_Vendors; Blog_Vendors)
            {
                DataItemLink = Blog_Id = BlogVendors_Replies.BlogIdCode;
                column(Blog_Title; "Blog Title")
                {
                }
                column(Blog_Body; "Blog Body")
                {
                }
            }
        }
    }
}
