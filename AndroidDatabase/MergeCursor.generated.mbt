///|
/// Docs: <https://developer.android.com/reference/android/database/MergeCursor>
/// java: android.database.MergeCursor
pub struct MergeCursor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MergeCursor with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MergeCursor with fn from_jobject(obj) {
  MergeCursor(obj)
}

///|
pub impl @JniRuntime.JavaObject for MergeCursor with fn static_class_name() {
  Some(b"android/database/MergeCursor")
}

///|
pub impl Eq for MergeCursor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MergeCursor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MergeCursor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MergeCursor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MergeCursor with Eq::{equal, not_equal}

///|
pub extend MergeCursor with Hash::{hash_combine, hash}

///|
pub extend MergeCursor with Show::{output, to_string}

///|
pub impl @debug.Debug for MergeCursor with fn to_repr(self) {
  @debug.Repr::opaque_("MergeCursor", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MergeCursor with @debug.Debug::{to_repr}

///|
pub(open) trait IsMergeCursor {
  fn as_merge_cursor(Self) -> MergeCursor
}

///|
pub impl IsMergeCursor for MergeCursor with fn as_merge_cursor(self) {
  self
}

///|
pub extend MergeCursor with IsMergeCursor::{as_merge_cursor}

///|
pub impl IsAbstractCursor for MergeCursor with fn as_abstract_cursor(self) {
  AbstractCursor::from_jobject(self.0)
}

///|
pub extend MergeCursor with IsAbstractCursor::{as_abstract_cursor}

///|
pub impl IsCrossProcessCursor for MergeCursor with fn as_cross_process_cursor(
  self,
) {
  CrossProcessCursor::from_jobject(self.0)
}

///|
pub extend MergeCursor with IsCrossProcessCursor::{as_cross_process_cursor}

///|
pub impl IsCursor for MergeCursor with fn as_cursor(self) {
  Cursor::from_jobject(self.0)
}

///|
pub extend MergeCursor with IsCursor::{as_cursor}

///|
pub impl @JavaIo.IsCloseable for MergeCursor with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend MergeCursor with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for MergeCursor with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend MergeCursor with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for MergeCursor with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MergeCursor with @JavaLang.IsObject::{as_object}

///|
let m_merge_cursor__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MergeCursor", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MergeCursor#close()>
pub fn MergeCursor::close(self : MergeCursor) -> Unit {
  m_merge_cursor__close.invoke_void_0(self.0)
}

///|
let m_merge_cursor__column_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MergeCursor", b"getColumnNames", b"()[Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MergeCursor#getColumnNames()>
pub fn MergeCursor::column_names(
  self : MergeCursor,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_merge_cursor__column_names.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_merge_cursor__count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MergeCursor", b"getCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MergeCursor#getCount()>
pub fn MergeCursor::count(self : MergeCursor) -> Int32 {
  let value = m_merge_cursor__count.invoke_i32_0(self.0)
  value
}

///|
let m_merge_cursor__deactivate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MergeCursor", b"deactivate", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MergeCursor#deactivate()>
pub fn MergeCursor::deactivate(self : MergeCursor) -> Unit {
  m_merge_cursor__deactivate.invoke_void_0(self.0)
}

///|
let m_merge_cursor__get_blob : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MergeCursor", b"getBlob", b"(I)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MergeCursor#getBlob(int)>
pub fn MergeCursor::get_blob(
  self : MergeCursor,
  column : Int32,
) -> @JniRuntime.JByteArray? {
  let value = m_merge_cursor__get_blob.invoke_obj_i32(self.0, column)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_merge_cursor__get_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MergeCursor", b"getDouble", b"(I)D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MergeCursor#getDouble(int)>
pub fn MergeCursor::get_double(self : MergeCursor, column : Int32) -> Double {
  let value = m_merge_cursor__get_double.invoke_f64_i32(self.0, column)
  value
}

///|
let m_merge_cursor__get_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MergeCursor", b"getFloat", b"(I)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MergeCursor#getFloat(int)>
pub fn MergeCursor::get_float(self : MergeCursor, column : Int32) -> Float {
  let value = m_merge_cursor__get_float.invoke_f32_i32(self.0, column)
  value
}

///|
let m_merge_cursor__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MergeCursor", b"getInt", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MergeCursor#getInt(int)>
pub fn MergeCursor::get_int(self : MergeCursor, column : Int32) -> Int32 {
  let value = m_merge_cursor__get_int.invoke_i32_i32(self.0, column)
  value
}

///|
let m_merge_cursor__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MergeCursor", b"getLong", b"(I)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MergeCursor#getLong(int)>
pub fn MergeCursor::get_long(self : MergeCursor, column : Int32) -> Int64 {
  let value = m_merge_cursor__get_long.invoke_i64_i32(self.0, column)
  value
}

///|
let m_merge_cursor__get_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MergeCursor", b"getShort", b"(I)S", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MergeCursor#getShort(int)>
pub fn MergeCursor::get_short(self : MergeCursor, column : Int32) -> Int16 {
  let args = m_merge_cursor__get_short.borrow_args(1)
  args.set_i32(0, column)
  let value = m_merge_cursor__get_short.invoke_i16(self.0, args)
  m_merge_cursor__get_short.release_args()
  value
}

///|
let m_merge_cursor__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MergeCursor", b"getString", b"(I)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MergeCursor#getString(int)>
pub fn MergeCursor::get_string(self : MergeCursor, column : Int32) -> String? {
  let value = m_merge_cursor__get_string.invoke_string_i32(self.0, column)
  value
}

///|
let m_merge_cursor__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MergeCursor", b"getType", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MergeCursor#getType(int)>
pub fn MergeCursor::get_type(self : MergeCursor, column : Int32) -> Int32 {
  let value = m_merge_cursor__get_type.invoke_i32_i32(self.0, column)
  value
}

///|
let m_merge_cursor__is_null : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MergeCursor", b"isNull", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MergeCursor#isNull(int)>
pub fn MergeCursor::is_null(self : MergeCursor, column : Int32) -> Bool {
  let value = m_merge_cursor__is_null.invoke_bool_i32(self.0, column)
  value
}

///|
let m_merge_cursor__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MergeCursor", b"<init>", b"([Landroid/database/Cursor;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MergeCursor#MergeCursor(android.database.Cursor[])>
pub fn MergeCursor::new(
  cursors : @JniRuntime.JObjectArray[Cursor],
) -> MergeCursor {
  let made = m_merge_cursor__new.invoke_new_obj(cursors.as_jobject())
  match made {
    Some(obj) => MergeCursor::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MergeCursor::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_merge_cursor__on_move : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MergeCursor", b"onMove", b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MergeCursor#onMove(int,%20int)>
pub fn MergeCursor::on_move(
  self : MergeCursor,
  old_position : Int32,
  new_position : Int32,
) -> Bool {
  let args = m_merge_cursor__on_move.borrow_args(2)
  args.set_i32(0, old_position)
  args.set_i32(1, new_position)
  let value = m_merge_cursor__on_move.invoke_bool(self.0, args)
  m_merge_cursor__on_move.release_args()
  value
}

///|
let m_merge_cursor__register_content_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MergeCursor", b"registerContentObserver", b"(Landroid/database/ContentObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MergeCursor#registerContentObserver(android.database.ContentObserver)>
pub fn[T : IsContentObserver] MergeCursor::register_content_observer(
  self : MergeCursor,
  observer : T,
) -> Unit {
  m_merge_cursor__register_content_observer.invoke_void_obj(
    self.0,
    observer.as_content_observer().as_jobject(),
  )
}

///|
let m_merge_cursor__register_data_set_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MergeCursor", b"registerDataSetObserver", b"(Landroid/database/DataSetObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MergeCursor#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : IsDataSetObserver] MergeCursor::register_data_set_observer(
  self : MergeCursor,
  observer : T,
) -> Unit {
  m_merge_cursor__register_data_set_observer.invoke_void_obj(
    self.0,
    observer.as_data_set_observer().as_jobject(),
  )
}

///|
let m_merge_cursor__requery : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MergeCursor", b"requery", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MergeCursor#requery()>
pub fn MergeCursor::requery(self : MergeCursor) -> Bool {
  let value = m_merge_cursor__requery.invoke_bool_0(self.0)
  value
}

///|
let m_merge_cursor__unregister_content_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MergeCursor", b"unregisterContentObserver", b"(Landroid/database/ContentObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MergeCursor#unregisterContentObserver(android.database.ContentObserver)>
pub fn[T : IsContentObserver] MergeCursor::unregister_content_observer(
  self : MergeCursor,
  observer : T,
) -> Unit {
  m_merge_cursor__unregister_content_observer.invoke_void_obj(
    self.0,
    observer.as_content_observer().as_jobject(),
  )
}

///|
let m_merge_cursor__unregister_data_set_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MergeCursor", b"unregisterDataSetObserver", b"(Landroid/database/DataSetObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MergeCursor#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : IsDataSetObserver] MergeCursor::unregister_data_set_observer(
  self : MergeCursor,
  observer : T,
) -> Unit {
  m_merge_cursor__unregister_data_set_observer.invoke_void_obj(
    self.0,
    observer.as_data_set_observer().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MergeCursor::cast(obj : T) -> MergeCursor? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getWindow()>
pub fn MergeCursor::window(self : MergeCursor) -> CursorWindow? {
  self.as_abstract_cursor().window()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getColumnCount()>
pub fn MergeCursor::column_count(self : MergeCursor) -> Int32 {
  self.as_abstract_cursor().column_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isClosed()>
pub fn MergeCursor::is_closed(self : MergeCursor) -> Bool {
  self.as_abstract_cursor().is_closed()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#copyStringToBuffer(int,%20android.database.CharArrayBuffer)>
pub fn[T : IsCharArrayBuffer] MergeCursor::copy_string_to_buffer(
  self : MergeCursor,
  column_index : Int32,
  buffer : T,
) -> Unit {
  self.as_abstract_cursor().copy_string_to_buffer(column_index, buffer)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getPosition()>
pub fn MergeCursor::position(self : MergeCursor) -> Int32 {
  self.as_abstract_cursor().position()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToPosition(int)>
pub fn MergeCursor::move_to_position(
  self : MergeCursor,
  position : Int32,
) -> Bool {
  self.as_abstract_cursor().move_to_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#fillWindow(int,%20android.database.CursorWindow)>
pub fn[T : IsCursorWindow] MergeCursor::fill_window(
  self : MergeCursor,
  position : Int32,
  window : T,
) -> Unit {
  self.as_abstract_cursor().fill_window(position, window)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#move(int)>
pub fn MergeCursor::move_(self : MergeCursor, offset : Int32) -> Bool {
  self.as_abstract_cursor().move_(offset)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToFirst()>
pub fn MergeCursor::move_to_first(self : MergeCursor) -> Bool {
  self.as_abstract_cursor().move_to_first()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToLast()>
pub fn MergeCursor::move_to_last(self : MergeCursor) -> Bool {
  self.as_abstract_cursor().move_to_last()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToNext()>
pub fn MergeCursor::move_to_next(self : MergeCursor) -> Bool {
  self.as_abstract_cursor().move_to_next()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToPrevious()>
pub fn MergeCursor::move_to_previous(self : MergeCursor) -> Bool {
  self.as_abstract_cursor().move_to_previous()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isFirst()>
pub fn MergeCursor::is_first(self : MergeCursor) -> Bool {
  self.as_abstract_cursor().is_first()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isLast()>
pub fn MergeCursor::is_last(self : MergeCursor) -> Bool {
  self.as_abstract_cursor().is_last()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isBeforeFirst()>
pub fn MergeCursor::is_before_first(self : MergeCursor) -> Bool {
  self.as_abstract_cursor().is_before_first()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isAfterLast()>
pub fn MergeCursor::is_after_last(self : MergeCursor) -> Bool {
  self.as_abstract_cursor().is_after_last()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getColumnIndex(java.lang.String)>
pub fn MergeCursor::get_column_index(
  self : MergeCursor,
  column_name : String,
) -> Int32 {
  self.as_abstract_cursor().get_column_index(column_name)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getColumnIndexOrThrow(java.lang.String)>
pub fn MergeCursor::get_column_index_or_throw(
  self : MergeCursor,
  column_name : String,
) -> Int32 {
  self.as_abstract_cursor().get_column_index_or_throw(column_name)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getColumnName(int)>
pub fn MergeCursor::get_column_name(
  self : MergeCursor,
  column_index : Int32,
) -> String? {
  self.as_abstract_cursor().get_column_name(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#onChange(boolean)>
pub fn MergeCursor::on_change(self : MergeCursor, self_change : Bool) -> Unit {
  self.as_abstract_cursor().on_change(self_change)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#setNotificationUri(android.content.ContentResolver,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] MergeCursor::set_notification_uri(
  self : MergeCursor,
  cr : T0,
  notify_uri : T1,
) -> Unit {
  self.as_abstract_cursor().set_notification_uri(cr, notify_uri)
}

///|
/// signature: (Landroid/content/ContentResolver;Ljava/util/List<Landroid/net/Uri;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#setNotificationUris(android.content.ContentResolver,%20java.util.List)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @JavaUtil.IsList] MergeCursor::set_notification_uris(
  self : MergeCursor,
  cr : T0,
  notify_uris : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_abstract_cursor().set_notification_uris(cr, notify_uris)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getNotificationUri()>
pub fn MergeCursor::notification_uri(self : MergeCursor) -> @AndroidNet.Uri? {
  self.as_abstract_cursor().notification_uri()
}

///|
/// signature: ()Ljava/util/List<Landroid/net/Uri;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getNotificationUris()>
pub fn MergeCursor::notification_uris(
  self : MergeCursor,
) -> @JavaUtil.List[@AndroidNet.Uri]? raise @JniRuntime.JniError {
  self.as_abstract_cursor().notification_uris()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getWantsAllOnMoveCalls()>
pub fn MergeCursor::wants_all_on_move_calls(self : MergeCursor) -> Bool {
  self.as_abstract_cursor().wants_all_on_move_calls()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MergeCursor::set_extras(
  self : MergeCursor,
  extras : T,
) -> Unit {
  self.as_abstract_cursor().set_extras(extras)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getExtras()>
pub fn MergeCursor::extras(self : MergeCursor) -> @AndroidOs.Bundle? {
  self.as_abstract_cursor().extras()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#respond(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MergeCursor::respond(
  self : MergeCursor,
  extras : T,
) -> @AndroidOs.Bundle? {
  self.as_abstract_cursor().respond(extras)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isFieldUpdated(int)>
pub fn MergeCursor::is_field_updated(
  self : MergeCursor,
  column_index : Int32,
) -> Bool {
  self.as_abstract_cursor().is_field_updated(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getUpdatedField(int)>
pub fn MergeCursor::get_updated_field(
  self : MergeCursor,
  column_index : Int32,
) -> @JavaLang.Object? {
  self.as_abstract_cursor().get_updated_field(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#checkPosition()>
pub fn MergeCursor::check_position(self : MergeCursor) -> Unit {
  self.as_abstract_cursor().check_position()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#finalize()>
pub fn MergeCursor::finalize(self : MergeCursor) -> Unit {
  self.as_abstract_cursor().finalize()
}
