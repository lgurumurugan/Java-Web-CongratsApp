<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Java App Dashboard - v3.0</title>
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        body {
            display: flex;
            min-height: 100vh;
            background-color: #f0f2f5;
            color: #333;
        }
        /* Sidebar */
        .sidebar {
            width: 240px;
            background-color: #1e293b;
            color: #fff;
            display: flex;
            flex-direction: column;
            padding: 20px;
        }
        .brand {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 30px;
            padding-bottom: 15px;
            border-bottom: 1px solid #334155;
        }
        .brand img {
            width: 40px;
            height: 40px;
            border-radius: 8px;
            object-fit: cover;
        }
        .brand span {
            font-weight: bold;
            font-size: 18px;
        }
        .nav-links a {
            display: block;
            color: #cbd5e1;
            text-decoration: none;
            padding: 12px 15px;
            border-radius: 6px;
            margin-bottom: 8px;
            transition: background 0.2s;
        }
        .nav-links a:hover, .nav-links a.active {
            background-color: #334155;
            color: #fff;
        }

        /* Main Content */
        .main-content {
            flex: 1;
            padding: 30px;
        }
        .header-banner {
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            color: white;
            padding: 25px 30px;
            border-radius: 12px;
            margin-bottom: 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }
        .header-banner h1 {
            font-size: 22px;
            margin-bottom: 6px;
        }
        .header-banner p {
            font-size: 14px;
            opacity: 0.9;
        }
        .badge {
            background-color: #22c55e;
            color: white;
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: bold;
        }

        /* Metrics Grid */
        .metrics-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        .metric-card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
        }
        .metric-card h3 {
            font-size: 14px;
            color: #64748b;
            margin-bottom: 10px;
        }
        .metric-card .value {
            font-size: 24px;
            font-weight: bold;
            color: #0f172a;
        }

        /* Activity Table */
        .table-container {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
        }
        .table-container h2 {
            font-size: 18px;
            margin-bottom: 15px;
            color: #0f172a;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            text-align: left;
            padding: 12px;
            border-bottom: 1px solid #e2e8f0;
            font-size: 14px;
        }
        th {
            color: #64748b;
            font-weight: 600;
        }
        .status-pill {
            background: #dcfce7;
            color: #166534;
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: bold;
        }

        /* Responsive */
        @media (max-width: 768px) {
            body {
                flex-direction: column;
            }
            .sidebar {
                width: 100%;
            }
            .header-banner {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }
        }
    </style>
</head>
<body>

    <!-- Sidebar -->
    <aside class="sidebar">
        <div class="brand">
            <img src="image/image.jpg" alt="Logo">
            <span>JavaPortal</span>
        </div>
        <nav class="nav-links">
            <a href="#" class="active">Dashboard</a>
            <a href="#">Deployments</a>
            <a href="#">Server Logs</a>
            <a href="#">API Health</a>
            <a href="#">Settings</a>
        </nav>
    </aside>

    <!-- Main Dashboard Area -->
    <main class="main-content">
        
        <!-- Welcome Banner -->
        <div class="header-banner">
            <div>
                <h1>Congratulations! Java Application Deployed</h1>
                <p>Your build is live and running smoothly on the production server.</p>
            </div>
            <span class="badge">● Version 3.0 Active</span>
        </div>

        <!-- Key Metrics -->
        <div class="metrics-grid">
            <div class="metric-card">
                <h3>Current Version</h3>
                <div class="value">v3.0.0</div>
            </div>
            <div class="metric-card">
                <h3>JVM Status</h3>
                <div class="value" style="color: #16a34a;">Healthy</div>
            </div>
            <div class="metric-card">
                <h3>Uptime</h3>
                <div class="value">99.98%</div>
            </div>
            <div class="metric-card">
                <h3>Memory Usage</h3>
                <div class="value">412 MB / 2 GB</div>
            </div>
        </div>

        <!-- Deployment History -->
        <div class="table-container">
            <h2>Recent Deployment History</h2>
            <table>
                <thead>
                    <tr>
                        <th>Version</th>
                        <th>Environment</th>
                        <th>Deployed By</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td><strong>v3.0.0</strong></td>
                        <td>Production</td>
                        <td>CI/CD Pipeline</td>
                        <td><span class="status-pill">Success</span></td>
                    </tr>
                    <tr>
                        <td>v2.1.4</td>
                        <td>Production</td>
                        <td>Admin</td>
                        <td><span class="status-pill">Archived</span></td>
                    </tr>
                    <tr>
                        <td>v2.1.0</td>
                        <td>Staging</td>
                        <td>CI/CD Pipeline</td>
                        <td><span class="status-pill">Archived</span></td>
                    </tr>
                </tbody>
            </table>
        </div>

    </main>

</body>
</html>

