#pragma once
#include <stddef.h>
#include <sqlite3.h>

#define DB_PATH "test.db"

int db_init();
void db_close();

int db_execute_insert(const char* name);
int db_execute_update(int id, const char* name);
int db_execute_delete(int id);
int db_execute_query_all();
int db_execute_query_by_id(int id);