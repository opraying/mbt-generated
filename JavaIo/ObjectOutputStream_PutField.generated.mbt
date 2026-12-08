///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream.PutField>
/// java: java.io.ObjectOutputStream$PutField
pub struct ObjectOutputStream_PutField(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ObjectOutputStream_PutField with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ObjectOutputStream_PutField with fn from_jobject(
  obj,
) {
  ObjectOutputStream_PutField(obj)
}

///|
pub impl @JniRuntime.JavaObject for ObjectOutputStream_PutField with fn static_class_name() {
  Some(b"java/io/ObjectOutputStream$PutField")
}

///|
pub impl Eq for ObjectOutputStream_PutField with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ObjectOutputStream_PutField with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ObjectOutputStream_PutField with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ObjectOutputStream_PutField with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ObjectOutputStream_PutField with Eq::{equal, not_equal}

///|
pub extend ObjectOutputStream_PutField with Hash::{hash_combine, hash}

///|
pub extend ObjectOutputStream_PutField with Show::{output, to_string}

///|
pub impl @debug.Debug for ObjectOutputStream_PutField with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ObjectOutputStream_PutField",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ObjectOutputStream_PutField with @debug.Debug::{to_repr}

///|
pub(open) trait IsObjectOutputStream_PutField {
  fn as_object_output_stream_put_field(Self) -> ObjectOutputStream_PutField
}

///|
pub impl IsObjectOutputStream_PutField for ObjectOutputStream_PutField with fn as_object_output_stream_put_field(
  self,
) {
  self
}

///|
pub extend ObjectOutputStream_PutField with IsObjectOutputStream_PutField::{
  as_object_output_stream_put_field,
}

///|
pub impl @JavaLang.IsObject for ObjectOutputStream_PutField with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ObjectOutputStream_PutField with @JavaLang.IsObject::{as_object}

///|
let m_object_output_stream_put_field__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream$PutField", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream.PutField#PutField()>
pub fn ObjectOutputStream_PutField::new() -> ObjectOutputStream_PutField {
  let made = m_object_output_stream_put_field__new.invoke_new_0()
  match made {
    Some(obj) => ObjectOutputStream_PutField::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ObjectOutputStream_PutField::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_object_output_stream_put_field__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream$PutField", b"put", b"(Ljava/lang/String;Ljava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream.PutField#put(java.lang.String,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ObjectOutputStream_PutField::put(
  self : ObjectOutputStream_PutField,
  arg0 : String,
  arg1 : T,
) -> Unit {
  let args = m_object_output_stream_put_field__put.borrow_args(2)
  args.set_string(0, arg0)
  let held1 = arg1.as_object().as_jobject()
  args.set_obj(1, held1)
  m_object_output_stream_put_field__put.invoke_void(self.0, args)
  args.drop_locals()
  m_object_output_stream_put_field__put.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_object_output_stream_put_field__put_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream$PutField", b"put", b"(Ljava/lang/String;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream.PutField#put(java.lang.String,%20boolean)>
pub fn ObjectOutputStream_PutField::put_bool(
  self : ObjectOutputStream_PutField,
  arg0 : String,
  arg1 : Bool,
) -> Unit {
  let args = m_object_output_stream_put_field__put_bool.borrow_args(2)
  args.set_string(0, arg0)
  args.set_bool(1, arg1)
  m_object_output_stream_put_field__put_bool.invoke_void(self.0, args)
  args.drop_locals()
  m_object_output_stream_put_field__put_bool.release_args()
}

///|
let m_object_output_stream_put_field__put_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream$PutField", b"put", b"(Ljava/lang/String;B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream.PutField#put(java.lang.String,%20byte)>
pub fn ObjectOutputStream_PutField::put_byte(
  self : ObjectOutputStream_PutField,
  arg0 : String,
  arg1 : Byte,
) -> Unit {
  let args = m_object_output_stream_put_field__put_byte.borrow_args(2)
  args.set_string(0, arg0)
  args.set_byte(1, arg1)
  m_object_output_stream_put_field__put_byte.invoke_void(self.0, args)
  args.drop_locals()
  m_object_output_stream_put_field__put_byte.release_args()
}

///|
let m_object_output_stream_put_field__put_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream$PutField", b"put", b"(Ljava/lang/String;C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream.PutField#put(java.lang.String,%20char)>
pub fn ObjectOutputStream_PutField::put_char(
  self : ObjectOutputStream_PutField,
  arg0 : String,
  arg1 : UInt16,
) -> Unit {
  let args = m_object_output_stream_put_field__put_char.borrow_args(2)
  args.set_string(0, arg0)
  args.set_u16(1, arg1)
  m_object_output_stream_put_field__put_char.invoke_void(self.0, args)
  args.drop_locals()
  m_object_output_stream_put_field__put_char.release_args()
}

///|
let m_object_output_stream_put_field__put_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream$PutField", b"put", b"(Ljava/lang/String;D)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream.PutField#put(java.lang.String,%20double)>
pub fn ObjectOutputStream_PutField::put_double(
  self : ObjectOutputStream_PutField,
  arg0 : String,
  arg1 : Double,
) -> Unit {
  let args = m_object_output_stream_put_field__put_double.borrow_args(2)
  args.set_string(0, arg0)
  args.set_f64(1, arg1)
  m_object_output_stream_put_field__put_double.invoke_void(self.0, args)
  args.drop_locals()
  m_object_output_stream_put_field__put_double.release_args()
}

///|
let m_object_output_stream_put_field__put_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream$PutField", b"put", b"(Ljava/lang/String;F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream.PutField#put(java.lang.String,%20float)>
pub fn ObjectOutputStream_PutField::put_float(
  self : ObjectOutputStream_PutField,
  arg0 : String,
  arg1 : Float,
) -> Unit {
  let args = m_object_output_stream_put_field__put_float.borrow_args(2)
  args.set_string(0, arg0)
  args.set_f32(1, arg1)
  m_object_output_stream_put_field__put_float.invoke_void(self.0, args)
  args.drop_locals()
  m_object_output_stream_put_field__put_float.release_args()
}

///|
let m_object_output_stream_put_field__put_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream$PutField", b"put", b"(Ljava/lang/String;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream.PutField#put(java.lang.String,%20int)>
pub fn ObjectOutputStream_PutField::put_int(
  self : ObjectOutputStream_PutField,
  arg0 : String,
  arg1 : Int32,
) -> Unit {
  let args = m_object_output_stream_put_field__put_int.borrow_args(2)
  args.set_string(0, arg0)
  args.set_i32(1, arg1)
  m_object_output_stream_put_field__put_int.invoke_void(self.0, args)
  args.drop_locals()
  m_object_output_stream_put_field__put_int.release_args()
}

///|
let m_object_output_stream_put_field__put_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream$PutField", b"put", b"(Ljava/lang/String;J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream.PutField#put(java.lang.String,%20long)>
pub fn ObjectOutputStream_PutField::put_long(
  self : ObjectOutputStream_PutField,
  arg0 : String,
  arg1 : Int64,
) -> Unit {
  let args = m_object_output_stream_put_field__put_long.borrow_args(2)
  args.set_string(0, arg0)
  args.set_i64(1, arg1)
  m_object_output_stream_put_field__put_long.invoke_void(self.0, args)
  args.drop_locals()
  m_object_output_stream_put_field__put_long.release_args()
}

///|
let m_object_output_stream_put_field__put_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream$PutField", b"put", b"(Ljava/lang/String;S)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream.PutField#put(java.lang.String,%20short)>
pub fn ObjectOutputStream_PutField::put_short(
  self : ObjectOutputStream_PutField,
  arg0 : String,
  arg1 : Int16,
) -> Unit {
  let args = m_object_output_stream_put_field__put_short.borrow_args(2)
  args.set_string(0, arg0)
  args.set_i16(1, arg1)
  m_object_output_stream_put_field__put_short.invoke_void(self.0, args)
  args.drop_locals()
  m_object_output_stream_put_field__put_short.release_args()
}

///|
let m_object_output_stream_put_field__write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectOutputStream$PutField", b"write", b"(Ljava/io/ObjectOutput;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectOutputStream.PutField#write(java.io.ObjectOutput)>
pub fn[T : IsObjectOutput] ObjectOutputStream_PutField::write(
  self : ObjectOutputStream_PutField,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  m_object_output_stream_put_field__write.invoke_void_obj(
    self.0,
    arg0.as_object_output().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] ObjectOutputStream_PutField::cast(
  obj : T,
) -> ObjectOutputStream_PutField? {
  @JniRuntime.cast(obj.as_jobject())
}
