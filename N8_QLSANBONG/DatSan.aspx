<%@ Page Title="Đặt sân" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DatSan.aspx.cs" Inherits="QuanLySanBong.DatSan" %>

<asp:Content ID="TitleC" ContentPlaceHolderID="TitleContent" runat="server">Đặt sân bóng</asp:Content>

<asp:Content ID="MainC" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dash-header d-flex flex-wrap align-items-center justify-content-between gap-3 mb-4">
        <div>
            <h1 class="h5 fw-bold mb-0 text-primary">ĐẶT SÂN BÓNG</h1>
            <div class="small text-secondary">Chọn mặt sân trực quan trước khi tạo phiếu đặt.</div>
        </div>
        <a href="SanBong.aspx" class="btn btn-outline-primary btn-sm rounded-3">
            <i class="fa-solid fa-image me-1"></i> Quản lý ảnh sân
        </a>
    </div>

    <asp:Repeater ID="rptSanCard" runat="server">
        <HeaderTemplate><div class="row g-3 mb-4"></HeaderTemplate>
        <ItemTemplate>
            <div class="col-md-3 col-sm-6">
                <div class="card border-0 shadow-sm rounded-4 overflow-hidden h-100">
                    <img src='<%# ResolveUrl(Eval("HinhAnh").ToString()) %>'
                         alt='<%# Eval("TenSan") %>'
                         onerror="this.onerror=null;this.src='<%= ResolveUrl("~/Images/SanBong/1.jpg") %>';"
                         class="w-100"
                         style="height:160px;object-fit:cover;border-bottom:1px solid #e2e8f0;" />
                    <div class="p-3 d-flex flex-column justify-content-between flex-grow-1">
                        <div>
                            <div class="fw-bold text-dark"><%# Eval("TenSan") %></div>
                            <div class="small text-secondary mt-1">Mã sân: #<%# Eval("MaSan") %> • Sẵn sàng nhận lịch</div>
                        </div>
                        <button type="button"
                                class="btn btn-success btn-sm rounded-3 mt-3 w-100 fw-semibold"
                                onclick="chonSan('<%= ddlSanChon.ClientID %>', '<%# Eval("MaSan") %>');">
                            Chọn sân này
                        </button>
                    </div>
                </div>
            </div>
        </ItemTemplate>
        <FooterTemplate></div></FooterTemplate>
    </asp:Repeater>

    <div class="surface-card">
        <div class="fw-bold mb-3"><i class="fa-solid fa-calendar-plus text-success me-2"></i>THÔNG TIN PHIẾU ĐẶT</div>
        <div class="row g-3">
            <div class="col-md-4">
                <label class="form-label small fw-semibold">Sân đã chọn</label>
                <asp:DropDownList ID="ddlSanChon" runat="server" CssClass="form-select" DataTextField="TenSan" DataValueField="MaSan" />
            </div>
            <div class="col-md-4">
                <label class="form-label small fw-semibold">Tên khách hàng</label>
                <asp:TextBox ID="txtKhachHang" runat="server" CssClass="form-control" placeholder="Nhập tên khách hàng" />
            </div>
            <div class="col-md-4 d-flex align-items-end">
                <asp:Button ID="btnXacNhanDat" runat="server" Text="Xác nhận đặt sân" CssClass="btn btn-primary w-100 fw-semibold rounded-3" OnClick="btnXacNhanDat_Click" />
            </div>
        </div>
    </div>

    <script>
        function chonSan(ddlId, maSan) {
            var ddl = document.getElementById(ddlId);
            if (!ddl) return;
            ddl.value = maSan;
            ddl.dispatchEvent(new Event('change'));
            ddl.scrollIntoView({ behavior: 'smooth', block: 'center' });
        }
    </script>
</asp:Content>