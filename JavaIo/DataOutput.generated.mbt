/// Docs: <https://developer.android.com/reference/java/io/DataOutput>
/// java: java.io.DataOutput
pub struct DataOutput(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DataOutput with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DataOutput with from_jobject(obj) {
  DataOutput(obj)
}

pub impl @JniRuntime.JavaObject for DataOutput with static_class_name() {
  Some(b"java/io/DataOutput")
}

pub impl Eq for DataOutput with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DataOutput with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DataOutput with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DataOutput with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DataOutput with Eq::{equal, not_equal}

pub extend DataOutput with Hash::{hash_combine, hash}

pub extend DataOutput with Show::{output, to_string}

pub impl @debug.Debug for DataOutput with to_repr(self) {
  @debug.Repr::opaque_("DataOutput", @debug.Repr::literal(self.0.to_string()))
}

pub extend DataOutput with @debug.Debug::{to_repr}

pub(open) trait IsDataOutput {
  as_data_output(Self) -> DataOutput
}

pub impl IsDataOutput for DataOutput with as_data_output(self) {
  self
}

pub extend DataOutput with IsDataOutput::{as_data_output}

pub impl @JavaLang.IsObject for DataOutput with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend DataOutput with @JavaLang.IsObject::{as_object}

let m_data_output__write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/io/DataOutput", b"write", b"([B)V", false)
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#write(byte[])>
pub fn DataOutput::write(self : DataOutput, arg0 : @JniRuntime.JByteArray) -> Unit raise @JniRuntime.JniError {
  m_data_output__write.invoke_void_obj(self.0, arg0.as_jobject())
  @JniRuntime.check_jni()
}

let m_data_output__write_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/io/DataOutput", b"writeBoolean", b"(Z)V", false)
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#writeBoolean(boolean)>
pub fn DataOutput::write_boolean(self : DataOutput, val : Bool) -> Unit raise @JniRuntime.JniError {
  m_data_output__write_boolean.invoke_void_bool(self.0, val)
  @JniRuntime.check_jni()
}

let m_data_output__write_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/io/DataOutput", b"writeByte", b"(I)V", false)
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#writeByte(int)>
pub fn DataOutput::write_byte(self : DataOutput, val : Int) -> Unit raise @JniRuntime.JniError {
  m_data_output__write_byte.invoke_void_i32(self.0, val)
  @JniRuntime.check_jni()
}

let m_data_output__write_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/io/DataOutput", b"writeBytes", b"(Ljava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#writeBytes(java.lang.String)>
pub fn DataOutput::write_bytes(self : DataOutput, arg0 : String) -> Unit raise @JniRuntime.JniError {
  let args = m_data_output__write_bytes.borrow_args(1)
  args.set_string(0, arg0)
  m_data_output__write_bytes.invoke_void(self.0, args)
  args.drop_locals()
  m_data_output__write_bytes.release_args()
  @JniRuntime.check_jni()
}

let m_data_output__write_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/io/DataOutput", b"writeChar", b"(I)V", false)
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#writeChar(int)>
pub fn DataOutput::write_char(self : DataOutput, arg0 : Int) -> Unit raise @JniRuntime.JniError {
  m_data_output__write_char.invoke_void_i32(self.0, arg0)
  @JniRuntime.check_jni()
}

let m_data_output__write_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/io/DataOutput", b"writeChars", b"(Ljava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#writeChars(java.lang.String)>
pub fn DataOutput::write_chars(self : DataOutput, arg0 : String) -> Unit raise @JniRuntime.JniError {
  let args = m_data_output__write_chars.borrow_args(1)
  args.set_string(0, arg0)
  m_data_output__write_chars.invoke_void(self.0, args)
  args.drop_locals()
  m_data_output__write_chars.release_args()
  @JniRuntime.check_jni()
}

let m_data_output__write_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/io/DataOutput", b"writeDouble", b"(D)V", false)
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#writeDouble(double)>
pub fn DataOutput::write_double(self : DataOutput, val : Double) -> Unit raise @JniRuntime.JniError {
  m_data_output__write_double.invoke_void_f64(self.0, val)
  @JniRuntime.check_jni()
}

let m_data_output__write_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/io/DataOutput", b"writeFloat", b"(F)V", false)
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#writeFloat(float)>
pub fn DataOutput::write_float(self : DataOutput, val : Float) -> Unit raise @JniRuntime.JniError {
  m_data_output__write_float.invoke_void_f32(self.0, val)
  @JniRuntime.check_jni()
}

let m_data_output__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/io/DataOutput", b"write", b"(I)V", false)
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#write(int)>
pub fn DataOutput::write_int(self : DataOutput, arg0 : Int) -> Unit raise @JniRuntime.JniError {
  m_data_output__write_int.invoke_void_i32(self.0, arg0)
  @JniRuntime.check_jni()
}

let m_data_output__write_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/io/DataOutput", b"write", b"([BII)V", false)
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#write(byte[],%20int,%20int)>
pub fn DataOutput::write_int_int(self : DataOutput, arg0 : @JniRuntime.JByteArray, arg1 : Int, arg2 : Int) -> Unit raise @JniRuntime.JniError {
  let args = m_data_output__write_int_int.borrow_args(3)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  args.set_i32(2, arg2)
  m_data_output__write_int_int.invoke_void(self.0, args)
  m_data_output__write_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

let m_data_output__write_int_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/io/DataOutput", b"writeInt", b"(I)V", false)
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#writeInt(int)>
pub fn DataOutput::write_int_void(self : DataOutput, val : Int) -> Unit raise @JniRuntime.JniError {
  m_data_output__write_int_void.invoke_void_i32(self.0, val)
  @JniRuntime.check_jni()
}

let m_data_output__write_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/io/DataOutput", b"writeLong", b"(J)V", false)
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#writeLong(long)>
pub fn DataOutput::write_long(self : DataOutput, val : Int64) -> Unit raise @JniRuntime.JniError {
  m_data_output__write_long.invoke_void_i64(self.0, val)
  @JniRuntime.check_jni()
}

let m_data_output__write_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/io/DataOutput", b"writeShort", b"(I)V", false)
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#writeShort(int)>
pub fn DataOutput::write_short(self : DataOutput, arg0 : Int) -> Unit raise @JniRuntime.JniError {
  m_data_output__write_short.invoke_void_i32(self.0, arg0)
  @JniRuntime.check_jni()
}

let m_data_output__write_utf : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/io/DataOutput", b"writeUTF", b"(Ljava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/java/io/DataOutput#writeUTF(java.lang.String)>
pub fn DataOutput::write_utf(self : DataOutput, arg0 : String) -> Unit raise @JniRuntime.JniError {
  let args = m_data_output__write_utf.borrow_args(1)
  args.set_string(0, arg0)
  m_data_output__write_utf.invoke_void(self.0, args)
  args.drop_locals()
  m_data_output__write_utf.release_args()
  @JniRuntime.check_jni()
}

pub fn[T : @JniRuntime.JavaObject] DataOutput::cast(obj : T) -> DataOutput? {
  @JniRuntime.cast(obj.as_jobject())
}

