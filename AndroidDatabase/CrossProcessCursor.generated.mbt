///|
/// Docs: <https://developer.android.com/reference/android/database/CrossProcessCursor>
/// java: android.database.CrossProcessCursor
pub struct CrossProcessCursor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CrossProcessCursor with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CrossProcessCursor with fn from_jobject(obj) {
  CrossProcessCursor(obj)
}

///|
pub impl @JniRuntime.JavaObject for CrossProcessCursor with fn static_class_name() {
  Some(b"android/database/CrossProcessCursor")
}

///|
pub impl Eq for CrossProcessCursor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CrossProcessCursor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CrossProcessCursor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CrossProcessCursor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CrossProcessCursor with Eq::{equal, not_equal}

///|
pub extend CrossProcessCursor with Hash::{hash_combine, hash}

///|
pub extend CrossProcessCursor with Show::{output, to_string}

///|
pub impl @debug.Debug for CrossProcessCursor with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CrossProcessCursor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CrossProcessCursor with @debug.Debug::{to_repr}

///|
pub(open) trait IsCrossProcessCursor {
  fn as_cross_process_cursor(Self) -> CrossProcessCursor
}

///|
pub impl IsCrossProcessCursor for CrossProcessCursor with fn as_cross_process_cursor(
  self,
) {
  self
}

///|
pub extend CrossProcessCursor with IsCrossProcessCursor::{
  as_cross_process_cursor,
}

///|
pub impl IsCursor for CrossProcessCursor with fn as_cursor(self) {
  Cursor::from_jobject(self.0)
}

///|
pub extend CrossProcessCursor with IsCursor::{as_cursor}

///|
pub impl @JavaIo.IsCloseable for CrossProcessCursor with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend CrossProcessCursor with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for CrossProcessCursor with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend CrossProcessCursor with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for CrossProcessCursor with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CrossProcessCursor with @JavaLang.IsObject::{as_object}

///|
let m_cross_process_cursor__fill_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CrossProcessCursor", b"fillWindow", b"(ILandroid/database/CursorWindow;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CrossProcessCursor#fillWindow(int,%20android.database.CursorWindow)>
pub fn[T : IsCursorWindow] CrossProcessCursor::fill_window(
  self : CrossProcessCursor,
  arg0 : Int32,
  arg1 : T,
) -> Unit {
  m_cross_process_cursor__fill_window.invoke_void_i32_obj(
    self.0,
    arg0,
    arg1.as_cursor_window().as_jobject(),
  )
}

///|
let m_cross_process_cursor__on_move : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CrossProcessCursor", b"onMove", b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CrossProcessCursor#onMove(int,%20int)>
pub fn CrossProcessCursor::on_move(
  self : CrossProcessCursor,
  arg0 : Int32,
  arg1 : Int32,
) -> Bool {
  let args = m_cross_process_cursor__on_move.borrow_args(2)
  args.set_i32(0, arg0)
  args.set_i32(1, arg1)
  let value = m_cross_process_cursor__on_move.invoke_bool(self.0, args)
  m_cross_process_cursor__on_move.release_args()
  value
}

///|
let m_cross_process_cursor__window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CrossProcessCursor", b"getWindow", b"()Landroid/database/CursorWindow;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CrossProcessCursor#getWindow()>
pub fn CrossProcessCursor::window(self : CrossProcessCursor) -> CursorWindow? {
  let value = m_cross_process_cursor__window.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CursorWindow::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CrossProcessCursor::cast(
  obj : T,
) -> CrossProcessCursor? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getCount()>
pub fn CrossProcessCursor::count(self : CrossProcessCursor) -> Int32 {
  self.as_cursor().count()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getPosition()>
pub fn CrossProcessCursor::position(self : CrossProcessCursor) -> Int32 {
  self.as_cursor().position()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#move(int)>
pub fn CrossProcessCursor::move_(
  self : CrossProcessCursor,
  arg0 : Int32,
) -> Bool {
  self.as_cursor().move_(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#moveToPosition(int)>
pub fn CrossProcessCursor::move_to_position(
  self : CrossProcessCursor,
  arg0 : Int32,
) -> Bool {
  self.as_cursor().move_to_position(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#moveToFirst()>
pub fn CrossProcessCursor::move_to_first(self : CrossProcessCursor) -> Bool {
  self.as_cursor().move_to_first()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#moveToLast()>
pub fn CrossProcessCursor::move_to_last(self : CrossProcessCursor) -> Bool {
  self.as_cursor().move_to_last()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#moveToNext()>
pub fn CrossProcessCursor::move_to_next(self : CrossProcessCursor) -> Bool {
  self.as_cursor().move_to_next()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#moveToPrevious()>
pub fn CrossProcessCursor::move_to_previous(self : CrossProcessCursor) -> Bool {
  self.as_cursor().move_to_previous()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#isFirst()>
pub fn CrossProcessCursor::is_first(self : CrossProcessCursor) -> Bool {
  self.as_cursor().is_first()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#isLast()>
pub fn CrossProcessCursor::is_last(self : CrossProcessCursor) -> Bool {
  self.as_cursor().is_last()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#isBeforeFirst()>
pub fn CrossProcessCursor::is_before_first(self : CrossProcessCursor) -> Bool {
  self.as_cursor().is_before_first()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#isAfterLast()>
pub fn CrossProcessCursor::is_after_last(self : CrossProcessCursor) -> Bool {
  self.as_cursor().is_after_last()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getColumnIndex(java.lang.String)>
pub fn CrossProcessCursor::get_column_index(
  self : CrossProcessCursor,
  arg0 : String,
) -> Int32 {
  self.as_cursor().get_column_index(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getColumnIndexOrThrow(java.lang.String)>
pub fn CrossProcessCursor::get_column_index_or_throw(
  self : CrossProcessCursor,
  arg0 : String,
) -> Int32 {
  self.as_cursor().get_column_index_or_throw(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getColumnName(int)>
pub fn CrossProcessCursor::get_column_name(
  self : CrossProcessCursor,
  arg0 : Int32,
) -> String? {
  self.as_cursor().get_column_name(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getColumnNames()>
pub fn CrossProcessCursor::column_names(
  self : CrossProcessCursor,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_cursor().column_names()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getColumnCount()>
pub fn CrossProcessCursor::column_count(self : CrossProcessCursor) -> Int32 {
  self.as_cursor().column_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getBlob(int)>
pub fn CrossProcessCursor::get_blob(
  self : CrossProcessCursor,
  arg0 : Int32,
) -> @JniRuntime.JByteArray? {
  self.as_cursor().get_blob(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getString(int)>
pub fn CrossProcessCursor::get_string(
  self : CrossProcessCursor,
  arg0 : Int32,
) -> String? {
  self.as_cursor().get_string(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#copyStringToBuffer(int,%20android.database.CharArrayBuffer)>
pub fn[T : IsCharArrayBuffer] CrossProcessCursor::copy_string_to_buffer(
  self : CrossProcessCursor,
  arg0 : Int32,
  arg1 : T,
) -> Unit {
  self.as_cursor().copy_string_to_buffer(arg0, arg1)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getShort(int)>
pub fn CrossProcessCursor::get_short(
  self : CrossProcessCursor,
  arg0 : Int32,
) -> Int16 {
  self.as_cursor().get_short(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getInt(int)>
pub fn CrossProcessCursor::get_int(
  self : CrossProcessCursor,
  column_index : Int32,
) -> Int32 {
  self.as_cursor().get_int(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getLong(int)>
pub fn CrossProcessCursor::get_long(
  self : CrossProcessCursor,
  column_index : Int32,
) -> Int64 {
  self.as_cursor().get_long(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getFloat(int)>
pub fn CrossProcessCursor::get_float(
  self : CrossProcessCursor,
  id : Int32,
) -> Float {
  self.as_cursor().get_float(id)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getDouble(int)>
pub fn CrossProcessCursor::get_double(
  self : CrossProcessCursor,
  arg0 : Int32,
) -> Double {
  self.as_cursor().get_double(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getType(int)>
pub fn CrossProcessCursor::get_type(
  self : CrossProcessCursor,
  arg0 : Int32,
) -> Int32 {
  self.as_cursor().get_type(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#isNull(int)>
pub fn CrossProcessCursor::is_null(
  self : CrossProcessCursor,
  arg0 : Int32,
) -> Bool {
  self.as_cursor().is_null(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#deactivate()>
pub fn CrossProcessCursor::deactivate(self : CrossProcessCursor) -> Unit {
  self.as_cursor().deactivate()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#requery()>
pub fn CrossProcessCursor::requery(self : CrossProcessCursor) -> Bool {
  self.as_cursor().requery()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#close()>
pub fn CrossProcessCursor::close(self : CrossProcessCursor) -> Unit {
  self.as_cursor().close()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#isClosed()>
pub fn CrossProcessCursor::is_closed(self : CrossProcessCursor) -> Bool {
  self.as_cursor().is_closed()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#registerContentObserver(android.database.ContentObserver)>
pub fn[T : IsContentObserver] CrossProcessCursor::register_content_observer(
  self : CrossProcessCursor,
  arg0 : T,
) -> Unit {
  self.as_cursor().register_content_observer(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#unregisterContentObserver(android.database.ContentObserver)>
pub fn[T : IsContentObserver] CrossProcessCursor::unregister_content_observer(
  self : CrossProcessCursor,
  observer : T,
) -> Unit {
  self.as_cursor().unregister_content_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : IsDataSetObserver] CrossProcessCursor::register_data_set_observer(
  self : CrossProcessCursor,
  observer : T,
) -> Unit {
  self.as_cursor().register_data_set_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : IsDataSetObserver] CrossProcessCursor::unregister_data_set_observer(
  self : CrossProcessCursor,
  observer : T,
) -> Unit {
  self.as_cursor().unregister_data_set_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#setNotificationUri(android.content.ContentResolver,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] CrossProcessCursor::set_notification_uri(
  self : CrossProcessCursor,
  arg0 : T0,
  arg1 : T1,
) -> Unit {
  self.as_cursor().set_notification_uri(arg0, arg1)
}

///|
/// signature: (Landroid/content/ContentResolver;Ljava/util/List<Landroid/net/Uri;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/Cursor#setNotificationUris(android.content.ContentResolver,%20java.util.List)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @JavaUtil.IsList] CrossProcessCursor::set_notification_uris(
  self : CrossProcessCursor,
  cr : T0,
  uris : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_cursor().set_notification_uris(cr, uris)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getNotificationUri()>
pub fn CrossProcessCursor::notification_uri(
  self : CrossProcessCursor,
) -> @AndroidNet.Uri? {
  self.as_cursor().notification_uri()
}

///|
/// signature: ()Ljava/util/List<Landroid/net/Uri;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getNotificationUris()>
pub fn CrossProcessCursor::notification_uris(
  self : CrossProcessCursor,
) -> @JavaUtil.List[@AndroidNet.Uri]? raise @JniRuntime.JniError {
  self.as_cursor().notification_uris()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getWantsAllOnMoveCalls()>
pub fn CrossProcessCursor::wants_all_on_move_calls(
  self : CrossProcessCursor,
) -> Bool {
  self.as_cursor().wants_all_on_move_calls()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CrossProcessCursor::set_extras(
  self : CrossProcessCursor,
  arg0 : T,
) -> Unit {
  self.as_cursor().set_extras(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getExtras()>
pub fn CrossProcessCursor::extras(
  self : CrossProcessCursor,
) -> @AndroidOs.Bundle? {
  self.as_cursor().extras()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#respond(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CrossProcessCursor::respond(
  self : CrossProcessCursor,
  arg0 : T,
) -> @AndroidOs.Bundle? {
  self.as_cursor().respond(arg0)
}
