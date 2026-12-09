--In SQL Server Management Studio (SSMS), change the results output format from "Results to Grid" to "Results to Text"
--then exec DBCC MEMORYSTATUS 
--then replace your output in @dbcc_txt

declare @dbcc_txt varchar(max)
set @dbcc_txt = 'Process/System Counts                                                    Value
------------------------------------------------------------------------ --------------------
Available Physical Memory                                                7386214400
Available Virtual Memory                                                 140693068238848
Available Paging File                                                    10060259328
Working Set                                                              1295896576
Percent of Committed Memory in WS                                        100
Page Faults                                                              808009
System physical memory high                                              1
System physical memory low                                               0
Process physical memory low                                              0
Process virtual memory low                                               0

(10 rows affected)

Memory Manager                                                           KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              38403280
VM Committed                                                             1174036
Locked Pages Allocated                                                   0
Large Pages Allocated                                                    0
Emergency Memory                                                         1024
Emergency Memory In Use                                                  16
Target Committed                                                         2048000
Current Committed                                                        1174040
Pages Allocated                                                          897128
Pages Reserved                                                           0
Pages Free                                                               99376
Pages In Use                                                             897984
Page Alloc Potential                                                     1047616
NUMA Growth Phase                                                        0
Last OOM Factor                                                          0
Last OS Error                                                            0

(16 rows affected)

Memory node Id = 0                                                       KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              38396752
VM Committed                                                             1174000
Locked Pages Allocated                                                   0
Pages Allocated                                                          897128
Pages Free                                                               99376
Target Committed                                                         2047960
Current Committed                                                        1174000
Foreign Committed                                                        0
Away Committed                                                           0
Taken Away Committed                                                     0

(10 rows affected)

Memory node Id = 64                                                      KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             36
Locked Pages Allocated                                                   0

(3 rows affected)

MEMORYCLERK_BITMAP (node 0)                                              KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              2097152
VM Committed                                                             260
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          0

(6 rows affected)

MEMORYCLERK_HOST (node 0)                                                KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          32

(6 rows affected)

MEMORYCLERK_SOSMEMMANAGER (node 0)                                       KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              38400
VM Committed                                                             19760
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          0

(6 rows affected)

MEMORYCLERK_SOSNODE (node 0)                                             KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          62664

(6 rows affected)

MEMORYCLERK_SOSNODE (node 64)                                            KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          4912

(6 rows affected)

MEMORYCLERK_SOSNODE (Total)                                              KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          67576

(6 rows affected)

MEMORYCLERK_SOSOS (node 0)                                               KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              2048
VM Committed                                                             2048
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          2832

(6 rows affected)

MEMORYCLERK_XE_BUFFER (node 0)                                           KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              12672
VM Committed                                                             12672
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          0

(6 rows affected)

MEMORYCLERK_XE (node 0)                                                  KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          7448

(6 rows affected)

MEMORYCLERK_BHF (node 0)                                                 KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          144

(6 rows affected)

MEMORYCLERK_CSILOBCOMPRESSION (node 0)                                   KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          128

(6 rows affected)

MEMORYCLERK_FULLTEXT (node 0)                                            KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          264

(6 rows affected)

MEMORYCLERK_QUERYDISKSTORE (node 0)                                      KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          296

(6 rows affected)

MEMORYCLERK_QUERYDISKSTORE_FEEDBACK (node 0)                             KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          32

(6 rows affected)

MEMORYCLERK_QUERYDISKSTORE_HASHMAP (node 0)                              KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          504

(6 rows affected)

MEMORYCLERK_QUERYDISKSTORE_MESSAGING (node 0)                            KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          96

(6 rows affected)

MEMORYCLERK_QUERYDISKSTORE_QUERYVARIANT_DISPATCHERLIST (node 0)          KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          32

(6 rows affected)

MEMORYCLERK_QUERYDISKSTORE_STATS (node 0)                                KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          88

(6 rows affected)

MEMORYCLERK_SNI (node 0)                                                 KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          360

(6 rows affected)

MEMORYCLERK_SQLBUFFERPOOL (node 0)                                       KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              13025216
VM Committed                                                             47796
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          177616

(6 rows affected)

MEMORYCLERK_SQLCLR (node 0)                                              KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              6301376
VM Committed                                                             7052
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          43208

(6 rows affected)

MEMORYCLERK_SQLCONNECTIONPOOL (node 0)                                   KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          5344

(6 rows affected)

MEMORYCLERK_SQLGENERAL (node 0)                                          KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          25496

(6 rows affected)

MEMORYCLERK_SQLHTTP (node 0)                                             KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          8

(6 rows affected)

MEMORYCLERK_SQLOPTIMIZER (node 0)                                        KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          1032

(6 rows affected)

MEMORYCLERK_SQLQUERYEXEC (node 0)                                        KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          2104

(6 rows affected)

MEMORYCLERK_SQLQUERYPLAN (node 0)                                        KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          256

(6 rows affected)

MEMORYCLERK_SQLSERVICEBROKER (node 0)                                    KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          512

(6 rows affected)

MEMORYCLERK_SQLSTORENG (node 0)                                          KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              21312
VM Committed                                                             21312
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          49808

(6 rows affected)

MEMORYCLERK_SQLTRACE (node 0)                                            KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          2288

(6 rows affected)

MEMORYCLERK_SQLUTILITIES (node 0)                                        KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          136

(6 rows affected)

MEMORYCLERK_SQLXML (node 0)                                              KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          40

(6 rows affected)

MEMORYCLERK_SQLXP (node 0)                                               KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          16

(6 rows affected)

MEMORYCLERK_XTP (node 0)                                                 KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          102824

(6 rows affected)

MEMORYCLERK_DBLEDGER (node 0)                                            KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          32

(6 rows affected)

MEMORYCLERK_DEK (node 0)                                                 KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          8

(6 rows affected)

MEMORYCLERK_EXT_GOV_MGR (node 0)                                         KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          16

(6 rows affected)

MEMORYCLERK_EXTERNAL_GOVERNANCE_AUTHORIZATION_ENGINE (node 0)            KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          16

(6 rows affected)

MEMORYCLERK_FILETABLE (node 0)                                           KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          16

(6 rows affected)

MEMORYCLERK_FSAGENT (node 0)                                             KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          8

(6 rows affected)

MEMORYCLERK_FSCHUNKER (node 0)                                           KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          48

(6 rows affected)

MEMORYCLERK_HADR (node 0)                                                KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          40

(6 rows affected)

MEMORYCLERK_LWC (node 0)                                                 KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          128

(6 rows affected)

MEMORYCLERK_QUERYPROFILE (node 0)                                        KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          21008

(6 rows affected)

MEMORYCLERK_SECURITY (node 0)                                            KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          8

(6 rows affected)

MEMORYCLERK_SLOG (node 0)                                                KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          80

(6 rows affected)

MEMORYCLERK_SPATIAL (node 0)                                             KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          512

(6 rows affected)

MEMORYCLERK_SQLLOGPOOL (node 0)                                          KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          4736

(6 rows affected)

MEMORYCLERK_SQLSERVICEBROKERTRANSPORT (node 0)                           KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          456

(6 rows affected)

MEMORYCLERK_SVL (node 0)                                                 KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          8

(6 rows affected)

CACHESTORE_STACKFRAMES (node 0)                                          KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          8

(6 rows affected)

CACHESTORE_STACKFRAMES (node 64)                                         KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          8

(6 rows affected)

CACHESTORE_STACKFRAMES (Total)                                           KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          16

(6 rows affected)

CACHESTORE_OBJCP (node 0)                                                KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          2056

(6 rows affected)

CACHESTORE_SQLCP (node 0)                                                KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          199488

(6 rows affected)

CACHESTORE_PHDR (node 0)                                                 KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          102568

(6 rows affected)

CACHESTORE_XPROC (node 0)                                                KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          48

(6 rows affected)

CACHESTORE_TEMPTABLES (node 0)                                           KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          136

(6 rows affected)

CACHESTORE_NOTIF (node 0)                                                KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          16

(6 rows affected)

CACHESTORE_VIEWDEFINITIONS (node 0)                                      KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          16

(6 rows affected)

CACHESTORE_XMLDBTYPE (node 0)                                            KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          16

(6 rows affected)

CACHESTORE_XMLDBELEMENT (node 0)                                         KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          8

(6 rows affected)

CACHESTORE_XMLDBATTRIBUTE (node 0)                                       KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          8

(6 rows affected)

CACHESTORE_BROKERTBLACS (node 0)                                         KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          40

(6 rows affected)

CACHESTORE_BROKERKEK (node 0)                                            KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          8

(6 rows affected)

CACHESTORE_BROKERDSH (node 0)                                            KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          8

(6 rows affected)

CACHESTORE_BROKERUSERCERTLOOKUP (node 0)                                 KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          8

(6 rows affected)

CACHESTORE_BROKERRSB (node 0)                                            KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          8

(6 rows affected)

CACHESTORE_BROKERREADONLY (node 0)                                       KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          32

(6 rows affected)

CACHESTORE_BROKERTO (node 0)                                             KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          8

(6 rows affected)

CACHESTORE_EVENTS (node 0)                                               KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          16

(6 rows affected)

CACHESTORE_SEHOBTCOLUMNATTRIBUTE (node 0)                                KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          320

(6 rows affected)

CACHESTORE_SYSTEMROWSET (node 0)                                         KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          19048

(6 rows affected)

CACHESTORE_CONVPRI (node 0)                                              KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          32

(6 rows affected)

CACHESTORE_FULLTEXTSTOPLIST (node 0)                                     KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          32

(6 rows affected)

CACHESTORE_SEARCHPROPERTYLIST (node 0)                                   KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          16

(6 rows affected)

CACHESTORE_COLUMNSTOREOBJECTPOOL (node 0)                                KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          136

(6 rows affected)

CACHESTORE_QDSCONTEXTSETTINGS (node 0)                                   KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          32

(6 rows affected)

CACHESTORE_QDSRUNTIMESTATS (node 0)                                      KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          64

(6 rows affected)

CACHESTORE_XML_SELECTIVE_DG (node 0)                                     KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          8

(6 rows affected)

CACHESTORE_XSTORE_AADTOKEN (node 0)                                      KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          536

(6 rows affected)

CACHESTORE_ADHOC_CE_FEEDBACK_MV (node 0)                                 KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          16

(6 rows affected)

USERSTORE_SCHEMAMGR (node 0)                                             KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          10904

(6 rows affected)

USERSTORE_DBMETADATA (node 0)                                            KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          20768

(6 rows affected)

USERSTORE_TOKENPERM (node 0)                                             KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          3384

(6 rows affected)

USERSTORE_OBJPERM (node 0)                                               KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          2136

(6 rows affected)

USERSTORE_SXC (node 0)                                                   KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          80

(6 rows affected)

USERSTORE_SXC (node 64)                                                  KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          8

(6 rows affected)

USERSTORE_SXC (Total)                                                    KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          88

(6 rows affected)

USERSTORE_QDSSTMT (node 0)                                               KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          80

(6 rows affected)

OBJECTSTORE_SOSTASK (node 0)                                             KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          408

(6 rows affected)

OBJECTSTORE_LBSS (node 0)                                                KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          584

(6 rows affected)

OBJECTSTORE_SNI_PACKET (node 0)                                          KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          8224

(6 rows affected)

OBJECTSTORE_SNI_PACKET (node 64)                                         KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          64

(6 rows affected)

OBJECTSTORE_SNI_PACKET (Total)                                           KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          8288

(6 rows affected)

OBJECTSTORE_SERVICE_BROKER (node 0)                                      KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          664

(6 rows affected)

OBJECTSTORE_LOCK_MANAGER (node 0)                                        KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              65536
VM Committed                                                             65536
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          2864

(6 rows affected)

OBJECTSTORE_LOCK_MANAGER (node 64)                                       KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          24

(6 rows affected)

OBJECTSTORE_LOCK_MANAGER (Total)                                         KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              65536
VM Committed                                                             65536
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          2888

(6 rows affected)

OBJECTSTORE_SECAUDIT_EVENT_BUFFER (node 0)                               KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          16

(6 rows affected)

OBJECTSTORE_XACT_CACHE (node 0)                                          KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          1584

(6 rows affected)

OBJECTSTORE_SNI_CONN (node 0)                                            KB
------------------------------------------------------------------------ -----------
VM Reserved                                                              0
VM Committed                                                             0
Locked Pages Allocated                                                   0
SM Reserved                                                              0
SM Committed                                                             0
Pages Allocated                                                          944

(6 rows affected)

Buffer Pool                                                              Pages
------------------------------------------------------------------------ -----------
Database                                                                 22068
Simulated                                                                0
Target                                                                   143756
Dirty                                                                    1579
In IO                                                                    0
Latched                                                                  1
IO error                                                                 1532
In Internal Pool                                                         0
Page Life Expectancy                                                     109666

(9 rows affected)

Buffer Pool Current Clock Stats                                          Count
------------------------------------------------------------------------ -----------
Never Used                                                               0
Stolen or Free                                                           0
Above Cutoff (HOT)                                                       0
Not on LRU                                                               0
Single Use                                                               0
Long IO Queue                                                            0
In IO                                                                    0
In Allocation                                                            0
Preemptive                                                               0
Skip Pool                                                                0
Moved to L2                                                              0
Evicted                                                                  0
Evicted Mapped                                                           0

(13 rows affected)

Buffer Pool Previous Clock Stats                                         Count
------------------------------------------------------------------------ -----------
Never Used                                                               0
Stolen or Free                                                           0
Above Cutoff (HOT)                                                       0
Not on LRU                                                               0
Single Use                                                               0
Long IO Queue                                                            0
In IO                                                                    0
In Allocation                                                            0
Preemptive                                                               0
Skip Pool                                                                0
Moved to L2                                                              0
Evicted                                                                  0
Evicted Mapped                                                           0

(13 rows affected)

Procedure Cache                                                          Value
------------------------------------------------------------------------ -----------
TotalProcs                                                               1129
TotalPages                                                               38020
InUsePages                                                               55

(3 rows affected)

Global Memory Objects                                                    Pages
------------------------------------------------------------------------ -----------
Resource                                                                 612
Locks                                                                    361
XDES                                                                     192
DirtyPageTracking                                                        132
SETLS                                                                    16
SubpDesc Allocators                                                      16
SE SchemaManager                                                         414
SE Column Metadata Cache                                                 896
SE Column Metadata Cache Store                                           12
SE Column Store Metadata Cache                                           52
SQLCache                                                                 1055
Replication                                                              2
ServerGlobal                                                             2248
XP Global                                                                2
SortTables                                                               3

(15 rows affected)

Query Memory Objects (internal)                                          Value
------------------------------------------------------------------------ -----------
Grants                                                                   0
Waiting                                                                  0
Available                                                                75269
Current Max                                                              75269
Future Max                                                               75269
Physical Max                                                             188414
Next Request                                                             0
Waiting For                                                              0
Cost                                                                     0
Timeout                                                                  0
Wait Time                                                                0

(11 rows affected)

Small Query Memory Objects (internal)                                    Value
------------------------------------------------------------------------ -----------
Grants                                                                   0
Waiting                                                                  0
Available                                                                3961
Current Max                                                              3961
Future Max                                                               3961

(5 rows affected)

Query Memory Objects (default)                                           Value
------------------------------------------------------------------------ -----------
Grants                                                                   0
Waiting                                                                  0
Available                                                                116722
Current Max                                                              116722
Future Max                                                               116722
Physical Max                                                             186232
Next Request                                                             0
Waiting For                                                              0
Cost                                                                     0
Timeout                                                                  0
Wait Time                                                                0

(11 rows affected)

Small Query Memory Objects (default)                                     Value
------------------------------------------------------------------------ -----------
Grants                                                                   0
Waiting                                                                  0
Available                                                                6143
Current Max                                                              6143
Future Max                                                               6143

(5 rows affected)

Optimization Queue (internal)                                            Value
------------------------------------------------------------------------ -----------
Overall Memory                                                           1680998400
Target Memory                                                            902774784
Last Notification                                                        1
Timeout                                                                  6
Early Termination Factor                                                 5

(5 rows affected)

Small Gateway (internal)                                                 Value
------------------------------------------------------------------------ -----------
Configured Units                                                         64
Available Units                                                          64
Acquires                                                                 0
Waiters                                                                  0
Threshold Factor                                                         380000
Threshold                                                                380000

(6 rows affected)

Medium Gateway (internal)                                                Value
------------------------------------------------------------------------ -----------
Configured Units                                                         16
Available Units                                                          16
Acquires                                                                 0
Waiters                                                                  0
Threshold Factor                                                         12
Threshold                                                                -1

(6 rows affected)

Big Gateway (internal)                                                   Value
------------------------------------------------------------------------ -----------
Configured Units                                                         1
Available Units                                                          1
Acquires                                                                 0
Waiters                                                                  0
Threshold Factor                                                         8
Threshold                                                                -1

(6 rows affected)

Optimization Queue (default)                                             Value
------------------------------------------------------------------------ -----------
Overall Memory                                                           1680998400
Target Memory                                                            720117760
Last Notification                                                        1
Timeout                                                                  6
Early Termination Factor                                                 5

(5 rows affected)

Small Gateway (default)                                                  Value
------------------------------------------------------------------------ -----------
Configured Units                                                         64
Available Units                                                          64
Acquires                                                                 0
Waiters                                                                  0
Threshold Factor                                                         380000
Threshold                                                                380000

(6 rows affected)

Medium Gateway (default)                                                 Value
------------------------------------------------------------------------ -----------
Configured Units                                                         16
Available Units                                                          16
Acquires                                                                 0
Waiters                                                                  0
Threshold Factor                                                         12
Threshold                                                                -1

(6 rows affected)

Big Gateway (default)                                                    Value
------------------------------------------------------------------------ -----------
Configured Units                                                         1
Available Units                                                          1
Acquires                                                                 0
Waiters                                                                  0
Threshold Factor                                                         8
Threshold                                                                -1

(6 rows affected)

Memory Pool Manager                                                      KB
------------------------------------------------------------------------ -----------
Reserved Current                                                         0
Reserved Limit                                                           1048560

(2 rows affected)

Memory Pool (internal)                                                   KB
------------------------------------------------------------------------ -----------
Allocations                                                              445816
Predicted                                                                445816
Private Target                                                           0
Private Limit                                                            0
Total Target                                                             1945600
Total Limit                                                              1945600
OOM Count                                                                0

(7 rows affected)

MEMORYBROKER_FOR_CACHE (internal)                                        KB
------------------------------------------------------------------------ -----------
Allocations                                                              42408
Rate                                                                     0
Target Allocations                                                       718504
Future Allocations                                                       0
Overall                                                                  1641600
Last Notification                                                        1

(6 rows affected)

MEMORYBROKER_FOR_STEAL (internal)                                        KB
------------------------------------------------------------------------ -----------
Allocations                                                              205520
Rate                                                                     0
Target Allocations                                                       881616
Future Allocations                                                       0
Overall                                                                  1641600
Last Notification                                                        1

(6 rows affected)

MEMORYBROKER_FOR_RESERVE (internal)                                      KB
------------------------------------------------------------------------ -----------
Allocations                                                              0
Rate                                                                     0
Target Allocations                                                       676096
Future Allocations                                                       0
Overall                                                                  1641600
Last Notification                                                        1

(6 rows affected)

MEMORYBROKER_FOR_COMMITTED (internal)                                    KB
------------------------------------------------------------------------ -----------
Allocations                                                              177536
Rate                                                                     0
Target Allocations                                                       853632
Future Allocations                                                       0
Overall                                                                  1641600
Last Notification                                                        1

(6 rows affected)

MEMORYBROKER_FOR_HASHED_DATA_PAGES (internal)                            KB
------------------------------------------------------------------------ -----------
Allocations                                                              0
Rate                                                                     0
Target Allocations                                                       676096
Future Allocations                                                       0
Overall                                                                  1641600
Last Notification                                                        1

(6 rows affected)

MEMORYBROKER_FOR_XTP (internal)                                          KB
------------------------------------------------------------------------ -----------
Allocations                                                              20352
Rate                                                                     0
Target Allocations                                                       696448
Future Allocations                                                       0
Overall                                                                  1641600
Last Notification                                                        1

(6 rows affected)

Memory Pool (default)                                                    KB
------------------------------------------------------------------------ -----------
Allocations                                                              451224
Predicted                                                                823688
Private Target                                                           0
Private Limit                                                            0
Total Target                                                             1945600
Total Limit                                                              1945600
OOM Count                                                                0

(7 rows affected)

MEMORYBROKER_FOR_CACHE (default)                                         KB
------------------------------------------------------------------------ -----------
Allocations                                                              340960
Rate                                                                     -880
Target Allocations                                                       1017056
Future Allocations                                                       0
Overall                                                                  1641600
Last Notification                                                        1

(6 rows affected)

MEMORYBROKER_FOR_STEAL (default)                                         KB
------------------------------------------------------------------------ -----------
Allocations                                                              27144
Rate                                                                     -8
Target Allocations                                                       703240
Future Allocations                                                       0
Overall                                                                  1641600
Last Notification                                                        1

(6 rows affected)

MEMORYBROKER_FOR_RESERVE (default)                                       KB
------------------------------------------------------------------------ -----------
Allocations                                                              0
Rate                                                                     -72
Target Allocations                                                       1048560
Future Allocations                                                       372464
Overall                                                                  1641600
Last Notification                                                        1

(6 rows affected)

MEMORYBROKER_FOR_HASHED_DATA_PAGES (default)                             KB
------------------------------------------------------------------------ -----------
Allocations                                                              0
Rate                                                                     0
Target Allocations                                                       676096
Future Allocations                                                       0
Overall                                                                  1641600
Last Notification                                                        1

(6 rows affected)

MEMORYBROKER_FOR_XTP (default)                                           KB
------------------------------------------------------------------------ -----------
Allocations                                                              83120
Rate                                                                     0
Target Allocations                                                       759216
Future Allocations                                                       0
Overall                                                                  1641600
Last Notification                                                        1

(6 rows affected)

Memory Broker Clerk (Column store object pool)                           Pages
------------------------------------------------------------------------ ----------------------
Total                                                                    17
Simulated                                                                0
Simulation Benefit                                                       0
Internal Benefit                                                         0
External Benefit                                                         0
Value Of Memory                                                          0
Periodic Freed                                                           0
Internal Freed                                                           0

(8 rows affected)

Memory Broker Clerk (Buffer Pool)                                        Pages
------------------------------------------------------------------------ ----------------------
Total                                                                    22068
Simulated                                                                0
Simulation Benefit                                                       0
Internal Benefit                                                         0
External Benefit                                                         0
Value Of Memory                                                          0
Periodic Freed                                                           0
Internal Freed                                                           0

(8 rows affected)
'
declare @memoryStatus table (id int, rh int, column1 varchar(max), column2 varchar(max))
insert into @memoryStatus
select id, rh, column1, column2
from (
select id, value, rh,
ltrim(rtrim(case rh 
when 1 then substring(value, 1, charindex('   ',value))
when 0 then substring(value, 1, charindex('   ',value)) 
end
)) column1, 
ltrim(rtrim(case rh 
when 1 then substring(value,charindex('   ',value),100) 
when 0 then substring(value,charindex('   ',value),100) 
end
)) column2
from (
select id, value, 
case when Lead(value,1,1)over(order by id) like '------%' then 1 else 0 end rh
from master.dbo.Separator (@dbcc_txt,char(10)))a)b
where column2 not like '%---------%'
and column2 not like '%rows affected%'
order by id

select id, Column1 counter_name, Column2 counter_value, Section, Measurements
from (
select *, (
			select top 1 column1 
			from (
			select id, LEAD(id,1,1)over(order by id) upcom_id, column1, column2 from (
			select id, column1, column2 from @memoryStatus where rh = 1)a)b 
			where ms.id between b.id and b.upcom_id-1) section,
			(
			select top 1 column2 
			from (
			select id, LEAD(id,1,1)over(order by id) upcom_id, column1, column2 from (
			select id, column1, column2 from @memoryStatus where rh = 1)a)b 
			where ms.id between b.id and b.upcom_id-1) measurements
from @memoryStatus ms)c 
order by id

select id, Column1 counter_name,
case when measurements like 'KB%' and rh = 0 then master.dbo.numberSize(cast(replace(cast(Column2 as varbinary(max)),0x0D,'') as float),'KB') 
else Column2 end counter_value, section
from (
select *, (
			select top 1 column1 
			from (
			select id, LEAD(id,1,1)over(order by id) upcom_id, column1, column2 from (
			select id, column1, column2 from @memoryStatus where rh = 1)a)b 
			where ms.id between b.id and b.upcom_id-1) section,
			(
			select top 1 column2 
			from (
			select id, LEAD(id,1,1)over(order by id) upcom_id, column1, column2 from (
			select id, column1, column2 from @memoryStatus where rh = 1)a)b 
			where ms.id between b.id and b.upcom_id-1) measurements
from @memoryStatus ms)c 
where section like 'MEMORYCLERK%'
order by case when rh = 0 then cast(replace(cast(Column2 as varbinary(max)),0x0D,'') as float) else 0 end desc


select id, Column1 counter_name,
case when column1 in ('Available Physical Memory','Available Virtual Memory','Available Paging File') and rh = 0 then master.dbo.numberSize(cast(replace(cast(Column2 as varbinary(max)),0x0D,'') as float),'B') 
else Column2 end counter_value, section
from (
select *, (
			select top 1 column1 
			from (
			select id, LEAD(id,1,1)over(order by id) upcom_id, column1, column2 from (
			select id, column1, column2 from @memoryStatus where rh = 1)a)b 
			where ms.id between b.id and b.upcom_id-1) section,
			(
			select top 1 column2 
			from (
			select id, LEAD(id,1,1)over(order by id) upcom_id, column1, column2 from (
			select id, column1, column2 from @memoryStatus where rh = 1)a)b 
			where ms.id between b.id and b.upcom_id-1) measurements
from @memoryStatus ms)c 
where section like 'Process/System Counts'
order by id
