///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper>
/// java: android.database.CursorWrapper
pub struct CursorWrapper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CursorWrapper with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CursorWrapper with fn from_jobject(obj) {
  CursorWrapper(obj)
}

///|
pub impl @JniRuntime.JavaObject for CursorWrapper with fn static_class_name() {
  Some(b"android/database/CursorWrapper")
}

///|
pub impl Eq for CursorWrapper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CursorWrapper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CursorWrapper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CursorWrapper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CursorWrapper with Eq::{equal, not_equal}

///|
pub extend CursorWrapper with Hash::{hash_combine, hash}

///|
pub extend CursorWrapper with Show::{output, to_string}

///|
pub impl @debug.Debug for CursorWrapper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CursorWrapper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CursorWrapper with @debug.Debug::{to_repr}

///|
pub(open) trait IsCursorWrapper {
  fn as_cursor_wrapper(Self) -> CursorWrapper
}

///|
pub impl IsCursorWrapper for CursorWrapper with fn as_cursor_wrapper(self) {
  self
}

///|
pub extend CursorWrapper with IsCursorWrapper::{as_cursor_wrapper}

///|
pub impl IsCursor for CursorWrapper with fn as_cursor(self) {
  Cursor::from_jobject(self.0)
}

///|
pub extend CursorWrapper with IsCursor::{as_cursor}

///|
pub impl @JavaIo.IsCloseable for CursorWrapper with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend CursorWrapper with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for CursorWrapper with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend CursorWrapper with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for CursorWrapper with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CursorWrapper with @JavaLang.IsObject::{as_object}

///|
let m_cursor_wrapper__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#close()>
pub fn CursorWrapper::close(self : CursorWrapper) -> Unit {
  m_cursor_wrapper__close.invoke_void_0(self.0)
}

///|
let m_cursor_wrapper__column_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"getColumnCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getColumnCount()>
pub fn CursorWrapper::column_count(self : CursorWrapper) -> Int32 {
  let value = m_cursor_wrapper__column_count.invoke_i32_0(self.0)
  value
}

///|
let m_cursor_wrapper__column_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"getColumnNames", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getColumnNames()>
pub fn CursorWrapper::column_names(
  self : CursorWrapper,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_cursor_wrapper__column_names.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_cursor_wrapper__copy_string_to_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"copyStringToBuffer", b"(ILandroid/database/CharArrayBuffer;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#copyStringToBuffer(int,%20android.database.CharArrayBuffer)>
pub fn[T : IsCharArrayBuffer] CursorWrapper::copy_string_to_buffer(
  self : CursorWrapper,
  column_index : Int32,
  buffer : T,
) -> Unit {
  m_cursor_wrapper__copy_string_to_buffer.invoke_void_i32_obj(
    self.0,
    column_index,
    buffer.as_char_array_buffer().as_jobject(),
  )
}

///|
let m_cursor_wrapper__count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"getCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getCount()>
pub fn CursorWrapper::count(self : CursorWrapper) -> Int32 {
  let value = m_cursor_wrapper__count.invoke_i32_0(self.0)
  value
}

///|
let m_cursor_wrapper__deactivate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"deactivate", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#deactivate()>
pub fn CursorWrapper::deactivate(self : CursorWrapper) -> Unit {
  m_cursor_wrapper__deactivate.invoke_void_0(self.0)
}

///|
let m_cursor_wrapper__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"getExtras", b"()Landroid/os/Bundle;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getExtras()>
pub fn CursorWrapper::extras(self : CursorWrapper) -> @AndroidOs.Bundle? {
  let value = m_cursor_wrapper__extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_cursor_wrapper__get_blob : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"getBlob", b"(I)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getBlob(int)>
pub fn CursorWrapper::get_blob(
  self : CursorWrapper,
  column_index : Int32,
) -> @JniRuntime.JByteArray? {
  let value = m_cursor_wrapper__get_blob.invoke_obj_i32(self.0, column_index)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_cursor_wrapper__get_column_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"getColumnIndex", b"(Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getColumnIndex(java.lang.String)>
pub fn CursorWrapper::get_column_index(
  self : CursorWrapper,
  column_name : String,
) -> Int32 {
  let args = m_cursor_wrapper__get_column_index.borrow_args(1)
  args.set_string(0, column_name)
  let value = m_cursor_wrapper__get_column_index.invoke_i32(self.0, args)
  args.drop_locals()
  m_cursor_wrapper__get_column_index.release_args()
  value
}

///|
let m_cursor_wrapper__get_column_index_or_throw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"getColumnIndexOrThrow", b"(Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getColumnIndexOrThrow(java.lang.String)>
pub fn CursorWrapper::get_column_index_or_throw(
  self : CursorWrapper,
  column_name : String,
) -> Int32 {
  let args = m_cursor_wrapper__get_column_index_or_throw.borrow_args(1)
  args.set_string(0, column_name)
  let value = m_cursor_wrapper__get_column_index_or_throw.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_cursor_wrapper__get_column_index_or_throw.release_args()
  value
}

///|
let m_cursor_wrapper__get_column_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"getColumnName", b"(I)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getColumnName(int)>
pub fn CursorWrapper::get_column_name(
  self : CursorWrapper,
  column_index : Int32,
) -> String? {
  let value = m_cursor_wrapper__get_column_name.invoke_string_i32(
    self.0,
    column_index,
  )
  value
}

///|
let m_cursor_wrapper__get_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"getDouble", b"(I)D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getDouble(int)>
pub fn CursorWrapper::get_double(
  self : CursorWrapper,
  column_index : Int32,
) -> Double {
  let value = m_cursor_wrapper__get_double.invoke_f64_i32(self.0, column_index)
  value
}

///|
let m_cursor_wrapper__get_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"getFloat", b"(I)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getFloat(int)>
pub fn CursorWrapper::get_float(
  self : CursorWrapper,
  column_index : Int32,
) -> Float {
  let value = m_cursor_wrapper__get_float.invoke_f32_i32(self.0, column_index)
  value
}

///|
let m_cursor_wrapper__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"getInt", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getInt(int)>
pub fn CursorWrapper::get_int(
  self : CursorWrapper,
  column_index : Int32,
) -> Int32 {
  let value = m_cursor_wrapper__get_int.invoke_i32_i32(self.0, column_index)
  value
}

///|
let m_cursor_wrapper__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"getLong", b"(I)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getLong(int)>
pub fn CursorWrapper::get_long(
  self : CursorWrapper,
  column_index : Int32,
) -> Int64 {
  let value = m_cursor_wrapper__get_long.invoke_i64_i32(self.0, column_index)
  value
}

///|
let m_cursor_wrapper__get_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"getShort", b"(I)S", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getShort(int)>
pub fn CursorWrapper::get_short(
  self : CursorWrapper,
  column_index : Int32,
) -> Int16 {
  let args = m_cursor_wrapper__get_short.borrow_args(1)
  args.set_i32(0, column_index)
  let value = m_cursor_wrapper__get_short.invoke_i16(self.0, args)
  m_cursor_wrapper__get_short.release_args()
  value
}

///|
let m_cursor_wrapper__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"getString", b"(I)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getString(int)>
pub fn CursorWrapper::get_string(
  self : CursorWrapper,
  column_index : Int32,
) -> String? {
  let value = m_cursor_wrapper__get_string.invoke_string_i32(
    self.0,
    column_index,
  )
  value
}

///|
let m_cursor_wrapper__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"getType", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getType(int)>
pub fn CursorWrapper::get_type(
  self : CursorWrapper,
  column_index : Int32,
) -> Int32 {
  let value = m_cursor_wrapper__get_type.invoke_i32_i32(self.0, column_index)
  value
}

///|
let m_cursor_wrapper__is_after_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"isAfterLast", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#isAfterLast()>
pub fn CursorWrapper::is_after_last(self : CursorWrapper) -> Bool {
  let value = m_cursor_wrapper__is_after_last.invoke_bool_0(self.0)
  value
}

///|
let m_cursor_wrapper__is_before_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"isBeforeFirst", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#isBeforeFirst()>
pub fn CursorWrapper::is_before_first(self : CursorWrapper) -> Bool {
  let value = m_cursor_wrapper__is_before_first.invoke_bool_0(self.0)
  value
}

///|
let m_cursor_wrapper__is_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"isClosed", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#isClosed()>
pub fn CursorWrapper::is_closed(self : CursorWrapper) -> Bool {
  let value = m_cursor_wrapper__is_closed.invoke_bool_0(self.0)
  value
}

///|
let m_cursor_wrapper__is_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"isFirst", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#isFirst()>
pub fn CursorWrapper::is_first(self : CursorWrapper) -> Bool {
  let value = m_cursor_wrapper__is_first.invoke_bool_0(self.0)
  value
}

///|
let m_cursor_wrapper__is_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"isLast", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#isLast()>
pub fn CursorWrapper::is_last(self : CursorWrapper) -> Bool {
  let value = m_cursor_wrapper__is_last.invoke_bool_0(self.0)
  value
}

///|
let m_cursor_wrapper__is_null : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"isNull", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#isNull(int)>
pub fn CursorWrapper::is_null(
  self : CursorWrapper,
  column_index : Int32,
) -> Bool {
  let value = m_cursor_wrapper__is_null.invoke_bool_i32(self.0, column_index)
  value
}

///|
let m_cursor_wrapper__move_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"move", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#move(int)>
pub fn CursorWrapper::move_(self : CursorWrapper, offset : Int32) -> Bool {
  let value = m_cursor_wrapper__move_.invoke_bool_i32(self.0, offset)
  value
}

///|
let m_cursor_wrapper__move_to_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"moveToFirst", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#moveToFirst()>
pub fn CursorWrapper::move_to_first(self : CursorWrapper) -> Bool {
  let value = m_cursor_wrapper__move_to_first.invoke_bool_0(self.0)
  value
}

///|
let m_cursor_wrapper__move_to_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"moveToLast", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#moveToLast()>
pub fn CursorWrapper::move_to_last(self : CursorWrapper) -> Bool {
  let value = m_cursor_wrapper__move_to_last.invoke_bool_0(self.0)
  value
}

///|
let m_cursor_wrapper__move_to_next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"moveToNext", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#moveToNext()>
pub fn CursorWrapper::move_to_next(self : CursorWrapper) -> Bool {
  let value = m_cursor_wrapper__move_to_next.invoke_bool_0(self.0)
  value
}

///|
let m_cursor_wrapper__move_to_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"moveToPosition", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#moveToPosition(int)>
pub fn CursorWrapper::move_to_position(
  self : CursorWrapper,
  position : Int32,
) -> Bool {
  let value = m_cursor_wrapper__move_to_position.invoke_bool_i32(
    self.0,
    position,
  )
  value
}

///|
let m_cursor_wrapper__move_to_previous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"moveToPrevious", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#moveToPrevious()>
pub fn CursorWrapper::move_to_previous(self : CursorWrapper) -> Bool {
  let value = m_cursor_wrapper__move_to_previous.invoke_bool_0(self.0)
  value
}

///|
let m_cursor_wrapper__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"<init>", b"(Landroid/database/Cursor;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#CursorWrapper(android.database.Cursor)>
pub fn[T : IsCursor] CursorWrapper::new(cursor : T) -> CursorWrapper {
  let made = m_cursor_wrapper__new.invoke_new_obj(
    cursor.as_cursor().as_jobject(),
  )
  match made {
    Some(obj) => CursorWrapper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CursorWrapper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cursor_wrapper__notification_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"getNotificationUri", b"()Landroid/net/Uri;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getNotificationUri()>
pub fn CursorWrapper::notification_uri(
  self : CursorWrapper,
) -> @AndroidNet.Uri? {
  let value = m_cursor_wrapper__notification_uri.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_cursor_wrapper__notification_uris : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"getNotificationUris", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/net/Uri;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getNotificationUris()>
pub fn CursorWrapper::notification_uris(
  self : CursorWrapper,
) -> @JavaUtil.List[@AndroidNet.Uri]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_cursor_wrapper__notification_uris.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn CursorWrapper::notification_uris_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_cursor_wrapper__position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"getPosition", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getPosition()>
pub fn CursorWrapper::position(self : CursorWrapper) -> Int32 {
  let value = m_cursor_wrapper__position.invoke_i32_0(self.0)
  value
}

///|
let m_cursor_wrapper__register_content_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"registerContentObserver", b"(Landroid/database/ContentObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#registerContentObserver(android.database.ContentObserver)>
pub fn[T : IsContentObserver] CursorWrapper::register_content_observer(
  self : CursorWrapper,
  observer : T,
) -> Unit {
  m_cursor_wrapper__register_content_observer.invoke_void_obj(
    self.0,
    observer.as_content_observer().as_jobject(),
  )
}

///|
let m_cursor_wrapper__register_data_set_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"registerDataSetObserver", b"(Landroid/database/DataSetObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : IsDataSetObserver] CursorWrapper::register_data_set_observer(
  self : CursorWrapper,
  observer : T,
) -> Unit {
  m_cursor_wrapper__register_data_set_observer.invoke_void_obj(
    self.0,
    observer.as_data_set_observer().as_jobject(),
  )
}

///|
let m_cursor_wrapper__requery : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"requery", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#requery()>
pub fn CursorWrapper::requery(self : CursorWrapper) -> Bool {
  let value = m_cursor_wrapper__requery.invoke_bool_0(self.0)
  value
}

///|
let m_cursor_wrapper__respond : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"respond", b"(Landroid/os/Bundle;)Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#respond(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CursorWrapper::respond(
  self : CursorWrapper,
  extras : T,
) -> @AndroidOs.Bundle? {
  let value = m_cursor_wrapper__respond.invoke_obj_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_cursor_wrapper__set_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"setExtras", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CursorWrapper::set_extras(
  self : CursorWrapper,
  extras : T,
) -> Unit {
  m_cursor_wrapper__set_extras.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_cursor_wrapper__set_notification_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"setNotificationUri", b"(Landroid/content/ContentResolver;Landroid/net/Uri;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#setNotificationUri(android.content.ContentResolver,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] CursorWrapper::set_notification_uri(
  self : CursorWrapper,
  cr : T0,
  uri : T1,
) -> Unit {
  m_cursor_wrapper__set_notification_uri.invoke_void_obj_obj(
    self.0,
    cr.as_content_resolver().as_jobject(),
    uri.as_uri().as_jobject(),
  )
}

///|
let m_cursor_wrapper__set_notification_uris : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"setNotificationUris", b"(Landroid/content/ContentResolver;Ljava/util/List;)V",
  false,
)

///|
/// signature: (Landroid/content/ContentResolver;Ljava/util/List<Landroid/net/Uri;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#setNotificationUris(android.content.ContentResolver,%20java.util.List)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @JavaUtil.IsList] CursorWrapper::set_notification_uris(
  self : CursorWrapper,
  cr : T0,
  uris : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_cursor_wrapper__set_notification_uris.invoke_void_obj_obj(
    self.0,
    cr.as_content_resolver().as_jobject(),
    uris.as_list().as_jobject(),
  )
}

///|
pub fn CursorWrapper::set_notification_uris_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_cursor_wrapper__unregister_content_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"unregisterContentObserver", b"(Landroid/database/ContentObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#unregisterContentObserver(android.database.ContentObserver)>
pub fn[T : IsContentObserver] CursorWrapper::unregister_content_observer(
  self : CursorWrapper,
  observer : T,
) -> Unit {
  m_cursor_wrapper__unregister_content_observer.invoke_void_obj(
    self.0,
    observer.as_content_observer().as_jobject(),
  )
}

///|
let m_cursor_wrapper__unregister_data_set_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"unregisterDataSetObserver", b"(Landroid/database/DataSetObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : IsDataSetObserver] CursorWrapper::unregister_data_set_observer(
  self : CursorWrapper,
  observer : T,
) -> Unit {
  m_cursor_wrapper__unregister_data_set_observer.invoke_void_obj(
    self.0,
    observer.as_data_set_observer().as_jobject(),
  )
}

///|
let m_cursor_wrapper__wants_all_on_move_calls : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"getWantsAllOnMoveCalls", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getWantsAllOnMoveCalls()>
pub fn CursorWrapper::wants_all_on_move_calls(self : CursorWrapper) -> Bool {
  let value = m_cursor_wrapper__wants_all_on_move_calls.invoke_bool_0(self.0)
  value
}

///|
let m_cursor_wrapper__wrapped_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWrapper", b"getWrappedCursor", b"()Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWrapper#getWrappedCursor()>
pub fn CursorWrapper::wrapped_cursor(self : CursorWrapper) -> Cursor? {
  let value = m_cursor_wrapper__wrapped_cursor.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Cursor::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CursorWrapper::cast(
  obj : T,
) -> CursorWrapper? {
  @JniRuntime.cast(obj.as_jobject())
}
