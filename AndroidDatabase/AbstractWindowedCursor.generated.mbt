///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor>
/// java: android.database.AbstractWindowedCursor
pub struct AbstractWindowedCursor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AbstractWindowedCursor with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AbstractWindowedCursor with fn from_jobject(
  obj,
) {
  AbstractWindowedCursor(obj)
}

///|
pub impl @JniRuntime.JavaObject for AbstractWindowedCursor with fn static_class_name() {
  Some(b"android/database/AbstractWindowedCursor")
}

///|
pub impl Eq for AbstractWindowedCursor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AbstractWindowedCursor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AbstractWindowedCursor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AbstractWindowedCursor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AbstractWindowedCursor with Eq::{equal, not_equal}

///|
pub extend AbstractWindowedCursor with Hash::{hash_combine, hash}

///|
pub extend AbstractWindowedCursor with Show::{output, to_string}

///|
pub impl @debug.Debug for AbstractWindowedCursor with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AbstractWindowedCursor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AbstractWindowedCursor with @debug.Debug::{to_repr}

///|
pub(open) trait IsAbstractWindowedCursor {
  fn as_abstract_windowed_cursor(Self) -> AbstractWindowedCursor
}

///|
pub impl IsAbstractWindowedCursor for AbstractWindowedCursor with fn as_abstract_windowed_cursor(
  self,
) {
  self
}

///|
pub extend AbstractWindowedCursor with IsAbstractWindowedCursor::{
  as_abstract_windowed_cursor,
}

///|
pub impl IsAbstractCursor for AbstractWindowedCursor with fn as_abstract_cursor(
  self,
) {
  AbstractCursor::from_jobject(self.0)
}

///|
pub extend AbstractWindowedCursor with IsAbstractCursor::{as_abstract_cursor}

///|
pub impl IsCrossProcessCursor for AbstractWindowedCursor with fn as_cross_process_cursor(
  self,
) {
  CrossProcessCursor::from_jobject(self.0)
}

///|
pub extend AbstractWindowedCursor with IsCrossProcessCursor::{
  as_cross_process_cursor,
}

///|
pub impl IsCursor for AbstractWindowedCursor with fn as_cursor(self) {
  Cursor::from_jobject(self.0)
}

///|
pub extend AbstractWindowedCursor with IsCursor::{as_cursor}

///|
pub impl @JavaIo.IsCloseable for AbstractWindowedCursor with fn as_closeable(
  self,
) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend AbstractWindowedCursor with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for AbstractWindowedCursor with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend AbstractWindowedCursor with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for AbstractWindowedCursor with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AbstractWindowedCursor with @JavaLang.IsObject::{as_object}

///|
let f_abstract_windowed_cursor__m_window : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/database/AbstractWindowedCursor", b"mWindow", b"Landroid/database/CursorWindow;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#mWindow>
pub fn AbstractWindowedCursor::get_m_window(
  self : AbstractWindowedCursor,
) -> CursorWindow? {
  match f_abstract_windowed_cursor__m_window.get_obj(self.0) {
    None => None
    Some(obj) => Some(CursorWindow::from_jobject(obj))
  }
}

///|
pub fn AbstractWindowedCursor::set_m_window(
  self : AbstractWindowedCursor,
  value : CursorWindow,
) -> Unit {
  f_abstract_windowed_cursor__m_window.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_abstract_windowed_cursor__check_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractWindowedCursor", b"checkPosition", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#checkPosition()>
pub fn AbstractWindowedCursor::check_position(
  self : AbstractWindowedCursor,
) -> Unit {
  m_abstract_windowed_cursor__check_position.invoke_void_0(self.0)
}

///|
let m_abstract_windowed_cursor__copy_string_to_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractWindowedCursor", b"copyStringToBuffer", b"(ILandroid/database/CharArrayBuffer;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#copyStringToBuffer(int,%20android.database.CharArrayBuffer)>
pub fn[T : IsCharArrayBuffer] AbstractWindowedCursor::copy_string_to_buffer(
  self : AbstractWindowedCursor,
  column_index : Int32,
  buffer : T,
) -> Unit {
  m_abstract_windowed_cursor__copy_string_to_buffer.invoke_void_i32_obj(
    self.0,
    column_index,
    buffer.as_char_array_buffer().as_jobject(),
  )
}

///|
let m_abstract_windowed_cursor__get_blob : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractWindowedCursor", b"getBlob", b"(I)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#getBlob(int)>
pub fn AbstractWindowedCursor::get_blob(
  self : AbstractWindowedCursor,
  column_index : Int32,
) -> @JniRuntime.JByteArray? {
  let value = m_abstract_windowed_cursor__get_blob.invoke_obj_i32(
    self.0,
    column_index,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_abstract_windowed_cursor__get_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractWindowedCursor", b"getDouble", b"(I)D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#getDouble(int)>
pub fn AbstractWindowedCursor::get_double(
  self : AbstractWindowedCursor,
  column_index : Int32,
) -> Double {
  let value = m_abstract_windowed_cursor__get_double.invoke_f64_i32(
    self.0,
    column_index,
  )
  value
}

///|
let m_abstract_windowed_cursor__get_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractWindowedCursor", b"getFloat", b"(I)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#getFloat(int)>
pub fn AbstractWindowedCursor::get_float(
  self : AbstractWindowedCursor,
  column_index : Int32,
) -> Float {
  let value = m_abstract_windowed_cursor__get_float.invoke_f32_i32(
    self.0,
    column_index,
  )
  value
}

///|
let m_abstract_windowed_cursor__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractWindowedCursor", b"getInt", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#getInt(int)>
pub fn AbstractWindowedCursor::get_int(
  self : AbstractWindowedCursor,
  column_index : Int32,
) -> Int32 {
  let value = m_abstract_windowed_cursor__get_int.invoke_i32_i32(
    self.0,
    column_index,
  )
  value
}

///|
let m_abstract_windowed_cursor__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractWindowedCursor", b"getLong", b"(I)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#getLong(int)>
pub fn AbstractWindowedCursor::get_long(
  self : AbstractWindowedCursor,
  column_index : Int32,
) -> Int64 {
  let value = m_abstract_windowed_cursor__get_long.invoke_i64_i32(
    self.0,
    column_index,
  )
  value
}

///|
let m_abstract_windowed_cursor__get_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractWindowedCursor", b"getShort", b"(I)S", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#getShort(int)>
pub fn AbstractWindowedCursor::get_short(
  self : AbstractWindowedCursor,
  column_index : Int32,
) -> Int16 {
  let args = m_abstract_windowed_cursor__get_short.borrow_args(1)
  args.set_i32(0, column_index)
  let value = m_abstract_windowed_cursor__get_short.invoke_i16(self.0, args)
  m_abstract_windowed_cursor__get_short.release_args()
  value
}

///|
let m_abstract_windowed_cursor__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractWindowedCursor", b"getString", b"(I)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#getString(int)>
pub fn AbstractWindowedCursor::get_string(
  self : AbstractWindowedCursor,
  column_index : Int32,
) -> String? {
  let value = m_abstract_windowed_cursor__get_string.invoke_string_i32(
    self.0,
    column_index,
  )
  value
}

///|
let m_abstract_windowed_cursor__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractWindowedCursor", b"getType", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#getType(int)>
pub fn AbstractWindowedCursor::get_type(
  self : AbstractWindowedCursor,
  column_index : Int32,
) -> Int32 {
  let value = m_abstract_windowed_cursor__get_type.invoke_i32_i32(
    self.0,
    column_index,
  )
  value
}

///|
let m_abstract_windowed_cursor__has_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractWindowedCursor", b"hasWindow", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#hasWindow()>
pub fn AbstractWindowedCursor::has_window(
  self : AbstractWindowedCursor,
) -> Bool {
  let value = m_abstract_windowed_cursor__has_window.invoke_bool_0(self.0)
  value
}

///|
let m_abstract_windowed_cursor__is_blob : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractWindowedCursor", b"isBlob", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#isBlob(int)>
pub fn AbstractWindowedCursor::is_blob(
  self : AbstractWindowedCursor,
  column_index : Int32,
) -> Bool {
  let value = m_abstract_windowed_cursor__is_blob.invoke_bool_i32(
    self.0,
    column_index,
  )
  value
}

///|
let m_abstract_windowed_cursor__is_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractWindowedCursor", b"isFloat", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#isFloat(int)>
pub fn AbstractWindowedCursor::is_float(
  self : AbstractWindowedCursor,
  column_index : Int32,
) -> Bool {
  let value = m_abstract_windowed_cursor__is_float.invoke_bool_i32(
    self.0,
    column_index,
  )
  value
}

///|
let m_abstract_windowed_cursor__is_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractWindowedCursor", b"isLong", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#isLong(int)>
pub fn AbstractWindowedCursor::is_long(
  self : AbstractWindowedCursor,
  column_index : Int32,
) -> Bool {
  let value = m_abstract_windowed_cursor__is_long.invoke_bool_i32(
    self.0,
    column_index,
  )
  value
}

///|
let m_abstract_windowed_cursor__is_null : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractWindowedCursor", b"isNull", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#isNull(int)>
pub fn AbstractWindowedCursor::is_null(
  self : AbstractWindowedCursor,
  column_index : Int32,
) -> Bool {
  let value = m_abstract_windowed_cursor__is_null.invoke_bool_i32(
    self.0,
    column_index,
  )
  value
}

///|
let m_abstract_windowed_cursor__is_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractWindowedCursor", b"isString", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#isString(int)>
pub fn AbstractWindowedCursor::is_string(
  self : AbstractWindowedCursor,
  column_index : Int32,
) -> Bool {
  let value = m_abstract_windowed_cursor__is_string.invoke_bool_i32(
    self.0,
    column_index,
  )
  value
}

///|
let m_abstract_windowed_cursor__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractWindowedCursor", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#AbstractWindowedCursor()>
pub fn AbstractWindowedCursor::new() -> AbstractWindowedCursor {
  let made = m_abstract_windowed_cursor__new.invoke_new_0()
  match made {
    Some(obj) => AbstractWindowedCursor::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbstractWindowedCursor::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_abstract_windowed_cursor__set_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractWindowedCursor", b"setWindow", b"(Landroid/database/CursorWindow;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#setWindow(android.database.CursorWindow)>
pub fn[T : IsCursorWindow] AbstractWindowedCursor::set_window(
  self : AbstractWindowedCursor,
  window : T,
) -> Unit {
  m_abstract_windowed_cursor__set_window.invoke_void_obj(
    self.0,
    window.as_cursor_window().as_jobject(),
  )
}

///|
let m_abstract_windowed_cursor__window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractWindowedCursor", b"getWindow", b"()Landroid/database/CursorWindow;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractWindowedCursor#getWindow()>
pub fn AbstractWindowedCursor::window(
  self : AbstractWindowedCursor,
) -> CursorWindow? {
  let value = m_abstract_windowed_cursor__window.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CursorWindow::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AbstractWindowedCursor::cast(
  obj : T,
) -> AbstractWindowedCursor? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getCount()>
pub fn AbstractWindowedCursor::count(self : AbstractWindowedCursor) -> Int32 {
  self.as_abstract_cursor().count()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getColumnNames()>
pub fn AbstractWindowedCursor::column_names(
  self : AbstractWindowedCursor,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_abstract_cursor().column_names()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getColumnCount()>
pub fn AbstractWindowedCursor::column_count(
  self : AbstractWindowedCursor,
) -> Int32 {
  self.as_abstract_cursor().column_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#deactivate()>
pub fn AbstractWindowedCursor::deactivate(
  self : AbstractWindowedCursor,
) -> Unit {
  self.as_abstract_cursor().deactivate()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#requery()>
pub fn AbstractWindowedCursor::requery(self : AbstractWindowedCursor) -> Bool {
  self.as_abstract_cursor().requery()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isClosed()>
pub fn AbstractWindowedCursor::is_closed(self : AbstractWindowedCursor) -> Bool {
  self.as_abstract_cursor().is_closed()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#close()>
pub fn AbstractWindowedCursor::close(self : AbstractWindowedCursor) -> Unit {
  self.as_abstract_cursor().close()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#onMove(int,%20int)>
pub fn AbstractWindowedCursor::on_move(
  self : AbstractWindowedCursor,
  old_position : Int32,
  new_position : Int32,
) -> Bool {
  self.as_abstract_cursor().on_move(old_position, new_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getPosition()>
pub fn AbstractWindowedCursor::position(self : AbstractWindowedCursor) -> Int32 {
  self.as_abstract_cursor().position()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToPosition(int)>
pub fn AbstractWindowedCursor::move_to_position(
  self : AbstractWindowedCursor,
  position : Int32,
) -> Bool {
  self.as_abstract_cursor().move_to_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#fillWindow(int,%20android.database.CursorWindow)>
pub fn[T : IsCursorWindow] AbstractWindowedCursor::fill_window(
  self : AbstractWindowedCursor,
  position : Int32,
  window : T,
) -> Unit {
  self.as_abstract_cursor().fill_window(position, window)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#move(int)>
pub fn AbstractWindowedCursor::move_(
  self : AbstractWindowedCursor,
  offset : Int32,
) -> Bool {
  self.as_abstract_cursor().move_(offset)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToFirst()>
pub fn AbstractWindowedCursor::move_to_first(
  self : AbstractWindowedCursor,
) -> Bool {
  self.as_abstract_cursor().move_to_first()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToLast()>
pub fn AbstractWindowedCursor::move_to_last(
  self : AbstractWindowedCursor,
) -> Bool {
  self.as_abstract_cursor().move_to_last()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToNext()>
pub fn AbstractWindowedCursor::move_to_next(
  self : AbstractWindowedCursor,
) -> Bool {
  self.as_abstract_cursor().move_to_next()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToPrevious()>
pub fn AbstractWindowedCursor::move_to_previous(
  self : AbstractWindowedCursor,
) -> Bool {
  self.as_abstract_cursor().move_to_previous()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isFirst()>
pub fn AbstractWindowedCursor::is_first(self : AbstractWindowedCursor) -> Bool {
  self.as_abstract_cursor().is_first()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isLast()>
pub fn AbstractWindowedCursor::is_last(self : AbstractWindowedCursor) -> Bool {
  self.as_abstract_cursor().is_last()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isBeforeFirst()>
pub fn AbstractWindowedCursor::is_before_first(
  self : AbstractWindowedCursor,
) -> Bool {
  self.as_abstract_cursor().is_before_first()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isAfterLast()>
pub fn AbstractWindowedCursor::is_after_last(
  self : AbstractWindowedCursor,
) -> Bool {
  self.as_abstract_cursor().is_after_last()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getColumnIndex(java.lang.String)>
pub fn AbstractWindowedCursor::get_column_index(
  self : AbstractWindowedCursor,
  column_name : String,
) -> Int32 {
  self.as_abstract_cursor().get_column_index(column_name)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getColumnIndexOrThrow(java.lang.String)>
pub fn AbstractWindowedCursor::get_column_index_or_throw(
  self : AbstractWindowedCursor,
  column_name : String,
) -> Int32 {
  self.as_abstract_cursor().get_column_index_or_throw(column_name)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getColumnName(int)>
pub fn AbstractWindowedCursor::get_column_name(
  self : AbstractWindowedCursor,
  column_index : Int32,
) -> String? {
  self.as_abstract_cursor().get_column_name(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#registerContentObserver(android.database.ContentObserver)>
pub fn[T : IsContentObserver] AbstractWindowedCursor::register_content_observer(
  self : AbstractWindowedCursor,
  observer : T,
) -> Unit {
  self.as_abstract_cursor().register_content_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#unregisterContentObserver(android.database.ContentObserver)>
pub fn[T : IsContentObserver] AbstractWindowedCursor::unregister_content_observer(
  self : AbstractWindowedCursor,
  observer : T,
) -> Unit {
  self.as_abstract_cursor().unregister_content_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : IsDataSetObserver] AbstractWindowedCursor::register_data_set_observer(
  self : AbstractWindowedCursor,
  observer : T,
) -> Unit {
  self.as_abstract_cursor().register_data_set_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : IsDataSetObserver] AbstractWindowedCursor::unregister_data_set_observer(
  self : AbstractWindowedCursor,
  observer : T,
) -> Unit {
  self.as_abstract_cursor().unregister_data_set_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#onChange(boolean)>
pub fn AbstractWindowedCursor::on_change(
  self : AbstractWindowedCursor,
  self_change : Bool,
) -> Unit {
  self.as_abstract_cursor().on_change(self_change)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#setNotificationUri(android.content.ContentResolver,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] AbstractWindowedCursor::set_notification_uri(
  self : AbstractWindowedCursor,
  cr : T0,
  notify_uri : T1,
) -> Unit {
  self.as_abstract_cursor().set_notification_uri(cr, notify_uri)
}

///|
/// signature: (Landroid/content/ContentResolver;Ljava/util/List<Landroid/net/Uri;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#setNotificationUris(android.content.ContentResolver,%20java.util.List)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @JavaUtil.IsList] AbstractWindowedCursor::set_notification_uris(
  self : AbstractWindowedCursor,
  cr : T0,
  notify_uris : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_abstract_cursor().set_notification_uris(cr, notify_uris)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getNotificationUri()>
pub fn AbstractWindowedCursor::notification_uri(
  self : AbstractWindowedCursor,
) -> @AndroidNet.Uri? {
  self.as_abstract_cursor().notification_uri()
}

///|
/// signature: ()Ljava/util/List<Landroid/net/Uri;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getNotificationUris()>
pub fn AbstractWindowedCursor::notification_uris(
  self : AbstractWindowedCursor,
) -> @JavaUtil.List[@AndroidNet.Uri]? raise @JniRuntime.JniError {
  self.as_abstract_cursor().notification_uris()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getWantsAllOnMoveCalls()>
pub fn AbstractWindowedCursor::wants_all_on_move_calls(
  self : AbstractWindowedCursor,
) -> Bool {
  self.as_abstract_cursor().wants_all_on_move_calls()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AbstractWindowedCursor::set_extras(
  self : AbstractWindowedCursor,
  extras : T,
) -> Unit {
  self.as_abstract_cursor().set_extras(extras)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getExtras()>
pub fn AbstractWindowedCursor::extras(
  self : AbstractWindowedCursor,
) -> @AndroidOs.Bundle? {
  self.as_abstract_cursor().extras()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#respond(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AbstractWindowedCursor::respond(
  self : AbstractWindowedCursor,
  extras : T,
) -> @AndroidOs.Bundle? {
  self.as_abstract_cursor().respond(extras)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isFieldUpdated(int)>
pub fn AbstractWindowedCursor::is_field_updated(
  self : AbstractWindowedCursor,
  column_index : Int32,
) -> Bool {
  self.as_abstract_cursor().is_field_updated(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getUpdatedField(int)>
pub fn AbstractWindowedCursor::get_updated_field(
  self : AbstractWindowedCursor,
  column_index : Int32,
) -> @JavaLang.Object? {
  self.as_abstract_cursor().get_updated_field(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#finalize()>
pub fn AbstractWindowedCursor::finalize(self : AbstractWindowedCursor) -> Unit {
  self.as_abstract_cursor().finalize()
}
