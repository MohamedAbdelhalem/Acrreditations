what is the cache hit ratio?

Its measures the percentage of pages that were found in the buffer pool without having to incur a read from disk. 

This counter indicates how often SQL Server goes to the buffer and not the hard disk, to get data. The higher this ratio, the better. A high ratio, close to 100% indicates that SQL Server did not have to go to the hard disk often to fetch data and overall performance is boosted. 

If the Buffer Cache Hit Ratio is 100%, it would suggest that all of the pages are being accessed from the cache and does not require trips to the disk because of the optimistic read ahead mechanism but this is not exactly the case. 

When a user session wants to read data from the database, it will read directly from the SQL Server buffer cache (a logical read) or if the buffer cache does not have the data that is requested, the data will be read into the buffer cache from disk (a physical read) and then from the buffer cache. If the requested data is in the buffer cache, then it is called a `buffer hit`. If the data is not in the buffer cache, it is called a `buffer miss`. The ratio of buffer hits to total buffer requests is called the buffer cache hit ratio as can be seen from the following: 

$Cache Hit Ratio = \frac( Logical Reads - Physical Reads )/(Logical Reads) x 100$


