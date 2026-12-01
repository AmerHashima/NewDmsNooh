-- NEWDMS / DMS - Oracle schema export
-- Run using SQL*Plus or SQLcl while connected as the application schema owner:
--   sqlplus user/password@service @database_schema_export.sql
--
-- This script exports metadata only. It does not export table data.

set echo off
set feedback off
set heading off
set pagesize 0
set linesize 32767
set long 2000000
set longchunksize 2000000
set trimspool on
set serveroutput on size unlimited

begin
  dbms_metadata.set_transform_param(dbms_metadata.session_transform, 'SQLTERMINATOR', true);
  dbms_metadata.set_transform_param(dbms_metadata.session_transform, 'PRETTY', true);
  dbms_metadata.set_transform_param(dbms_metadata.session_transform, 'SEGMENT_ATTRIBUTES', false);
  dbms_metadata.set_transform_param(dbms_metadata.session_transform, 'STORAGE', false);
  dbms_metadata.set_transform_param(dbms_metadata.session_transform, 'TABLESPACE', false);
end;
/

spool NEWDMS_SCHEMA_DDL.sql

prompt -- Generated NEWDMS schema DDL
prompt -- Tables
select dbms_metadata.get_ddl('TABLE', table_name, user)
from user_tables
order by table_name;

prompt -- Sequences
select dbms_metadata.get_ddl('SEQUENCE', sequence_name, user)
from user_sequences
order by sequence_name;

prompt -- Views
select dbms_metadata.get_ddl('VIEW', view_name, user)
from user_views
order by view_name;

prompt -- Indexes not generated as part of constraints
select dbms_metadata.get_ddl('INDEX', index_name, user)
from user_indexes
where generated = 'N'
  and index_type <> 'LOB'
order by index_name;

prompt -- Triggers
select dbms_metadata.get_ddl('TRIGGER', trigger_name, user)
from user_triggers
order by trigger_name;

prompt -- Standalone functions
select dbms_metadata.get_ddl('FUNCTION', object_name, user)
from user_objects
where object_type = 'FUNCTION'
order by object_name;

prompt -- Standalone procedures
select dbms_metadata.get_ddl('PROCEDURE', object_name, user)
from user_objects
where object_type = 'PROCEDURE'
order by object_name;

prompt -- Packages (specification and body)
select dbms_metadata.get_ddl('PACKAGE', object_name, user)
from user_objects
where object_type = 'PACKAGE'
order by object_name;

select dbms_metadata.get_ddl('PACKAGE_BODY', object_name, user)
from user_objects
where object_type = 'PACKAGE BODY'
order by object_name;

prompt -- Synonyms
select dbms_metadata.get_ddl('SYNONYM', synonym_name, user)
from user_synonyms
order by synonym_name;

spool off

set feedback on
set heading on
prompt Export completed: NEWDMS_SCHEMA_DDL.sql

