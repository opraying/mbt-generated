///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor>
/// java: android.database.AbstractCursor
pub struct AbstractCursor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AbstractCursor with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AbstractCursor with fn from_jobject(obj) {
  AbstractCursor(obj)
}

///|
pub impl @JniRuntime.JavaObject for AbstractCursor with fn static_class_name() {
  Some(b"android/database/AbstractCursor")
}

///|
pub impl Eq for AbstractCursor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AbstractCursor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AbstractCursor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AbstractCursor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AbstractCursor with Eq::{equal, not_equal}

///|
pub extend AbstractCursor with Hash::{hash_combine, hash}

///|
pub extend AbstractCursor with Show::{output, to_string}

///|
pub impl @debug.Debug for AbstractCursor with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AbstractCursor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AbstractCursor with @debug.Debug::{to_repr}

///|
pub(open) trait IsAbstractCursor {
  fn as_abstract_cursor(Self) -> AbstractCursor
}

///|
pub impl IsAbstractCursor for AbstractCursor with fn as_abstract_cursor(self) {
  self
}

///|
pub extend AbstractCursor with IsAbstractCursor::{as_abstract_cursor}

///|
pub impl IsCrossProcessCursor for AbstractCursor with fn as_cross_process_cursor(
  self,
) {
  CrossProcessCursor::from_jobject(self.0)
}

///|
pub extend AbstractCursor with IsCrossProcessCursor::{as_cross_process_cursor}

///|
pub impl IsCursor for AbstractCursor with fn as_cursor(self) {
  Cursor::from_jobject(self.0)
}

///|
pub extend AbstractCursor with IsCursor::{as_cursor}

///|
pub impl @JavaIo.IsCloseable for AbstractCursor with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend AbstractCursor with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for AbstractCursor with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend AbstractCursor with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for AbstractCursor with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AbstractCursor with @JavaLang.IsObject::{as_object}

///|
let f_abstract_cursor__m_closed : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/database/AbstractCursor", b"mClosed", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#mClosed>
pub fn AbstractCursor::get_m_closed(self : AbstractCursor) -> Bool {
  f_abstract_cursor__m_closed.get_bool(self.0)
}

///|
pub fn AbstractCursor::set_m_closed(
  self : AbstractCursor,
  value : Bool,
) -> Unit {
  f_abstract_cursor__m_closed.set_bool(self.0, value)
}

///|
let f_abstract_cursor__m_content_resolver : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/database/AbstractCursor", b"mContentResolver", b"Landroid/content/ContentResolver;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#mContentResolver>
pub fn AbstractCursor::get_m_content_resolver(
  self : AbstractCursor,
) -> @AndroidContent.ContentResolver? {
  match f_abstract_cursor__m_content_resolver.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidContent.ContentResolver::from_jobject(obj))
  }
}

///|
pub fn AbstractCursor::set_m_content_resolver(
  self : AbstractCursor,
  value : @AndroidContent.ContentResolver,
) -> Unit {
  f_abstract_cursor__m_content_resolver.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_abstract_cursor__m_pos : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/database/AbstractCursor", b"mPos", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#mPos>
pub fn AbstractCursor::get_m_pos(self : AbstractCursor) -> Int32 {
  f_abstract_cursor__m_pos.get_i32(self.0)
}

///|
pub fn AbstractCursor::set_m_pos(self : AbstractCursor, value : Int32) -> Unit {
  f_abstract_cursor__m_pos.set_i32(self.0, value)
}

///|
let m_abstract_cursor__check_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"checkPosition", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#checkPosition()>
pub fn AbstractCursor::check_position(self : AbstractCursor) -> Unit {
  m_abstract_cursor__check_position.invoke_void_0(self.0)
}

///|
let m_abstract_cursor__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#close()>
pub fn AbstractCursor::close(self : AbstractCursor) -> Unit {
  m_abstract_cursor__close.invoke_void_0(self.0)
}

///|
let m_abstract_cursor__column_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"getColumnCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getColumnCount()>
pub fn AbstractCursor::column_count(self : AbstractCursor) -> Int32 {
  let value = m_abstract_cursor__column_count.invoke_i32_0(self.0)
  value
}

///|
let m_abstract_cursor__column_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"getColumnNames", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getColumnNames()>
pub fn AbstractCursor::column_names(
  self : AbstractCursor,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_abstract_cursor__column_names.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_abstract_cursor__copy_string_to_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"copyStringToBuffer", b"(ILandroid/database/CharArrayBuffer;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#copyStringToBuffer(int,%20android.database.CharArrayBuffer)>
pub fn[T : IsCharArrayBuffer] AbstractCursor::copy_string_to_buffer(
  self : AbstractCursor,
  column_index : Int32,
  buffer : T,
) -> Unit {
  m_abstract_cursor__copy_string_to_buffer.invoke_void_i32_obj(
    self.0,
    column_index,
    buffer.as_char_array_buffer().as_jobject(),
  )
}

///|
let m_abstract_cursor__count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"getCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getCount()>
pub fn AbstractCursor::count(self : AbstractCursor) -> Int32 {
  let value = m_abstract_cursor__count.invoke_i32_0(self.0)
  value
}

///|
let m_abstract_cursor__deactivate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"deactivate", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#deactivate()>
pub fn AbstractCursor::deactivate(self : AbstractCursor) -> Unit {
  m_abstract_cursor__deactivate.invoke_void_0(self.0)
}

///|
let m_abstract_cursor__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"getExtras", b"()Landroid/os/Bundle;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getExtras()>
pub fn AbstractCursor::extras(self : AbstractCursor) -> @AndroidOs.Bundle? {
  let value = m_abstract_cursor__extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_abstract_cursor__fill_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"fillWindow", b"(ILandroid/database/CursorWindow;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#fillWindow(int,%20android.database.CursorWindow)>
pub fn[T : IsCursorWindow] AbstractCursor::fill_window(
  self : AbstractCursor,
  position : Int32,
  window : T,
) -> Unit {
  m_abstract_cursor__fill_window.invoke_void_i32_obj(
    self.0,
    position,
    window.as_cursor_window().as_jobject(),
  )
}

///|
let m_abstract_cursor__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#finalize()>
pub fn AbstractCursor::finalize(self : AbstractCursor) -> Unit {
  m_abstract_cursor__finalize.invoke_void_0(self.0)
}

///|
let m_abstract_cursor__get_blob : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"getBlob", b"(I)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getBlob(int)>
pub fn AbstractCursor::get_blob(
  self : AbstractCursor,
  column : Int32,
) -> @JniRuntime.JByteArray? {
  let value = m_abstract_cursor__get_blob.invoke_obj_i32(self.0, column)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_abstract_cursor__get_column_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"getColumnIndex", b"(Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getColumnIndex(java.lang.String)>
pub fn AbstractCursor::get_column_index(
  self : AbstractCursor,
  column_name : String,
) -> Int32 {
  let args = m_abstract_cursor__get_column_index.borrow_args(1)
  args.set_string(0, column_name)
  let value = m_abstract_cursor__get_column_index.invoke_i32(self.0, args)
  args.drop_locals()
  m_abstract_cursor__get_column_index.release_args()
  value
}

///|
let m_abstract_cursor__get_column_index_or_throw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"getColumnIndexOrThrow", b"(Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getColumnIndexOrThrow(java.lang.String)>
pub fn AbstractCursor::get_column_index_or_throw(
  self : AbstractCursor,
  column_name : String,
) -> Int32 {
  let args = m_abstract_cursor__get_column_index_or_throw.borrow_args(1)
  args.set_string(0, column_name)
  let value = m_abstract_cursor__get_column_index_or_throw.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_abstract_cursor__get_column_index_or_throw.release_args()
  value
}

///|
let m_abstract_cursor__get_column_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"getColumnName", b"(I)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getColumnName(int)>
pub fn AbstractCursor::get_column_name(
  self : AbstractCursor,
  column_index : Int32,
) -> String? {
  let value = m_abstract_cursor__get_column_name.invoke_string_i32(
    self.0,
    column_index,
  )
  value
}

///|
let m_abstract_cursor__get_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"getDouble", b"(I)D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getDouble(int)>
pub fn AbstractCursor::get_double(
  self : AbstractCursor,
  arg0 : Int32,
) -> Double {
  let value = m_abstract_cursor__get_double.invoke_f64_i32(self.0, arg0)
  value
}

///|
let m_abstract_cursor__get_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"getFloat", b"(I)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getFloat(int)>
pub fn AbstractCursor::get_float(self : AbstractCursor, id : Int32) -> Float {
  let value = m_abstract_cursor__get_float.invoke_f32_i32(self.0, id)
  value
}

///|
let m_abstract_cursor__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"getInt", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getInt(int)>
pub fn AbstractCursor::get_int(
  self : AbstractCursor,
  column_index : Int32,
) -> Int32 {
  let value = m_abstract_cursor__get_int.invoke_i32_i32(self.0, column_index)
  value
}

///|
let m_abstract_cursor__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"getLong", b"(I)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getLong(int)>
pub fn AbstractCursor::get_long(
  self : AbstractCursor,
  column_index : Int32,
) -> Int64 {
  let value = m_abstract_cursor__get_long.invoke_i64_i32(self.0, column_index)
  value
}

///|
let m_abstract_cursor__get_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"getShort", b"(I)S", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getShort(int)>
pub fn AbstractCursor::get_short(self : AbstractCursor, arg0 : Int32) -> Int16 {
  let args = m_abstract_cursor__get_short.borrow_args(1)
  args.set_i32(0, arg0)
  let value = m_abstract_cursor__get_short.invoke_i16(self.0, args)
  m_abstract_cursor__get_short.release_args()
  value
}

///|
let m_abstract_cursor__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"getString", b"(I)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getString(int)>
pub fn AbstractCursor::get_string(
  self : AbstractCursor,
  arg0 : Int32,
) -> String? {
  let value = m_abstract_cursor__get_string.invoke_string_i32(self.0, arg0)
  value
}

///|
let m_abstract_cursor__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"getType", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getType(int)>
pub fn AbstractCursor::get_type(self : AbstractCursor, column : Int32) -> Int32 {
  let value = m_abstract_cursor__get_type.invoke_i32_i32(self.0, column)
  value
}

///|
let m_abstract_cursor__get_updated_field : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"getUpdatedField", b"(I)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getUpdatedField(int)>
pub fn AbstractCursor::get_updated_field(
  self : AbstractCursor,
  column_index : Int32,
) -> @JavaLang.Object? {
  let value = m_abstract_cursor__get_updated_field.invoke_obj_i32(
    self.0,
    column_index,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_abstract_cursor__is_after_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"isAfterLast", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isAfterLast()>
pub fn AbstractCursor::is_after_last(self : AbstractCursor) -> Bool {
  let value = m_abstract_cursor__is_after_last.invoke_bool_0(self.0)
  value
}

///|
let m_abstract_cursor__is_before_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"isBeforeFirst", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isBeforeFirst()>
pub fn AbstractCursor::is_before_first(self : AbstractCursor) -> Bool {
  let value = m_abstract_cursor__is_before_first.invoke_bool_0(self.0)
  value
}

///|
let m_abstract_cursor__is_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"isClosed", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isClosed()>
pub fn AbstractCursor::is_closed(self : AbstractCursor) -> Bool {
  let value = m_abstract_cursor__is_closed.invoke_bool_0(self.0)
  value
}

///|
let m_abstract_cursor__is_field_updated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"isFieldUpdated", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isFieldUpdated(int)>
pub fn AbstractCursor::is_field_updated(
  self : AbstractCursor,
  column_index : Int32,
) -> Bool {
  let value = m_abstract_cursor__is_field_updated.invoke_bool_i32(
    self.0,
    column_index,
  )
  value
}

///|
let m_abstract_cursor__is_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"isFirst", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isFirst()>
pub fn AbstractCursor::is_first(self : AbstractCursor) -> Bool {
  let value = m_abstract_cursor__is_first.invoke_bool_0(self.0)
  value
}

///|
let m_abstract_cursor__is_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"isLast", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isLast()>
pub fn AbstractCursor::is_last(self : AbstractCursor) -> Bool {
  let value = m_abstract_cursor__is_last.invoke_bool_0(self.0)
  value
}

///|
let m_abstract_cursor__is_null : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"isNull", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isNull(int)>
pub fn AbstractCursor::is_null(self : AbstractCursor, arg0 : Int32) -> Bool {
  let value = m_abstract_cursor__is_null.invoke_bool_i32(self.0, arg0)
  value
}

///|
let m_abstract_cursor__move_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"move", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#move(int)>
pub fn AbstractCursor::move_(self : AbstractCursor, offset : Int32) -> Bool {
  let value = m_abstract_cursor__move_.invoke_bool_i32(self.0, offset)
  value
}

///|
let m_abstract_cursor__move_to_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"moveToFirst", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToFirst()>
pub fn AbstractCursor::move_to_first(self : AbstractCursor) -> Bool {
  let value = m_abstract_cursor__move_to_first.invoke_bool_0(self.0)
  value
}

///|
let m_abstract_cursor__move_to_last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"moveToLast", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToLast()>
pub fn AbstractCursor::move_to_last(self : AbstractCursor) -> Bool {
  let value = m_abstract_cursor__move_to_last.invoke_bool_0(self.0)
  value
}

///|
let m_abstract_cursor__move_to_next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"moveToNext", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToNext()>
pub fn AbstractCursor::move_to_next(self : AbstractCursor) -> Bool {
  let value = m_abstract_cursor__move_to_next.invoke_bool_0(self.0)
  value
}

///|
let m_abstract_cursor__move_to_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"moveToPosition", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToPosition(int)>
pub fn AbstractCursor::move_to_position(
  self : AbstractCursor,
  position : Int32,
) -> Bool {
  let value = m_abstract_cursor__move_to_position.invoke_bool_i32(
    self.0,
    position,
  )
  value
}

///|
let m_abstract_cursor__move_to_previous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"moveToPrevious", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToPrevious()>
pub fn AbstractCursor::move_to_previous(self : AbstractCursor) -> Bool {
  let value = m_abstract_cursor__move_to_previous.invoke_bool_0(self.0)
  value
}

///|
let m_abstract_cursor__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#AbstractCursor()>
pub fn AbstractCursor::new() -> AbstractCursor {
  let made = m_abstract_cursor__new.invoke_new_0()
  match made {
    Some(obj) => AbstractCursor::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbstractCursor::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_abstract_cursor__notification_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"getNotificationUri", b"()Landroid/net/Uri;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getNotificationUri()>
pub fn AbstractCursor::notification_uri(
  self : AbstractCursor,
) -> @AndroidNet.Uri? {
  let value = m_abstract_cursor__notification_uri.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_abstract_cursor__notification_uris : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"getNotificationUris", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/net/Uri;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getNotificationUris()>
pub fn AbstractCursor::notification_uris(
  self : AbstractCursor,
) -> @JavaUtil.List[@AndroidNet.Uri]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_abstract_cursor__notification_uris.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn AbstractCursor::notification_uris_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_abstract_cursor__on_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"onChange", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#onChange(boolean)>
pub fn AbstractCursor::on_change(
  self : AbstractCursor,
  self_change : Bool,
) -> Unit {
  m_abstract_cursor__on_change.invoke_void_bool(self.0, self_change)
}

///|
let m_abstract_cursor__on_move : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"onMove", b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#onMove(int,%20int)>
pub fn AbstractCursor::on_move(
  self : AbstractCursor,
  old_position : Int32,
  new_position : Int32,
) -> Bool {
  let args = m_abstract_cursor__on_move.borrow_args(2)
  args.set_i32(0, old_position)
  args.set_i32(1, new_position)
  let value = m_abstract_cursor__on_move.invoke_bool(self.0, args)
  m_abstract_cursor__on_move.release_args()
  value
}

///|
let m_abstract_cursor__position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"getPosition", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getPosition()>
pub fn AbstractCursor::position(self : AbstractCursor) -> Int32 {
  let value = m_abstract_cursor__position.invoke_i32_0(self.0)
  value
}

///|
let m_abstract_cursor__register_content_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"registerContentObserver", b"(Landroid/database/ContentObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#registerContentObserver(android.database.ContentObserver)>
pub fn[T : IsContentObserver] AbstractCursor::register_content_observer(
  self : AbstractCursor,
  observer : T,
) -> Unit {
  m_abstract_cursor__register_content_observer.invoke_void_obj(
    self.0,
    observer.as_content_observer().as_jobject(),
  )
}

///|
let m_abstract_cursor__register_data_set_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"registerDataSetObserver", b"(Landroid/database/DataSetObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : IsDataSetObserver] AbstractCursor::register_data_set_observer(
  self : AbstractCursor,
  observer : T,
) -> Unit {
  m_abstract_cursor__register_data_set_observer.invoke_void_obj(
    self.0,
    observer.as_data_set_observer().as_jobject(),
  )
}

///|
let m_abstract_cursor__requery : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"requery", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#requery()>
pub fn AbstractCursor::requery(self : AbstractCursor) -> Bool {
  let value = m_abstract_cursor__requery.invoke_bool_0(self.0)
  value
}

///|
let m_abstract_cursor__respond : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"respond", b"(Landroid/os/Bundle;)Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#respond(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AbstractCursor::respond(
  self : AbstractCursor,
  extras : T,
) -> @AndroidOs.Bundle? {
  let value = m_abstract_cursor__respond.invoke_obj_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_abstract_cursor__set_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"setExtras", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AbstractCursor::set_extras(
  self : AbstractCursor,
  extras : T,
) -> Unit {
  m_abstract_cursor__set_extras.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_abstract_cursor__set_notification_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"setNotificationUri", b"(Landroid/content/ContentResolver;Landroid/net/Uri;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#setNotificationUri(android.content.ContentResolver,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] AbstractCursor::set_notification_uri(
  self : AbstractCursor,
  cr : T0,
  notify_uri : T1,
) -> Unit {
  m_abstract_cursor__set_notification_uri.invoke_void_obj_obj(
    self.0,
    cr.as_content_resolver().as_jobject(),
    notify_uri.as_uri().as_jobject(),
  )
}

///|
let m_abstract_cursor__set_notification_uris : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"setNotificationUris", b"(Landroid/content/ContentResolver;Ljava/util/List;)V",
  false,
)

///|
/// signature: (Landroid/content/ContentResolver;Ljava/util/List<Landroid/net/Uri;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#setNotificationUris(android.content.ContentResolver,%20java.util.List)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @JavaUtil.IsList] AbstractCursor::set_notification_uris(
  self : AbstractCursor,
  cr : T0,
  notify_uris : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_abstract_cursor__set_notification_uris.invoke_void_obj_obj(
    self.0,
    cr.as_content_resolver().as_jobject(),
    notify_uris.as_list().as_jobject(),
  )
}

///|
pub fn AbstractCursor::set_notification_uris_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_abstract_cursor__unregister_content_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"unregisterContentObserver", b"(Landroid/database/ContentObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#unregisterContentObserver(android.database.ContentObserver)>
pub fn[T : IsContentObserver] AbstractCursor::unregister_content_observer(
  self : AbstractCursor,
  observer : T,
) -> Unit {
  m_abstract_cursor__unregister_content_observer.invoke_void_obj(
    self.0,
    observer.as_content_observer().as_jobject(),
  )
}

///|
let m_abstract_cursor__unregister_data_set_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"unregisterDataSetObserver", b"(Landroid/database/DataSetObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : IsDataSetObserver] AbstractCursor::unregister_data_set_observer(
  self : AbstractCursor,
  observer : T,
) -> Unit {
  m_abstract_cursor__unregister_data_set_observer.invoke_void_obj(
    self.0,
    observer.as_data_set_observer().as_jobject(),
  )
}

///|
let m_abstract_cursor__wants_all_on_move_calls : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"getWantsAllOnMoveCalls", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getWantsAllOnMoveCalls()>
pub fn AbstractCursor::wants_all_on_move_calls(self : AbstractCursor) -> Bool {
  let value = m_abstract_cursor__wants_all_on_move_calls.invoke_bool_0(self.0)
  value
}

///|
let m_abstract_cursor__window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor", b"getWindow", b"()Landroid/database/CursorWindow;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getWindow()>
pub fn AbstractCursor::window(self : AbstractCursor) -> CursorWindow? {
  let value = m_abstract_cursor__window.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CursorWindow::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AbstractCursor::cast(
  obj : T,
) -> AbstractCursor? {
  @JniRuntime.cast(obj.as_jobject())
}
