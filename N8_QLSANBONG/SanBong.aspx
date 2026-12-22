<%@ Page Title="Quản lý sân bóng" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SanBong.aspx.cs" Inherits="QuanLySanBong.SanBong" %>

<asp:Content ID="TitleC" ContentPlaceHolderID="TitleContent" runat="server">Quản lý sân bóng</asp:Content>

<asp:Content ID="MainC" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dash-header d-flex flex-wrap align-items-center justify-content-between gap-3 mb-4">
        <div>
            <h1 class="h5 fw-bold mb-0 text-primary">QUẢN LÝ SÂN BÓNG</h1>
            <div class="small text-secondary">Cập nhật ảnh đại diện và xem danh sách sân trên hệ thống.</div>
        </div>
        <a href="Default.aspx" class="btn btn-outline-secondary btn-sm rounded-3">
            <i class="fa-solid fa-arrow-left me-1"></i> Trang chủ
        </a>
    </div>

    <asp:Panel ID="pnlThongBao" runat="server" Visible="false" CssClass="alert alert-info py-2 small rounded-3 mb-3">
        <asp:Label ID="lblThongBao" runat="server" />
    </asp:Panel>

    <div class="surface-card mb-4">
        <div class="fw-bold mb-3"><i class="fa-solid fa-image text-success me-2"></i>CẬP NHẬT ẢNH SÂN</div>
        <div class="row g-3 align-items-end">
            <div class="col-md-4">
                <label class="form-label fw-semibold small">Chọn sân</label>
                <asp:DropDownList ID="ddlSanBong" runat="server" CssClass="form-select" DataTextField="TenSan" DataValueField="MaSan" />
            </div>
            <div class="col-md-5">
                <label class="form-label fw-semibold small">File ảnh (.jpg, .jpeg, .png, .webp)</label>
                <asp:FileUpload ID="fuHinhAnh" runat="server" CssClass="form-control" accept=".jpg,.jpeg,.png,.webp" />
            </div>
            <div class="col-md-3">
                <asp:Button ID="btnLuuAnh" runat="server" Text="Lưu ảnh sân" CssClass="btn btn-success w-100 fw-semibold rounded-3" OnClick="btnLuuAnh_Click" />
            </div>
        </div>
    </div>

    <div class="surface-card">
        <div class="fw-bold mb-3"><i class="fa-solid fa-futbol text-primary me-2"></i>DANH SÁCH SÂN BÓNG</div>
        <div class="table-responsive">
            <asp:GridView ID="gvSanBong" runat="server" AutoGenerateColumns="False" DataKeyNames="MaSan"
                CssClass="table table-hover align-middle mb-0" GridLines="None">
                <Columns>
                    <asp:BoundField DataField="MaSan" HeaderText="Mã sân" ItemStyle-Width="90px" ItemStyle-CssClass="text-center fw-semibold" HeaderStyle-CssClass="text-center" />
                    <asp:TemplateField HeaderText="Ảnh sân" ItemStyle-Width="130px" ItemStyle-CssClass="text-center" HeaderStyle-CssClass="text-center">
                        <ItemTemplate>
                            <img src='<%# ResolveUrl(string.IsNullOrWhiteSpace(Eval("HinhAnh") as string) ? "~/Images/SanBong/default-pitch.jpg" : Eval("HinhAnh").ToString()) %>'
                                 alt='<%# Eval("TenSan") %>'
                                 style="width:104px;height:66px;object-fit:cover;border-radius:10px;border:1px solid #e2e8f0;" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="TenSan" HeaderText="Tên sân" ItemStyle-CssClass="fw-semibold" />
                    <asp:TemplateField HeaderText="Đường dẫn" ItemStyle-CssClass="text-secondary small">
                        <ItemTemplate>
                            <%# Eval("HinhAnh") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>