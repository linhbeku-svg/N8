<%@ Page Title="Thống kê" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ThongKe.aspx.cs" Inherits="QuanLySanBong.ThongKe" %>

<asp:Content ID="TitleC" ContentPlaceHolderID="TitleContent" runat="server">Thống kê hệ thống</asp:Content>

<asp:Content ID="MainC" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dash-header mb-4">
        <h1 class="h5 fw-bold mb-0 text-primary">THỐNG KÊ ĐẶT SÂN &amp; DOANH THU</h1>
        <div class="small text-secondary">Biểu đồ trực quan theo từng sân bóng.</div>
    </div>

    <div class="row g-3">
        <div class="col-lg-7">
            <div class="surface-card h-100">
                <div class="fw-bold mb-3">Số lượt đặt theo sân</div>
                <canvas id="chartLuotDat" height="140"></canvas>
            </div>
        </div>
        <div class="col-lg-5">
            <div class="surface-card h-100">
                <div class="fw-bold mb-3">Tỷ trọng sử dụng sân</div>
                <canvas id="chartTyTrong" height="140"></canvas>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.3/dist/chart.umd.min.js"></script>
    <script>
        (function () {
            var labels = <%= LabelsJson %>;
            var values = <%= ValuesJson %>;

            new Chart(document.getElementById('chartLuotDat'), {
                type: 'bar',
                data: {
                    labels: labels,
                    datasets: [{
                        label: 'Lượt đặt',
                        data: values,
                        backgroundColor: ['#0d6efd', '#16a34a', '#eab308', '#0ea5e9'],
                        borderRadius: 8
                    }]
                },
                options: {
                    responsive: true,
                    plugins: { legend: { display: false } },
                    scales: { y: { beginAtZero: true, ticks: { precision: 0 } } }
                }
            });

            new Chart(document.getElementById('chartTyTrong'), {
                type: 'doughnut',
                data: {
                    labels: labels,
                    datasets: [{
                        data: values,
                        backgroundColor: ['#0d6efd', '#16a34a', '#eab308', '#0ea5e9']
                    }]
                },
                options: { responsive: true }
            });
        })();
    </script>
</asp:Content>