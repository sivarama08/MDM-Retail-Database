<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="description" content="MDM Retail Chain Database Management System: a MySQL relational database project.">
  <title>MDM | Retail Chain Database Management System</title>
  <style>
    :root {
      --bg: #f4f7fb; --surface: #ffffff; --ink: #172033; --muted: #627087;
      --line: #e3e9f2; --accent: #3157d5; --accent-soft: #edf1ff;
      --green: #16794b; --shadow: 0 12px 32px rgba(24, 39, 75, .07);
    }
    * { box-sizing: border-box; }
    html { scroll-behavior: smooth; }
    body { margin: 0; background: var(--bg); color: var(--ink); font: 15px/1.65 Inter, ui-sans-serif, system-ui, -apple-system, "Segoe UI", sans-serif; }
    a { color: var(--accent); text-decoration: none; }
    a:hover { text-decoration: underline; }
    .topbar { position: sticky; top: 0; z-index: 10; background: rgba(255,255,255,.92); backdrop-filter: blur(12px); border-bottom: 1px solid var(--line); }
    .nav { max-width: 1120px; margin: auto; padding: 13px 22px; display: flex; align-items: center; justify-content: space-between; gap: 20px; }
    .brand { font-weight: 800; letter-spacing: .04em; }
    .brand span { color: var(--accent); }
    .navlinks { display: flex; flex-wrap: wrap; gap: 17px; font-size: 13px; font-weight: 650; }
    .navlinks a { color: var(--muted); }
    .wrap { max-width: 1120px; margin: 34px auto 70px; padding: 0 22px; }
    .hero { padding: 48px; border-radius: 24px; color: white; background: linear-gradient(125deg, #14234a, #2549a8 65%, #4771e8); box-shadow: var(--shadow); position: relative; overflow: hidden; }
    .hero:after { content: ""; position: absolute; width: 290px; height: 290px; border: 1px solid rgba(255,255,255,.17); border-radius: 50%; right: -75px; top: -120px; box-shadow: 0 0 0 38px rgba(255,255,255,.04), 0 0 0 78px rgba(255,255,255,.03); }
    .eyebrow { text-transform: uppercase; letter-spacing: .16em; font-size: 11px; font-weight: 800; opacity: .8; }
    h1 { max-width: 720px; margin: 12px 0; font-size: clamp(30px, 5vw, 48px); line-height: 1.12; letter-spacing: -.035em; }
    .hero p { max-width: 700px; color: rgba(255,255,255,.82); font-size: 16px; }
    .pills { display: flex; flex-wrap: wrap; gap: 9px; margin-top: 24px; }
    .pill { border: 1px solid rgba(255,255,255,.25); background: rgba(255,255,255,.1); padding: 6px 11px; border-radius: 999px; font-size: 12px; }
    .layout { display: grid; grid-template-columns: 245px minmax(0,1fr); gap: 24px; margin-top: 26px; align-items: start; }
    aside { position: sticky; top: 76px; background: var(--surface); border: 1px solid var(--line); border-radius: 16px; padding: 18px; box-shadow: var(--shadow); }
    aside strong { display: block; margin-bottom: 10px; }
    aside a { display: block; padding: 7px 9px; color: var(--muted); border-radius: 8px; font-size: 13px; }
    aside a:hover { background: var(--accent-soft); color: var(--accent); text-decoration: none; }
    main { min-width: 0; }
    section { scroll-margin-top: 90px; background: var(--surface); border: 1px solid var(--line); border-radius: 16px; padding: 25px; margin-bottom: 18px; box-shadow: var(--shadow); }
    h2 { margin: 0 0 12px; font-size: 21px; letter-spacing: -.02em; }
    h3 { margin: 18px 0 7px; font-size: 15px; }
    .muted { color: var(--muted); }
    .stats { display: grid; grid-template-columns: repeat(3,1fr); gap: 12px; margin-top: 20px; }
    .stat { background: rgba(255,255,255,.1); border: 1px solid rgba(255,255,255,.18); padding: 13px 15px; border-radius: 12px; }
    .stat b { display: block; font-size: 23px; line-height: 1.2; }
    .stat span { font-size: 11px; opacity: .8; }
    .table-wrap { overflow-x: auto; }
    table { border-collapse: collapse; width: 100%; min-width: 520px; }
    th, td { padding: 11px 12px; text-align: left; border-bottom: 1px solid var(--line); vertical-align: top; }
    th { background: #f7f9fd; color: #46536a; font-size: 12px; text-transform: uppercase; letter-spacing: .05em; }
    td { font-size: 13px; }
    code, pre { font-family: ui-monospace, SFMono-Regular, Consolas, monospace; }
    code { background: #f0f3f8; padding: 2px 5px; border-radius: 5px; font-size: .9em; }
    pre { background: #111b2e; color: #e7edff; padding: 16px; border-radius: 12px; overflow-x: auto; font-size: 12px; line-height: 1.6; }
    .tree { white-space: pre; }
    .feature-grid { display: grid; grid-template-columns: repeat(2,1fr); gap: 10px; }
    .feature { padding: 13px; border: 1px solid var(--line); border-radius: 11px; background: #fbfcff; }
    .feature b { display: block; font-size: 13px; }
    .feature span { color: var(--muted); font-size: 12px; }
    details { border: 1px solid var(--line); border-radius: 11px; padding: 12px 14px; margin: 9px 0; }
    summary { cursor: pointer; font-weight: 700; }
    .steps { counter-reset: step; list-style: none; padding: 0; }
    .steps li { counter-increment: step; position: relative; padding: 2px 0 14px 42px; }
    .steps li:before { content: counter(step); position: absolute; left: 0; top: 0; width: 27px; height: 27px; border-radius: 50%; display: grid; place-items: center; background: var(--accent-soft); color: var(--accent); font-weight: 800; font-size: 12px; }
    .callout { border-left: 3px solid var(--accent); padding: 12px 14px; background: #f5f7ff; border-radius: 0 9px 9px 0; color: #42516b; font-size: 13px; }
    .status { display: inline-flex; align-items: center; gap: 7px; color: var(--green); background: #eaf7f0; border-radius: 999px; padding: 5px 10px; font-size: 12px; font-weight: 750; }
    .status:before { content: ""; width: 7px; height: 7px; background: currentColor; border-radius: 50%; }
    .footer { text-align: center; color: var(--muted); font-size: 12px; padding: 25px 0; }
    .toolbar { display: flex; justify-content: flex-end; gap: 8px; margin-bottom: 12px; }
    button { border: 1px solid var(--line); background: white; color: var(--ink); border-radius: 8px; padding: 7px 11px; font: inherit; font-size: 12px; font-weight: 700; cursor: pointer; }
    button:hover { border-color: var(--accent); color: var(--accent); }
    @media (max-width: 820px) { .layout { grid-template-columns: 1fr; } aside { position: static; } .navlinks { display: none; } .hero { padding: 32px 25px; } }
    @media (max-width: 520px) { .stats, .feature-grid { grid-template-columns: 1fr; } section { padding: 19px; } }
  </style>
</head>
<body>
  <header class="topbar">
    <nav class="nav">
      <div class="brand">MDM<span>.</span> RETAIL DATABASE</div>
      <div class="navlinks">
        <a href="#overview">Overview</a><a href="#schema">Database</a><a href="#features">Features</a><a href="#run">Run project</a><a href="#author">Author</a>
      </div>
    </nav>
  </header>

  <div class="wrap">
    <header class="hero" id="overview">
      <div class="eyebrow">SQL · Relational Database · Retail Operations</div>
      <h1>Retail Chain Database Management System</h1>
      <p>A MySQL-based relational database project for organizing core retail information and transactions across multiple stores.</p>
      <div class="pills"><span class="pill">MySQL</span><span class="pill">XAMPP</span><span class="pill">phpMyAdmin</span><span class="pill">SQL</span><span class="pill">CSV datasets</span></div>
      <div class="stats">
        <div class="stat"><b>8</b><span>RELATIONAL TABLES</span></div>
        <div class="stat"><b>10</b><span>PROJECT FILES</span></div>
        <div class="stat"><b>1</b><span>RETAIL DATABASE</span></div>
      </div>
    </header>

    <div class="layout">
      <aside aria-label="Page navigation">
        <strong>On this page</strong>
        <a href="#overview">Project overview</a>
        <a href="#technology">Technologies</a>
        <a href="#schema">Database structure</a>
        <a href="#features">Key features</a>
        <a href="#objectives">Objectives</a>
        <a href="#files">Repository structure</a>
        <a href="#run">How to run</a>
        <a href="#learning">Learning outcomes</a>
        <a href="#author">Author</a>
      </aside>

      <main>
        <section>
          <h2>Project overview</h2>
          <p class="muted">The MDM (Master Data Management) Retail Chain Database Management System is designed to demonstrate relational database design and data management for a multi-store retail business.</p>
          <p class="muted">It brings together core retail entities such as stores, materials, employees, departments, customers, suppliers, sales and purchases. The project provides a structured foundation for storing business data and practising SQL operations.</p>
        </section>

        <section id="technology">
          <h2>Technologies &amp; tools</h2>
          <div class="table-wrap"><table>
            <thead><tr><th>Technology</th><th>Purpose</th></tr></thead>
            <tbody>
              <tr><td><b>MySQL</b></td><td>Relational database management system</td></tr>
              <tr><td><b>XAMPP</b></td><td>Local server environment used to run MySQL</td></tr>
              <tr><td><b>phpMyAdmin</b></td><td>Browser-based database administration and SQL execution</td></tr>
              <tr><td><b>SQL</b></td><td>Database definition and data manipulation</td></tr>
              <tr><td><b>CSV</b></td><td>Sample data storage and import format</td></tr>
            </tbody>
          </table></div>
        </section>

        <section id="schema">
          <h2>Database structure</h2>
          <p class="muted">The database contains eight tables representing key areas of a retail business.</p>
          <div class="table-wrap"><table>
            <thead><tr><th>#</th><th>Table</th><th>Description</th></tr></thead>
            <tbody>
              <tr><td>01</td><td><code>store</code></td><td>Retail store and location details</td></tr>
              <tr><td>02</td><td><code>material</code></td><td>Product and material master information</td></tr>
              <tr><td>03</td><td><code>department</code></td><td>Organizational department information</td></tr>
              <tr><td>04</td><td><code>employee</code></td><td>Employee records and related details</td></tr>
              <tr><td>05</td><td><code>customer</code></td><td>Customer information</td></tr>
              <tr><td>06</td><td><code>supplier</code></td><td>Supplier master information</td></tr>
              <tr><td>07</td><td><code>sales</code></td><td>Retail sales transaction records</td></tr>
              <tr><td>08</td><td><code>purchase</code></td><td>Purchase transaction records</td></tr>
            </tbody>
          </table></div>
          <details>
            <summary>What does relational database design mean?</summary>
            <p class="muted">Tables store different types of information. Primary keys uniquely identify records, while foreign keys connect related records across tables and help maintain referential integrity.</p>
          </details>
        </section>

        <section id="features">
          <h2>Key features</h2>
          <div class="feature-grid">
            <div class="feature"><b>Database creation</b><span>Creation of a structured MySQL database and tables.</span></div>
            <div class="feature"><b>Relational design</b><span>Primary keys and foreign key relationships.</span></div>
            <div class="feature"><b>Master data</b><span>Store, material, employee, customer and supplier records.</span></div>
            <div class="feature"><b>Transactions</b><span>Retail sales and purchase data management.</span></div>
            <div class="feature"><b>Multi-store structure</b><span>Organized data model for multiple retail locations.</span></div>
            <div class="feature"><b>CSV data handling</b><span>Sample datasets supplied in CSV format.</span></div>
          </div>
        </section>

        <section id="objectives">
          <h2>Project objectives</h2>
          <ul class="muted">
            <li>Develop a structured relational database for retail operations.</li>
            <li>Practise database creation and SQL data manipulation.</li>
            <li>Understand primary keys, foreign keys and table relationships.</li>
            <li>Organize retail master data and transaction records.</li>
            <li>Build a foundation for retail reporting and data analysis.</li>
          </ul>
        </section>

        <section id="files">
          <h2>Repository structure</h2>
          <p class="muted">The repository contains the SQL script, project documentation and table-wise CSV datasets.</p>
          <pre class="tree">MDM-Retail-Database/
├── README.md
├── Retail MDM.sql
├── mdm_table_customer.csv
├── mdm_table_department.csv
├── mdm_table_employee.csv
├── mdm_table_mat.csv
├── mdm_table_purchase.csv
├── mdm_table_sales.csv
├── mdm_table_store.csv
└── mdm_table_supplier.csv</pre>
          <div class="callout">The file list above reflects the project files described in this README. Keep the names in this section synchronized with the actual GitHub repository.</div>
        </section>

        <section id="run">
          <h2>How to run the project</h2>
          <ol class="steps">
            <li>Install XAMPP and open the XAMPP Control Panel.</li>
            <li>Start the MySQL service.</li>
            <li>Open phpMyAdmin in your browser, usually at <code>http://localhost/phpmyadmin</code>.</li>
            <li>Open the SQL import interface and select <code>Retail MDM.sql</code>, or open the SQL tab and execute the script.</li>
            <li>Check that the database and its eight tables have been created successfully.</li>
            <li>If the SQL script does not already insert the sample records, import the matching CSV files into their respective tables.</li>
            <li>Run SQL queries to inspect and analyse the data.</li>
          </ol>
          <div class="callout"><b>Note:</b> Import the SQL script before the CSV files when the script creates the tables. Check the script's database and table names before importing CSV data.</div>
        </section>

        <section id="learning">
          <h2>Learning outcomes</h2>
          <ul class="muted">
            <li>Relational database design and table structuring.</li>
            <li>MySQL database and table creation.</li>
            <li>Primary key and foreign key implementation.</li>
            <li>SQL-based data insertion and management.</li>
            <li>Working with CSV datasets and database administration.</li>
            <li>Understanding how retail business entities relate to one another.</li>
          </ul>
        </section>

        <section id="author">
          <h2>Author</h2>
          <h3>Sivarama Krishnan S</h3>
          <p class="muted">B.Tech · Information Technology</p>
          <p><span class="status">Core database project completed</span></p>
          <p class="muted">Project focus: SQL · Database Management · Retail Data</p>
        </section>
      </main>
    </div>
    <footer class="footer">MDM Retail Chain Database Management System · Built as a SQL learning and portfolio project</footer>
  </div>
  <script>
    // Highlight the matching sidebar link while navigating the page.
    const sections = [...document.querySelectorAll('main section[id], #overview')];
    const links = [...document.querySelectorAll('aside a')];
    const observer = new IntersectionObserver(entries => {
      entries.forEach(entry => {
        if (entry.isIntersecting) {
          links.forEach(link => {
            const active = link.getAttribute('href') === '#' + entry.target.id;
            link.style.background = active ? '#edf1ff' : '';
            link.style.color = active ? '#3157d5' : '';
          });
        }
      });
    }, { rootMargin: '-20% 0px -65% 0px' });
    sections.forEach(section => observer.observe(section));
  </script>
</body>
</html>