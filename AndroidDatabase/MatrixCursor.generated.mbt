///|
/// Docs: <https://developer.android.com/reference/android/database/MatrixCursor>
/// java: android.database.MatrixCursor
pub struct MatrixCursor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MatrixCursor with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MatrixCursor with fn from_jobject(obj) {
  MatrixCursor(obj)
}

///|
pub impl @JniRuntime.JavaObject for MatrixCursor with fn static_class_name() {
  Some(b"android/database/MatrixCursor")
}

///|
pub impl Eq for MatrixCursor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MatrixCursor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MatrixCursor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MatrixCursor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MatrixCursor with Eq::{equal, not_equal}

///|
pub extend MatrixCursor with Hash::{hash_combine, hash}

///|
pub extend MatrixCursor with Show::{output, to_string}

///|
pub impl @debug.Debug for MatrixCursor with fn to_repr(self) {
  @debug.Repr::opaque_("MatrixCursor", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MatrixCursor with @debug.Debug::{to_repr}

///|
pub(open) trait IsMatrixCursor {
  fn as_matrix_cursor(Self) -> MatrixCursor
}

///|
pub impl IsMatrixCursor for MatrixCursor with fn as_matrix_cursor(self) {
  self
}

///|
pub extend MatrixCursor with IsMatrixCursor::{as_matrix_cursor}

///|
pub impl IsAbstractCursor for MatrixCursor with fn as_abstract_cursor(self) {
  AbstractCursor::from_jobject(self.0)
}

///|
pub extend MatrixCursor with IsAbstractCursor::{as_abstract_cursor}

///|
pub impl IsCrossProcessCursor for MatrixCursor with fn as_cross_process_cursor(
  self,
) {
  CrossProcessCursor::from_jobject(self.0)
}

///|
pub extend MatrixCursor with IsCrossProcessCursor::{as_cross_process_cursor}

///|
pub impl IsCursor for MatrixCursor with fn as_cursor(self) {
  Cursor::from_jobject(self.0)
}

///|
pub extend MatrixCursor with IsCursor::{as_cursor}

///|
pub impl @JavaIo.IsCloseable for MatrixCursor with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend MatrixCursor with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for MatrixCursor with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend MatrixCursor with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for MatrixCursor with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MatrixCursor with @JavaLang.IsObject::{as_object}

///|
let m_matrix_cursor__add_row : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MatrixCursor", b"addRow", b"(Ljava/lang/Iterable;)V", false,
)

///|
/// signature: (Ljava/lang/Iterable<*>;)V
/// Docs: <https://developer.android.com/reference/android/database/MatrixCursor#addRow(java.lang.Iterable)>
pub fn[T : @JavaLang.IsIterable] MatrixCursor::add_row(
  self : MatrixCursor,
  column_values : T,
) -> Unit {
  m_matrix_cursor__add_row.invoke_void_obj(
    self.0,
    column_values.as_iterable().as_jobject(),
  )
}

///|
let m_matrix_cursor__add_row_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MatrixCursor", b"addRow", b"([Ljava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MatrixCursor#addRow(java.lang.Object[])>
pub fn MatrixCursor::add_row_array_object(
  self : MatrixCursor,
  column_values : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Unit {
  m_matrix_cursor__add_row_array_object.invoke_void_obj(
    self.0,
    column_values.as_jobject(),
  )
}

///|
let m_matrix_cursor__column_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MatrixCursor", b"getColumnNames", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MatrixCursor#getColumnNames()>
pub fn MatrixCursor::column_names(
  self : MatrixCursor,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_matrix_cursor__column_names.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_matrix_cursor__count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MatrixCursor", b"getCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MatrixCursor#getCount()>
pub fn MatrixCursor::count(self : MatrixCursor) -> Int32 {
  let value = m_matrix_cursor__count.invoke_i32_0(self.0)
  value
}

///|
let m_matrix_cursor__get_blob : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MatrixCursor", b"getBlob", b"(I)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MatrixCursor#getBlob(int)>
pub fn MatrixCursor::get_blob(
  self : MatrixCursor,
  column : Int32,
) -> @JniRuntime.JByteArray? {
  let value = m_matrix_cursor__get_blob.invoke_obj_i32(self.0, column)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_matrix_cursor__get_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MatrixCursor", b"getDouble", b"(I)D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MatrixCursor#getDouble(int)>
pub fn MatrixCursor::get_double(self : MatrixCursor, column : Int32) -> Double {
  let value = m_matrix_cursor__get_double.invoke_f64_i32(self.0, column)
  value
}

///|
let m_matrix_cursor__get_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MatrixCursor", b"getFloat", b"(I)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MatrixCursor#getFloat(int)>
pub fn MatrixCursor::get_float(self : MatrixCursor, column : Int32) -> Float {
  let value = m_matrix_cursor__get_float.invoke_f32_i32(self.0, column)
  value
}

///|
let m_matrix_cursor__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MatrixCursor", b"getInt", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MatrixCursor#getInt(int)>
pub fn MatrixCursor::get_int(self : MatrixCursor, column : Int32) -> Int32 {
  let value = m_matrix_cursor__get_int.invoke_i32_i32(self.0, column)
  value
}

///|
let m_matrix_cursor__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MatrixCursor", b"getLong", b"(I)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MatrixCursor#getLong(int)>
pub fn MatrixCursor::get_long(self : MatrixCursor, column : Int32) -> Int64 {
  let value = m_matrix_cursor__get_long.invoke_i64_i32(self.0, column)
  value
}

///|
let m_matrix_cursor__get_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MatrixCursor", b"getShort", b"(I)S", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MatrixCursor#getShort(int)>
pub fn MatrixCursor::get_short(self : MatrixCursor, column : Int32) -> Int16 {
  let args = m_matrix_cursor__get_short.borrow_args(1)
  args.set_i32(0, column)
  let value = m_matrix_cursor__get_short.invoke_i16(self.0, args)
  m_matrix_cursor__get_short.release_args()
  value
}

///|
let m_matrix_cursor__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MatrixCursor", b"getString", b"(I)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MatrixCursor#getString(int)>
pub fn MatrixCursor::get_string(self : MatrixCursor, column : Int32) -> String? {
  let value = m_matrix_cursor__get_string.invoke_string_i32(self.0, column)
  value
}

///|
let m_matrix_cursor__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MatrixCursor", b"getType", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MatrixCursor#getType(int)>
pub fn MatrixCursor::get_type(self : MatrixCursor, column : Int32) -> Int32 {
  let value = m_matrix_cursor__get_type.invoke_i32_i32(self.0, column)
  value
}

///|
let m_matrix_cursor__is_null : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MatrixCursor", b"isNull", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MatrixCursor#isNull(int)>
pub fn MatrixCursor::is_null(self : MatrixCursor, column : Int32) -> Bool {
  let value = m_matrix_cursor__is_null.invoke_bool_i32(self.0, column)
  value
}

///|
let m_matrix_cursor__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MatrixCursor", b"<init>", b"([Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MatrixCursor#MatrixCursor(java.lang.String[])>
pub fn MatrixCursor::new(
  column_names : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> MatrixCursor {
  let made = m_matrix_cursor__new.invoke_new_obj(column_names.as_jobject())
  match made {
    Some(obj) => MatrixCursor::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MatrixCursor::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_matrix_cursor__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MatrixCursor", b"<init>", b"([Ljava/lang/String;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MatrixCursor#MatrixCursor(java.lang.String[],%20int)>
pub fn MatrixCursor::new_int(
  column_names : @JniRuntime.JObjectArray[@JavaLang.JString],
  initial_capacity : Int32,
) -> MatrixCursor {
  let args = m_matrix_cursor__new_int.borrow_args(2)
  let held0 = column_names.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, initial_capacity)
  let made = m_matrix_cursor__new_int.invoke_new(args)
  m_matrix_cursor__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => MatrixCursor::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MatrixCursor::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_matrix_cursor__new_row : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MatrixCursor", b"newRow", b"()Landroid/database/MatrixCursor$RowBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MatrixCursor#newRow()>
pub fn MatrixCursor::new_row(self : MatrixCursor) -> MatrixCursor_RowBuilder? {
  let value = m_matrix_cursor__new_row.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MatrixCursor_RowBuilder::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MatrixCursor::cast(obj : T) -> MatrixCursor? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getWindow()>
pub fn MatrixCursor::window(self : MatrixCursor) -> CursorWindow? {
  self.as_abstract_cursor().window()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getColumnCount()>
pub fn MatrixCursor::column_count(self : MatrixCursor) -> Int32 {
  self.as_abstract_cursor().column_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#deactivate()>
pub fn MatrixCursor::deactivate(self : MatrixCursor) -> Unit {
  self.as_abstract_cursor().deactivate()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#requery()>
pub fn MatrixCursor::requery(self : MatrixCursor) -> Bool {
  self.as_abstract_cursor().requery()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isClosed()>
pub fn MatrixCursor::is_closed(self : MatrixCursor) -> Bool {
  self.as_abstract_cursor().is_closed()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#close()>
pub fn MatrixCursor::close(self : MatrixCursor) -> Unit {
  self.as_abstract_cursor().close()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#onMove(int,%20int)>
pub fn MatrixCursor::on_move(
  self : MatrixCursor,
  old_position : Int32,
  new_position : Int32,
) -> Bool {
  self.as_abstract_cursor().on_move(old_position, new_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#copyStringToBuffer(int,%20android.database.CharArrayBuffer)>
pub fn[T : IsCharArrayBuffer] MatrixCursor::copy_string_to_buffer(
  self : MatrixCursor,
  column_index : Int32,
  buffer : T,
) -> Unit {
  self.as_abstract_cursor().copy_string_to_buffer(column_index, buffer)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getPosition()>
pub fn MatrixCursor::position(self : MatrixCursor) -> Int32 {
  self.as_abstract_cursor().position()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToPosition(int)>
pub fn MatrixCursor::move_to_position(
  self : MatrixCursor,
  position : Int32,
) -> Bool {
  self.as_abstract_cursor().move_to_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#fillWindow(int,%20android.database.CursorWindow)>
pub fn[T : IsCursorWindow] MatrixCursor::fill_window(
  self : MatrixCursor,
  position : Int32,
  window : T,
) -> Unit {
  self.as_abstract_cursor().fill_window(position, window)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#move(int)>
pub fn MatrixCursor::move_(self : MatrixCursor, offset : Int32) -> Bool {
  self.as_abstract_cursor().move_(offset)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToFirst()>
pub fn MatrixCursor::move_to_first(self : MatrixCursor) -> Bool {
  self.as_abstract_cursor().move_to_first()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToLast()>
pub fn MatrixCursor::move_to_last(self : MatrixCursor) -> Bool {
  self.as_abstract_cursor().move_to_last()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToNext()>
pub fn MatrixCursor::move_to_next(self : MatrixCursor) -> Bool {
  self.as_abstract_cursor().move_to_next()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#moveToPrevious()>
pub fn MatrixCursor::move_to_previous(self : MatrixCursor) -> Bool {
  self.as_abstract_cursor().move_to_previous()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isFirst()>
pub fn MatrixCursor::is_first(self : MatrixCursor) -> Bool {
  self.as_abstract_cursor().is_first()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isLast()>
pub fn MatrixCursor::is_last(self : MatrixCursor) -> Bool {
  self.as_abstract_cursor().is_last()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isBeforeFirst()>
pub fn MatrixCursor::is_before_first(self : MatrixCursor) -> Bool {
  self.as_abstract_cursor().is_before_first()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isAfterLast()>
pub fn MatrixCursor::is_after_last(self : MatrixCursor) -> Bool {
  self.as_abstract_cursor().is_after_last()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getColumnIndex(java.lang.String)>
pub fn MatrixCursor::get_column_index(
  self : MatrixCursor,
  column_name : String,
) -> Int32 {
  self.as_abstract_cursor().get_column_index(column_name)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getColumnIndexOrThrow(java.lang.String)>
pub fn MatrixCursor::get_column_index_or_throw(
  self : MatrixCursor,
  column_name : String,
) -> Int32 {
  self.as_abstract_cursor().get_column_index_or_throw(column_name)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getColumnName(int)>
pub fn MatrixCursor::get_column_name(
  self : MatrixCursor,
  column_index : Int32,
) -> String? {
  self.as_abstract_cursor().get_column_name(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#registerContentObserver(android.database.ContentObserver)>
pub fn[T : IsContentObserver] MatrixCursor::register_content_observer(
  self : MatrixCursor,
  observer : T,
) -> Unit {
  self.as_abstract_cursor().register_content_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#unregisterContentObserver(android.database.ContentObserver)>
pub fn[T : IsContentObserver] MatrixCursor::unregister_content_observer(
  self : MatrixCursor,
  observer : T,
) -> Unit {
  self.as_abstract_cursor().unregister_content_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : IsDataSetObserver] MatrixCursor::register_data_set_observer(
  self : MatrixCursor,
  observer : T,
) -> Unit {
  self.as_abstract_cursor().register_data_set_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : IsDataSetObserver] MatrixCursor::unregister_data_set_observer(
  self : MatrixCursor,
  observer : T,
) -> Unit {
  self.as_abstract_cursor().unregister_data_set_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#onChange(boolean)>
pub fn MatrixCursor::on_change(self : MatrixCursor, self_change : Bool) -> Unit {
  self.as_abstract_cursor().on_change(self_change)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#setNotificationUri(android.content.ContentResolver,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] MatrixCursor::set_notification_uri(
  self : MatrixCursor,
  cr : T0,
  notify_uri : T1,
) -> Unit {
  self.as_abstract_cursor().set_notification_uri(cr, notify_uri)
}

///|
/// signature: (Landroid/content/ContentResolver;Ljava/util/List<Landroid/net/Uri;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#setNotificationUris(android.content.ContentResolver,%20java.util.List)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @JavaUtil.IsList] MatrixCursor::set_notification_uris(
  self : MatrixCursor,
  cr : T0,
  notify_uris : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_abstract_cursor().set_notification_uris(cr, notify_uris)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getNotificationUri()>
pub fn MatrixCursor::notification_uri(self : MatrixCursor) -> @AndroidNet.Uri? {
  self.as_abstract_cursor().notification_uri()
}

///|
/// signature: ()Ljava/util/List<Landroid/net/Uri;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getNotificationUris()>
pub fn MatrixCursor::notification_uris(
  self : MatrixCursor,
) -> @JavaUtil.List[@AndroidNet.Uri]? raise @JniRuntime.JniError {
  self.as_abstract_cursor().notification_uris()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getWantsAllOnMoveCalls()>
pub fn MatrixCursor::wants_all_on_move_calls(self : MatrixCursor) -> Bool {
  self.as_abstract_cursor().wants_all_on_move_calls()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MatrixCursor::set_extras(
  self : MatrixCursor,
  extras : T,
) -> Unit {
  self.as_abstract_cursor().set_extras(extras)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getExtras()>
pub fn MatrixCursor::extras(self : MatrixCursor) -> @AndroidOs.Bundle? {
  self.as_abstract_cursor().extras()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#respond(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MatrixCursor::respond(
  self : MatrixCursor,
  extras : T,
) -> @AndroidOs.Bundle? {
  self.as_abstract_cursor().respond(extras)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#isFieldUpdated(int)>
pub fn MatrixCursor::is_field_updated(
  self : MatrixCursor,
  column_index : Int32,
) -> Bool {
  self.as_abstract_cursor().is_field_updated(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#getUpdatedField(int)>
pub fn MatrixCursor::get_updated_field(
  self : MatrixCursor,
  column_index : Int32,
) -> @JavaLang.Object? {
  self.as_abstract_cursor().get_updated_field(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#checkPosition()>
pub fn MatrixCursor::check_position(self : MatrixCursor) -> Unit {
  self.as_abstract_cursor().check_position()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor#finalize()>
pub fn MatrixCursor::finalize(self : MatrixCursor) -> Unit {
  self.as_abstract_cursor().finalize()
}
