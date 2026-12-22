using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI;

namespace QuanLySanBong
{
    public partial class ThongKe : Page
    {
        protected string LabelsJson { get; private set; } = "[]";
        protected string ValuesJson { get; private set; } = "[]";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                TaiDuLieuBieuDo();
            }
        }

        private void TaiDuLieuBieuDo()
        {
            List<string> labels = new List<string>();
            List<int> values = new List<int>();

            using (SqlConnection conn = ketnoi.GetConnection())
            using (SqlCommand cmd = new SqlCommand("dbo.usp_THONGKE_TongQuan", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                conn.Open();
                using (SqlDataReader rd = cmd.ExecuteReader())
                {
                    while (rd.Read())
                    {
                        labels.Add(rd["TenSan"].ToString());
                        values.Add(Convert.ToInt32(rd["SoLuotDat"]));
                    }
                }
            }

            LabelsJson = ToJsonStrings(labels);
            ValuesJson = "[" + string.Join(",", values) + "]";
        }

        private static string ToJsonStrings(List<string> items)
        {
            StringBuilder sb = new StringBuilder("[");
            for (int i = 0; i < items.Count; i++)
            {
                if (i > 0) sb.Append(",");
                string escaped = items[i].Replace("\\", "\\\\").Replace("\"", "\\\"");
                sb.Append("\"").Append(escaped).Append("\"");
            }
            sb.Append("]");
            return sb.ToString();
        }
    }
}