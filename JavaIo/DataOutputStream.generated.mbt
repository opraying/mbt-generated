///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutputStream>
/// java: java.io.DataOutputStream
pub struct DataOutputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DataOutputStream with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DataOutputStream with fn from_jobject(obj) {
  DataOutputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for DataOutputStream with fn static_class_name() {
  Some(b"java/io/DataOutputStream")
}

///|
pub impl Eq for DataOutputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DataOutputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DataOutputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DataOutputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DataOutputStream with Eq::{equal, not_equal}

///|
pub extend DataOutputStream with Hash::{hash_combine, hash}

///|
pub extend DataOutputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for DataOutputStream with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DataOutputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DataOutputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsDataOutputStream {
  fn as_data_output_stream(Self) -> DataOutputStream
}

///|
pub impl IsDataOutputStream for DataOutputStream with fn as_data_output_stream(
  self,
) {
  self
}

///|
pub extend DataOutputStream with IsDataOutputStream::{as_data_output_stream}

///|
pub impl IsCloseable for DataOutputStream with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend DataOutputStream with IsCloseable::{as_closeable}

///|
pub impl IsDataOutput for DataOutputStream with fn as_data_output(self) {
  DataOutput::from_jobject(self.0)
}

///|
pub extend DataOutputStream with IsDataOutput::{as_data_output}

///|
pub impl IsFilterOutputStream for DataOutputStream with fn as_filter_output_stream(
  self,
) {
  FilterOutputStream::from_jobject(self.0)
}

///|
pub extend DataOutputStream with IsFilterOutputStream::{as_filter_output_stream}

///|
pub impl IsFlushable for DataOutputStream with fn as_flushable(self) {
  Flushable::from_jobject(self.0)
}

///|
pub extend DataOutputStream with IsFlushable::{as_flushable}

///|
pub impl IsOutputStream for DataOutputStream with fn as_output_stream(self) {
  OutputStream::from_jobject(self.0)
}

///|
pub extend DataOutputStream with IsOutputStream::{as_output_stream}

///|
pub impl @JavaLang.IsAutoCloseable for DataOutputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend DataOutputStream with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for DataOutputStream with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DataOutputStream with @JavaLang.IsObject::{as_object}

///|
let f_data_output_stream__written : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/DataOutputStream", b"written", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutputStream#written>
pub fn DataOutputStream::get_written(self : DataOutputStream) -> Int32 {
  f_data_output_stream__written.get_i32(self.0)
}

///|
pub fn DataOutputStream::set_written(
  self : DataOutputStream,
  value : Int32,
) -> Unit {
  f_data_output_stream__written.set_i32(self.0, value)
}

///|
let m_data_output_stream__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataOutputStream", b"flush", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutputStream#flush()>
pub fn DataOutputStream::flush(
  self : DataOutputStream,
) -> Unit raise @JniRuntime.JniError {
  m_data_output_stream__flush.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_data_output_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataOutputStream", b"<init>", b"(Ljava/io/OutputStream;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutputStream#DataOutputStream(java.io.OutputStream)>
pub fn[T : IsOutputStream] DataOutputStream::new(out : T) -> DataOutputStream {
  let made = m_data_output_stream__new.invoke_new_obj(
    out.as_output_stream().as_jobject(),
  )
  match made {
    Some(obj) => DataOutputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DataOutputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_data_output_stream__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataOutputStream", b"size", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutputStream#size()>
pub fn DataOutputStream::size(self : DataOutputStream) -> Int32 {
  let value = m_data_output_stream__size.invoke_i32_0(self.0)
  value
}

///|
let m_data_output_stream__write_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataOutputStream", b"writeBoolean", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutputStream#writeBoolean(boolean)>
pub fn DataOutputStream::write_boolean(
  self : DataOutputStream,
  v : Bool,
) -> Unit raise @JniRuntime.JniError {
  m_data_output_stream__write_boolean.invoke_void_bool(self.0, v)
  @JniRuntime.check_jni()
}

///|
let m_data_output_stream__write_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataOutputStream", b"writeByte", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutputStream#writeByte(int)>
pub fn DataOutputStream::write_byte(
  self : DataOutputStream,
  v : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_data_output_stream__write_byte.invoke_void_i32(self.0, v)
  @JniRuntime.check_jni()
}

///|
let m_data_output_stream__write_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataOutputStream", b"writeBytes", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutputStream#writeBytes(java.lang.String)>
pub fn DataOutputStream::write_bytes(
  self : DataOutputStream,
  s : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_data_output_stream__write_bytes.borrow_args(1)
  args.set_string(0, s)
  m_data_output_stream__write_bytes.invoke_void(self.0, args)
  args.drop_locals()
  m_data_output_stream__write_bytes.release_args()
  @JniRuntime.check_jni()
}

///|
let m_data_output_stream__write_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataOutputStream", b"writeChar", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutputStream#writeChar(int)>
pub fn DataOutputStream::write_char(
  self : DataOutputStream,
  v : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_data_output_stream__write_char.invoke_void_i32(self.0, v)
  @JniRuntime.check_jni()
}

///|
let m_data_output_stream__write_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataOutputStream", b"writeChars", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutputStream#writeChars(java.lang.String)>
pub fn DataOutputStream::write_chars(
  self : DataOutputStream,
  s : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_data_output_stream__write_chars.borrow_args(1)
  args.set_string(0, s)
  m_data_output_stream__write_chars.invoke_void(self.0, args)
  args.drop_locals()
  m_data_output_stream__write_chars.release_args()
  @JniRuntime.check_jni()
}

///|
let m_data_output_stream__write_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataOutputStream", b"writeDouble", b"(D)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutputStream#writeDouble(double)>
pub fn DataOutputStream::write_double(
  self : DataOutputStream,
  v : Double,
) -> Unit raise @JniRuntime.JniError {
  m_data_output_stream__write_double.invoke_void_f64(self.0, v)
  @JniRuntime.check_jni()
}

///|
let m_data_output_stream__write_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataOutputStream", b"writeFloat", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutputStream#writeFloat(float)>
pub fn DataOutputStream::write_float(
  self : DataOutputStream,
  v : Float,
) -> Unit raise @JniRuntime.JniError {
  m_data_output_stream__write_float.invoke_void_f32(self.0, v)
  @JniRuntime.check_jni()
}

///|
let m_data_output_stream__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataOutputStream", b"write", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutputStream#write(int)>
pub fn DataOutputStream::write_int(
  self : DataOutputStream,
  b : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_data_output_stream__write_int.invoke_void_i32(self.0, b)
  @JniRuntime.check_jni()
}

///|
let m_data_output_stream__write_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataOutputStream", b"write", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutputStream#write(byte[],%20int,%20int)>
pub fn DataOutputStream::write_int_int(
  self : DataOutputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_data_output_stream__write_int_int.invoke_void_obj_i32_i32(
    self.0,
    b.as_jobject(),
    off,
    len,
  )
  @JniRuntime.check_jni()
}

///|
let m_data_output_stream__write_int_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataOutputStream", b"writeInt", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutputStream#writeInt(int)>
pub fn DataOutputStream::write_int_void(
  self : DataOutputStream,
  v : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_data_output_stream__write_int_void.invoke_void_i32(self.0, v)
  @JniRuntime.check_jni()
}

///|
let m_data_output_stream__write_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataOutputStream", b"writeLong", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutputStream#writeLong(long)>
pub fn DataOutputStream::write_long(
  self : DataOutputStream,
  v : Int64,
) -> Unit raise @JniRuntime.JniError {
  m_data_output_stream__write_long.invoke_void_i64(self.0, v)
  @JniRuntime.check_jni()
}

///|
let m_data_output_stream__write_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataOutputStream", b"writeShort", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutputStream#writeShort(int)>
pub fn DataOutputStream::write_short(
  self : DataOutputStream,
  v : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_data_output_stream__write_short.invoke_void_i32(self.0, v)
  @JniRuntime.check_jni()
}

///|
let m_data_output_stream__write_utf : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataOutputStream", b"writeUTF", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutputStream#writeUTF(java.lang.String)>
pub fn DataOutputStream::write_utf(
  self : DataOutputStream,
  str : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_data_output_stream__write_utf.borrow_args(1)
  args.set_string(0, str)
  m_data_output_stream__write_utf.invoke_void(self.0, args)
  args.drop_locals()
  m_data_output_stream__write_utf.release_args()
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] DataOutputStream::cast(
  obj : T,
) -> DataOutputStream? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterOutputStream#write(byte[])>
pub fn DataOutputStream::write(
  self : DataOutputStream,
  b : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_filter_output_stream().write(b)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterOutputStream#close()>
pub fn DataOutputStream::close(
  self : DataOutputStream,
) -> Unit raise @JniRuntime.JniError {
  self.as_filter_output_stream().close()
}
