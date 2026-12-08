///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream>
/// java: java.io.ObjectInputStream
pub struct ObjectInputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ObjectInputStream with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ObjectInputStream with fn from_jobject(obj) {
  ObjectInputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for ObjectInputStream with fn static_class_name() {
  Some(b"java/io/ObjectInputStream")
}

///|
pub impl Eq for ObjectInputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ObjectInputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ObjectInputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ObjectInputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ObjectInputStream with Eq::{equal, not_equal}

///|
pub extend ObjectInputStream with Hash::{hash_combine, hash}

///|
pub extend ObjectInputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for ObjectInputStream with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ObjectInputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ObjectInputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsObjectInputStream {
  fn as_object_input_stream(Self) -> ObjectInputStream
}

///|
pub impl IsObjectInputStream for ObjectInputStream with fn as_object_input_stream(
  self,
) {
  self
}

///|
pub extend ObjectInputStream with IsObjectInputStream::{as_object_input_stream}

///|
pub impl IsCloseable for ObjectInputStream with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend ObjectInputStream with IsCloseable::{as_closeable}

///|
pub impl IsDataInput for ObjectInputStream with fn as_data_input(self) {
  DataInput::from_jobject(self.0)
}

///|
pub extend ObjectInputStream with IsDataInput::{as_data_input}

///|
pub impl IsInputStream for ObjectInputStream with fn as_input_stream(self) {
  InputStream::from_jobject(self.0)
}

///|
pub extend ObjectInputStream with IsInputStream::{as_input_stream}

///|
pub impl IsObjectInput for ObjectInputStream with fn as_object_input(self) {
  ObjectInput::from_jobject(self.0)
}

///|
pub extend ObjectInputStream with IsObjectInput::{as_object_input}

///|
pub impl IsObjectStreamConstants for ObjectInputStream with fn as_object_stream_constants(
  self,
) {
  ObjectStreamConstants::from_jobject(self.0)
}

///|
pub extend ObjectInputStream with IsObjectStreamConstants::{
  as_object_stream_constants,
}

///|
pub impl @JavaLang.IsAutoCloseable for ObjectInputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend ObjectInputStream with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for ObjectInputStream with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ObjectInputStream with @JavaLang.IsObject::{as_object}

///|
let m_object_input_stream__available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"available", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#available()>
pub fn ObjectInputStream::available(
  self : ObjectInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_object_input_stream__available.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#close()>
pub fn ObjectInputStream::close(
  self : ObjectInputStream,
) -> Unit raise @JniRuntime.JniError {
  m_object_input_stream__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_object_input_stream__default_read_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"defaultReadObject", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#defaultReadObject()>
pub fn ObjectInputStream::default_read_object(
  self : ObjectInputStream,
) -> Unit raise @JniRuntime.JniError {
  m_object_input_stream__default_read_object.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_object_input_stream__enable_resolve_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"enableResolveObject", b"(Z)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#enableResolveObject(boolean)>
pub fn ObjectInputStream::enable_resolve_object(
  self : ObjectInputStream,
  enable : Bool,
) -> Bool {
  let args = m_object_input_stream__enable_resolve_object.borrow_args(1)
  args.set_bool(0, enable)
  let value = m_object_input_stream__enable_resolve_object.invoke_bool(
    self.0,
    args,
  )
  m_object_input_stream__enable_resolve_object.release_args()
  value
}

///|
let m_object_input_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#ObjectInputStream()>
pub fn ObjectInputStream::new() -> ObjectInputStream raise @JniRuntime.JniError {
  let made = m_object_input_stream__new.invoke_new_0()
  match made {
    Some(obj) => ObjectInputStream::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_object_input_stream__new_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"<init>", b"(Ljava/io/InputStream;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#ObjectInputStream(java.io.InputStream)>
pub fn[T : IsInputStream] ObjectInputStream::new_input_stream(
  in_ : T,
) -> ObjectInputStream raise @JniRuntime.JniError {
  let made = m_object_input_stream__new_input_stream.invoke_new_obj(
    in_.as_input_stream().as_jobject(),
  )
  match made {
    Some(obj) => ObjectInputStream::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_object_input_stream__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#read()>
pub fn ObjectInputStream::read(
  self : ObjectInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_object_input_stream__read.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream__read_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"read", b"([BII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#read(byte[],%20int,%20int)>
pub fn ObjectInputStream::read_array_byte_int_int(
  self : ObjectInputStream,
  buf : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_object_input_stream__read_array_byte_int_int.borrow_args(3)
  let held0 = buf.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_object_input_stream__read_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_object_input_stream__read_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream__read_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"readBoolean", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#readBoolean()>
pub fn ObjectInputStream::read_boolean(
  self : ObjectInputStream,
) -> Bool raise @JniRuntime.JniError {
  let value = m_object_input_stream__read_boolean.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream__read_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"readByte", b"()B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#readByte()>
pub fn ObjectInputStream::read_byte(
  self : ObjectInputStream,
) -> Byte raise @JniRuntime.JniError {
  let value = m_object_input_stream__read_byte.invoke_byte_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream__read_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"readChar", b"()C", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#readChar()>
pub fn ObjectInputStream::read_char(
  self : ObjectInputStream,
) -> UInt16 raise @JniRuntime.JniError {
  let value = m_object_input_stream__read_char.invoke_char_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream__read_class_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"readClassDescriptor", b"()Ljava/io/ObjectStreamClass;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#readClassDescriptor()>
pub fn ObjectInputStream::read_class_descriptor(
  self : ObjectInputStream,
) -> ObjectStreamClass? raise @JniRuntime.JniError {
  let value = m_object_input_stream__read_class_descriptor.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(ObjectStreamClass::from_jobject(obj))
  }
}

///|
let m_object_input_stream__read_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"readDouble", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#readDouble()>
pub fn ObjectInputStream::read_double(
  self : ObjectInputStream,
) -> Double raise @JniRuntime.JniError {
  let value = m_object_input_stream__read_double.invoke_f64_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream__read_fields : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"readFields", b"()Ljava/io/ObjectInputStream$GetField;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#readFields()>
pub fn ObjectInputStream::read_fields(
  self : ObjectInputStream,
) -> ObjectInputStream_GetField? raise @JniRuntime.JniError {
  let value = m_object_input_stream__read_fields.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(ObjectInputStream_GetField::from_jobject(obj))
  }
}

///|
let m_object_input_stream__read_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"readFloat", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#readFloat()>
pub fn ObjectInputStream::read_float(
  self : ObjectInputStream,
) -> Float raise @JniRuntime.JniError {
  let value = m_object_input_stream__read_float.invoke_f32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream__read_fully : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"readFully", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#readFully(byte[])>
pub fn ObjectInputStream::read_fully(
  self : ObjectInputStream,
  buf : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_object_input_stream__read_fully.invoke_void_obj(self.0, buf.as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_object_input_stream__read_fully_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"readFully", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#readFully(byte[],%20int,%20int)>
pub fn ObjectInputStream::read_fully_int_int(
  self : ObjectInputStream,
  buf : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_object_input_stream__read_fully_int_int.invoke_void_obj_i32_i32(
    self.0,
    buf.as_jobject(),
    off,
    len,
  )
  @JniRuntime.check_jni()
}

///|
let m_object_input_stream__read_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"readInt", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#readInt()>
pub fn ObjectInputStream::read_int(
  self : ObjectInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_object_input_stream__read_int.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream__read_line : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"readLine", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#readLine()>
pub fn ObjectInputStream::read_line(
  self : ObjectInputStream,
) -> String? raise @JniRuntime.JniError {
  let value = m_object_input_stream__read_line.invoke_string_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream__read_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"readLong", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#readLong()>
pub fn ObjectInputStream::read_long(
  self : ObjectInputStream,
) -> Int64 raise @JniRuntime.JniError {
  let value = m_object_input_stream__read_long.invoke_i64_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream__read_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"readObject", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#readObject()>
pub fn ObjectInputStream::read_object(
  self : ObjectInputStream,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_object_input_stream__read_object.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_object_input_stream__read_object_override : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"readObjectOverride", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#readObjectOverride()>
pub fn ObjectInputStream::read_object_override(
  self : ObjectInputStream,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_object_input_stream__read_object_override.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_object_input_stream__read_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"readShort", b"()S", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#readShort()>
pub fn ObjectInputStream::read_short(
  self : ObjectInputStream,
) -> Int16 raise @JniRuntime.JniError {
  let value = m_object_input_stream__read_short.invoke_i16_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream__read_stream_header : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"readStreamHeader", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#readStreamHeader()>
pub fn ObjectInputStream::read_stream_header(
  self : ObjectInputStream,
) -> Unit raise @JniRuntime.JniError {
  m_object_input_stream__read_stream_header.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_object_input_stream__read_unshared : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"readUnshared", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#readUnshared()>
pub fn ObjectInputStream::read_unshared(
  self : ObjectInputStream,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_object_input_stream__read_unshared.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_object_input_stream__read_unsigned_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"readUnsignedByte", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#readUnsignedByte()>
pub fn ObjectInputStream::read_unsigned_byte(
  self : ObjectInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_object_input_stream__read_unsigned_byte.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream__read_unsigned_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"readUnsignedShort", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#readUnsignedShort()>
pub fn ObjectInputStream::read_unsigned_short(
  self : ObjectInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_object_input_stream__read_unsigned_short.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream__read_utf : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"readUTF", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#readUTF()>
pub fn ObjectInputStream::read_utf(
  self : ObjectInputStream,
) -> String? raise @JniRuntime.JniError {
  let value = m_object_input_stream__read_utf.invoke_string_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream__register_validation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"registerValidation", b"(Ljava/io/ObjectInputValidation;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#registerValidation(java.io.ObjectInputValidation,%20int)>
pub fn[T : IsObjectInputValidation] ObjectInputStream::register_validation(
  self : ObjectInputStream,
  obj : T,
  prio : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_object_input_stream__register_validation.invoke_void_obj_i32(
    self.0,
    obj.as_object_input_validation().as_jobject(),
    prio,
  )
  @JniRuntime.check_jni()
}

///|
let m_object_input_stream__resolve_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"resolveClass", b"(Ljava/io/ObjectStreamClass;)Ljava/lang/Class;",
  false,
)

///|
/// signature: (Ljava/io/ObjectStreamClass;)Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#resolveClass(java.io.ObjectStreamClass)>
pub fn[T : IsObjectStreamClass] ObjectInputStream::resolve_class(
  self : ObjectInputStream,
  desc : T,
) -> @JavaLang.Class[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  let value = m_object_input_stream__resolve_class.invoke_obj_obj(
    self.0,
    desc.as_object_stream_class().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Class::from_jobject(obj))
  }
}

///|
let m_object_input_stream__resolve_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"resolveObject", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#resolveObject(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ObjectInputStream::resolve_object(
  self : ObjectInputStream,
  obj : T,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_object_input_stream__resolve_object.invoke_obj_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_object_input_stream__resolve_proxy_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"resolveProxyClass", b"([Ljava/lang/String;)Ljava/lang/Class;",
  false,
)

///|
/// signature: ([Ljava/lang/String;)Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#resolveProxyClass(java.lang.String[])>
pub fn ObjectInputStream::resolve_proxy_class(
  self : ObjectInputStream,
  interfaces : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> @JavaLang.Class[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  let value = m_object_input_stream__resolve_proxy_class.invoke_obj_obj(
    self.0,
    interfaces.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Class::from_jobject(obj))
  }
}

///|
let m_object_input_stream__skip_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream", b"skipBytes", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream#skipBytes(int)>
pub fn ObjectInputStream::skip_bytes(
  self : ObjectInputStream,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_object_input_stream__skip_bytes.invoke_i32_i32(self.0, len)
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ObjectInputStream::cast(
  obj : T,
) -> ObjectInputStream? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#read(byte[])>
pub fn ObjectInputStream::read_array_byte(
  self : ObjectInputStream,
  b : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  self.as_input_stream().read_array_byte(b)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readAllBytes()>
pub fn ObjectInputStream::read_all_bytes(
  self : ObjectInputStream,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  self.as_input_stream().read_all_bytes()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(int)>
pub fn ObjectInputStream::read_n_bytes(
  self : ObjectInputStream,
  len : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes(len)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(byte[],%20int,%20int)>
pub fn ObjectInputStream::read_n_bytes_array_byte_int_int(
  self : ObjectInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes_array_byte_int_int(b, off, len)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#skip(long)>
pub fn ObjectInputStream::skip(
  self : ObjectInputStream,
  n : Int64,
) -> Int64 raise @JniRuntime.JniError {
  self.as_input_stream().skip(n)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#skipNBytes(long)>
pub fn ObjectInputStream::skip_n_bytes(
  self : ObjectInputStream,
  n : Int64,
) -> Unit raise @JniRuntime.JniError {
  self.as_input_stream().skip_n_bytes(n)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#mark(int)>
pub fn ObjectInputStream::mark(
  self : ObjectInputStream,
  readlimit : Int32,
) -> Unit {
  self.as_input_stream().mark(readlimit)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#reset()>
pub fn ObjectInputStream::reset(
  self : ObjectInputStream,
) -> Unit raise @JniRuntime.JniError {
  self.as_input_stream().reset()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#markSupported()>
pub fn ObjectInputStream::mark_supported(self : ObjectInputStream) -> Bool {
  self.as_input_stream().mark_supported()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#transferTo(java.io.OutputStream)>
pub fn[T : IsOutputStream] ObjectInputStream::transfer_to(
  self : ObjectInputStream,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  self.as_input_stream().transfer_to(out)
}
