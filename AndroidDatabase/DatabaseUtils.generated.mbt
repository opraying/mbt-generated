///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils>
/// java: android.database.DatabaseUtils
pub struct DatabaseUtils(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DatabaseUtils with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DatabaseUtils with fn from_jobject(obj) {
  DatabaseUtils(obj)
}

///|
pub impl @JniRuntime.JavaObject for DatabaseUtils with fn static_class_name() {
  Some(b"android/database/DatabaseUtils")
}

///|
pub impl Eq for DatabaseUtils with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DatabaseUtils with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DatabaseUtils with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DatabaseUtils with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DatabaseUtils with Eq::{equal, not_equal}

///|
pub extend DatabaseUtils with Hash::{hash_combine, hash}

///|
pub extend DatabaseUtils with Show::{output, to_string}

///|
pub impl @debug.Debug for DatabaseUtils with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DatabaseUtils",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DatabaseUtils with @debug.Debug::{to_repr}

///|
pub(open) trait IsDatabaseUtils {
  fn as_database_utils(Self) -> DatabaseUtils
}

///|
pub impl IsDatabaseUtils for DatabaseUtils with fn as_database_utils(self) {
  self
}

///|
pub extend DatabaseUtils with IsDatabaseUtils::{as_database_utils}

///|
pub impl @JavaLang.IsObject for DatabaseUtils with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DatabaseUtils with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#STATEMENT_ABORT>
pub const DatabaseUtils_STATEMENT_ABORT : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#STATEMENT_ATTACH>
pub const DatabaseUtils_STATEMENT_ATTACH : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#STATEMENT_BEGIN>
pub const DatabaseUtils_STATEMENT_BEGIN : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#STATEMENT_COMMIT>
pub const DatabaseUtils_STATEMENT_COMMIT : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#STATEMENT_DDL>
pub const DatabaseUtils_STATEMENT_DDL : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#STATEMENT_OTHER>
pub const DatabaseUtils_STATEMENT_OTHER : Int32 = 99

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#STATEMENT_PRAGMA>
pub const DatabaseUtils_STATEMENT_PRAGMA : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#STATEMENT_SELECT>
pub const DatabaseUtils_STATEMENT_SELECT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#STATEMENT_UNPREPARED>
pub const DatabaseUtils_STATEMENT_UNPREPARED : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#STATEMENT_UPDATE>
pub const DatabaseUtils_STATEMENT_UPDATE : Int32 = 2

///|
let m_database_utils__append_escaped_sql_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"appendEscapedSQLString", b"(Ljava/lang/StringBuilder;Ljava/lang/String;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#appendEscapedSQLString(java.lang.StringBuilder,%20java.lang.String)>
pub fn[T : @JavaLang.IsStringBuilder] DatabaseUtils::append_escaped_sql_string(
  sb : T,
  sql_string : String,
) -> Unit {
  let args = m_database_utils__append_escaped_sql_string.borrow_args(2)
  let held0 = sb.as_string_builder().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, sql_string)
  m_database_utils__append_escaped_sql_string.invoke_static_void(args)
  args.drop_locals()
  m_database_utils__append_escaped_sql_string.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_database_utils__append_selection_args : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"appendSelectionArgs", b"([Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#appendSelectionArgs(java.lang.String[],%20java.lang.String[])>
pub fn DatabaseUtils::append_selection_args(
  original_values : @JniRuntime.JObjectArray[@JavaLang.JString],
  new_values : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_database_utils__append_selection_args.borrow_args(2)
  let held0 = original_values.as_jobject()
  args.set_obj(0, held0)
  let held1 = new_values.as_jobject()
  args.set_obj(1, held1)
  let value = m_database_utils__append_selection_args.invoke_static_obj(args)
  m_database_utils__append_selection_args.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_database_utils__append_value_to_sql : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"appendValueToSql", b"(Ljava/lang/StringBuilder;Ljava/lang/Object;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#appendValueToSql(java.lang.StringBuilder,%20java.lang.Object)>
pub fn[T0 : @JavaLang.IsStringBuilder, T1 : @JavaLang.IsObject] DatabaseUtils::append_value_to_sql(
  sql : T0,
  value : T1,
) -> Unit {
  let args = m_database_utils__append_value_to_sql.borrow_args(2)
  let held0 = sql.as_string_builder().as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_object().as_jobject()
  args.set_obj(1, held1)
  m_database_utils__append_value_to_sql.invoke_static_void(args)
  m_database_utils__append_value_to_sql.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_database_utils__bind_object_to_program : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"bindObjectToProgram", b"(Landroid/database/sqlite/SQLiteProgram;ILjava/lang/Object;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#bindObjectToProgram(android.database.sqlite.SQLiteProgram,%20int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DatabaseUtils::bind_object_to_program(
  prog : @JniRuntime.JObject,
  index : Int32,
  value : T,
) -> Unit {
  let args = m_database_utils__bind_object_to_program.borrow_args(3)
  let held0 = prog.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  let held2 = value.as_object().as_jobject()
  args.set_obj(2, held2)
  m_database_utils__bind_object_to_program.invoke_static_void(args)
  m_database_utils__bind_object_to_program.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_database_utils__blob_file_descriptor_for_query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"blobFileDescriptorForQuery", b"(Landroid/database/sqlite/SQLiteStatement;[Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#blobFileDescriptorForQuery(android.database.sqlite.SQLiteStatement,%20java.lang.String[])>
pub fn DatabaseUtils::blob_file_descriptor_for_query(
  prog : @JniRuntime.JObject,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> @AndroidOs.ParcelFileDescriptor? {
  let args = m_database_utils__blob_file_descriptor_for_query.borrow_args(2)
  let held0 = prog.as_jobject()
  args.set_obj(0, held0)
  let held1 = selection_args.as_jobject()
  args.set_obj(1, held1)
  let value = m_database_utils__blob_file_descriptor_for_query.invoke_static_obj(
    args,
  )
  m_database_utils__blob_file_descriptor_for_query.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_database_utils__blob_file_descriptor_for_query_sq_lite_database_string_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"blobFileDescriptorForQuery", b"(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;[Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#blobFileDescriptorForQuery(android.database.sqlite.SQLiteDatabase,%20java.lang.String,%20java.lang.String[])>
pub fn DatabaseUtils::blob_file_descriptor_for_query_sq_lite_database_string_array_string(
  db : @JniRuntime.JObject,
  query : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> @AndroidOs.ParcelFileDescriptor? {
  let args = m_database_utils__blob_file_descriptor_for_query_sq_lite_database_string_array_string.borrow_args(
    3,
  )
  let held0 = db.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, query)
  let held2 = selection_args.as_jobject()
  args.set_obj(2, held2)
  let value = m_database_utils__blob_file_descriptor_for_query_sq_lite_database_string_array_string.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_database_utils__blob_file_descriptor_for_query_sq_lite_database_string_array_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_database_utils__concatenate_where : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"concatenateWhere", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#concatenateWhere(java.lang.String,%20java.lang.String)>
pub fn DatabaseUtils::concatenate_where(a : String, b : String) -> String? {
  let args = m_database_utils__concatenate_where.borrow_args(2)
  args.set_string(0, a)
  args.set_string(1, b)
  let value = m_database_utils__concatenate_where.invoke_static_string(args)
  args.drop_locals()
  m_database_utils__concatenate_where.release_args()
  value
}

///|
let m_database_utils__create_db_from_sql_statements : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"createDbFromSqlStatements", b"(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#createDbFromSqlStatements(android.content.Context,%20java.lang.String,%20int,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] DatabaseUtils::create_db_from_sql_statements(
  context : T,
  db_name : String,
  db_version : Int32,
  sql_statements : String,
) -> Unit {
  let args = m_database_utils__create_db_from_sql_statements.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, db_name)
  args.set_i32(2, db_version)
  args.set_string(3, sql_statements)
  m_database_utils__create_db_from_sql_statements.invoke_static_void(args)
  args.drop_locals()
  m_database_utils__create_db_from_sql_statements.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_database_utils__cursor_double_to_content_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"cursorDoubleToContentValues", b"(Landroid/database/Cursor;Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#cursorDoubleToContentValues(android.database.Cursor,%20java.lang.String,%20android.content.ContentValues,%20java.lang.String)>
pub fn[T0 : IsCursor, T2 : @AndroidContent.IsContentValues] DatabaseUtils::cursor_double_to_content_values(
  cursor : T0,
  field : String,
  values : T2,
  key : String,
) -> Unit {
  let args = m_database_utils__cursor_double_to_content_values.borrow_args(4)
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, field)
  let held2 = values.as_content_values().as_jobject()
  args.set_obj(2, held2)
  args.set_string(3, key)
  m_database_utils__cursor_double_to_content_values.invoke_static_void(args)
  args.drop_locals()
  m_database_utils__cursor_double_to_content_values.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_database_utils__cursor_double_to_content_values_if_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"cursorDoubleToContentValuesIfPresent", b"(Landroid/database/Cursor;Landroid/content/ContentValues;Ljava/lang/String;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#cursorDoubleToContentValuesIfPresent(android.database.Cursor,%20android.content.ContentValues,%20java.lang.String)>
pub fn[T0 : IsCursor, T1 : @AndroidContent.IsContentValues] DatabaseUtils::cursor_double_to_content_values_if_present(
  cursor : T0,
  values : T1,
  column : String,
) -> Unit {
  let args = m_database_utils__cursor_double_to_content_values_if_present.borrow_args(
    3,
  )
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  let held1 = values.as_content_values().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, column)
  m_database_utils__cursor_double_to_content_values_if_present.invoke_static_void(
    args,
  )
  args.drop_locals()
  m_database_utils__cursor_double_to_content_values_if_present.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_database_utils__cursor_double_to_cursor_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"cursorDoubleToCursorValues", b"(Landroid/database/Cursor;Ljava/lang/String;Landroid/content/ContentValues;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#cursorDoubleToCursorValues(android.database.Cursor,%20java.lang.String,%20android.content.ContentValues)>
pub fn[T0 : IsCursor, T2 : @AndroidContent.IsContentValues] DatabaseUtils::cursor_double_to_cursor_values(
  cursor : T0,
  field : String,
  values : T2,
) -> Unit {
  let args = m_database_utils__cursor_double_to_cursor_values.borrow_args(3)
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, field)
  let held2 = values.as_content_values().as_jobject()
  args.set_obj(2, held2)
  m_database_utils__cursor_double_to_cursor_values.invoke_static_void(args)
  args.drop_locals()
  m_database_utils__cursor_double_to_cursor_values.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_database_utils__cursor_float_to_content_values_if_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"cursorFloatToContentValuesIfPresent", b"(Landroid/database/Cursor;Landroid/content/ContentValues;Ljava/lang/String;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#cursorFloatToContentValuesIfPresent(android.database.Cursor,%20android.content.ContentValues,%20java.lang.String)>
pub fn[T0 : IsCursor, T1 : @AndroidContent.IsContentValues] DatabaseUtils::cursor_float_to_content_values_if_present(
  cursor : T0,
  values : T1,
  column : String,
) -> Unit {
  let args = m_database_utils__cursor_float_to_content_values_if_present.borrow_args(
    3,
  )
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  let held1 = values.as_content_values().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, column)
  m_database_utils__cursor_float_to_content_values_if_present.invoke_static_void(
    args,
  )
  args.drop_locals()
  m_database_utils__cursor_float_to_content_values_if_present.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_database_utils__cursor_int_to_content_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"cursorIntToContentValues", b"(Landroid/database/Cursor;Ljava/lang/String;Landroid/content/ContentValues;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#cursorIntToContentValues(android.database.Cursor,%20java.lang.String,%20android.content.ContentValues)>
pub fn[T0 : IsCursor, T2 : @AndroidContent.IsContentValues] DatabaseUtils::cursor_int_to_content_values(
  cursor : T0,
  field : String,
  values : T2,
) -> Unit {
  let args = m_database_utils__cursor_int_to_content_values.borrow_args(3)
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, field)
  let held2 = values.as_content_values().as_jobject()
  args.set_obj(2, held2)
  m_database_utils__cursor_int_to_content_values.invoke_static_void(args)
  args.drop_locals()
  m_database_utils__cursor_int_to_content_values.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_database_utils__cursor_int_to_content_values_if_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"cursorIntToContentValuesIfPresent", b"(Landroid/database/Cursor;Landroid/content/ContentValues;Ljava/lang/String;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#cursorIntToContentValuesIfPresent(android.database.Cursor,%20android.content.ContentValues,%20java.lang.String)>
pub fn[T0 : IsCursor, T1 : @AndroidContent.IsContentValues] DatabaseUtils::cursor_int_to_content_values_if_present(
  cursor : T0,
  values : T1,
  column : String,
) -> Unit {
  let args = m_database_utils__cursor_int_to_content_values_if_present.borrow_args(
    3,
  )
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  let held1 = values.as_content_values().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, column)
  m_database_utils__cursor_int_to_content_values_if_present.invoke_static_void(
    args,
  )
  args.drop_locals()
  m_database_utils__cursor_int_to_content_values_if_present.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_database_utils__cursor_int_to_content_values_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"cursorIntToContentValues", b"(Landroid/database/Cursor;Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#cursorIntToContentValues(android.database.Cursor,%20java.lang.String,%20android.content.ContentValues,%20java.lang.String)>
pub fn[T0 : IsCursor, T2 : @AndroidContent.IsContentValues] DatabaseUtils::cursor_int_to_content_values_string(
  cursor : T0,
  field : String,
  values : T2,
  key : String,
) -> Unit {
  let args = m_database_utils__cursor_int_to_content_values_string.borrow_args(
    4,
  )
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, field)
  let held2 = values.as_content_values().as_jobject()
  args.set_obj(2, held2)
  args.set_string(3, key)
  m_database_utils__cursor_int_to_content_values_string.invoke_static_void(args)
  args.drop_locals()
  m_database_utils__cursor_int_to_content_values_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_database_utils__cursor_long_to_content_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"cursorLongToContentValues", b"(Landroid/database/Cursor;Ljava/lang/String;Landroid/content/ContentValues;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#cursorLongToContentValues(android.database.Cursor,%20java.lang.String,%20android.content.ContentValues)>
pub fn[T0 : IsCursor, T2 : @AndroidContent.IsContentValues] DatabaseUtils::cursor_long_to_content_values(
  cursor : T0,
  field : String,
  values : T2,
) -> Unit {
  let args = m_database_utils__cursor_long_to_content_values.borrow_args(3)
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, field)
  let held2 = values.as_content_values().as_jobject()
  args.set_obj(2, held2)
  m_database_utils__cursor_long_to_content_values.invoke_static_void(args)
  args.drop_locals()
  m_database_utils__cursor_long_to_content_values.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_database_utils__cursor_long_to_content_values_if_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"cursorLongToContentValuesIfPresent", b"(Landroid/database/Cursor;Landroid/content/ContentValues;Ljava/lang/String;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#cursorLongToContentValuesIfPresent(android.database.Cursor,%20android.content.ContentValues,%20java.lang.String)>
pub fn[T0 : IsCursor, T1 : @AndroidContent.IsContentValues] DatabaseUtils::cursor_long_to_content_values_if_present(
  cursor : T0,
  values : T1,
  column : String,
) -> Unit {
  let args = m_database_utils__cursor_long_to_content_values_if_present.borrow_args(
    3,
  )
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  let held1 = values.as_content_values().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, column)
  m_database_utils__cursor_long_to_content_values_if_present.invoke_static_void(
    args,
  )
  args.drop_locals()
  m_database_utils__cursor_long_to_content_values_if_present.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_database_utils__cursor_long_to_content_values_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"cursorLongToContentValues", b"(Landroid/database/Cursor;Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#cursorLongToContentValues(android.database.Cursor,%20java.lang.String,%20android.content.ContentValues,%20java.lang.String)>
pub fn[T0 : IsCursor, T2 : @AndroidContent.IsContentValues] DatabaseUtils::cursor_long_to_content_values_string(
  cursor : T0,
  field : String,
  values : T2,
  key : String,
) -> Unit {
  let args = m_database_utils__cursor_long_to_content_values_string.borrow_args(
    4,
  )
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, field)
  let held2 = values.as_content_values().as_jobject()
  args.set_obj(2, held2)
  args.set_string(3, key)
  m_database_utils__cursor_long_to_content_values_string.invoke_static_void(
    args,
  )
  args.drop_locals()
  m_database_utils__cursor_long_to_content_values_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_database_utils__cursor_row_to_content_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"cursorRowToContentValues", b"(Landroid/database/Cursor;Landroid/content/ContentValues;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#cursorRowToContentValues(android.database.Cursor,%20android.content.ContentValues)>
pub fn[T0 : IsCursor, T1 : @AndroidContent.IsContentValues] DatabaseUtils::cursor_row_to_content_values(
  cursor : T0,
  values : T1,
) -> Unit {
  let args = m_database_utils__cursor_row_to_content_values.borrow_args(2)
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  let held1 = values.as_content_values().as_jobject()
  args.set_obj(1, held1)
  m_database_utils__cursor_row_to_content_values.invoke_static_void(args)
  m_database_utils__cursor_row_to_content_values.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_database_utils__cursor_short_to_content_values_if_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"cursorShortToContentValuesIfPresent", b"(Landroid/database/Cursor;Landroid/content/ContentValues;Ljava/lang/String;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#cursorShortToContentValuesIfPresent(android.database.Cursor,%20android.content.ContentValues,%20java.lang.String)>
pub fn[T0 : IsCursor, T1 : @AndroidContent.IsContentValues] DatabaseUtils::cursor_short_to_content_values_if_present(
  cursor : T0,
  values : T1,
  column : String,
) -> Unit {
  let args = m_database_utils__cursor_short_to_content_values_if_present.borrow_args(
    3,
  )
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  let held1 = values.as_content_values().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, column)
  m_database_utils__cursor_short_to_content_values_if_present.invoke_static_void(
    args,
  )
  args.drop_locals()
  m_database_utils__cursor_short_to_content_values_if_present.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_database_utils__cursor_string_to_content_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"cursorStringToContentValues", b"(Landroid/database/Cursor;Ljava/lang/String;Landroid/content/ContentValues;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#cursorStringToContentValues(android.database.Cursor,%20java.lang.String,%20android.content.ContentValues)>
pub fn[T0 : IsCursor, T2 : @AndroidContent.IsContentValues] DatabaseUtils::cursor_string_to_content_values(
  cursor : T0,
  field : String,
  values : T2,
) -> Unit {
  let args = m_database_utils__cursor_string_to_content_values.borrow_args(3)
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, field)
  let held2 = values.as_content_values().as_jobject()
  args.set_obj(2, held2)
  m_database_utils__cursor_string_to_content_values.invoke_static_void(args)
  args.drop_locals()
  m_database_utils__cursor_string_to_content_values.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_database_utils__cursor_string_to_content_values_if_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"cursorStringToContentValuesIfPresent", b"(Landroid/database/Cursor;Landroid/content/ContentValues;Ljava/lang/String;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#cursorStringToContentValuesIfPresent(android.database.Cursor,%20android.content.ContentValues,%20java.lang.String)>
pub fn[T0 : IsCursor, T1 : @AndroidContent.IsContentValues] DatabaseUtils::cursor_string_to_content_values_if_present(
  cursor : T0,
  values : T1,
  column : String,
) -> Unit {
  let args = m_database_utils__cursor_string_to_content_values_if_present.borrow_args(
    3,
  )
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  let held1 = values.as_content_values().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, column)
  m_database_utils__cursor_string_to_content_values_if_present.invoke_static_void(
    args,
  )
  args.drop_locals()
  m_database_utils__cursor_string_to_content_values_if_present.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_database_utils__cursor_string_to_content_values_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"cursorStringToContentValues", b"(Landroid/database/Cursor;Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#cursorStringToContentValues(android.database.Cursor,%20java.lang.String,%20android.content.ContentValues,%20java.lang.String)>
pub fn[T0 : IsCursor, T2 : @AndroidContent.IsContentValues] DatabaseUtils::cursor_string_to_content_values_string(
  cursor : T0,
  field : String,
  values : T2,
  key : String,
) -> Unit {
  let args = m_database_utils__cursor_string_to_content_values_string.borrow_args(
    4,
  )
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, field)
  let held2 = values.as_content_values().as_jobject()
  args.set_obj(2, held2)
  args.set_string(3, key)
  m_database_utils__cursor_string_to_content_values_string.invoke_static_void(
    args,
  )
  args.drop_locals()
  m_database_utils__cursor_string_to_content_values_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_database_utils__cursor_string_to_insert_helper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"cursorStringToInsertHelper", b"(Landroid/database/Cursor;Ljava/lang/String;Landroid/database/DatabaseUtils$InsertHelper;I)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#cursorStringToInsertHelper(android.database.Cursor,%20java.lang.String,%20android.database.DatabaseUtils.InsertHelper,%20int)>
pub fn[T0 : IsCursor, T2 : IsDatabaseUtils_InsertHelper] DatabaseUtils::cursor_string_to_insert_helper(
  cursor : T0,
  field : String,
  inserter : T2,
  index : Int32,
) -> Unit {
  let args = m_database_utils__cursor_string_to_insert_helper.borrow_args(4)
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, field)
  let held2 = inserter.as_database_utils_insert_helper().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, index)
  m_database_utils__cursor_string_to_insert_helper.invoke_static_void(args)
  args.drop_locals()
  m_database_utils__cursor_string_to_insert_helper.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_database_utils__dump_current_row : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"dumpCurrentRow", b"(Landroid/database/Cursor;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#dumpCurrentRow(android.database.Cursor)>
pub fn[T : IsCursor] DatabaseUtils::dump_current_row(cursor : T) -> Unit {
  m_database_utils__dump_current_row.invoke_static_void_obj(
    cursor.as_cursor().as_jobject(),
  )
}

///|
let m_database_utils__dump_current_row_print_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"dumpCurrentRow", b"(Landroid/database/Cursor;Ljava/io/PrintStream;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#dumpCurrentRow(android.database.Cursor,%20java.io.PrintStream)>
pub fn[T0 : IsCursor, T1 : @JavaIo.IsPrintStream] DatabaseUtils::dump_current_row_print_stream(
  cursor : T0,
  stream : T1,
) -> Unit {
  let args = m_database_utils__dump_current_row_print_stream.borrow_args(2)
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  let held1 = stream.as_print_stream().as_jobject()
  args.set_obj(1, held1)
  m_database_utils__dump_current_row_print_stream.invoke_static_void(args)
  m_database_utils__dump_current_row_print_stream.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_database_utils__dump_current_row_string_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"dumpCurrentRow", b"(Landroid/database/Cursor;Ljava/lang/StringBuilder;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#dumpCurrentRow(android.database.Cursor,%20java.lang.StringBuilder)>
pub fn[T0 : IsCursor, T1 : @JavaLang.IsStringBuilder] DatabaseUtils::dump_current_row_string_builder(
  cursor : T0,
  sb : T1,
) -> Unit {
  let args = m_database_utils__dump_current_row_string_builder.borrow_args(2)
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  let held1 = sb.as_string_builder().as_jobject()
  args.set_obj(1, held1)
  m_database_utils__dump_current_row_string_builder.invoke_static_void(args)
  m_database_utils__dump_current_row_string_builder.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_database_utils__dump_current_row_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"dumpCurrentRowToString", b"(Landroid/database/Cursor;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#dumpCurrentRowToString(android.database.Cursor)>
pub fn[T : IsCursor] DatabaseUtils::dump_current_row_to_string(
  cursor : T,
) -> String? {
  let value = m_database_utils__dump_current_row_to_string.invoke_static_string_obj(
    cursor.as_cursor().as_jobject(),
  )
  value
}

///|
let m_database_utils__dump_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"dumpCursor", b"(Landroid/database/Cursor;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#dumpCursor(android.database.Cursor)>
pub fn[T : IsCursor] DatabaseUtils::dump_cursor(cursor : T) -> Unit {
  m_database_utils__dump_cursor.invoke_static_void_obj(
    cursor.as_cursor().as_jobject(),
  )
}

///|
let m_database_utils__dump_cursor_print_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"dumpCursor", b"(Landroid/database/Cursor;Ljava/io/PrintStream;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#dumpCursor(android.database.Cursor,%20java.io.PrintStream)>
pub fn[T0 : IsCursor, T1 : @JavaIo.IsPrintStream] DatabaseUtils::dump_cursor_print_stream(
  cursor : T0,
  stream : T1,
) -> Unit {
  let args = m_database_utils__dump_cursor_print_stream.borrow_args(2)
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  let held1 = stream.as_print_stream().as_jobject()
  args.set_obj(1, held1)
  m_database_utils__dump_cursor_print_stream.invoke_static_void(args)
  m_database_utils__dump_cursor_print_stream.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_database_utils__dump_cursor_string_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"dumpCursor", b"(Landroid/database/Cursor;Ljava/lang/StringBuilder;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#dumpCursor(android.database.Cursor,%20java.lang.StringBuilder)>
pub fn[T0 : IsCursor, T1 : @JavaLang.IsStringBuilder] DatabaseUtils::dump_cursor_string_builder(
  cursor : T0,
  sb : T1,
) -> Unit {
  let args = m_database_utils__dump_cursor_string_builder.borrow_args(2)
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  let held1 = sb.as_string_builder().as_jobject()
  args.set_obj(1, held1)
  m_database_utils__dump_cursor_string_builder.invoke_static_void(args)
  m_database_utils__dump_cursor_string_builder.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_database_utils__dump_cursor_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"dumpCursorToString", b"(Landroid/database/Cursor;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#dumpCursorToString(android.database.Cursor)>
pub fn[T : IsCursor] DatabaseUtils::dump_cursor_to_string(
  cursor : T,
) -> String? {
  let value = m_database_utils__dump_cursor_to_string.invoke_static_string_obj(
    cursor.as_cursor().as_jobject(),
  )
  value
}

///|
let m_database_utils__get_collation_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"getCollationKey", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#getCollationKey(java.lang.String)>
pub fn DatabaseUtils::get_collation_key(name : String) -> String? {
  let args = m_database_utils__get_collation_key.borrow_args(1)
  args.set_string(0, name)
  let value = m_database_utils__get_collation_key.invoke_static_string(args)
  args.drop_locals()
  m_database_utils__get_collation_key.release_args()
  value
}

///|
let m_database_utils__get_hex_collation_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"getHexCollationKey", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#getHexCollationKey(java.lang.String)>
pub fn DatabaseUtils::get_hex_collation_key(name : String) -> String? {
  let args = m_database_utils__get_hex_collation_key.borrow_args(1)
  args.set_string(0, name)
  let value = m_database_utils__get_hex_collation_key.invoke_static_string(args)
  args.drop_locals()
  m_database_utils__get_hex_collation_key.release_args()
  value
}

///|
let m_database_utils__get_sql_statement_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"getSqlStatementType", b"(Ljava/lang/String;)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#getSqlStatementType(java.lang.String)>
pub fn DatabaseUtils::get_sql_statement_type(sql : String) -> Int32 {
  let args = m_database_utils__get_sql_statement_type.borrow_args(1)
  args.set_string(0, sql)
  let value = m_database_utils__get_sql_statement_type.invoke_static_i32(args)
  args.drop_locals()
  m_database_utils__get_sql_statement_type.release_args()
  value
}

///|
let m_database_utils__long_for_query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"longForQuery", b"(Landroid/database/sqlite/SQLiteStatement;[Ljava/lang/String;)J",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#longForQuery(android.database.sqlite.SQLiteStatement,%20java.lang.String[])>
pub fn DatabaseUtils::long_for_query(
  prog : @JniRuntime.JObject,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Int64 {
  let args = m_database_utils__long_for_query.borrow_args(2)
  let held0 = prog.as_jobject()
  args.set_obj(0, held0)
  let held1 = selection_args.as_jobject()
  args.set_obj(1, held1)
  let value = m_database_utils__long_for_query.invoke_static_i64(args)
  m_database_utils__long_for_query.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_database_utils__long_for_query_sq_lite_database_string_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"longForQuery", b"(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;[Ljava/lang/String;)J",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#longForQuery(android.database.sqlite.SQLiteDatabase,%20java.lang.String,%20java.lang.String[])>
pub fn DatabaseUtils::long_for_query_sq_lite_database_string_array_string(
  db : @JniRuntime.JObject,
  query : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Int64 {
  let args = m_database_utils__long_for_query_sq_lite_database_string_array_string.borrow_args(
    3,
  )
  let held0 = db.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, query)
  let held2 = selection_args.as_jobject()
  args.set_obj(2, held2)
  let value = m_database_utils__long_for_query_sq_lite_database_string_array_string.invoke_static_i64(
    args,
  )
  args.drop_locals()
  m_database_utils__long_for_query_sq_lite_database_string_array_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_database_utils__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#DatabaseUtils()>
pub fn DatabaseUtils::new() -> DatabaseUtils {
  let made = m_database_utils__new.invoke_new_0()
  match made {
    Some(obj) => DatabaseUtils::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DatabaseUtils::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_database_utils__query_num_entries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"queryNumEntries", b"(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)J",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#queryNumEntries(android.database.sqlite.SQLiteDatabase,%20java.lang.String)>
pub fn DatabaseUtils::query_num_entries(
  db : @JniRuntime.JObject,
  table : String,
) -> Int64 {
  let args = m_database_utils__query_num_entries.borrow_args(2)
  let held0 = db.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, table)
  let value = m_database_utils__query_num_entries.invoke_static_i64(args)
  args.drop_locals()
  m_database_utils__query_num_entries.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_database_utils__query_num_entries_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"queryNumEntries", b"(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)J",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#queryNumEntries(android.database.sqlite.SQLiteDatabase,%20java.lang.String,%20java.lang.String)>
pub fn DatabaseUtils::query_num_entries_string(
  db : @JniRuntime.JObject,
  table : String,
  selection : String,
) -> Int64 {
  let args = m_database_utils__query_num_entries_string.borrow_args(3)
  let held0 = db.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, table)
  args.set_string(2, selection)
  let value = m_database_utils__query_num_entries_string.invoke_static_i64(args)
  args.drop_locals()
  m_database_utils__query_num_entries_string.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_database_utils__query_num_entries_string_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"queryNumEntries", b"(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)J",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#queryNumEntries(android.database.sqlite.SQLiteDatabase,%20java.lang.String,%20java.lang.String,%20java.lang.String[])>
pub fn DatabaseUtils::query_num_entries_string_array_string(
  db : @JniRuntime.JObject,
  table : String,
  selection : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Int64 {
  let args = m_database_utils__query_num_entries_string_array_string.borrow_args(
    4,
  )
  let held0 = db.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, table)
  args.set_string(2, selection)
  let held3 = selection_args.as_jobject()
  args.set_obj(3, held3)
  let value = m_database_utils__query_num_entries_string_array_string.invoke_static_i64(
    args,
  )
  args.drop_locals()
  m_database_utils__query_num_entries_string_array_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_database_utils__read_exception_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"readExceptionFromParcel", b"(Landroid/os/Parcel;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#readExceptionFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] DatabaseUtils::read_exception_from_parcel(
  reply : T,
) -> Unit {
  m_database_utils__read_exception_from_parcel.invoke_static_void_obj(
    reply.as_parcel().as_jobject(),
  )
}

///|
let m_database_utils__read_exception_with_file_not_found_exception_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"readExceptionWithFileNotFoundExceptionFromParcel",
  b"(Landroid/os/Parcel;)V", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#readExceptionWithFileNotFoundExceptionFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] DatabaseUtils::read_exception_with_file_not_found_exception_from_parcel(
  reply : T,
) -> Unit raise @JniRuntime.JniError {
  m_database_utils__read_exception_with_file_not_found_exception_from_parcel.invoke_static_void_obj(
    reply.as_parcel().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_database_utils__read_exception_with_operation_application_exception_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"readExceptionWithOperationApplicationExceptionFromParcel",
  b"(Landroid/os/Parcel;)V", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#readExceptionWithOperationApplicationExceptionFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] DatabaseUtils::read_exception_with_operation_application_exception_from_parcel(
  reply : T,
) -> Unit raise @JniRuntime.JniError {
  m_database_utils__read_exception_with_operation_application_exception_from_parcel.invoke_static_void_obj(
    reply.as_parcel().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_database_utils__sql_escape_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"sqlEscapeString", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#sqlEscapeString(java.lang.String)>
pub fn DatabaseUtils::sql_escape_string(value : String) -> String? {
  let args = m_database_utils__sql_escape_string.borrow_args(1)
  args.set_string(0, value)
  let value = m_database_utils__sql_escape_string.invoke_static_string(args)
  args.drop_locals()
  m_database_utils__sql_escape_string.release_args()
  value
}

///|
let m_database_utils__string_for_query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"stringForQuery", b"(Landroid/database/sqlite/SQLiteStatement;[Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#stringForQuery(android.database.sqlite.SQLiteStatement,%20java.lang.String[])>
pub fn DatabaseUtils::string_for_query(
  prog : @JniRuntime.JObject,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> String? {
  let args = m_database_utils__string_for_query.borrow_args(2)
  let held0 = prog.as_jobject()
  args.set_obj(0, held0)
  let held1 = selection_args.as_jobject()
  args.set_obj(1, held1)
  let value = m_database_utils__string_for_query.invoke_static_string(args)
  m_database_utils__string_for_query.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_database_utils__string_for_query_sq_lite_database_string_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"stringForQuery", b"(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#stringForQuery(android.database.sqlite.SQLiteDatabase,%20java.lang.String,%20java.lang.String[])>
pub fn DatabaseUtils::string_for_query_sq_lite_database_string_array_string(
  db : @JniRuntime.JObject,
  query : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> String? {
  let args = m_database_utils__string_for_query_sq_lite_database_string_array_string.borrow_args(
    3,
  )
  let held0 = db.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, query)
  let held2 = selection_args.as_jobject()
  args.set_obj(2, held2)
  let value = m_database_utils__string_for_query_sq_lite_database_string_array_string.invoke_static_string(
    args,
  )
  args.drop_locals()
  m_database_utils__string_for_query_sq_lite_database_string_array_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_database_utils__write_exception_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils", b"writeExceptionToParcel", b"(Landroid/os/Parcel;Ljava/lang/Exception;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils#writeExceptionToParcel(android.os.Parcel,%20java.lang.Exception)>
pub fn[T0 : @AndroidOs.IsParcel, T1 : @JavaLang.IsException] DatabaseUtils::write_exception_to_parcel(
  reply : T0,
  e : T1,
) -> Unit {
  let args = m_database_utils__write_exception_to_parcel.borrow_args(2)
  let held0 = reply.as_parcel().as_jobject()
  args.set_obj(0, held0)
  let held1 = e.as_exception().as_jobject()
  args.set_obj(1, held1)
  m_database_utils__write_exception_to_parcel.invoke_static_void(args)
  m_database_utils__write_exception_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] DatabaseUtils::cast(
  obj : T,
) -> DatabaseUtils? {
  @JniRuntime.cast(obj.as_jobject())
}
