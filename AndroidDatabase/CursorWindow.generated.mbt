///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow>
/// java: android.database.CursorWindow
pub struct CursorWindow(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CursorWindow with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CursorWindow with fn from_jobject(obj) {
  CursorWindow(obj)
}

///|
pub impl @JniRuntime.JavaObject for CursorWindow with fn static_class_name() {
  Some(b"android/database/CursorWindow")
}

///|
pub impl Eq for CursorWindow with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CursorWindow with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CursorWindow with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CursorWindow with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CursorWindow with Eq::{equal, not_equal}

///|
pub extend CursorWindow with Hash::{hash_combine, hash}

///|
pub extend CursorWindow with Show::{output, to_string}

///|
pub impl @debug.Debug for CursorWindow with fn to_repr(self) {
  @debug.Repr::opaque_("CursorWindow", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CursorWindow with @debug.Debug::{to_repr}

///|
pub(open) trait IsCursorWindow {
  fn as_cursor_window(Self) -> CursorWindow
}

///|
pub impl IsCursorWindow for CursorWindow with fn as_cursor_window(self) {
  self
}

///|
pub extend CursorWindow with IsCursorWindow::{as_cursor_window}

///|
pub fn CursorWindow::as_sq_lite_closable(
  self : CursorWindow,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @AndroidOs.IsParcelable for CursorWindow with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend CursorWindow with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaIo.IsCloseable for CursorWindow with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend CursorWindow with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for CursorWindow with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend CursorWindow with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for CursorWindow with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CursorWindow with @JavaLang.IsObject::{as_object}

///|
let f_cursor_window__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/database/CursorWindow", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/database/CursorWindow;>;
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#CREATOR>
pub fn CursorWindow::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_cursor_window__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_cursor_window__alloc_row : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"allocRow", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#allocRow()>
pub fn CursorWindow::alloc_row(self : CursorWindow) -> Bool {
  let value = m_cursor_window__alloc_row.invoke_bool_0(self.0)
  value
}

///|
let m_cursor_window__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"clear", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#clear()>
pub fn CursorWindow::clear(self : CursorWindow) -> Unit {
  m_cursor_window__clear.invoke_void_0(self.0)
}

///|
let m_cursor_window__copy_string_to_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"copyStringToBuffer", b"(IILandroid/database/CharArrayBuffer;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#copyStringToBuffer(int,%20int,%20android.database.CharArrayBuffer)>
pub fn[T : IsCharArrayBuffer] CursorWindow::copy_string_to_buffer(
  self : CursorWindow,
  row : Int32,
  column : Int32,
  buffer : T,
) -> Unit {
  let args = m_cursor_window__copy_string_to_buffer.borrow_args(3)
  args.set_i32(0, row)
  args.set_i32(1, column)
  let held2 = buffer.as_char_array_buffer().as_jobject()
  args.set_obj(2, held2)
  m_cursor_window__copy_string_to_buffer.invoke_void(self.0, args)
  m_cursor_window__copy_string_to_buffer.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_cursor_window__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#describeContents()>
pub fn CursorWindow::describe_contents(self : CursorWindow) -> Int32 {
  let value = m_cursor_window__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_cursor_window__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#finalize()>
pub fn CursorWindow::finalize(
  self : CursorWindow,
) -> Unit raise @JniRuntime.JniError {
  m_cursor_window__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_cursor_window__free_last_row : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"freeLastRow", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#freeLastRow()>
pub fn CursorWindow::free_last_row(self : CursorWindow) -> Unit {
  m_cursor_window__free_last_row.invoke_void_0(self.0)
}

///|
let m_cursor_window__get_blob : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"getBlob", b"(II)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#getBlob(int,%20int)>
pub fn CursorWindow::get_blob(
  self : CursorWindow,
  row : Int32,
  column : Int32,
) -> @JniRuntime.JByteArray? {
  let value = m_cursor_window__get_blob.invoke_obj_i32_i32(self.0, row, column)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_cursor_window__get_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"getDouble", b"(II)D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#getDouble(int,%20int)>
pub fn CursorWindow::get_double(
  self : CursorWindow,
  row : Int32,
  column : Int32,
) -> Double {
  let args = m_cursor_window__get_double.borrow_args(2)
  args.set_i32(0, row)
  args.set_i32(1, column)
  let value = m_cursor_window__get_double.invoke_f64(self.0, args)
  m_cursor_window__get_double.release_args()
  value
}

///|
let m_cursor_window__get_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"getFloat", b"(II)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#getFloat(int,%20int)>
pub fn CursorWindow::get_float(
  self : CursorWindow,
  row : Int32,
  column : Int32,
) -> Float {
  let args = m_cursor_window__get_float.borrow_args(2)
  args.set_i32(0, row)
  args.set_i32(1, column)
  let value = m_cursor_window__get_float.invoke_f32(self.0, args)
  m_cursor_window__get_float.release_args()
  value
}

///|
let m_cursor_window__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"getInt", b"(II)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#getInt(int,%20int)>
pub fn CursorWindow::get_int(
  self : CursorWindow,
  row : Int32,
  column : Int32,
) -> Int32 {
  let value = m_cursor_window__get_int.invoke_i32_i32_i32(self.0, row, column)
  value
}

///|
let m_cursor_window__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"getLong", b"(II)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#getLong(int,%20int)>
pub fn CursorWindow::get_long(
  self : CursorWindow,
  row : Int32,
  column : Int32,
) -> Int64 {
  let args = m_cursor_window__get_long.borrow_args(2)
  args.set_i32(0, row)
  args.set_i32(1, column)
  let value = m_cursor_window__get_long.invoke_i64(self.0, args)
  m_cursor_window__get_long.release_args()
  value
}

///|
let m_cursor_window__get_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"getShort", b"(II)S", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#getShort(int,%20int)>
pub fn CursorWindow::get_short(
  self : CursorWindow,
  row : Int32,
  column : Int32,
) -> Int16 {
  let args = m_cursor_window__get_short.borrow_args(2)
  args.set_i32(0, row)
  args.set_i32(1, column)
  let value = m_cursor_window__get_short.invoke_i16(self.0, args)
  m_cursor_window__get_short.release_args()
  value
}

///|
let m_cursor_window__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"getString", b"(II)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#getString(int,%20int)>
pub fn CursorWindow::get_string(
  self : CursorWindow,
  row : Int32,
  column : Int32,
) -> String? {
  let value = m_cursor_window__get_string.invoke_string_i32_i32(
    self.0,
    row,
    column,
  )
  value
}

///|
let m_cursor_window__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"getType", b"(II)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#getType(int,%20int)>
pub fn CursorWindow::get_type(
  self : CursorWindow,
  row : Int32,
  column : Int32,
) -> Int32 {
  let value = m_cursor_window__get_type.invoke_i32_i32_i32(self.0, row, column)
  value
}

///|
let m_cursor_window__is_blob : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"isBlob", b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#isBlob(int,%20int)>
pub fn CursorWindow::is_blob(
  self : CursorWindow,
  row : Int32,
  column : Int32,
) -> Bool {
  let args = m_cursor_window__is_blob.borrow_args(2)
  args.set_i32(0, row)
  args.set_i32(1, column)
  let value = m_cursor_window__is_blob.invoke_bool(self.0, args)
  m_cursor_window__is_blob.release_args()
  value
}

///|
let m_cursor_window__is_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"isFloat", b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#isFloat(int,%20int)>
pub fn CursorWindow::is_float(
  self : CursorWindow,
  row : Int32,
  column : Int32,
) -> Bool {
  let args = m_cursor_window__is_float.borrow_args(2)
  args.set_i32(0, row)
  args.set_i32(1, column)
  let value = m_cursor_window__is_float.invoke_bool(self.0, args)
  m_cursor_window__is_float.release_args()
  value
}

///|
let m_cursor_window__is_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"isLong", b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#isLong(int,%20int)>
pub fn CursorWindow::is_long(
  self : CursorWindow,
  row : Int32,
  column : Int32,
) -> Bool {
  let args = m_cursor_window__is_long.borrow_args(2)
  args.set_i32(0, row)
  args.set_i32(1, column)
  let value = m_cursor_window__is_long.invoke_bool(self.0, args)
  m_cursor_window__is_long.release_args()
  value
}

///|
let m_cursor_window__is_null : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"isNull", b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#isNull(int,%20int)>
pub fn CursorWindow::is_null(
  self : CursorWindow,
  row : Int32,
  column : Int32,
) -> Bool {
  let args = m_cursor_window__is_null.borrow_args(2)
  args.set_i32(0, row)
  args.set_i32(1, column)
  let value = m_cursor_window__is_null.invoke_bool(self.0, args)
  m_cursor_window__is_null.release_args()
  value
}

///|
let m_cursor_window__is_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"isString", b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#isString(int,%20int)>
pub fn CursorWindow::is_string(
  self : CursorWindow,
  row : Int32,
  column : Int32,
) -> Bool {
  let args = m_cursor_window__is_string.borrow_args(2)
  args.set_i32(0, row)
  args.set_i32(1, column)
  let value = m_cursor_window__is_string.invoke_bool(self.0, args)
  m_cursor_window__is_string.release_args()
  value
}

///|
let m_cursor_window__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"<init>", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#CursorWindow(boolean)>
pub fn CursorWindow::new(local_window : Bool) -> CursorWindow {
  let args = m_cursor_window__new.borrow_args(1)
  args.set_bool(0, local_window)
  let made = m_cursor_window__new.invoke_new(args)
  m_cursor_window__new.release_args()
  match made {
    Some(obj) => CursorWindow::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CursorWindow::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cursor_window__new_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"newFromParcel", b"(Landroid/os/Parcel;)Landroid/database/CursorWindow;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#newFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] CursorWindow::new_from_parcel(
  p : T,
) -> CursorWindow? {
  let value = m_cursor_window__new_from_parcel.invoke_static_obj_obj(
    p.as_parcel().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CursorWindow::from_jobject(obj))
  }
}

///|
let m_cursor_window__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#CursorWindow(java.lang.String)>
pub fn CursorWindow::new_string(name : String) -> CursorWindow {
  let args = m_cursor_window__new_string.borrow_args(1)
  args.set_string(0, name)
  let made = m_cursor_window__new_string.invoke_new(args)
  args.drop_locals()
  m_cursor_window__new_string.release_args()
  match made {
    Some(obj) => CursorWindow::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CursorWindow::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cursor_window__new_string_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"<init>", b"(Ljava/lang/String;J)V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#CursorWindow(java.lang.String,%20long)>
pub fn CursorWindow::new_string_long(
  name : String,
  window_size_bytes : Int64,
) -> CursorWindow raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_cursor_window__new_string_long.borrow_args(2)
  args.set_string(0, name)
  args.set_i64(1, window_size_bytes)
  let made = m_cursor_window__new_string_long.invoke_new(args)
  args.drop_locals()
  m_cursor_window__new_string_long.release_args()
  match made {
    Some(obj) => CursorWindow::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CursorWindow::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn CursorWindow::new_string_long_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_cursor_window__num_rows : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"getNumRows", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#getNumRows()>
pub fn CursorWindow::num_rows(self : CursorWindow) -> Int32 {
  let value = m_cursor_window__num_rows.invoke_i32_0(self.0)
  value
}

///|
let m_cursor_window__on_all_references_released : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"onAllReferencesReleased", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#onAllReferencesReleased()>
pub fn CursorWindow::on_all_references_released(self : CursorWindow) -> Unit {
  m_cursor_window__on_all_references_released.invoke_void_0(self.0)
}

///|
let m_cursor_window__put_blob : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"putBlob", b"([BII)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#putBlob(byte[],%20int,%20int)>
pub fn CursorWindow::put_blob(
  self : CursorWindow,
  value : @JniRuntime.JByteArray,
  row : Int32,
  column : Int32,
) -> Bool {
  let args = m_cursor_window__put_blob.borrow_args(3)
  let held0 = value.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, row)
  args.set_i32(2, column)
  let value = m_cursor_window__put_blob.invoke_bool(self.0, args)
  m_cursor_window__put_blob.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_cursor_window__put_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"putDouble", b"(DII)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#putDouble(double,%20int,%20int)>
pub fn CursorWindow::put_double(
  self : CursorWindow,
  value : Double,
  row : Int32,
  column : Int32,
) -> Bool {
  let args = m_cursor_window__put_double.borrow_args(3)
  args.set_f64(0, value)
  args.set_i32(1, row)
  args.set_i32(2, column)
  let value = m_cursor_window__put_double.invoke_bool(self.0, args)
  m_cursor_window__put_double.release_args()
  value
}

///|
let m_cursor_window__put_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"putLong", b"(JII)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#putLong(long,%20int,%20int)>
pub fn CursorWindow::put_long(
  self : CursorWindow,
  value : Int64,
  row : Int32,
  column : Int32,
) -> Bool {
  let args = m_cursor_window__put_long.borrow_args(3)
  args.set_i64(0, value)
  args.set_i32(1, row)
  args.set_i32(2, column)
  let value = m_cursor_window__put_long.invoke_bool(self.0, args)
  m_cursor_window__put_long.release_args()
  value
}

///|
let m_cursor_window__put_null : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"putNull", b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#putNull(int,%20int)>
pub fn CursorWindow::put_null(
  self : CursorWindow,
  row : Int32,
  column : Int32,
) -> Bool {
  let args = m_cursor_window__put_null.borrow_args(2)
  args.set_i32(0, row)
  args.set_i32(1, column)
  let value = m_cursor_window__put_null.invoke_bool(self.0, args)
  m_cursor_window__put_null.release_args()
  value
}

///|
let m_cursor_window__put_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"putString", b"(Ljava/lang/String;II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#putString(java.lang.String,%20int,%20int)>
pub fn CursorWindow::put_string(
  self : CursorWindow,
  value : String,
  row : Int32,
  column : Int32,
) -> Bool {
  let args = m_cursor_window__put_string.borrow_args(3)
  args.set_string(0, value)
  args.set_i32(1, row)
  args.set_i32(2, column)
  let value = m_cursor_window__put_string.invoke_bool(self.0, args)
  args.drop_locals()
  m_cursor_window__put_string.release_args()
  value
}

///|
let m_cursor_window__set_num_columns : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"setNumColumns", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#setNumColumns(int)>
pub fn CursorWindow::set_num_columns(
  self : CursorWindow,
  column_num : Int32,
) -> Bool {
  let value = m_cursor_window__set_num_columns.invoke_bool_i32(
    self.0,
    column_num,
  )
  value
}

///|
let m_cursor_window__set_start_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"setStartPosition", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#setStartPosition(int)>
pub fn CursorWindow::set_start_position(
  self : CursorWindow,
  pos : Int32,
) -> Unit {
  m_cursor_window__set_start_position.invoke_void_i32(self.0, pos)
}

///|
let m_cursor_window__start_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"getStartPosition", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#getStartPosition()>
pub fn CursorWindow::start_position(self : CursorWindow) -> Int32 {
  let value = m_cursor_window__start_position.invoke_i32_0(self.0)
  value
}

///|
let m_cursor_window__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#toString()>
pub fn CursorWindow::to_string_(self : CursorWindow) -> String? {
  let value = m_cursor_window__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_cursor_window__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindow", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorWindow#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] CursorWindow::write_to_parcel(
  self : CursorWindow,
  dest : T,
  flags : Int32,
) -> Unit {
  m_cursor_window__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] CursorWindow::cast(obj : T) -> CursorWindow? {
  @JniRuntime.cast(obj.as_jobject())
}
