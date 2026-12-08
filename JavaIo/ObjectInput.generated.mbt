///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInput>
/// java: java.io.ObjectInput
pub struct ObjectInput(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ObjectInput with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ObjectInput with fn from_jobject(obj) {
  ObjectInput(obj)
}

///|
pub impl @JniRuntime.JavaObject for ObjectInput with fn static_class_name() {
  Some(b"java/io/ObjectInput")
}

///|
pub impl Eq for ObjectInput with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ObjectInput with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ObjectInput with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ObjectInput with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ObjectInput with Eq::{equal, not_equal}

///|
pub extend ObjectInput with Hash::{hash_combine, hash}

///|
pub extend ObjectInput with Show::{output, to_string}

///|
pub impl @debug.Debug for ObjectInput with fn to_repr(self) {
  @debug.Repr::opaque_("ObjectInput", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ObjectInput with @debug.Debug::{to_repr}

///|
pub(open) trait IsObjectInput {
  fn as_object_input(Self) -> ObjectInput
}

///|
pub impl IsObjectInput for ObjectInput with fn as_object_input(self) {
  self
}

///|
pub extend ObjectInput with IsObjectInput::{as_object_input}

///|
pub impl IsDataInput for ObjectInput with fn as_data_input(self) {
  DataInput::from_jobject(self.0)
}

///|
pub extend ObjectInput with IsDataInput::{as_data_input}

///|
pub impl @JavaLang.IsAutoCloseable for ObjectInput with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend ObjectInput with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for ObjectInput with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ObjectInput with @JavaLang.IsObject::{as_object}

///|
let m_object_input__available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInput", b"available", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInput#available()>
pub fn ObjectInput::available(
  self : ObjectInput,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_object_input__available.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInput", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInput#close()>
pub fn ObjectInput::close(
  self : ObjectInput,
) -> Unit raise @JniRuntime.JniError {
  m_object_input__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_object_input__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInput", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInput#read()>
pub fn ObjectInput::read(
  self : ObjectInput,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_object_input__read.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input__read_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInput", b"read", b"([B)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInput#read(byte[])>
pub fn ObjectInput::read_array_byte(
  self : ObjectInput,
  arg0 : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_object_input__read_array_byte.invoke_i32_obj(
    self.0,
    arg0.as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input__read_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInput", b"read", b"([BII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInput#read(byte[],%20int,%20int)>
pub fn ObjectInput::read_array_byte_int_int(
  self : ObjectInput,
  arg0 : @JniRuntime.JByteArray,
  arg1 : Int32,
  arg2 : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_object_input__read_array_byte_int_int.borrow_args(3)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  args.set_i32(2, arg2)
  let value = m_object_input__read_array_byte_int_int.invoke_i32(self.0, args)
  m_object_input__read_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input__read_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInput", b"readObject", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInput#readObject()>
pub fn ObjectInput::read_object(
  self : ObjectInput,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_object_input__read_object.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_object_input__skip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInput", b"skip", b"(J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInput#skip(long)>
pub fn ObjectInput::skip(
  self : ObjectInput,
  arg0 : Int64,
) -> Int64 raise @JniRuntime.JniError {
  let args = m_object_input__skip.borrow_args(1)
  args.set_i64(0, arg0)
  let value = m_object_input__skip.invoke_i64(self.0, args)
  m_object_input__skip.release_args()
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ObjectInput::cast(obj : T) -> ObjectInput? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readFully(byte[])>
pub fn ObjectInput::read_fully(
  self : ObjectInput,
  buffer : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_data_input().read_fully(buffer)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readFully(byte[],%20int,%20int)>
pub fn ObjectInput::read_fully_int_int(
  self : ObjectInput,
  buffer : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_data_input().read_fully_int_int(buffer, offset, length)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#skipBytes(int)>
pub fn ObjectInput::skip_bytes(
  self : ObjectInput,
  byte_count : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_data_input().skip_bytes(byte_count)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readBoolean()>
pub fn ObjectInput::read_boolean(
  self : ObjectInput,
) -> Bool raise @JniRuntime.JniError {
  self.as_data_input().read_boolean()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readByte()>
pub fn ObjectInput::read_byte(
  self : ObjectInput,
) -> Byte raise @JniRuntime.JniError {
  self.as_data_input().read_byte()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readUnsignedByte()>
pub fn ObjectInput::read_unsigned_byte(
  self : ObjectInput,
) -> Int32 raise @JniRuntime.JniError {
  self.as_data_input().read_unsigned_byte()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readShort()>
pub fn ObjectInput::read_short(
  self : ObjectInput,
) -> Int16 raise @JniRuntime.JniError {
  self.as_data_input().read_short()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readUnsignedShort()>
pub fn ObjectInput::read_unsigned_short(
  self : ObjectInput,
) -> Int32 raise @JniRuntime.JniError {
  self.as_data_input().read_unsigned_short()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readChar()>
pub fn ObjectInput::read_char(
  self : ObjectInput,
) -> UInt16 raise @JniRuntime.JniError {
  self.as_data_input().read_char()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readInt()>
pub fn ObjectInput::read_int(
  self : ObjectInput,
) -> Int32 raise @JniRuntime.JniError {
  self.as_data_input().read_int()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readLong()>
pub fn ObjectInput::read_long(
  self : ObjectInput,
) -> Int64 raise @JniRuntime.JniError {
  self.as_data_input().read_long()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readFloat()>
pub fn ObjectInput::read_float(
  self : ObjectInput,
) -> Float raise @JniRuntime.JniError {
  self.as_data_input().read_float()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readDouble()>
pub fn ObjectInput::read_double(
  self : ObjectInput,
) -> Double raise @JniRuntime.JniError {
  self.as_data_input().read_double()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readLine()>
pub fn ObjectInput::read_line(
  self : ObjectInput,
) -> String? raise @JniRuntime.JniError {
  self.as_data_input().read_line()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readUTF()>
pub fn ObjectInput::read_utf(
  self : ObjectInput,
) -> String? raise @JniRuntime.JniError {
  self.as_data_input().read_utf()
}
