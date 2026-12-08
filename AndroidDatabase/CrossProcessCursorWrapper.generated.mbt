///|
/// Docs: <https://developer.android.com/reference/android/database/CrossProcessCursorWrapper>
/// java: android.database.CrossProcessCursorWrapper
pub struct CrossProcessCursorWrapper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CrossProcessCursorWrapper with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CrossProcessCursorWrapper with fn from_jobject(
  obj,
) {
  CrossProcessCursorWrapper(obj)
}

///|
pub impl @JniRuntime.JavaObject for CrossProcessCursorWrapper with fn static_class_name() {
  Some(b"android/database/CrossProcessCursorWrapper")
}

///|
pub impl Eq for CrossProcessCursorWrapper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CrossProcessCursorWrapper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CrossProcessCursorWrapper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CrossProcessCursorWrapper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CrossProcessCursorWrapper with Eq::{equal, not_equal}

///|
pub extend CrossProcessCursorWrapper with Hash::{hash_combine, hash}

///|
pub extend CrossProcessCursorWrapper with Show::{output, to_string}

///|
pub impl @debug.Debug for CrossProcessCursorWrapper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CrossProcessCursorWrapper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CrossProcessCursorWrapper with @debug.Debug::{to_repr}

///|
pub(open) trait IsCrossProcessCursorWrapper {
  fn as_cross_process_cursor_wrapper(Self) -> CrossProcessCursorWrapper
}

///|
pub impl IsCrossProcessCursorWrapper for CrossProcessCursorWrapper with fn as_cross_process_cursor_wrapper(
  self,
) {
  self
}

///|
pub extend CrossProcessCursorWrapper with IsCrossProcessCursorWrapper::{
  as_cross_process_cursor_wrapper,
}

///|
pub impl IsCrossProcessCursor for CrossProcessCursorWrapper with fn as_cross_process_cursor(
  self,
) {
  CrossProcessCursor::from_jobject(self.0)
}

///|
pub extend CrossProcessCursorWrapper with IsCrossProcessCursor::{
  as_cross_process_cursor,
}

///|
pub impl IsCursor for CrossProcessCursorWrapper with fn as_cursor(self) {
  Cursor::from_jobject(self.0)
}

///|
pub extend CrossProcessCursorWrapper with IsCursor::{as_cursor}

///|
pub impl IsCursorWrapper for CrossProcessCursorWrapper with fn as_cursor_wrapper(
  self,
) {
  CursorWrapper::from_jobject(self.0)
}

///|
pub extend CrossProcessCursorWrapper with IsCursorWrapper::{as_cursor_wrapper}

///|
pub impl @JavaIo.IsCloseable for CrossProcessCursorWrapper with fn as_closeable(
  self,
) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend CrossProcessCursorWrapper with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for CrossProcessCursorWrapper with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend CrossProcessCursorWrapper with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for CrossProcessCursorWrapper with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CrossProcessCursorWrapper with @JavaLang.IsObject::{as_object}

///|
let m_cross_process_cursor_wrapper__fill_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CrossProcessCursorWrapper", b"fillWindow", b"(ILandroid/database/CursorWindow;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CrossProcessCursorWrapper#fillWindow(int,%20android.database.CursorWindow)>
pub fn[T : IsCursorWindow] CrossProcessCursorWrapper::fill_window(
  self : CrossProcessCursorWrapper,
  position : Int32,
  window : T,
) -> Unit {
  m_cross_process_cursor_wrapper__fill_window.invoke_void_i32_obj(
    self.0,
    position,
    window.as_cursor_window().as_jobject(),
  )
}

///|
let m_cross_process_cursor_wrapper__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CrossProcessCursorWrapper", b"<init>", b"(Landroid/database/Cursor;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CrossProcessCursorWrapper#CrossProcessCursorWrapper(android.database.Cursor)>
pub fn[T : IsCursor] CrossProcessCursorWrapper::new(
  cursor : T,
) -> CrossProcessCursorWrapper {
  let made = m_cross_process_cursor_wrapper__new.invoke_new_obj(
    cursor.as_cursor().as_jobject(),
  )
  match made {
    Some(obj) => CrossProcessCursorWrapper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CrossProcessCursorWrapper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cross_process_cursor_wrapper__on_move : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CrossProcessCursorWrapper", b"onMove", b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CrossProcessCursorWrapper#onMove(int,%20int)>
pub fn CrossProcessCursorWrapper::on_move(
  self : CrossProcessCursorWrapper,
  old_position : Int32,
  new_position : Int32,
) -> Bool {
  let args = m_cross_process_cursor_wrapper__on_move.borrow_args(2)
  args.set_i32(0, old_position)
  args.set_i32(1, new_position)
  let value = m_cross_process_cursor_wrapper__on_move.invoke_bool(self.0, args)
  m_cross_process_cursor_wrapper__on_move.release_args()
  value
}

///|
let m_cross_process_cursor_wrapper__window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CrossProcessCursorWrapper", b"getWindow", b"()Landroid/database/CursorWindow;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CrossProcessCursorWrapper#getWindow()>
pub fn CrossProcessCursorWrapper::window(
  self : CrossProcessCursorWrapper,
) -> CursorWindow? {
  let value = m_cross_process_cursor_wrapper__window.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CursorWindow::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CrossProcessCursorWrapper::cast(
  obj : T,
) -> CrossProcessCursorWrapper? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getWrappedCursor()>
pub fn CrossProcessCursorWrapper::wrapped_cursor(
  self : CrossProcessCursorWrapper,
) -> Cursor? {
  self.as_cursor_wrapper().wrapped_cursor()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#close()>
pub fn CrossProcessCursorWrapper::close(
  self : CrossProcessCursorWrapper,
) -> Unit {
  self.as_cursor_wrapper().close()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#isClosed()>
pub fn CrossProcessCursorWrapper::is_closed(
  self : CrossProcessCursorWrapper,
) -> Bool {
  self.as_cursor_wrapper().is_closed()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getCount()>
pub fn CrossProcessCursorWrapper::count(
  self : CrossProcessCursorWrapper,
) -> Int32 {
  self.as_cursor_wrapper().count()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#deactivate()>
pub fn CrossProcessCursorWrapper::deactivate(
  self : CrossProcessCursorWrapper,
) -> Unit {
  self.as_cursor_wrapper().deactivate()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#moveToFirst()>
pub fn CrossProcessCursorWrapper::move_to_first(
  self : CrossProcessCursorWrapper,
) -> Bool {
  self.as_cursor_wrapper().move_to_first()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getColumnCount()>
pub fn CrossProcessCursorWrapper::column_count(
  self : CrossProcessCursorWrapper,
) -> Int32 {
  self.as_cursor_wrapper().column_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getColumnIndex(java.lang.String)>
pub fn CrossProcessCursorWrapper::get_column_index(
  self : CrossProcessCursorWrapper,
  column_name : String,
) -> Int32 {
  self.as_cursor_wrapper().get_column_index(column_name)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getColumnIndexOrThrow(java.lang.String)>
pub fn CrossProcessCursorWrapper::get_column_index_or_throw(
  self : CrossProcessCursorWrapper,
  column_name : String,
) -> Int32 {
  self.as_cursor_wrapper().get_column_index_or_throw(column_name)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getColumnName(int)>
pub fn CrossProcessCursorWrapper::get_column_name(
  self : CrossProcessCursorWrapper,
  column_index : Int32,
) -> String? {
  self.as_cursor_wrapper().get_column_name(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getColumnNames()>
pub fn CrossProcessCursorWrapper::column_names(
  self : CrossProcessCursorWrapper,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_cursor_wrapper().column_names()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getDouble(int)>
pub fn CrossProcessCursorWrapper::get_double(
  self : CrossProcessCursorWrapper,
  column_index : Int32,
) -> Double {
  self.as_cursor_wrapper().get_double(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CrossProcessCursorWrapper::set_extras(
  self : CrossProcessCursorWrapper,
  extras : T,
) -> Unit {
  self.as_cursor_wrapper().set_extras(extras)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getExtras()>
pub fn CrossProcessCursorWrapper::extras(
  self : CrossProcessCursorWrapper,
) -> @AndroidOs.Bundle? {
  self.as_cursor_wrapper().extras()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getFloat(int)>
pub fn CrossProcessCursorWrapper::get_float(
  self : CrossProcessCursorWrapper,
  column_index : Int32,
) -> Float {
  self.as_cursor_wrapper().get_float(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getInt(int)>
pub fn CrossProcessCursorWrapper::get_int(
  self : CrossProcessCursorWrapper,
  column_index : Int32,
) -> Int32 {
  self.as_cursor_wrapper().get_int(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getLong(int)>
pub fn CrossProcessCursorWrapper::get_long(
  self : CrossProcessCursorWrapper,
  column_index : Int32,
) -> Int64 {
  self.as_cursor_wrapper().get_long(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getShort(int)>
pub fn CrossProcessCursorWrapper::get_short(
  self : CrossProcessCursorWrapper,
  column_index : Int32,
) -> Int16 {
  self.as_cursor_wrapper().get_short(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getString(int)>
pub fn CrossProcessCursorWrapper::get_string(
  self : CrossProcessCursorWrapper,
  column_index : Int32,
) -> String? {
  self.as_cursor_wrapper().get_string(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#copyStringToBuffer(int,%20android.database.CharArrayBuffer)>
pub fn[T : IsCharArrayBuffer] CrossProcessCursorWrapper::copy_string_to_buffer(
  self : CrossProcessCursorWrapper,
  column_index : Int32,
  buffer : T,
) -> Unit {
  self.as_cursor_wrapper().copy_string_to_buffer(column_index, buffer)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getBlob(int)>
pub fn CrossProcessCursorWrapper::get_blob(
  self : CrossProcessCursorWrapper,
  column_index : Int32,
) -> @JniRuntime.JByteArray? {
  self.as_cursor_wrapper().get_blob(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getWantsAllOnMoveCalls()>
pub fn CrossProcessCursorWrapper::wants_all_on_move_calls(
  self : CrossProcessCursorWrapper,
) -> Bool {
  self.as_cursor_wrapper().wants_all_on_move_calls()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#isAfterLast()>
pub fn CrossProcessCursorWrapper::is_after_last(
  self : CrossProcessCursorWrapper,
) -> Bool {
  self.as_cursor_wrapper().is_after_last()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#isBeforeFirst()>
pub fn CrossProcessCursorWrapper::is_before_first(
  self : CrossProcessCursorWrapper,
) -> Bool {
  self.as_cursor_wrapper().is_before_first()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#isFirst()>
pub fn CrossProcessCursorWrapper::is_first(
  self : CrossProcessCursorWrapper,
) -> Bool {
  self.as_cursor_wrapper().is_first()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#isLast()>
pub fn CrossProcessCursorWrapper::is_last(
  self : CrossProcessCursorWrapper,
) -> Bool {
  self.as_cursor_wrapper().is_last()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getType(int)>
pub fn CrossProcessCursorWrapper::get_type(
  self : CrossProcessCursorWrapper,
  column_index : Int32,
) -> Int32 {
  self.as_cursor_wrapper().get_type(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#isNull(int)>
pub fn CrossProcessCursorWrapper::is_null(
  self : CrossProcessCursorWrapper,
  column_index : Int32,
) -> Bool {
  self.as_cursor_wrapper().is_null(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#moveToLast()>
pub fn CrossProcessCursorWrapper::move_to_last(
  self : CrossProcessCursorWrapper,
) -> Bool {
  self.as_cursor_wrapper().move_to_last()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#move(int)>
pub fn CrossProcessCursorWrapper::move_(
  self : CrossProcessCursorWrapper,
  offset : Int32,
) -> Bool {
  self.as_cursor_wrapper().move_(offset)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#moveToPosition(int)>
pub fn CrossProcessCursorWrapper::move_to_position(
  self : CrossProcessCursorWrapper,
  position : Int32,
) -> Bool {
  self.as_cursor_wrapper().move_to_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#moveToNext()>
pub fn CrossProcessCursorWrapper::move_to_next(
  self : CrossProcessCursorWrapper,
) -> Bool {
  self.as_cursor_wrapper().move_to_next()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getPosition()>
pub fn CrossProcessCursorWrapper::position(
  self : CrossProcessCursorWrapper,
) -> Int32 {
  self.as_cursor_wrapper().position()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#moveToPrevious()>
pub fn CrossProcessCursorWrapper::move_to_previous(
  self : CrossProcessCursorWrapper,
) -> Bool {
  self.as_cursor_wrapper().move_to_previous()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#registerContentObserver(android.database.ContentObserver)>
pub fn[T : IsContentObserver] CrossProcessCursorWrapper::register_content_observer(
  self : CrossProcessCursorWrapper,
  observer : T,
) -> Unit {
  self.as_cursor_wrapper().register_content_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : IsDataSetObserver] CrossProcessCursorWrapper::register_data_set_observer(
  self : CrossProcessCursorWrapper,
  observer : T,
) -> Unit {
  self.as_cursor_wrapper().register_data_set_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#requery()>
pub fn CrossProcessCursorWrapper::requery(
  self : CrossProcessCursorWrapper,
) -> Bool {
  self.as_cursor_wrapper().requery()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#respond(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CrossProcessCursorWrapper::respond(
  self : CrossProcessCursorWrapper,
  extras : T,
) -> @AndroidOs.Bundle? {
  self.as_cursor_wrapper().respond(extras)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#setNotificationUri(android.content.ContentResolver,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] CrossProcessCursorWrapper::set_notification_uri(
  self : CrossProcessCursorWrapper,
  cr : T0,
  uri : T1,
) -> Unit {
  self.as_cursor_wrapper().set_notification_uri(cr, uri)
}

///|
/// signature: (Landroid/content/ContentResolver;Ljava/util/List<Landroid/net/Uri;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#setNotificationUris(android.content.ContentResolver,%20java.util.List)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @JavaUtil.IsList] CrossProcessCursorWrapper::set_notification_uris(
  self : CrossProcessCursorWrapper,
  cr : T0,
  uris : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_cursor_wrapper().set_notification_uris(cr, uris)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getNotificationUri()>
pub fn CrossProcessCursorWrapper::notification_uri(
  self : CrossProcessCursorWrapper,
) -> @AndroidNet.Uri? {
  self.as_cursor_wrapper().notification_uri()
}

///|
/// signature: ()Ljava/util/List<Landroid/net/Uri;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getNotificationUris()>
pub fn CrossProcessCursorWrapper::notification_uris(
  self : CrossProcessCursorWrapper,
) -> @JavaUtil.List[@AndroidNet.Uri]? raise @JniRuntime.JniError {
  self.as_cursor_wrapper().notification_uris()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#unregisterContentObserver(android.database.ContentObserver)>
pub fn[T : IsContentObserver] CrossProcessCursorWrapper::unregister_content_observer(
  self : CrossProcessCursorWrapper,
  observer : T,
) -> Unit {
  self.as_cursor_wrapper().unregister_content_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : IsDataSetObserver] CrossProcessCursorWrapper::unregister_data_set_observer(
  self : CrossProcessCursorWrapper,
  observer : T,
) -> Unit {
  self.as_cursor_wrapper().unregister_data_set_observer(observer)
}
