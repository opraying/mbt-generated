///|
/// signature: Ljava/lang/Object;Ljava/lang/Comparable<Ljava/lang/Object;>;
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamField>
/// java: java.io.ObjectStreamField
pub struct ObjectStreamField(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ObjectStreamField with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ObjectStreamField with fn from_jobject(obj) {
  ObjectStreamField(obj)
}

///|
pub impl @JniRuntime.JavaObject for ObjectStreamField with fn static_class_name() {
  Some(b"java/io/ObjectStreamField")
}

///|
pub impl Eq for ObjectStreamField with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ObjectStreamField with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ObjectStreamField with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ObjectStreamField with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ObjectStreamField with Eq::{equal, not_equal}

///|
pub extend ObjectStreamField with Hash::{hash_combine, hash}

///|
pub extend ObjectStreamField with Show::{output, to_string}

///|
pub impl @debug.Debug for ObjectStreamField with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ObjectStreamField",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ObjectStreamField with @debug.Debug::{to_repr}

///|
pub(open) trait IsObjectStreamField {
  fn as_object_stream_field(Self) -> ObjectStreamField
}

///|
pub impl IsObjectStreamField for ObjectStreamField with fn as_object_stream_field(
  self,
) {
  self
}

///|
pub extend ObjectStreamField with IsObjectStreamField::{as_object_stream_field}

///|
pub impl @JavaLang.IsComparable for ObjectStreamField with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend ObjectStreamField with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for ObjectStreamField with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ObjectStreamField with @JavaLang.IsObject::{as_object}

///|
let m_object_stream_field__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectStreamField", b"compareTo", b"(Ljava/lang/Object;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamField#compareTo(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ObjectStreamField::compare_to(
  self : ObjectStreamField,
  obj : T,
) -> Int32 {
  let value = m_object_stream_field__compare_to.invoke_i32_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_object_stream_field__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectStreamField", b"getType", b"()Ljava/lang/Class;", false,
)

///|
/// signature: ()Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamField#getType()>
pub fn ObjectStreamField::get_type(
  self : ObjectStreamField,
) -> @JavaLang.Class[@JniRuntime.JObject]? {
  let value = m_object_stream_field__get_type.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Class::from_jobject(obj))
  }
}

///|
let m_object_stream_field__is_primitive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectStreamField", b"isPrimitive", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamField#isPrimitive()>
pub fn ObjectStreamField::is_primitive(self : ObjectStreamField) -> Bool {
  let value = m_object_stream_field__is_primitive.invoke_bool_0(self.0)
  value
}

///|
let m_object_stream_field__is_unshared : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectStreamField", b"isUnshared", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamField#isUnshared()>
pub fn ObjectStreamField::is_unshared(self : ObjectStreamField) -> Bool {
  let value = m_object_stream_field__is_unshared.invoke_bool_0(self.0)
  value
}

///|
let m_object_stream_field__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectStreamField", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamField#getName()>
pub fn ObjectStreamField::name(self : ObjectStreamField) -> String? {
  let value = m_object_stream_field__name.invoke_string_0(self.0)
  value
}

///|
let m_object_stream_field__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectStreamField", b"<init>", b"(Ljava/lang/String;Ljava/lang/Class;)V",
  false,
)

///|
/// signature: (Ljava/lang/String;Ljava/lang/Class<*>;)V
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamField#ObjectStreamField(java.lang.String,%20java.lang.Class)>
pub fn[T : @JavaLang.IsClass] ObjectStreamField::new(
  name : String,
  type_ : T,
) -> ObjectStreamField {
  let args = m_object_stream_field__new.borrow_args(2)
  args.set_string(0, name)
  let held1 = type_.as_class().as_jobject()
  args.set_obj(1, held1)
  let made = m_object_stream_field__new.invoke_new(args)
  args.drop_locals()
  m_object_stream_field__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ObjectStreamField::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ObjectStreamField::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_object_stream_field__new_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectStreamField", b"<init>", b"(Ljava/lang/String;Ljava/lang/Class;Z)V",
  false,
)

///|
/// signature: (Ljava/lang/String;Ljava/lang/Class<*>;Z)V
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamField#ObjectStreamField(java.lang.String,%20java.lang.Class,%20boolean)>
pub fn[T : @JavaLang.IsClass] ObjectStreamField::new_bool(
  name : String,
  type_ : T,
  unshared : Bool,
) -> ObjectStreamField {
  let args = m_object_stream_field__new_bool.borrow_args(3)
  args.set_string(0, name)
  let held1 = type_.as_class().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, unshared)
  let made = m_object_stream_field__new_bool.invoke_new(args)
  args.drop_locals()
  m_object_stream_field__new_bool.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ObjectStreamField::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ObjectStreamField::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_object_stream_field__offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectStreamField", b"getOffset", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamField#getOffset()>
pub fn ObjectStreamField::offset(self : ObjectStreamField) -> Int32 {
  let value = m_object_stream_field__offset.invoke_i32_0(self.0)
  value
}

///|
let m_object_stream_field__set_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectStreamField", b"setOffset", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamField#setOffset(int)>
pub fn ObjectStreamField::set_offset(
  self : ObjectStreamField,
  offset : Int32,
) -> Unit {
  m_object_stream_field__set_offset.invoke_void_i32(self.0, offset)
}

///|
let m_object_stream_field__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectStreamField", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamField#toString()>
pub fn ObjectStreamField::to_string_(self : ObjectStreamField) -> String? {
  let value = m_object_stream_field__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_object_stream_field__type_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectStreamField", b"getTypeCode", b"()C", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamField#getTypeCode()>
pub fn ObjectStreamField::type_code(self : ObjectStreamField) -> UInt16 {
  let value = m_object_stream_field__type_code.invoke_char_0(self.0)
  value
}

///|
let m_object_stream_field__type_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectStreamField", b"getTypeString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamField#getTypeString()>
pub fn ObjectStreamField::type_string(self : ObjectStreamField) -> String? {
  let value = m_object_stream_field__type_string.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ObjectStreamField::cast(
  obj : T,
) -> ObjectStreamField? {
  @JniRuntime.cast(obj.as_jobject())
}
