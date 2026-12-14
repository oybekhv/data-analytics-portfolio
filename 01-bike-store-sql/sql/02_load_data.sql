-- bu queryda datalarni insert qilamiz

BULK INSERT categories
FROM 'C:\bike-store\data\categories.csv'
WITH (
    FIRSTROW = 2,          -- 1-qator sarlavha bo'lgani uchun 2-qatordan boshlanadi
    FIELDTERMINATOR = ',', -- ustunlar vergul bilan ajratilgan
    ROWTERMINATOR = '0x0a',-- qator oxiri belgisi
    TABLOCK
)


select * from categories


BULK INSERT brands
from  'C:\bike-store\data\brands.csv'
WITH (
    FIRSTROW = 2,          -- 1-qator sarlavha bo'lgani uchun 2-qatordan boshlanadi
    FIELDTERMINATOR = ',', -- ustunlar vergul bilan ajratilgan
    ROWTERMINATOR = '0x0a',-- qator oxiri belgisi
    TABLOCK
)

select * from brands


BULK INSERT	customers
from 'C:\bike-store\data\customers.csv'
WITH (
    FIRSTROW = 2,          -- 1-qator sarlavha bo'lgani uchun 2-qatordan boshlanadi
    FIELDTERMINATOR = ',', -- ustunlar vergul bilan ajratilgan
    ROWTERMINATOR = '0x0a',-- qator oxiri belgisi
    TABLOCK
)

select * from customers


bulk insert stores
from 'C:\bike-store\data\stores.csv'
WITH (
    FIRSTROW = 2,          -- 1-qator sarlavha bo'lgani uchun 2-qatordan boshlanadi
    FIELDTERMINATOR = ',', -- ustunlar vergul bilan ajratilgan
    ROWTERMINATOR = '0x0a',-- qator oxiri belgisi
    TABLOCK
)

select * from stores


bulk insert staffs
from 'C:\bike-store\data\staffs_fixed.csv'
WITH (
    FIRSTROW = 2,          -- 1-qator sarlavha bo'lgani uchun 2-qatordan boshlanadi
    FIELDTERMINATOR = ',', -- ustunlar vergul bilan ajratilgan
    ROWTERMINATOR = '0x0a',-- qator oxiri belgisi
    TABLOCK
)

select * from staffs


bulk insert products
from 'C:\bike-store\data\products.csv'
WITH (
    FIRSTROW = 2,          -- 1-qator sarlavha bo'lgani uchun 2-qatordan boshlanadi
    FIELDTERMINATOR = ',', -- ustunlar vergul bilan ajratilgan
    ROWTERMINATOR = '0x0a',-- qator oxiri belgisi
    TABLOCK
)

select * from products


bulk insert orders
from 'C:\bike-store\data\orders_fixed.csv'
WITH (
    FIRSTROW = 2,          -- 1-qator sarlavha bo'lgani uchun 2-qatordan boshlanadi
    FIELDTERMINATOR = ',', -- ustunlar vergul bilan ajratilgan
    ROWTERMINATOR = '0x0a',-- qator oxiri belgisi
    TABLOCK
)

select * from orders



bulk insert order_items
from 'C:\bike-store\data\order_items.csv'
WITH (
    FIRSTROW = 2,          -- 1-qator sarlavha bo'lgani uchun 2-qatordan boshlanadi
    FIELDTERMINATOR = ',', -- ustunlar vergul bilan ajratilgan
    ROWTERMINATOR = '0x0a',-- qator oxiri belgisi
    TABLOCK
)


select * from order_items



bulk insert stocks
from 'C:\bike-store\data\stocks.csv'
WITH (
    FIRSTROW = 2,          -- 1-qator sarlavha bo'lgani uchun 2-qatordan boshlanadi
    FIELDTERMINATOR = ',', -- ustunlar vergul bilan ajratilgan
    ROWTERMINATOR = '0x0a',-- qator oxiri belgisi
    TABLOCK
)


select * from stocks











































