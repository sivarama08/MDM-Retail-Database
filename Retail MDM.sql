create DATABASE MDM;
use MDM;
create table store(
    store_id int ,
    store_name varchar(100),
    place varchar(100));
    

create table mat (
    mat_no varchar(100),
    barcode varchar(100),
    mat_name varchar(100),
    cat varchar(100),
    sub_cat varchar(100),
    brand varchar(100),
    CP decimal(10,2),
    SP decimal(10,2));

create table department (
    dep_id int PRIMARY KEY AUTO_INCREMENT ,
    dep_name varchar(100),
    dep_head varchar(100),
    FOREIGN KEY(place)
    REFERENCES store(place));

create table employee(
    emp_id int,
    emp_name varchar(100),
    gender varchar(100),
    dob date,
    role varchar(100),
    FOREIGN KEY(dep_name)
    REFERENCES department(dep_name),
    salary decimal(10,2),
    FOREIGN KEY(place)
    REFERENCES store(place));
    
create table customer(
    cust_id int,
    cust_name varchar(100),
    gender varchar(100),
    ph_no varchar(15),
    points int,
    place varchar(100),
    reg_date date);

create table supplier(
    supp_id int,
    supp_name varchar(100),
    ph_no varchar(15),
    gst_no varchar(20),
    address varchar(50),
    reg_date date);
    
create table sales(
    sales_id int,
    bill_no varchar(30),
    sl_date date,
    FOREIGN key (store_id)
    REFERENCES store(store_id),
    FOREIGN KEY(cust_id)
    REFERENCES customer(cust_id),
    FOREIGN KEY(emp_id)
    REFERENCES employee(emp_id),
    FOREIGN KEY(mat_no)
    REFERENCES material(mat_no),
    sales_qty int,
    FOREIGN KEY(SP)
    REFERENCES mat(SP),
    sales_value decimal(10,2),
    pay_mode varchar(30),
    sl_status varchar(20));

create table purchase(
    po_no int,
    po_date date,
    FOREIGN KEY(supp_id)
    REFERENCES supplier(supp_id),
    FOREIGN KEY(store_id)
    REFERENCES store(store_id),
    FOREIGN KEY(mat_no)
    REFERENCES material(mat_no),
    pur_qty int,
    FOREIGN KEY(CP)
    REFERENCES mat(CP),
    gst_per decimal(10,2),
    get_amt decimal(10,2),
    tot_value decimal(10,2),
    exp_date date);


    

    

   