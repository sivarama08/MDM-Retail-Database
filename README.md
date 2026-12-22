**MDM - Retail Chain Database Management System
**
1. Project Overview

The MDM (Master Data Management) Retail Chain Database Management System is a relational database project developed using MySQL to organize and manage retail business information across multiple stores.

The database integrates essential retail operations, including store management, product information, employee records, customer details, supplier information, sales and purchase transactions.

This project demonstrates practical implementation of relational database concepts, SQL operations, data organization and database management.

2. Technologies and Tools

| Technology | Purpose |
|---|---|
| MySQL | Relational Database Management System |
| XAMPP | Local MySQL server environment |
| phpMyAdmin | Database administration and SQL execution |
| SQL | Database creation and data manipulation |
| CSV | Sample data storage and import |

3. Database Architecture

The database consists of eight tables representing different business entities within a retail environment.

| No. | Table Name | Description |
|:---:|---|---|
| 01 | Store | Maintains retail store and location details |
| 02 | Material | Stores product and material master information |
| 03 | Department | Maintains organizational department details |
| 04 | Employee | Stores employee information |
| 05 | Customer | Maintains customer records |
| 06 | Supplier | Stores supplier master information |
| 07 | Sales | Maintains retail sales transaction records |
| 08 | Purchase | Stores purchase transaction records |

4. Key Project Features

- Relational database creation and management.
- Structured table design.
- Primary key and foreign key implementation.
- Data insertion and management using SQL.
- Multi-store retail database structure.
- Product and material master data management.
- Employee and department information management.
- Customer and supplier data management.
- Sales and purchase transaction management.
- CSV-based sample data handling.

5. Project Objectives

1. Develop a structured relational database for retail operations.
2. Understand relational database design and table relationships.
3. Implement primary keys and foreign key constraints.
4. Practise SQL database creation and data manipulation.
5. Organize retail master data and transaction records.
6. Establish a foundation for retail reporting and business analysis.

6. Repository Structure

The repository contains the SQL implementation script, project documentation and individual CSV datasets.

```text
MDM-Retail-Database/
│
├── README.md
├── Retail MDM.sql
│
├── mdm_table_customer.csv
├── mdm_table_department.csv
├── mdm_table_employee.csv
├── mdm_table_mat.csv
├── mdm_table_purchase.csv
├── mdm_table_sales.csv
├── mdm_table_store.csv
└── mdm_table_supplier.csv
```

7. Project Implementation

7.1 Database Creation

<<<<<<< HEAD:README.md
- Created the MDM database using MySQL.
- Designed eight tables based on retail business requirements.
- Defined appropriate columns and data types.

7.2 Relationship Management

- Implemented primary keys to uniquely identify records.
- Established foreign key relationships between related tables.
- Structured the database to maintain referential integrity.

7.3 Data Management

- Inserted sample retail business records.
- Organized data into individual relational tables.
- Prepared CSV datasets for data import and management.

8. How to Execute the Project

1. Install XAMPP on your system.
2. Open the XAMPP Control Panel.
3. Start the MySQL service.
4. Open phpMyAdmin at `http://localhost/phpmyadmin`.
5. Import or execute the `Retail MDM.sql` script.
6. Verify database creation and the eight tables.
7. Import the corresponding CSV datasets if the SQL script does not already contain the sample records.
8. Execute SQL queries to explore and analyse the database.

9. Learning Outcomes

This project provided practical exposure to:

- Relational database design and architecture.
- MySQL database and table creation.
- Primary key and foreign key implementation.
- SQL data insertion and management.
- Multi-table database organization.
- CSV data handling and database administration.
- Structuring retail business information.

10. Future Enhancements

- Develop advanced SQL queries using JOIN operations.
- Implement aggregate functions, subqueries and views.
- Create sales and purchase performance reports.
- Develop inventory management functionality.
- Integrate Power BI for interactive business dashboards.
- Introduce retail performance KPIs and analytical insights.

11. Project Information

| Attribute | Details |
|---|---|
| Project Name | MDM - Retail Chain Database Management System |
| Project Type | Relational Database Management |
| Domain | Retail |
| Database | MySQL |
| Development Environment | XAMPP |
| Number of Tables | 8 |
| Project Status | Core database implementation completed |

12. Author

Sivarama Krishnan S

B.Tech - Information Technology

Areas of Interest: SQL, Data Analytics, Business Intelligence and Database Management.
=======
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
>>>>>>> ae459748131693b035e51f9c838ee01cb7b7b5b0:README.html
