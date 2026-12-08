///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream.GetField>
/// java: java.io.ObjectInputStream$GetField
pub struct ObjectInputStream_GetField(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ObjectInputStream_GetField with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ObjectInputStream_GetField with fn from_jobject(
  obj,
) {
  ObjectInputStream_GetField(obj)
}

///|
pub impl @JniRuntime.JavaObject for ObjectInputStream_GetField with fn static_class_name() {
  Some(b"java/io/ObjectInputStream$GetField")
}

///|
pub impl Eq for ObjectInputStream_GetField with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ObjectInputStream_GetField with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ObjectInputStream_GetField with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ObjectInputStream_GetField with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ObjectInputStream_GetField with Eq::{equal, not_equal}

///|
pub extend ObjectInputStream_GetField with Hash::{hash_combine, hash}

///|
pub extend ObjectInputStream_GetField with Show::{output, to_string}

///|
pub impl @debug.Debug for ObjectInputStream_GetField with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ObjectInputStream_GetField",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ObjectInputStream_GetField with @debug.Debug::{to_repr}

///|
pub(open) trait IsObjectInputStream_GetField {
  fn as_object_input_stream_get_field(Self) -> ObjectInputStream_GetField
}

///|
pub impl IsObjectInputStream_GetField for ObjectInputStream_GetField with fn as_object_input_stream_get_field(
  self,
) {
  self
}

///|
pub extend ObjectInputStream_GetField with IsObjectInputStream_GetField::{
  as_object_input_stream_get_field,
}

///|
pub impl @JavaLang.IsObject for ObjectInputStream_GetField with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ObjectInputStream_GetField with @JavaLang.IsObject::{as_object}

///|
let m_object_input_stream_get_field__defaulted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream$GetField", b"defaulted", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream.GetField#defaulted(java.lang.String)>
pub fn ObjectInputStream_GetField::defaulted(
  self : ObjectInputStream_GetField,
  arg0 : String,
) -> Bool raise @JniRuntime.JniError {
  let args = m_object_input_stream_get_field__defaulted.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_object_input_stream_get_field__defaulted.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_object_input_stream_get_field__defaulted.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream_get_field__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream$GetField", b"get", b"(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream.GetField#get(java.lang.String,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ObjectInputStream_GetField::get(
  self : ObjectInputStream_GetField,
  arg0 : String,
  arg1 : T,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let args = m_object_input_stream_get_field__get.borrow_args(2)
  args.set_string(0, arg0)
  let held1 = arg1.as_object().as_jobject()
  args.set_obj(1, held1)
  let value = m_object_input_stream_get_field__get.invoke_obj(self.0, args)
  args.drop_locals()
  m_object_input_stream_get_field__get.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_object_input_stream_get_field__get_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream$GetField", b"get", b"(Ljava/lang/String;Z)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream.GetField#get(java.lang.String,%20boolean)>
pub fn ObjectInputStream_GetField::get_bool(
  self : ObjectInputStream_GetField,
  arg0 : String,
  arg1 : Bool,
) -> Bool raise @JniRuntime.JniError {
  let args = m_object_input_stream_get_field__get_bool.borrow_args(2)
  args.set_string(0, arg0)
  args.set_bool(1, arg1)
  let value = m_object_input_stream_get_field__get_bool.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_object_input_stream_get_field__get_bool.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream_get_field__get_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream$GetField", b"get", b"(Ljava/lang/String;B)B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream.GetField#get(java.lang.String,%20byte)>
pub fn ObjectInputStream_GetField::get_byte(
  self : ObjectInputStream_GetField,
  arg0 : String,
  arg1 : Byte,
) -> Byte raise @JniRuntime.JniError {
  let args = m_object_input_stream_get_field__get_byte.borrow_args(2)
  args.set_string(0, arg0)
  args.set_byte(1, arg1)
  let value = m_object_input_stream_get_field__get_byte.invoke_byte(
    self.0,
    args,
  )
  args.drop_locals()
  m_object_input_stream_get_field__get_byte.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream_get_field__get_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream$GetField", b"get", b"(Ljava/lang/String;C)C", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream.GetField#get(java.lang.String,%20char)>
pub fn ObjectInputStream_GetField::get_char(
  self : ObjectInputStream_GetField,
  arg0 : String,
  arg1 : UInt16,
) -> UInt16 raise @JniRuntime.JniError {
  let args = m_object_input_stream_get_field__get_char.borrow_args(2)
  args.set_string(0, arg0)
  args.set_u16(1, arg1)
  let value = m_object_input_stream_get_field__get_char.invoke_char(
    self.0,
    args,
  )
  args.drop_locals()
  m_object_input_stream_get_field__get_char.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream_get_field__get_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream$GetField", b"get", b"(Ljava/lang/String;D)D", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream.GetField#get(java.lang.String,%20double)>
pub fn ObjectInputStream_GetField::get_double(
  self : ObjectInputStream_GetField,
  arg0 : String,
  arg1 : Double,
) -> Double raise @JniRuntime.JniError {
  let args = m_object_input_stream_get_field__get_double.borrow_args(2)
  args.set_string(0, arg0)
  args.set_f64(1, arg1)
  let value = m_object_input_stream_get_field__get_double.invoke_f64(
    self.0,
    args,
  )
  args.drop_locals()
  m_object_input_stream_get_field__get_double.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream_get_field__get_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream$GetField", b"get", b"(Ljava/lang/String;F)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream.GetField#get(java.lang.String,%20float)>
pub fn ObjectInputStream_GetField::get_float(
  self : ObjectInputStream_GetField,
  arg0 : String,
  arg1 : Float,
) -> Float raise @JniRuntime.JniError {
  let args = m_object_input_stream_get_field__get_float.borrow_args(2)
  args.set_string(0, arg0)
  args.set_f32(1, arg1)
  let value = m_object_input_stream_get_field__get_float.invoke_f32(
    self.0,
    args,
  )
  args.drop_locals()
  m_object_input_stream_get_field__get_float.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream_get_field__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream$GetField", b"get", b"(Ljava/lang/String;I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream.GetField#get(java.lang.String,%20int)>
pub fn ObjectInputStream_GetField::get_int(
  self : ObjectInputStream_GetField,
  arg0 : String,
  arg1 : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_object_input_stream_get_field__get_int.borrow_args(2)
  args.set_string(0, arg0)
  args.set_i32(1, arg1)
  let value = m_object_input_stream_get_field__get_int.invoke_i32(self.0, args)
  args.drop_locals()
  m_object_input_stream_get_field__get_int.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream_get_field__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream$GetField", b"get", b"(Ljava/lang/String;J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream.GetField#get(java.lang.String,%20long)>
pub fn ObjectInputStream_GetField::get_long(
  self : ObjectInputStream_GetField,
  arg0 : String,
  arg1 : Int64,
) -> Int64 raise @JniRuntime.JniError {
  let args = m_object_input_stream_get_field__get_long.borrow_args(2)
  args.set_string(0, arg0)
  args.set_i64(1, arg1)
  let value = m_object_input_stream_get_field__get_long.invoke_i64(self.0, args)
  args.drop_locals()
  m_object_input_stream_get_field__get_long.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream_get_field__get_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream$GetField", b"get", b"(Ljava/lang/String;S)S", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream.GetField#get(java.lang.String,%20short)>
pub fn ObjectInputStream_GetField::get_short(
  self : ObjectInputStream_GetField,
  arg0 : String,
  arg1 : Int16,
) -> Int16 raise @JniRuntime.JniError {
  let args = m_object_input_stream_get_field__get_short.borrow_args(2)
  args.set_string(0, arg0)
  args.set_i16(1, arg1)
  let value = m_object_input_stream_get_field__get_short.invoke_i16(
    self.0,
    args,
  )
  args.drop_locals()
  m_object_input_stream_get_field__get_short.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_object_input_stream_get_field__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream$GetField", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream.GetField#GetField()>
pub fn ObjectInputStream_GetField::new() -> ObjectInputStream_GetField {
  let made = m_object_input_stream_get_field__new.invoke_new_0()
  match made {
    Some(obj) => ObjectInputStream_GetField::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ObjectInputStream_GetField::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_object_input_stream_get_field__object_stream_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectInputStream$GetField", b"getObjectStreamClass", b"()Ljava/io/ObjectStreamClass;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectInputStream.GetField#getObjectStreamClass()>
pub fn ObjectInputStream_GetField::object_stream_class(
  self : ObjectInputStream_GetField,
) -> ObjectStreamClass? {
  let value = m_object_input_stream_get_field__object_stream_class.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ObjectStreamClass::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ObjectInputStream_GetField::cast(
  obj : T,
) -> ObjectInputStream_GetField? {
  @JniRuntime.cast(obj.as_jobject())
}
