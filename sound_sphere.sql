create database soundsphere;

CREATE TABLE employee (
  EmployeeId INT PRIMARY KEY,
  FirstName VARCHAR(50) NOT NULL,
  LastName VARCHAR(50) NOT NULL,
  Title VARCHAR(60) NOT NULL,
  ReportsTo INT NULL,
  HireDate DATE NOT NULL,
  Email VARCHAR(120) NOT NULL UNIQUE,
  CONSTRAINT fk_employee_manager FOREIGN KEY (ReportsTo) REFERENCES employee(EmployeeId)
);

CREATE TABLE genre (
  GenreId INT PRIMARY KEY,
  GenreName VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE artist (
  ArtistId INT PRIMARY KEY,
  ArtistName VARCHAR(120) NOT NULL
);

CREATE TABLE album (
  AlbumId INT PRIMARY KEY,
  AlbumTitle VARCHAR(120) NOT NULL,
  ArtistId INT NOT NULL,
  ReleaseYear SMALLINT NOT NULL,
  CONSTRAINT fk_album_artist FOREIGN KEY (ArtistId) REFERENCES artist(ArtistId)
);

CREATE TABLE track (
  TrackId INT PRIMARY KEY,
  TrackName VARCHAR(120) NOT NULL,
  AlbumId INT NOT NULL,
  GenreId INT NOT NULL,
  Composer VARCHAR(100) NOT NULL,
  Milliseconds INT NOT NULL,
  UnitPrice DECIMAL(8,2) NOT NULL,
  CONSTRAINT fk_track_album FOREIGN KEY (AlbumId) REFERENCES album(AlbumId),
  CONSTRAINT fk_track_genre FOREIGN KEY (GenreId) REFERENCES genre(GenreId),
  CONSTRAINT chk_track_price CHECK (UnitPrice > 0),
  CONSTRAINT chk_track_duration CHECK (Milliseconds > 0)
);

CREATE TABLE customer (
  CustomerId INT PRIMARY KEY,
  FirstName VARCHAR(50) NOT NULL,
  LastName VARCHAR(50) NOT NULL,
  Email VARCHAR(120) NOT NULL UNIQUE,
  City VARCHAR(60) NOT NULL,
  Country VARCHAR(60) NOT NULL,
  PostalCode VARCHAR(15) NOT NULL,
  Phone VARCHAR(30) NOT NULL,
  SupportRepId INT NOT NULL,
  CreatedDate DATE NOT NULL,
  CONSTRAINT fk_customer_employee FOREIGN KEY (SupportRepId) REFERENCES employee(EmployeeId)
);

CREATE TABLE invoice (
  InvoiceId INT PRIMARY KEY,
  CustomerId INT NOT NULL,
  InvoiceDate DATE NOT NULL,
  BillingCity VARCHAR(60) NOT NULL,
  BillingCountry VARCHAR(60) NOT NULL,
  Total DECIMAL(10,2) NOT NULL,
  CONSTRAINT fk_invoice_customer FOREIGN KEY (CustomerId) REFERENCES customer(CustomerId),
  CONSTRAINT chk_invoice_total CHECK (Total >= 0)
);

CREATE TABLE invoiceline (
  InvoiceLineId INT PRIMARY KEY,
  InvoiceId INT NOT NULL,
  TrackId INT NOT NULL,
  UnitPrice DECIMAL(8,2) NOT NULL,
  Quantity INT NOT NULL,
  LineTotal DECIMAL(10,2) NOT NULL,
  CONSTRAINT fk_invoiceline_invoice FOREIGN KEY (InvoiceId) REFERENCES invoice(InvoiceId),
  CONSTRAINT fk_invoiceline_track FOREIGN KEY (TrackId) REFERENCES track(TrackId),
  CONSTRAINT chk_line_qty CHECK (Quantity > 0),
  CONSTRAINT chk_line_price CHECK (UnitPrice > 0)
);

show tables;

-- Task 1 – Sales Overview Analysis
-- task 1.1: total revenue analysis

select
    round(sum(linetotal), 2) as total_revenue
from invoiceline;

-- task 1.2: total invoice count

select
    count(invoiceid) as total_invoices
from invoice;

-- task 1.3: total customer count

select
    count(distinct customerid) as total_customers
from customer;

-- task 1.4: average order value

select
    round(avg(total), 2) as average_order_value
from invoice;

-- Task 2 – Genre Performance Analysis (Joins)

-- task 2.1: genre-wise total revenue

select
    g.genrename,
    round(sum(il.linetotal), 2) as total_revenue
from genre g
join track t
    on g.genreid = t.genreid
join invoiceline il
    on t.trackid = il.trackid
group by g.genrename
order by total_revenue desc;

-- task 2.2: genre-wise tracks sold

select
    g.genrename,
    sum(il.quantity) as total_tracks_sold
from genre g
join track t
    on g.genreid = t.genreid
join invoiceline il
    on t.trackid = il.trackid
group by g.genrename
order by total_tracks_sold desc;

-- task 2.3: top 5 popular genres

select
    g.genrename,
    sum(il.quantity) as total_tracks_sold
from genre g
join track t
    on g.genreid = t.genreid
join invoiceline il
    on t.trackid = il.trackid
group by g.genrename
order by total_tracks_sold desc
limit 5;

-- task 2.4: genre preference analysis

select
    g.genrename,
    count(distinct i.customerid) as total_customers,
    sum(il.quantity) as total_tracks_sold
from genre g
join track t
    on g.genreid = t.genreid
join invoiceline il
    on t.trackid = il.trackid
join invoice i
    on il.invoiceid = i.invoiceid
group by g.genrename
order by total_customers desc;

-- Task 3 – Artist & Track Performance

-- task 3.1: artist-wise revenue

select
    a.artistname,
    round(sum(il.linetotal), 2) as total_revenue
from artist a
join album al
    on a.artistid = al.artistid
join track t
    on al.albumid = t.albumid
join invoiceline il
    on t.trackid = il.trackid
group by a.artistname
order by total_revenue desc;

-- task 3.2: top 10 artists by revenue

select
    a.artistname,
    round(sum(il.linetotal), 2) as total_revenue
from artist a
join album al
    on a.artistid = al.artistid
join track t
    on al.albumid = t.albumid
join invoiceline il
    on t.trackid = il.trackid
group by a.artistid, a.artistname
order by total_revenue desc
limit 10;

-- task 3.3: album-wise sales analysis

select
    al.albumtitle,
    sum(il.quantity) as total_tracks_sold,
    round(sum(il.linetotal), 2) as total_revenue
from album al
join track t
    on al.albumid = t.albumid
join invoiceline il
    on t.trackid = il.trackid
group by al.albumid, al.albumtitle
order by total_revenue desc;

-- task 3.4: top 10 best-selling tracks

select
    t.trackname,
    sum(il.quantity) as total_sold
from track t
join invoiceline il
    on t.trackid = il.trackid
group by t.trackid, t.trackname
order by total_sold desc
limit 10;

-- task 3.5: top 10 tracks by revenue

select
    t.trackname,
    round(sum(il.linetotal), 2) as total_revenue
from track t
join invoiceline il
    on t.trackid = il.trackid
group by t.trackid, t.trackname
order by total_revenue desc
limit 10;

-- Task 4 – Revenue Trend Analysis (CTE)

-- task 4.1: monthly revenue analysis

with monthly_sales as (
    select
        date_format(invoicedate, '%Y-%m') as sales_month,
        sum(total) as monthly_revenue
    from invoice
    group by date_format(invoicedate, '%Y-%m')
)

select
    sales_month,
    round(monthly_revenue, 2) as total_revenue
from monthly_sales
order by sales_month;

-- task 4.2: yearly revenue analysis

with yearly_sales as (
    select
        year(invoicedate) as sales_year,
        sum(total) as yearly_revenue
    from invoice
    group by year(invoicedate)
)

select
    sales_year,
    round(yearly_revenue, 2) as total_revenue
from yearly_sales
order by sales_year;

-- task 4.3: monthly revenue comparison

with monthly_sales as (
    select
        date_format(invoicedate, '%Y-%m') as sales_month,
        sum(total) as monthly_revenue
    from invoice
    group by date_format(invoicedate, '%Y-%m')
)

select
    sales_month,
    round(monthly_revenue, 2) as current_revenue,
    round(
        lag(monthly_revenue) over (order by sales_month), 2
    ) as previous_revenue,
    round(
        monthly_revenue -
        lag(monthly_revenue) over (order by sales_month), 2
    ) as revenue_change
from monthly_sales
order by sales_month;

-- Task 5 – Customer Purchase & RFM Analysis

-- task 5.1: customer purchase frequency

select
    c.customerid,
    concat(c.firstname, ' ', c.lastname) as customer_name,
    count(i.invoiceid) as purchase_frequency
from customer c
join invoice i
    on c.customerid = i.customerid
group by c.customerid, c.firstname, c.lastname
order by purchase_frequency desc;

-- task 5.2: top 10 customers by spending

select
    c.customerid,
    concat(c.firstname, ' ', c.lastname) as customer_name,
    round(sum(i.total), 2) as total_spending
from customer c
join invoice i
    on c.customerid = i.customerid
group by c.customerid, c.firstname, c.lastname
order by total_spending desc
limit 10;

-- task 5.3: repeat customer analysis

select
    c.customerid,
    concat(c.firstname, ' ', c.lastname) as customer_name,
    count(i.invoiceid) as total_purchases
from customer c
join invoice i
    on c.customerid = i.customerid
group by c.customerid, c.firstname, c.lastname
having count(i.invoiceid) > 1
order by total_purchases desc;

-- task 5.4: rfm customer dataset preparation

with customer_rfm as (
    select
        c.customerid,
        concat(c.firstname, ' ', c.lastname) as customer_name,
        max(i.invoicedate) as last_purchase_date,
        count(i.invoiceid) as frequency,
        sum(i.total) as monetary
    from customer c
    join invoice i
        on c.customerid = i.customerid
    group by c.customerid, c.firstname, c.lastname
)

select
    customerid,
    customer_name,
    last_purchase_date,
    datediff(
        (select date_add(max(invoicedate), interval 1 day) from invoice),
        last_purchase_date
    ) as recency,
    frequency,
    round(monetary, 2) as monetary
from customer_rfm
order by customerid;



-- task 3.1: create customer rfm table

use soundsphere;

create table customer_rfm (
    customerid int primary key,
    customer_name varchar(100),
    last_purchase_date date,
    recency int,
    frequency int,
    monetary decimal(10,2),
    r_score int,
    f_score int,
    m_score int,
    rfm_score varchar(3),
    customer_segment varchar(50)
);

-- task 3.4: customer segment analysis

select
    customer_segment,
    count(*) as total_customers
from customer_rfm
group by customer_segment
order by total_customers desc;

-- task 3.5: segment-wise revenue analysis

select
    customer_segment,
    count(*) as total_customers,
    round(sum(monetary), 2) as total_revenue,
    round(avg(monetary), 2) as average_spending
from customer_rfm
group by customer_segment
order by total_revenue desc;