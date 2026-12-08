///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamClass>
/// java: java.io.ObjectStreamClass
pub struct ObjectStreamClass(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ObjectStreamClass with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ObjectStreamClass with fn from_jobject(obj) {
  ObjectStreamClass(obj)
}

///|
pub impl @JniRuntime.JavaObject for ObjectStreamClass with fn static_class_name() {
  Some(b"java/io/ObjectStreamClass")
}

///|
pub impl Eq for ObjectStreamClass with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ObjectStreamClass with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ObjectStreamClass with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ObjectStreamClass with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ObjectStreamClass with Eq::{equal, not_equal}

///|
pub extend ObjectStreamClass with Hash::{hash_combine, hash}

///|
pub extend ObjectStreamClass with Show::{output, to_string}

///|
pub impl @debug.Debug for ObjectStreamClass with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ObjectStreamClass",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ObjectStreamClass with @debug.Debug::{to_repr}

///|
pub(open) trait IsObjectStreamClass {
  fn as_object_stream_class(Self) -> ObjectStreamClass
}

///|
pub impl IsObjectStreamClass for ObjectStreamClass with fn as_object_stream_class(
  self,
) {
  self
}

///|
pub extend ObjectStreamClass with IsObjectStreamClass::{as_object_stream_class}

///|
pub impl IsSerializable for ObjectStreamClass with fn as_serializable(self) {
  Serializable::from_jobject(self.0)
}

///|
pub extend ObjectStreamClass with IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for ObjectStreamClass with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ObjectStreamClass with @JavaLang.IsObject::{as_object}

///|
let f_object_stream_class__no_fields : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ObjectStreamClass", b"NO_FIELDS", b"[Ljava/io/ObjectStreamField;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamClass#NO_FIELDS>
pub fn ObjectStreamClass::get_no_fields() -> @JniRuntime.JObjectArray[
  ObjectStreamField,
]? {
  match f_object_stream_class__no_fields.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_object_stream_class__fields : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectStreamClass", b"getFields", b"()[Ljava/io/ObjectStreamField;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamClass#getFields()>
pub fn ObjectStreamClass::fields(
  self : ObjectStreamClass,
) -> @JniRuntime.JObjectArray[ObjectStreamField]? {
  let value = m_object_stream_class__fields.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_object_stream_class__for_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectStreamClass", b"forClass", b"()Ljava/lang/Class;", false,
)

///|
/// signature: ()Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamClass#forClass()>
pub fn ObjectStreamClass::for_class(
  self : ObjectStreamClass,
) -> @JavaLang.Class[@JniRuntime.JObject]? {
  let value = m_object_stream_class__for_class.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Class::from_jobject(obj))
  }
}

///|
let m_object_stream_class__get_field : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectStreamClass", b"getField", b"(Ljava/lang/String;)Ljava/io/ObjectStreamField;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamClass#getField(java.lang.String)>
pub fn ObjectStreamClass::get_field(
  self : ObjectStreamClass,
  name : String,
) -> ObjectStreamField? {
  let args = m_object_stream_class__get_field.borrow_args(1)
  args.set_string(0, name)
  let value = m_object_stream_class__get_field.invoke_obj(self.0, args)
  args.drop_locals()
  m_object_stream_class__get_field.release_args()
  match value {
    None => None
    Some(obj) => Some(ObjectStreamField::from_jobject(obj))
  }
}

///|
let m_object_stream_class__lookup : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectStreamClass", b"lookup", b"(Ljava/lang/Class;)Ljava/io/ObjectStreamClass;",
  true,
)

///|
/// signature: (Ljava/lang/Class<*>;)Ljava/io/ObjectStreamClass;
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamClass#lookup(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] ObjectStreamClass::lookup(
  cl : T,
) -> ObjectStreamClass? {
  let value = m_object_stream_class__lookup.invoke_static_obj_obj(
    cl.as_class().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ObjectStreamClass::from_jobject(obj))
  }
}

///|
let m_object_stream_class__lookup_any : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectStreamClass", b"lookupAny", b"(Ljava/lang/Class;)Ljava/io/ObjectStreamClass;",
  true,
)

///|
/// signature: (Ljava/lang/Class<*>;)Ljava/io/ObjectStreamClass;
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamClass#lookupAny(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] ObjectStreamClass::lookup_any(
  cl : T,
) -> ObjectStreamClass? {
  let value = m_object_stream_class__lookup_any.invoke_static_obj_obj(
    cl.as_class().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ObjectStreamClass::from_jobject(obj))
  }
}

///|
let m_object_stream_class__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectStreamClass", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamClass#getName()>
pub fn ObjectStreamClass::name(self : ObjectStreamClass) -> String? {
  let value = m_object_stream_class__name.invoke_string_0(self.0)
  value
}

///|
let m_object_stream_class__serial_version_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectStreamClass", b"getSerialVersionUID", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamClass#getSerialVersionUID()>
pub fn ObjectStreamClass::serial_version_uid(self : ObjectStreamClass) -> Int64 {
  let value = m_object_stream_class__serial_version_uid.invoke_i64_0(self.0)
  value
}

///|
let m_object_stream_class__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectStreamClass", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamClass#toString()>
pub fn ObjectStreamClass::to_string_(self : ObjectStreamClass) -> String? {
  let value = m_object_stream_class__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ObjectStreamClass::cast(
  obj : T,
) -> ObjectStreamClass? {
  @JniRuntime.cast(obj.as_jobject())
}
