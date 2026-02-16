select crop_year, 'Ashanti' as region, ashanti as production from cocoa_production
union all
select crop_year, 'Brong Ahafo', brong_ahafo from cocoa_production
union all
select crop_year, 'Eastern', eastern from cocoa_production
union all
select crop_year, 'Central', central from cocoa_production
union all
select crop_year, 'Western North', western_north from cocoa_production
union all
select crop_year, 'Western South', western_south from cocoa_production
union all
select crop_year, 'Volta', volta from cocoa_production;
