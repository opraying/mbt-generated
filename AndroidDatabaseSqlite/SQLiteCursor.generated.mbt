///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCursor>
/// java: android.database.sqlite.SQLiteCursor
pub struct SQLiteCursor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SQLiteCursor with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SQLiteCursor with fn from_jobject(obj) {
  SQLiteCursor(obj)
}

///|
pub impl @JniRuntime.JavaObject for SQLiteCursor with fn static_class_name() {
  Some(b"android/database/sqlite/SQLiteCursor")
}

///|
pub impl Eq for SQLiteCursor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SQLiteCursor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SQLiteCursor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SQLiteCursor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SQLiteCursor with Eq::{equal, not_equal}

///|
pub extend SQLiteCursor with Hash::{hash_combine, hash}

///|
pub extend SQLiteCursor with Show::{output, to_string}

///|
pub impl @debug.Debug for SQLiteCursor with fn to_repr(self) {
  @debug.Repr::opaque_("SQLiteCursor", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SQLiteCursor with @debug.Debug::{to_repr}

///|
pub(open) trait IsSQLiteCursor {
  fn as_sq_lite_cursor(Self) -> SQLiteCursor
}

///|
pub impl IsSQLiteCursor for SQLiteCursor with fn as_sq_lite_cursor(self) {
  self
}

///|
pub extend SQLiteCursor with IsSQLiteCursor::{as_sq_lite_cursor}

///|
pub impl @AndroidDatabase.IsAbstractCursor for SQLiteCursor with fn as_abstract_cursor(
  self,
) {
  @AndroidDatabase.AbstractCursor::from_jobject(self.0)
}

///|
pub extend SQLiteCursor with @AndroidDatabase.IsAbstractCursor::{
  as_abstract_cursor,
}

///|
pub impl @AndroidDatabase.IsAbstractWindowedCursor for SQLiteCursor with fn as_abstract_windowed_cursor(
  self,
) {
  @AndroidDatabase.AbstractWindowedCursor::from_jobject(self.0)
}

///|
pub extend SQLiteCursor with @AndroidDatabase.IsAbstractWindowedCursor::{
  as_abstract_windowed_cursor,
}

///|
pub impl @AndroidDatabase.IsCrossProcessCursor for SQLiteCursor with fn as_cross_process_cursor(
  self,
) {
  @AndroidDatabase.CrossProcessCursor::from_jobject(self.0)
}

///|
pub extend SQLiteCursor with @AndroidDatabase.IsCrossProcessCursor::{
  as_cross_process_cursor,
}

///|
pub impl @AndroidDatabase.IsCursor for SQLiteCursor with fn as_cursor(self) {
  @AndroidDatabase.Cursor::from_jobject(self.0)
}

///|
pub extend SQLiteCursor with @AndroidDatabase.IsCursor::{as_cursor}

///|
pub impl @JavaIo.IsCloseable for SQLiteCursor with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend SQLiteCursor with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for SQLiteCursor with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend SQLiteCursor with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for SQLiteCursor with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SQLiteCursor with @JavaLang.IsObject::{as_object}

///|
let m_sq_lite_cursor__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteCursor", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCursor#close()>
pub fn SQLiteCursor::close(self : SQLiteCursor) -> Unit {
  m_sq_lite_cursor__close.invoke_void_0(self.0)
}

///|
let m_sq_lite_cursor__column_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteCursor", b"getColumnNames", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCursor#getColumnNames()>
pub fn SQLiteCursor::column_names(
  self : SQLiteCursor,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_sq_lite_cursor__column_names.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_sq_lite_cursor__count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteCursor", b"getCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCursor#getCount()>
pub fn SQLiteCursor::count(self : SQLiteCursor) -> Int32 {
  let value = m_sq_lite_cursor__count.invoke_i32_0(self.0)
  value
}

///|
let m_sq_lite_cursor__database : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteCursor", b"getDatabase", b"()Landroid/database/sqlite/SQLiteDatabase;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCursor#getDatabase()>
pub fn SQLiteCursor::database(self : SQLiteCursor) -> SQLiteDatabase? {
  let value = m_sq_lite_cursor__database.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SQLiteDatabase::from_jobject(obj))
  }
}

///|
let m_sq_lite_cursor__deactivate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteCursor", b"deactivate", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCursor#deactivate()>
pub fn SQLiteCursor::deactivate(self : SQLiteCursor) -> Unit {
  m_sq_lite_cursor__deactivate.invoke_void_0(self.0)
}

///|
let m_sq_lite_cursor__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteCursor", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCursor#finalize()>
pub fn SQLiteCursor::finalize(self : SQLiteCursor) -> Unit {
  m_sq_lite_cursor__finalize.invoke_void_0(self.0)
}

///|
let m_sq_lite_cursor__get_column_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteCursor", b"getColumnIndex", b"(Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCursor#getColumnIndex(java.lang.String)>
pub fn SQLiteCursor::get_column_index(
  self : SQLiteCursor,
  column_name : String,
) -> Int32 {
  let args = m_sq_lite_cursor__get_column_index.borrow_args(1)
  args.set_string(0, column_name)
  let value = m_sq_lite_cursor__get_column_index.invoke_i32(self.0, args)
  args.drop_locals()
  m_sq_lite_cursor__get_column_index.release_args()
  value
}

///|
let m_sq_lite_cursor__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteCursor", b"<init>", b"(Landroid/database/sqlite/SQLiteDatabase;Landroid/database/sqlite/SQLiteCursorDriver;Ljava/lang/String;Landroid/database/sqlite/SQLiteQuery;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCursor#SQLiteCursor(android.database.sqlite.SQLiteDatabase,%20android.database.sqlite.SQLiteCursorDriver,%20java.lang.String,%20android.database.sqlite.SQLiteQuery)>
pub fn[T0 : IsSQLiteDatabase, T1 : IsSQLiteCursorDriver, T3 : IsSQLiteQuery] SQLiteCursor::new(
  db : T0,
  driver : T1,
  edit_table : String,
  query : T3,
) -> SQLiteCursor {
  let args = m_sq_lite_cursor__new.borrow_args(4)
  let held0 = db.as_sq_lite_database().as_jobject()
  args.set_obj(0, held0)
  let held1 = driver.as_sq_lite_cursor_driver().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, edit_table)
  let held3 = query.as_sq_lite_query().as_jobject()
  args.set_obj(3, held3)
  let made = m_sq_lite_cursor__new.invoke_new(args)
  args.drop_locals()
  m_sq_lite_cursor__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => SQLiteCursor::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLiteCursor::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sq_lite_cursor__new_sq_lite_cursor_driver_string_sq_lite_query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteCursor", b"<init>", b"(Landroid/database/sqlite/SQLiteCursorDriver;Ljava/lang/String;Landroid/database/sqlite/SQLiteQuery;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCursor#SQLiteCursor(android.database.sqlite.SQLiteCursorDriver,%20java.lang.String,%20android.database.sqlite.SQLiteQuery)>
pub fn[T0 : IsSQLiteCursorDriver, T2 : IsSQLiteQuery] SQLiteCursor::new_sq_lite_cursor_driver_string_sq_lite_query(
  driver : T0,
  edit_table : String,
  query : T2,
) -> SQLiteCursor {
  let args = m_sq_lite_cursor__new_sq_lite_cursor_driver_string_sq_lite_query.borrow_args(
    3,
  )
  let held0 = driver.as_sq_lite_cursor_driver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, edit_table)
  let held2 = query.as_sq_lite_query().as_jobject()
  args.set_obj(2, held2)
  let made = m_sq_lite_cursor__new_sq_lite_cursor_driver_string_sq_lite_query.invoke_new(
    args,
  )
  args.drop_locals()
  m_sq_lite_cursor__new_sq_lite_cursor_driver_string_sq_lite_query.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => SQLiteCursor::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLiteCursor::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sq_lite_cursor__on_move : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteCursor", b"onMove", b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCursor#onMove(int,%20int)>
pub fn SQLiteCursor::on_move(
  self : SQLiteCursor,
  old_position : Int32,
  new_position : Int32,
) -> Bool {
  let args = m_sq_lite_cursor__on_move.borrow_args(2)
  args.set_i32(0, old_position)
  args.set_i32(1, new_position)
  let value = m_sq_lite_cursor__on_move.invoke_bool(self.0, args)
  m_sq_lite_cursor__on_move.release_args()
  value
}

///|
let m_sq_lite_cursor__requery : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteCursor", b"requery", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCursor#requery()>
pub fn SQLiteCursor::requery(self : SQLiteCursor) -> Bool {
  let value = m_sq_lite_cursor__requery.invoke_bool_0(self.0)
  value
}

///|
let m_sq_lite_cursor__set_fill_window_forward_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteCursor", b"setFillWindowForwardOnly", b"(Z)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCursor#setFillWindowForwardOnly(boolean)>
pub fn SQLiteCursor::set_fill_window_forward_only(
  self : SQLiteCursor,
  fill_window_forward_only : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_sq_lite_cursor__set_fill_window_forward_only.invoke_void_bool(
    self.0,
    fill_window_forward_only,
  )
}

///|
pub fn SQLiteCursor::set_fill_window_forward_only_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_sq_lite_cursor__set_selection_arguments : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteCursor", b"setSelectionArguments", b"([Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCursor#setSelectionArguments(java.lang.String[])>
pub fn SQLiteCursor::set_selection_arguments(
  self : SQLiteCursor,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  m_sq_lite_cursor__set_selection_arguments.invoke_void_obj(
    self.0,
    selection_args.as_jobject(),
  )
}

///|
let m_sq_lite_cursor__set_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteCursor", b"setWindow", b"(Landroid/database/CursorWindow;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCursor#setWindow(android.database.CursorWindow)>
pub fn[T : @AndroidDatabase.IsCursorWindow] SQLiteCursor::set_window(
  self : SQLiteCursor,
  window : T,
) -> Unit {
  m_sq_lite_cursor__set_window.invoke_void_obj(
    self.0,
    window.as_cursor_window().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SQLiteCursor::cast(obj : T) -> SQLiteCursor? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#getBlob(int)>
pub fn SQLiteCursor::get_blob(
  self : SQLiteCursor,
  column_index : Int32,
) -> @JniRuntime.JByteArray? {
  self.as_abstract_windowed_cursor().get_blob(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#getString(int)>
pub fn SQLiteCursor::get_string(
  self : SQLiteCursor,
  column_index : Int32,
) -> String? {
  self.as_abstract_windowed_cursor().get_string(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#copyStringToBuffer(int,%20android.database.CharArrayBuffer)>
pub fn[T : @AndroidDatabase.IsCharArrayBuffer] SQLiteCursor::copy_string_to_buffer(
  self : SQLiteCursor,
  column_index : Int32,
  buffer : T,
) -> Unit {
  self.as_abstract_windowed_cursor().copy_string_to_buffer(column_index, buffer)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#getShort(int)>
pub fn SQLiteCursor::get_short(
  self : SQLiteCursor,
  column_index : Int32,
) -> Int16 {
  self.as_abstract_windowed_cursor().get_short(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#getInt(int)>
pub fn SQLiteCursor::get_int(
  self : SQLiteCursor,
  column_index : Int32,
) -> Int32 {
  self.as_abstract_windowed_cursor().get_int(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#getLong(int)>
pub fn SQLiteCursor::get_long(
  self : SQLiteCursor,
  column_index : Int32,
) -> Int64 {
  self.as_abstract_windowed_cursor().get_long(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#getFloat(int)>
pub fn SQLiteCursor::get_float(
  self : SQLiteCursor,
  column_index : Int32,
) -> Float {
  self.as_abstract_windowed_cursor().get_float(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#getDouble(int)>
pub fn SQLiteCursor::get_double(
  self : SQLiteCursor,
  column_index : Int32,
) -> Double {
  self.as_abstract_windowed_cursor().get_double(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#isNull(int)>
pub fn SQLiteCursor::is_null(self : SQLiteCursor, column_index : Int32) -> Bool {
  self.as_abstract_windowed_cursor().is_null(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#isBlob(int)>
pub fn SQLiteCursor::is_blob(self : SQLiteCursor, column_index : Int32) -> Bool {
  self.as_abstract_windowed_cursor().is_blob(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#isString(int)>
pub fn SQLiteCursor::is_string(
  self : SQLiteCursor,
  column_index : Int32,
) -> Bool {
  self.as_abstract_windowed_cursor().is_string(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#isLong(int)>
pub fn SQLiteCursor::is_long(self : SQLiteCursor, column_index : Int32) -> Bool {
  self.as_abstract_windowed_cursor().is_long(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#isFloat(int)>
pub fn SQLiteCursor::is_float(
  self : SQLiteCursor,
  column_index : Int32,
) -> Bool {
  self.as_abstract_windowed_cursor().is_float(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#getType(int)>
pub fn SQLiteCursor::get_type(
  self : SQLiteCursor,
  column_index : Int32,
) -> Int32 {
  self.as_abstract_windowed_cursor().get_type(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#checkPosition()>
pub fn SQLiteCursor::check_position(self : SQLiteCursor) -> Unit {
  self.as_abstract_windowed_cursor().check_position()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#getWindow()>
pub fn SQLiteCursor::window(
  self : SQLiteCursor,
) -> @AndroidDatabase.CursorWindow? {
  self.as_abstract_windowed_cursor().window()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#hasWindow()>
pub fn SQLiteCursor::has_window(self : SQLiteCursor) -> Bool {
  self.as_abstract_windowed_cursor().has_window()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getColumnCount()>
pub fn SQLiteCursor::column_count(self : SQLiteCursor) -> Int32 {
  self.as_abstract_cursor().column_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isClosed()>
pub fn SQLiteCursor::is_closed(self : SQLiteCursor) -> Bool {
  self.as_abstract_cursor().is_closed()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getPosition()>
pub fn SQLiteCursor::position(self : SQLiteCursor) -> Int32 {
  self.as_abstract_cursor().position()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToPosition(int)>
pub fn SQLiteCursor::move_to_position(
  self : SQLiteCursor,
  position : Int32,
) -> Bool {
  self.as_abstract_cursor().move_to_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#fillWindow(int,%20android.database.CursorWindow)>
pub fn[T : @AndroidDatabase.IsCursorWindow] SQLiteCursor::fill_window(
  self : SQLiteCursor,
  position : Int32,
  window : T,
) -> Unit {
  self.as_abstract_cursor().fill_window(position, window)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#move(int)>
pub fn SQLiteCursor::move_(self : SQLiteCursor, offset : Int32) -> Bool {
  self.as_abstract_cursor().move_(offset)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToFirst()>
pub fn SQLiteCursor::move_to_first(self : SQLiteCursor) -> Bool {
  self.as_abstract_cursor().move_to_first()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToLast()>
pub fn SQLiteCursor::move_to_last(self : SQLiteCursor) -> Bool {
  self.as_abstract_cursor().move_to_last()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToNext()>
pub fn SQLiteCursor::move_to_next(self : SQLiteCursor) -> Bool {
  self.as_abstract_cursor().move_to_next()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToPrevious()>
pub fn SQLiteCursor::move_to_previous(self : SQLiteCursor) -> Bool {
  self.as_abstract_cursor().move_to_previous()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isFirst()>
pub fn SQLiteCursor::is_first(self : SQLiteCursor) -> Bool {
  self.as_abstract_cursor().is_first()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isLast()>
pub fn SQLiteCursor::is_last(self : SQLiteCursor) -> Bool {
  self.as_abstract_cursor().is_last()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isBeforeFirst()>
pub fn SQLiteCursor::is_before_first(self : SQLiteCursor) -> Bool {
  self.as_abstract_cursor().is_before_first()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isAfterLast()>
pub fn SQLiteCursor::is_after_last(self : SQLiteCursor) -> Bool {
  self.as_abstract_cursor().is_after_last()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getColumnIndexOrThrow(java.lang.String)>
pub fn SQLiteCursor::get_column_index_or_throw(
  self : SQLiteCursor,
  column_name : String,
) -> Int32 {
  self.as_abstract_cursor().get_column_index_or_throw(column_name)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getColumnName(int)>
pub fn SQLiteCursor::get_column_name(
  self : SQLiteCursor,
  column_index : Int32,
) -> String? {
  self.as_abstract_cursor().get_column_name(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#registerContentObserver(android.database.ContentObserver)>
pub fn[T : @AndroidDatabase.IsContentObserver] SQLiteCursor::register_content_observer(
  self : SQLiteCursor,
  observer : T,
) -> Unit {
  self.as_abstract_cursor().register_content_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#unregisterContentObserver(android.database.ContentObserver)>
pub fn[T : @AndroidDatabase.IsContentObserver] SQLiteCursor::unregister_content_observer(
  self : SQLiteCursor,
  observer : T,
) -> Unit {
  self.as_abstract_cursor().unregister_content_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] SQLiteCursor::register_data_set_observer(
  self : SQLiteCursor,
  observer : T,
) -> Unit {
  self.as_abstract_cursor().register_data_set_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] SQLiteCursor::unregister_data_set_observer(
  self : SQLiteCursor,
  observer : T,
) -> Unit {
  self.as_abstract_cursor().unregister_data_set_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#onChange(boolean)>
pub fn SQLiteCursor::on_change(self : SQLiteCursor, self_change : Bool) -> Unit {
  self.as_abstract_cursor().on_change(self_change)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#setNotificationUri(android.content.ContentResolver,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] SQLiteCursor::set_notification_uri(
  self : SQLiteCursor,
  cr : T0,
  notify_uri : T1,
) -> Unit {
  self.as_abstract_cursor().set_notification_uri(cr, notify_uri)
}

///|
/// signature: (Landroid/content/ContentResolver;Ljava/util/List<Landroid/net/Uri;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#setNotificationUris(android.content.ContentResolver,%20java.util.List)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @JavaUtil.IsList] SQLiteCursor::set_notification_uris(
  self : SQLiteCursor,
  cr : T0,
  notify_uris : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_abstract_cursor().set_notification_uris(cr, notify_uris)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getNotificationUri()>
pub fn SQLiteCursor::notification_uri(self : SQLiteCursor) -> @AndroidNet.Uri? {
  self.as_abstract_cursor().notification_uri()
}

///|
/// signature: ()Ljava/util/List<Landroid/net/Uri;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getNotificationUris()>
pub fn SQLiteCursor::notification_uris(
  self : SQLiteCursor,
) -> @JavaUtil.List[@AndroidNet.Uri]? raise @JniRuntime.JniError {
  self.as_abstract_cursor().notification_uris()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getWantsAllOnMoveCalls()>
pub fn SQLiteCursor::wants_all_on_move_calls(self : SQLiteCursor) -> Bool {
  self.as_abstract_cursor().wants_all_on_move_calls()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] SQLiteCursor::set_extras(
  self : SQLiteCursor,
  extras : T,
) -> Unit {
  self.as_abstract_cursor().set_extras(extras)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getExtras()>
pub fn SQLiteCursor::extras(self : SQLiteCursor) -> @AndroidOs.Bundle? {
  self.as_abstract_cursor().extras()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#respond(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] SQLiteCursor::respond(
  self : SQLiteCursor,
  extras : T,
) -> @AndroidOs.Bundle? {
  self.as_abstract_cursor().respond(extras)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isFieldUpdated(int)>
pub fn SQLiteCursor::is_field_updated(
  self : SQLiteCursor,
  column_index : Int32,
) -> Bool {
  self.as_abstract_cursor().is_field_updated(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getUpdatedField(int)>
pub fn SQLiteCursor::get_updated_field(
  self : SQLiteCursor,
  column_index : Int32,
) -> @JavaLang.Object? {
  self.as_abstract_cursor().get_updated_field(column_index)
}
