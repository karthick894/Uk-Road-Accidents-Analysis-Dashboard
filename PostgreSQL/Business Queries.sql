-- 1. Dimension tables

create table dim_date (
    date_key int primary key,
    full_date date not null,
    year int not null,
    quarter varchar(5) not null,
    month varchar(15) not null,
    month_number int not null,
    day_of_week varchar(15) not null,
    day_of_week_number int not null,
    is_weekend boolean not null
);

create table dim_location (
    location_key int primary key,
    police_force varchar(100) not null,
    local_authority_district varchar(100) not null,
    urban_or_rural_area varchar(20) not null,
    latitude decimal(9, 6) not null,
    longitude decimal(9, 6) not null
);

create table dim_road (
    road_key int primary key,
    road_type varchar(50) not null,
    road_surface_conditions varchar(50) not null,
    speed_limit int not null,
    junction_detail varchar(100) not null,
    junction_control varchar(100) not null
);

create table dim_environment (
    environment_key int primary key,
    weather_conditions varchar(100) not null,
    light_conditions varchar(100) not null
);

create table dim_vehicle (
    vehicle_key int primary key,
    vehicle_type varchar(100) not null
);

create table dim_severity (
    severity_key int primary key,
    accident_severity varchar(20) not null,
    severity_rank int not null
);

-- 2. Fact table

create table fact_accidents (
    accident_index varchar(20) primary key,
    date_key int not null references dim_date(date_key),
    location_key int not null references dim_location(location_key),
    road_key int not null references dim_road(road_key),
    environment_key int not null references dim_environment(environment_key),
    vehicle_key int not null references dim_vehicle(vehicle_key),
    severity_key int not null references dim_severity(severity_key),
    number_of_casualties int not null,
    number_of_vehicles int not null,
    accident_count int not null
);

-- 3. Quick table checks

select * from fact_accidents;
select * from dim_vehicle;
select * from dim_date;
select * from dim_road;
select * from dim_environment;
select * from dim_location;
select * from dim_severity;

-- 4. Overall summary metrics

select
    count(*) as total_accidents,
    sum(number_of_casualties) as total_casualties,
    sum(number_of_vehicles) as total_vehicles,
    avg(number_of_casualties) as avg_casualties_per_accident
from fact_accidents;

-- 5. Accidents by severity

select
    s.accident_severity,
    count(*) as total_accidents,
    sum(f.number_of_casualties) as total_casualties
from fact_accidents f
join dim_severity s
    on f.severity_key = s.severity_key
group by s.accident_severity
order by total_accidents desc;

-- 6. Accidents by year

select
    d.year,
    count(*) as total_accidents,
    sum(f.number_of_casualties) as total_casualties
from fact_accidents f
join dim_date d
    on f.date_key = d.date_key
group by d.year
order by d.year;

-- 7. Accidents by year and month

select
    d.year,
    d.month_number,
    d.month,
    count(*) as total_accidents,
    sum(f.number_of_casualties) as total_casualties
from fact_accidents f
join dim_date d
    on f.date_key = d.date_key
group by d.year, d.month_number, d.month
order by d.year, d.month_number;

-- 8. Accidents by day of week

select
    d.day_of_week,
    count(*) as total_accidents,
    sum(f.number_of_casualties) as total_casualties
from fact_accidents f
join dim_date d
    on f.date_key = d.date_key
group by d.day_of_week, d.day_of_week_number
order by d.day_of_week_number;

-- 9. Urban vs. rural breakdown

select
    l.urban_or_rural_area,
    count(*) as total_accidents,
    sum(f.number_of_casualties) as total_casualties
from fact_accidents f
join dim_location l
    on f.location_key = l.location_key
group by l.urban_or_rural_area
order by total_accidents desc;

-- 10. Top 10 districts by accidents

select
    l.police_force,
    l.local_authority_district,
    count(*) as total_accidents,
    sum(f.number_of_casualties) as total_casualties
from fact_accidents f
join dim_location l
    on f.location_key = l.location_key
group by l.police_force, l.local_authority_district
order by total_accidents desc
limit 10;

-- 11. Fatal accidents by road type and speed limit

select
    r.road_type,
    r.speed_limit,
    count(*) as fatal_accidents,
    sum(f.number_of_casualties) as casualties_in_fatal_accidents
from fact_accidents f
join dim_road r
    on f.road_key = r.road_key
join dim_severity s
    on f.severity_key = s.severity_key
where s.accident_severity = 'Fatal'
group by r.road_type, r.speed_limit
order by fatal_accidents desc;

-- 12. Accidents by weather and light conditions

select
    e.weather_conditions,
    e.light_conditions,
    count(*) as total_accidents,
    sum(f.number_of_casualties) as total_casualties
from fact_accidents f
join dim_environment e
    on f.environment_key = e.environment_key
group by e.weather_conditions, e.light_conditions
order by total_accidents desc;

-- 13. Accidents by vehicle type

select
    v.vehicle_type,
    count(*) as total_accidents,
    sum(f.number_of_casualties) as total_casualties,
    avg(f.number_of_vehicles) as avg_vehicles_per_accident
from fact_accidents f
join dim_vehicle v
    on f.vehicle_key = v.vehicle_key
group by v.vehicle_type
order by total_accidents desc;
