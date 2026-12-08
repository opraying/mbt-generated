///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutput>
/// java: java.io.ObjectOutput
pub struct ObjectOutput(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ObjectOutput with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ObjectOutput with fn from_jobject(obj) {
  ObjectOutput(obj)
}

///|
pub impl @JniRuntime.JavaObject for ObjectOutput with fn static_class_name() {
  Some(b"java/io/ObjectOutput")
}

///|
pub impl Eq for ObjectOutput with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ObjectOutput with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ObjectOutput with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ObjectOutput with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ObjectOutput with Eq::{equal, not_equal}

///|
pub extend ObjectOutput with Hash::{hash_combine, hash}

///|
pub extend ObjectOutput with Show::{output, to_string}

///|
pub impl @debug.Debug for ObjectOutput with fn to_repr(self) {
  @debug.Repr::opaque_("ObjectOutput", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ObjectOutput with @debug.Debug::{to_repr}

///|
pub(open) trait IsObjectOutput {
  fn as_object_output(Self) -> ObjectOutput
}

///|
pub impl IsObjectOutput for ObjectOutput with fn as_object_output(self) {
  self
}

///|
pub extend ObjectOutput with IsObjectOutput::{as_object_output}

///|
pub impl IsDataOutput for ObjectOutput with fn as_data_output(self) {
  DataOutput::from_jobject(self.0)
}

///|
pub extend ObjectOutput with IsDataOutput::{as_data_output}

///|
pub impl @JavaLang.IsAutoCloseable for ObjectOutput with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend ObjectOutput with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for ObjectOutput with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ObjectOutput with @JavaLang.IsObject::{as_object}

///|
let m_object_output__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutput", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutput#close()>
pub fn ObjectOutput::close(
  self : ObjectOutput,
) -> Unit raise @JniRuntime.JniError {
  m_object_output__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_object_output__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutput", b"flush", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutput#flush()>
pub fn ObjectOutput::flush(
  self : ObjectOutput,
) -> Unit raise @JniRuntime.JniError {
  m_object_output__flush.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_object_output__write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutput", b"write", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutput#write(byte[])>
pub fn ObjectOutput::write(
  self : ObjectOutput,
  arg0 : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_object_output__write.invoke_void_obj(self.0, arg0.as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_object_output__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutput", b"write", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutput#write(int)>
pub fn ObjectOutput::write_int(
  self : ObjectOutput,
  arg0 : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_object_output__write_int.invoke_void_i32(self.0, arg0)
  @JniRuntime.check_jni()
}

///|
let m_object_output__write_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutput", b"write", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutput#write(byte[],%20int,%20int)>
pub fn ObjectOutput::write_int_int(
  self : ObjectOutput,
  arg0 : @JniRuntime.JByteArray,
  arg1 : Int32,
  arg2 : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_object_output__write_int_int.invoke_void_obj_i32_i32(
    self.0,
    arg0.as_jobject(),
    arg1,
    arg2,
  )
  @JniRuntime.check_jni()
}

///|
let m_object_output__write_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutput", b"writeObject", b"(Ljava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutput#writeObject(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ObjectOutput::write_object(
  self : ObjectOutput,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  m_object_output__write_object.invoke_void_obj(
    self.0,
    arg0.as_object().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] ObjectOutput::cast(obj : T) -> ObjectOutput? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#writeBoolean(boolean)>
pub fn ObjectOutput::write_boolean(
  self : ObjectOutput,
  val : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_data_output().write_boolean(val)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#writeByte(int)>
pub fn ObjectOutput::write_byte(
  self : ObjectOutput,
  val : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_data_output().write_byte(val)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#writeShort(int)>
pub fn ObjectOutput::write_short(
  self : ObjectOutput,
  arg0 : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_data_output().write_short(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#writeChar(int)>
pub fn ObjectOutput::write_char(
  self : ObjectOutput,
  arg0 : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_data_output().write_char(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#writeInt(int)>
pub fn ObjectOutput::write_int_void(
  self : ObjectOutput,
  val : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_data_output().write_int_void(val)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#writeLong(long)>
pub fn ObjectOutput::write_long(
  self : ObjectOutput,
  val : Int64,
) -> Unit raise @JniRuntime.JniError {
  self.as_data_output().write_long(val)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#writeFloat(float)>
pub fn ObjectOutput::write_float(
  self : ObjectOutput,
  val : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_data_output().write_float(val)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#writeDouble(double)>
pub fn ObjectOutput::write_double(
  self : ObjectOutput,
  val : Double,
) -> Unit raise @JniRuntime.JniError {
  self.as_data_output().write_double(val)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#writeBytes(java.lang.String)>
pub fn ObjectOutput::write_bytes(
  self : ObjectOutput,
  arg0 : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_data_output().write_bytes(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#writeChars(java.lang.String)>
pub fn ObjectOutput::write_chars(
  self : ObjectOutput,
  arg0 : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_data_output().write_chars(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#writeUTF(java.lang.String)>
pub fn ObjectOutput::write_utf(
  self : ObjectOutput,
  arg0 : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_data_output().write_utf(arg0)
}
