///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor>
/// java: android.database.Cursor
pub struct Cursor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Cursor with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Cursor with fn from_jobject(obj) {
  Cursor(obj)
}

///|
pub impl @JniRuntime.JavaObject for Cursor with fn static_class_name() {
  Some(b"android/database/Cursor")
}

///|
pub impl Eq for Cursor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Cursor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Cursor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Cursor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Cursor with Eq::{equal, not_equal}

///|
pub extend Cursor with Hash::{hash_combine, hash}

///|
pub extend Cursor with Show::{output, to_string}

///|
pub impl @debug.Debug for Cursor with fn to_repr(self) {
  @debug.Repr::opaque_("Cursor", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Cursor with @debug.Debug::{to_repr}

///|
pub(open) trait IsCursor {
  fn as_cursor(Self) -> Cursor
}

///|
pub impl IsCursor for Cursor with fn as_cursor(self) {
  self
}

///|
pub extend Cursor with IsCursor::{as_cursor}

///|
pub impl @JavaIo.IsCloseable for Cursor with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend Cursor with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for Cursor with fn as_auto_closeable(self) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend Cursor with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for Cursor with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Cursor with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#FIELD_TYPE_BLOB>
pub const Cursor_FIELD_TYPE_BLOB : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#FIELD_TYPE_FLOAT>
pub const Cursor_FIELD_TYPE_FLOAT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#FIELD_TYPE_INTEGER>
pub const Cursor_FIELD_TYPE_INTEGER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#FIELD_TYPE_NULL>
pub const Cursor_FIELD_TYPE_NULL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#FIELD_TYPE_STRING>
pub const Cursor_FIELD_TYPE_STRING : Int32 = 3

///|
let m_cursor__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#close()>
pub fn Cursor::close(self : Cursor) -> Unit {
  m_cursor__close.invoke_void_0(self.0)
}

///|
let m_cursor__column_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"getColumnCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getColumnCount()>
pub fn Cursor::column_count(self : Cursor) -> Int32 {
  let value = m_cursor__column_count.invoke_i32_0(self.0)
  value
}

///|
let m_cursor__column_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"getColumnNames", b"()[Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getColumnNames()>
pub fn Cursor::column_names(
  self : Cursor,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_cursor__column_names.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_cursor__copy_string_to_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"copyStringToBuffer", b"(ILandroid/database/CharArrayBuffer;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#copyStringToBuffer(int,%20android.database.CharArrayBuffer)>
pub fn[T : IsCharArrayBuffer] Cursor::copy_string_to_buffer(
  self : Cursor,
  arg0 : Int32,
  arg1 : T,
) -> Unit {
  m_cursor__copy_string_to_buffer.invoke_void_i32_obj(
    self.0,
    arg0,
    arg1.as_char_array_buffer().as_jobject(),
  )
}

///|
let m_cursor__count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"getCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getCount()>
pub fn Cursor::count(self : Cursor) -> Int32 {
  let value = m_cursor__count.invoke_i32_0(self.0)
  value
}

///|
let m_cursor__deactivate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"deactivate", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#deactivate()>
pub fn Cursor::deactivate(self : Cursor) -> Unit {
  m_cursor__deactivate.invoke_void_0(self.0)
}

///|
let m_cursor__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"getExtras", b"()Landroid/os/Bundle;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getExtras()>
pub fn Cursor::extras(self : Cursor) -> @AndroidOs.Bundle? {
  let value = m_cursor__extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_cursor__get_blob : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"getBlob", b"(I)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getBlob(int)>
pub fn Cursor::get_blob(self : Cursor, arg0 : Int32) -> @JniRuntime.JByteArray? {
  let value = m_cursor__get_blob.invoke_obj_i32(self.0, arg0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_cursor__get_column_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"getColumnIndex", b"(Ljava/lang/String;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getColumnIndex(java.lang.String)>
pub fn Cursor::get_column_index(self : Cursor, arg0 : String) -> Int32 {
  let args = m_cursor__get_column_index.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_cursor__get_column_index.invoke_i32(self.0, args)
  args.drop_locals()
  m_cursor__get_column_index.release_args()
  value
}

///|
let m_cursor__get_column_index_or_throw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"getColumnIndexOrThrow", b"(Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getColumnIndexOrThrow(java.lang.String)>
pub fn Cursor::get_column_index_or_throw(self : Cursor, arg0 : String) -> Int32 {
  let args = m_cursor__get_column_index_or_throw.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_cursor__get_column_index_or_throw.invoke_i32(self.0, args)
  args.drop_locals()
  m_cursor__get_column_index_or_throw.release_args()
  value
}

///|
let m_cursor__get_column_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"getColumnName", b"(I)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getColumnName(int)>
pub fn Cursor::get_column_name(self : Cursor, arg0 : Int32) -> String? {
  let value = m_cursor__get_column_name.invoke_string_i32(self.0, arg0)
  value
}

///|
let m_cursor__get_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"getDouble", b"(I)D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getDouble(int)>
pub fn Cursor::get_double(self : Cursor, arg0 : Int32) -> Double {
  let value = m_cursor__get_double.invoke_f64_i32(self.0, arg0)
  value
}

///|
let m_cursor__get_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"getFloat", b"(I)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getFloat(int)>
pub fn Cursor::get_float(self : Cursor, id : Int32) -> Float {
  let value = m_cursor__get_float.invoke_f32_i32(self.0, id)
  value
}

///|
let m_cursor__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"getInt", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getInt(int)>
pub fn Cursor::get_int(self : Cursor, column_index : Int32) -> Int32 {
  let value = m_cursor__get_int.invoke_i32_i32(self.0, column_index)
  value
}

///|
let m_cursor__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"getLong", b"(I)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getLong(int)>
pub fn Cursor::get_long(self : Cursor, column_index : Int32) -> Int64 {
  let value = m_cursor__get_long.invoke_i64_i32(self.0, column_index)
  value
}

///|
let m_cursor__get_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"getShort", b"(I)S", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getShort(int)>
pub fn Cursor::get_short(self : Cursor, arg0 : Int32) -> Int16 {
  let args = m_cursor__get_short.borrow_args(1)
  args.set_i32(0, arg0)
  let value = m_cursor__get_short.invoke_i16(self.0, args)
  m_cursor__get_short.release_args()
  value
}

///|
let m_cursor__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"getString", b"(I)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getString(int)>
pub fn Cursor::get_string(self : Cursor, arg0 : Int32) -> String? {
  let value = m_cursor__get_string.invoke_string_i32(self.0, arg0)
  value
}

///|
let m_cursor__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"getType", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getType(int)>
pub fn Cursor::get_type(self : Cursor, arg0 : Int32) -> Int32 {
  let value = m_cursor__get_type.invoke_i32_i32(self.0, arg0)
  value
}

///|
let m_cursor__is_after_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"isAfterLast", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#isAfterLast()>
pub fn Cursor::is_after_last(self : Cursor) -> Bool {
  let value = m_cursor__is_after_last.invoke_bool_0(self.0)
  value
}

///|
let m_cursor__is_before_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"isBeforeFirst", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#isBeforeFirst()>
pub fn Cursor::is_before_first(self : Cursor) -> Bool {
  let value = m_cursor__is_before_first.invoke_bool_0(self.0)
  value
}

///|
let m_cursor__is_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"isClosed", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#isClosed()>
pub fn Cursor::is_closed(self : Cursor) -> Bool {
  let value = m_cursor__is_closed.invoke_bool_0(self.0)
  value
}

///|
let m_cursor__is_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"isFirst", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#isFirst()>
pub fn Cursor::is_first(self : Cursor) -> Bool {
  let value = m_cursor__is_first.invoke_bool_0(self.0)
  value
}

///|
let m_cursor__is_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"isLast", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#isLast()>
pub fn Cursor::is_last(self : Cursor) -> Bool {
  let value = m_cursor__is_last.invoke_bool_0(self.0)
  value
}

///|
let m_cursor__is_null : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"isNull", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#isNull(int)>
pub fn Cursor::is_null(self : Cursor, arg0 : Int32) -> Bool {
  let value = m_cursor__is_null.invoke_bool_i32(self.0, arg0)
  value
}

///|
let m_cursor__move_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"move", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#move(int)>
pub fn Cursor::move_(self : Cursor, arg0 : Int32) -> Bool {
  let value = m_cursor__move_.invoke_bool_i32(self.0, arg0)
  value
}

///|
let m_cursor__move_to_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"moveToFirst", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#moveToFirst()>
pub fn Cursor::move_to_first(self : Cursor) -> Bool {
  let value = m_cursor__move_to_first.invoke_bool_0(self.0)
  value
}

///|
let m_cursor__move_to_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"moveToLast", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#moveToLast()>
pub fn Cursor::move_to_last(self : Cursor) -> Bool {
  let value = m_cursor__move_to_last.invoke_bool_0(self.0)
  value
}

///|
let m_cursor__move_to_next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"moveToNext", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#moveToNext()>
pub fn Cursor::move_to_next(self : Cursor) -> Bool {
  let value = m_cursor__move_to_next.invoke_bool_0(self.0)
  value
}

///|
let m_cursor__move_to_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"moveToPosition", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#moveToPosition(int)>
pub fn Cursor::move_to_position(self : Cursor, arg0 : Int32) -> Bool {
  let value = m_cursor__move_to_position.invoke_bool_i32(self.0, arg0)
  value
}

///|
let m_cursor__move_to_previous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"moveToPrevious", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#moveToPrevious()>
pub fn Cursor::move_to_previous(self : Cursor) -> Bool {
  let value = m_cursor__move_to_previous.invoke_bool_0(self.0)
  value
}

///|
let m_cursor__notification_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"getNotificationUri", b"()Landroid/net/Uri;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getNotificationUri()>
pub fn Cursor::notification_uri(self : Cursor) -> @AndroidNet.Uri? {
  let value = m_cursor__notification_uri.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_cursor__notification_uris : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"getNotificationUris", b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/net/Uri;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getNotificationUris()>
pub fn Cursor::notification_uris(
  self : Cursor,
) -> @JavaUtil.List[@AndroidNet.Uri]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_cursor__notification_uris.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn Cursor::notification_uris_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_cursor__position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"getPosition", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getPosition()>
pub fn Cursor::position(self : Cursor) -> Int32 {
  let value = m_cursor__position.invoke_i32_0(self.0)
  value
}

///|
let m_cursor__register_content_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"registerContentObserver", b"(Landroid/database/ContentObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#registerContentObserver(android.database.ContentObserver)>
pub fn[T : IsContentObserver] Cursor::register_content_observer(
  self : Cursor,
  arg0 : T,
) -> Unit {
  m_cursor__register_content_observer.invoke_void_obj(
    self.0,
    arg0.as_content_observer().as_jobject(),
  )
}

///|
let m_cursor__register_data_set_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"registerDataSetObserver", b"(Landroid/database/DataSetObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : IsDataSetObserver] Cursor::register_data_set_observer(
  self : Cursor,
  observer : T,
) -> Unit {
  m_cursor__register_data_set_observer.invoke_void_obj(
    self.0,
    observer.as_data_set_observer().as_jobject(),
  )
}

///|
let m_cursor__requery : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"requery", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#requery()>
pub fn Cursor::requery(self : Cursor) -> Bool {
  let value = m_cursor__requery.invoke_bool_0(self.0)
  value
}

///|
let m_cursor__respond : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"respond", b"(Landroid/os/Bundle;)Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#respond(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Cursor::respond(
  self : Cursor,
  arg0 : T,
) -> @AndroidOs.Bundle? {
  let value = m_cursor__respond.invoke_obj_obj(
    self.0,
    arg0.as_bundle().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_cursor__set_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"setExtras", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Cursor::set_extras(
  self : Cursor,
  arg0 : T,
) -> Unit {
  m_cursor__set_extras.invoke_void_obj(self.0, arg0.as_bundle().as_jobject())
}

///|
let m_cursor__set_notification_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"setNotificationUri", b"(Landroid/content/ContentResolver;Landroid/net/Uri;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#setNotificationUri(android.content.ContentResolver,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] Cursor::set_notification_uri(
  self : Cursor,
  arg0 : T0,
  arg1 : T1,
) -> Unit {
  m_cursor__set_notification_uri.invoke_void_obj_obj(
    self.0,
    arg0.as_content_resolver().as_jobject(),
    arg1.as_uri().as_jobject(),
  )
}

///|
let m_cursor__set_notification_uris : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"setNotificationUris", b"(Landroid/content/ContentResolver;Ljava/util/List;)V",
  false,
)

///|
/// signature: (Landroid/content/ContentResolver;Ljava/util/List<Landroid/net/Uri;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/Cursor#setNotificationUris(android.content.ContentResolver,%20java.util.List)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @JavaUtil.IsList] Cursor::set_notification_uris(
  self : Cursor,
  cr : T0,
  uris : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_cursor__set_notification_uris.invoke_void_obj_obj(
    self.0,
    cr.as_content_resolver().as_jobject(),
    uris.as_list().as_jobject(),
  )
}

///|
pub fn Cursor::set_notification_uris_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_cursor__unregister_content_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"unregisterContentObserver", b"(Landroid/database/ContentObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#unregisterContentObserver(android.database.ContentObserver)>
pub fn[T : IsContentObserver] Cursor::unregister_content_observer(
  self : Cursor,
  observer : T,
) -> Unit {
  m_cursor__unregister_content_observer.invoke_void_obj(
    self.0,
    observer.as_content_observer().as_jobject(),
  )
}

///|
let m_cursor__unregister_data_set_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"unregisterDataSetObserver", b"(Landroid/database/DataSetObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : IsDataSetObserver] Cursor::unregister_data_set_observer(
  self : Cursor,
  observer : T,
) -> Unit {
  m_cursor__unregister_data_set_observer.invoke_void_obj(
    self.0,
    observer.as_data_set_observer().as_jobject(),
  )
}

///|
let m_cursor__wants_all_on_move_calls : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/Cursor", b"getWantsAllOnMoveCalls", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/Cursor#getWantsAllOnMoveCalls()>
pub fn Cursor::wants_all_on_move_calls(self : Cursor) -> Bool {
  let value = m_cursor__wants_all_on_move_calls.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Cursor::cast(obj : T) -> Cursor? {
  @JniRuntime.cast(obj.as_jobject())
}
