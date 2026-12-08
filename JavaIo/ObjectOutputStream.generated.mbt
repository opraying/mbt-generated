///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream>
/// java: java.io.ObjectOutputStream
pub struct ObjectOutputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ObjectOutputStream with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ObjectOutputStream with fn from_jobject(obj) {
  ObjectOutputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for ObjectOutputStream with fn static_class_name() {
  Some(b"java/io/ObjectOutputStream")
}

///|
pub impl Eq for ObjectOutputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ObjectOutputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ObjectOutputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ObjectOutputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ObjectOutputStream with Eq::{equal, not_equal}

///|
pub extend ObjectOutputStream with Hash::{hash_combine, hash}

///|
pub extend ObjectOutputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for ObjectOutputStream with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ObjectOutputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ObjectOutputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsObjectOutputStream {
  fn as_object_output_stream(Self) -> ObjectOutputStream
}

///|
pub impl IsObjectOutputStream for ObjectOutputStream with fn as_object_output_stream(
  self,
) {
  self
}

///|
pub extend ObjectOutputStream with IsObjectOutputStream::{
  as_object_output_stream,
}

///|
pub impl IsCloseable for ObjectOutputStream with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend ObjectOutputStream with IsCloseable::{as_closeable}

///|
pub impl IsDataOutput for ObjectOutputStream with fn as_data_output(self) {
  DataOutput::from_jobject(self.0)
}

///|
pub extend ObjectOutputStream with IsDataOutput::{as_data_output}

///|
pub impl IsFlushable for ObjectOutputStream with fn as_flushable(self) {
  Flushable::from_jobject(self.0)
}

///|
pub extend ObjectOutputStream with IsFlushable::{as_flushable}

///|
pub impl IsObjectOutput for ObjectOutputStream with fn as_object_output(self) {
  ObjectOutput::from_jobject(self.0)
}

///|
pub extend ObjectOutputStream with IsObjectOutput::{as_object_output}

///|
pub impl IsObjectStreamConstants for ObjectOutputStream with fn as_object_stream_constants(
  self,
) {
  ObjectStreamConstants::from_jobject(self.0)
}

///|
pub extend ObjectOutputStream with IsObjectStreamConstants::{
  as_object_stream_constants,
}

///|
pub impl IsOutputStream for ObjectOutputStream with fn as_output_stream(self) {
  OutputStream::from_jobject(self.0)
}

///|
pub extend ObjectOutputStream with IsOutputStream::{as_output_stream}

///|
pub impl @JavaLang.IsAutoCloseable for ObjectOutputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend ObjectOutputStream with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for ObjectOutputStream with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ObjectOutputStream with @JavaLang.IsObject::{as_object}

///|
let m_object_output_stream__annotate_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"annotateClass", b"(Ljava/lang/Class;)V", false,
)

///|
/// signature: (Ljava/lang/Class<*>;)V
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#annotateClass(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] ObjectOutputStream::annotate_class(
  self : ObjectOutputStream,
  cl : T,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__annotate_class.invoke_void_obj(
    self.0,
    cl.as_class().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__annotate_proxy_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"annotateProxyClass", b"(Ljava/lang/Class;)V",
  false,
)

///|
/// signature: (Ljava/lang/Class<*>;)V
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#annotateProxyClass(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] ObjectOutputStream::annotate_proxy_class(
  self : ObjectOutputStream,
  cl : T,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__annotate_proxy_class.invoke_void_obj(
    self.0,
    cl.as_class().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#close()>
pub fn ObjectOutputStream::close(
  self : ObjectOutputStream,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__default_write_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"defaultWriteObject", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#defaultWriteObject()>
pub fn ObjectOutputStream::default_write_object(
  self : ObjectOutputStream,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__default_write_object.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__drain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"drain", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#drain()>
pub fn ObjectOutputStream::drain(
  self : ObjectOutputStream,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__drain.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__enable_replace_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"enableReplaceObject", b"(Z)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#enableReplaceObject(boolean)>
pub fn ObjectOutputStream::enable_replace_object(
  self : ObjectOutputStream,
  enable : Bool,
) -> Bool {
  let args = m_object_output_stream__enable_replace_object.borrow_args(1)
  args.set_bool(0, enable)
  let value = m_object_output_stream__enable_replace_object.invoke_bool(
    self.0,
    args,
  )
  m_object_output_stream__enable_replace_object.release_args()
  value
}

///|
let m_object_output_stream__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"flush", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#flush()>
pub fn ObjectOutputStream::flush(
  self : ObjectOutputStream,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__flush.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#ObjectOutputStream()>
pub fn ObjectOutputStream::new() -> ObjectOutputStream raise @JniRuntime.JniError {
  let made = m_object_output_stream__new.invoke_new_0()
  match made {
    Some(obj) => ObjectOutputStream::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_object_output_stream__new_output_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"<init>", b"(Ljava/io/OutputStream;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#ObjectOutputStream(java.io.OutputStream)>
pub fn[T : IsOutputStream] ObjectOutputStream::new_output_stream(
  out : T,
) -> ObjectOutputStream raise @JniRuntime.JniError {
  let made = m_object_output_stream__new_output_stream.invoke_new_obj(
    out.as_output_stream().as_jobject(),
  )
  match made {
    Some(obj) => ObjectOutputStream::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_object_output_stream__put_fields : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"putFields", b"()Ljava/io/ObjectOutputStream$PutField;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#putFields()>
pub fn ObjectOutputStream::put_fields(
  self : ObjectOutputStream,
) -> ObjectOutputStream_PutField? raise @JniRuntime.JniError {
  let value = m_object_output_stream__put_fields.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(ObjectOutputStream_PutField::from_jobject(obj))
  }
}

///|
let m_object_output_stream__replace_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"replaceObject", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#replaceObject(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ObjectOutputStream::replace_object(
  self : ObjectOutputStream,
  obj : T,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_object_output_stream__replace_object.invoke_obj_obj(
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
let m_object_output_stream__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#reset()>
pub fn ObjectOutputStream::reset(
  self : ObjectOutputStream,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__reset.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__use_protocol_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"useProtocolVersion", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#useProtocolVersion(int)>
pub fn ObjectOutputStream::use_protocol_version(
  self : ObjectOutputStream,
  version : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__use_protocol_version.invoke_void_i32(self.0, version)
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"write", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#write(byte[])>
pub fn ObjectOutputStream::write(
  self : ObjectOutputStream,
  buf : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__write.invoke_void_obj(self.0, buf.as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__write_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"writeBoolean", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#writeBoolean(boolean)>
pub fn ObjectOutputStream::write_boolean(
  self : ObjectOutputStream,
  val : Bool,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__write_boolean.invoke_void_bool(self.0, val)
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__write_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"writeByte", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#writeByte(int)>
pub fn ObjectOutputStream::write_byte(
  self : ObjectOutputStream,
  val : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__write_byte.invoke_void_i32(self.0, val)
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__write_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"writeBytes", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#writeBytes(java.lang.String)>
pub fn ObjectOutputStream::write_bytes(
  self : ObjectOutputStream,
  str : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_object_output_stream__write_bytes.borrow_args(1)
  args.set_string(0, str)
  m_object_output_stream__write_bytes.invoke_void(self.0, args)
  args.drop_locals()
  m_object_output_stream__write_bytes.release_args()
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__write_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"writeChar", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#writeChar(int)>
pub fn ObjectOutputStream::write_char(
  self : ObjectOutputStream,
  val : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__write_char.invoke_void_i32(self.0, val)
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__write_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"writeChars", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#writeChars(java.lang.String)>
pub fn ObjectOutputStream::write_chars(
  self : ObjectOutputStream,
  str : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_object_output_stream__write_chars.borrow_args(1)
  args.set_string(0, str)
  m_object_output_stream__write_chars.invoke_void(self.0, args)
  args.drop_locals()
  m_object_output_stream__write_chars.release_args()
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__write_class_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"writeClassDescriptor", b"(Ljava/io/ObjectStreamClass;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#writeClassDescriptor(java.io.ObjectStreamClass)>
pub fn[T : IsObjectStreamClass] ObjectOutputStream::write_class_descriptor(
  self : ObjectOutputStream,
  desc : T,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__write_class_descriptor.invoke_void_obj(
    self.0,
    desc.as_object_stream_class().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__write_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"writeDouble", b"(D)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#writeDouble(double)>
pub fn ObjectOutputStream::write_double(
  self : ObjectOutputStream,
  val : Double,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__write_double.invoke_void_f64(self.0, val)
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__write_fields : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"writeFields", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#writeFields()>
pub fn ObjectOutputStream::write_fields(
  self : ObjectOutputStream,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__write_fields.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__write_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"writeFloat", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#writeFloat(float)>
pub fn ObjectOutputStream::write_float(
  self : ObjectOutputStream,
  val : Float,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__write_float.invoke_void_f32(self.0, val)
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"write", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#write(int)>
pub fn ObjectOutputStream::write_int(
  self : ObjectOutputStream,
  val : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__write_int.invoke_void_i32(self.0, val)
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__write_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"write", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#write(byte[],%20int,%20int)>
pub fn ObjectOutputStream::write_int_int(
  self : ObjectOutputStream,
  buf : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__write_int_int.invoke_void_obj_i32_i32(
    self.0,
    buf.as_jobject(),
    off,
    len,
  )
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__write_int_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"writeInt", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#writeInt(int)>
pub fn ObjectOutputStream::write_int_void(
  self : ObjectOutputStream,
  val : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__write_int_void.invoke_void_i32(self.0, val)
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__write_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"writeLong", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#writeLong(long)>
pub fn ObjectOutputStream::write_long(
  self : ObjectOutputStream,
  val : Int64,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__write_long.invoke_void_i64(self.0, val)
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__write_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"writeObject", b"(Ljava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#writeObject(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ObjectOutputStream::write_object(
  self : ObjectOutputStream,
  obj : T,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__write_object.invoke_void_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__write_object_override : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"writeObjectOverride", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#writeObjectOverride(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ObjectOutputStream::write_object_override(
  self : ObjectOutputStream,
  obj : T,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__write_object_override.invoke_void_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__write_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"writeShort", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#writeShort(int)>
pub fn ObjectOutputStream::write_short(
  self : ObjectOutputStream,
  val : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__write_short.invoke_void_i32(self.0, val)
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__write_stream_header : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"writeStreamHeader", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#writeStreamHeader()>
pub fn ObjectOutputStream::write_stream_header(
  self : ObjectOutputStream,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__write_stream_header.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__write_unshared : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"writeUnshared", b"(Ljava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#writeUnshared(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ObjectOutputStream::write_unshared(
  self : ObjectOutputStream,
  obj : T,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream__write_unshared.invoke_void_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_object_output_stream__write_utf : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream", b"writeUTF", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream#writeUTF(java.lang.String)>
pub fn ObjectOutputStream::write_utf(
  self : ObjectOutputStream,
  str : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_object_output_stream__write_utf.borrow_args(1)
  args.set_string(0, str)
  m_object_output_stream__write_utf.invoke_void(self.0, args)
  args.drop_locals()
  m_object_output_stream__write_utf.release_args()
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] ObjectOutputStream::cast(
  obj : T,
) -> ObjectOutputStream? {
  @JniRuntime.cast(obj.as_jobject())
}
