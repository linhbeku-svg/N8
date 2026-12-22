using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;

namespace QuanLySanBong
{
    public partial class SanBong : Page
    {
        private static readonly string[] DinhDangChoPhep = { ".jpg", ".jpeg", ".png", ".webp" };
        private const string AnhMacDinh = "~/Images/SanBong/default-pitch.jpg";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                TaiDanhSachSan();
            }
        }

        protected void btnLuuAnh_Click(object sender, EventArgs e)
        {
            int maSan;
            if (!int.TryParse(ddlSanBong.SelectedValue, out maSan))
            {
                HienThongBao("Vui lòng chọn sân hợp lệ.");
                return;
            }

            if (!fuHinhAnh.HasFile)
            {
                HienThongBao("Vui lòng chọn file ảnh trước khi lưu.");
                return;
            }

            string ext = Path.GetExtension(fuHinhAnh.FileName).ToLowerInvariant();
            if (Array.IndexOf(DinhDangChoPhep, ext) < 0)
            {
                HienThongBao("Chỉ hỗ trợ ảnh .jpg, .jpeg, .png hoặc .webp.");
                return;
            }

            string thuMucVatLy = Server.MapPath("~/Images/SanBong/");
            Directory.CreateDirectory(thuMucVatLy);

            string tenFileMoi = "san_" + maSan + "_" + DateTime.Now.Ticks + ext;
            string duongDanVatLy = Path.Combine(thuMucVatLy, tenFileMoi);
            fuHinhAnh.SaveAs(duongDanVatLy);

            string duongDanWeb = "~/Images/SanBong/" + tenFileMoi;

            try
            {
                using (SqlConnection conn = ketnoi.GetConnection())
                using (SqlCommand cmd = new SqlCommand("dbo.usp_SANBONG_CapNhatHinhAnh", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@MaSan", SqlDbType.Int).Value = maSan;
                    cmd.Parameters.Add("@HinhAnh", SqlDbType.NVarChar, 255).Value = duongDanWeb;

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }

                HienThongBao("Đã cập nhật ảnh cho sân thành công.");
                TaiDanhSachSan();
                ddlSanBong.SelectedValue = maSan.ToString();
            }
            catch (SqlException ex)
            {
                HienThongBao("Lỗi lưu ảnh vào SQL: " + ex.Message);
            }
        }

        private void TaiDanhSachSan()
        {
            DataTable dt = new DataTable();

            try
            {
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
                        row["HinhAnh"] = AnhMacDinh;
                    }
                }

                ddlSanBong.DataSource = dt;
                ddlSanBong.DataBind();

                gvSanBong.DataSource = dt;
                gvSanBong.DataBind();
            }
            catch (SqlException ex)
            {
                HienThongBao("Lỗi tải danh sách sân: " + ex.Message);
            }
        }

        private void HienThongBao(string noiDung)
        {
            lblThongBao.Text = Server.HtmlEncode(noiDung);
            pnlThongBao.Visible = true;
        }
    }
}