using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace QuanLySanBong
{
    public partial class DatSan : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                TaiSanBong();
            }
        }

        private void TaiSanBong()
        {
            DataTable dt = new DataTable();

            using (SqlConnection conn = ketnoi.GetConnection())
            using (SqlCommand cmd = new SqlCommand("dbo.usp_SANBONG_LayDanhSach", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    da.Fill(dt);
                }
            }

            foreach (DataRow row in dt.Rows)
            {
                string hinh = row["HinhAnh"] as string;
                if (string.IsNullOrWhiteSpace(hinh))
                {
                    row["HinhAnh"] = "~/Images/SanBong/1.jpg";
                }
            }

            rptSanCard.DataSource = dt;
            rptSanCard.DataBind();

            ddlSanChon.DataSource = dt;
            ddlSanChon.DataBind();
        }

        protected void btnXacNhanDat_Click(object sender, EventArgs e)
        {
            // Giữ nguyên logic lưu phiếu đặt sân hiện có của bạn, đọc MaSan từ ddlSanChon.SelectedValue.
        }
    }
}