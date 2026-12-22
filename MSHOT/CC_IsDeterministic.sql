select '['+schema_name(t.schema_id)+'].['+t.name+']' table_name, c.name column_name, cc.is_persisted, 
COLUMNPROPERTY(c.object_id,c.name,'IsDeterministic') IsDeterministic, cc.definition 
from sys.tables t inner join sys.columns c
on t.object_id = c.object_id 
inner join sys.computed_columns cc
on c.object_id = cc.object_id
and c.column_id= cc.column_id
