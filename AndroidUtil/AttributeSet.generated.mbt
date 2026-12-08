///|
/// A collection of attributes, as found associated with a tag in an XML document.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet>
/// java: android.util.AttributeSet
pub struct AttributeSet(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AttributeSet with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AttributeSet with fn from_jobject(obj) {
  AttributeSet(obj)
}

///|
pub impl @JniRuntime.JavaObject for AttributeSet with fn static_class_name() {
  Some(b"android/util/AttributeSet")
}

///|
pub impl Eq for AttributeSet with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AttributeSet with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AttributeSet with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AttributeSet with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AttributeSet with Eq::{equal, not_equal}

///|
pub extend AttributeSet with Hash::{hash_combine, hash}

///|
pub extend AttributeSet with Show::{output, to_string}

///|
pub impl @debug.Debug for AttributeSet with fn to_repr(self) {
  @debug.Repr::opaque_("AttributeSet", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AttributeSet with @debug.Debug::{to_repr}

///|
pub(open) trait IsAttributeSet {
  fn as_attribute_set(Self) -> AttributeSet
}

///|
pub impl IsAttributeSet for AttributeSet with fn as_attribute_set(self) {
  self
}

///|
pub extend AttributeSet with IsAttributeSet::{as_attribute_set}

///|
pub impl @JavaLang.IsObject for AttributeSet with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AttributeSet with @JavaLang.IsObject::{as_object}

///|
let m_attribute_set__attribute_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AttributeSet", b"getAttributeCount", b"()I", false,
)

///|
/// Returns the number of attributes available in the set.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeCount()>
pub fn AttributeSet::attribute_count(self : AttributeSet) -> Int32 {
  let value = m_attribute_set__attribute_count.invoke_i32_0(self.0)
  value
}

///|
let m_attribute_set__class_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AttributeSet", b"getClassAttribute", b"()Ljava/lang/String;", false,
)

///|
/// Return the value of the "class" attribute or null if there is not one.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getClassAttribute()>
pub fn AttributeSet::class_attribute(self : AttributeSet) -> String? {
  let value = m_attribute_set__class_attribute.invoke_string_0(self.0)
  value
}

///|
let m_attribute_set__get_attribute_boolean_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AttributeSet", b"getAttributeBooleanValue", b"(IZ)Z", false,
)

///|
/// Return the boolean value of attribute at 'index'.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeBooleanValue(int,%20boolean)>
pub fn AttributeSet::get_attribute_boolean_value(
  self : AttributeSet,
  index : Int32,
  default_value : Bool,
) -> Bool {
  let args = m_attribute_set__get_attribute_boolean_value.borrow_args(2)
  args.set_i32(0, index)
  args.set_bool(1, default_value)
  let value = m_attribute_set__get_attribute_boolean_value.invoke_bool(
    self.0,
    args,
  )
  m_attribute_set__get_attribute_boolean_value.release_args()
  value
}

///|
let m_attribute_set__get_attribute_boolean_value_string_string_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AttributeSet", b"getAttributeBooleanValue", b"(Ljava/lang/String;Ljava/lang/String;Z)Z",
  false,
)

///|
/// Return the boolean value of 'attribute'.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeBooleanValue(java.lang.String,%20java.lang.String,%20boolean)>
pub fn AttributeSet::get_attribute_boolean_value_string_string_bool(
  self : AttributeSet,
  namespace_ : String,
  attribute : String,
  default_value : Bool,
) -> Bool {
  let args = m_attribute_set__get_attribute_boolean_value_string_string_bool.borrow_args(
    3,
  )
  args.set_string(0, namespace_)
  args.set_string(1, attribute)
  args.set_bool(2, default_value)
  let value = m_attribute_set__get_attribute_boolean_value_string_string_bool.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_attribute_set__get_attribute_boolean_value_string_string_bool.release_args()
  value
}

///|
let m_attribute_set__get_attribute_float_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AttributeSet", b"getAttributeFloatValue", b"(IF)F", false,
)

///|
/// Return the float value of attribute at 'index'.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeFloatValue(int,%20float)>
pub fn AttributeSet::get_attribute_float_value(
  self : AttributeSet,
  index : Int32,
  default_value : Float,
) -> Float {
  let args = m_attribute_set__get_attribute_float_value.borrow_args(2)
  args.set_i32(0, index)
  args.set_f32(1, default_value)
  let value = m_attribute_set__get_attribute_float_value.invoke_f32(
    self.0,
    args,
  )
  m_attribute_set__get_attribute_float_value.release_args()
  value
}

///|
let m_attribute_set__get_attribute_float_value_string_string_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AttributeSet", b"getAttributeFloatValue", b"(Ljava/lang/String;Ljava/lang/String;F)F",
  false,
)

///|
/// Return the float value of 'attribute'.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeFloatValue(java.lang.String,%20java.lang.String,%20float)>
pub fn AttributeSet::get_attribute_float_value_string_string_float(
  self : AttributeSet,
  namespace_ : String,
  attribute : String,
  default_value : Float,
) -> Float {
  let args = m_attribute_set__get_attribute_float_value_string_string_float.borrow_args(
    3,
  )
  args.set_string(0, namespace_)
  args.set_string(1, attribute)
  args.set_f32(2, default_value)
  let value = m_attribute_set__get_attribute_float_value_string_string_float.invoke_f32(
    self.0,
    args,
  )
  args.drop_locals()
  m_attribute_set__get_attribute_float_value_string_string_float.release_args()
  value
}

///|
let m_attribute_set__get_attribute_int_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AttributeSet", b"getAttributeIntValue", b"(II)I", false,
)

///|
/// Return the integer value of attribute at 'index'.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeIntValue(int,%20int)>
pub fn AttributeSet::get_attribute_int_value(
  self : AttributeSet,
  index : Int32,
  default_value : Int32,
) -> Int32 {
  let value = m_attribute_set__get_attribute_int_value.invoke_i32_i32_i32(
    self.0,
    index,
    default_value,
  )
  value
}

///|
let m_attribute_set__get_attribute_int_value_string_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AttributeSet", b"getAttributeIntValue", b"(Ljava/lang/String;Ljava/lang/String;I)I",
  false,
)

///|
/// Return the integer value of 'attribute'.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeIntValue(java.lang.String,%20java.lang.String,%20int)>
pub fn AttributeSet::get_attribute_int_value_string_string_int(
  self : AttributeSet,
  namespace_ : String,
  attribute : String,
  default_value : Int32,
) -> Int32 {
  let args = m_attribute_set__get_attribute_int_value_string_string_int.borrow_args(
    3,
  )
  args.set_string(0, namespace_)
  args.set_string(1, attribute)
  args.set_i32(2, default_value)
  let value = m_attribute_set__get_attribute_int_value_string_string_int.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_attribute_set__get_attribute_int_value_string_string_int.release_args()
  value
}

///|
let m_attribute_set__get_attribute_list_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AttributeSet", b"getAttributeListValue", b"(I[Ljava/lang/String;I)I",
  false,
)

///|
/// Return the index of the value of attribute at 'index' in the list 'options'.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeListValue(int,%20java.lang.String[],%20int)>
pub fn AttributeSet::get_attribute_list_value(
  self : AttributeSet,
  index : Int32,
  options : @JniRuntime.JObjectArray[@JavaLang.JString],
  default_value : Int32,
) -> Int32 {
  let args = m_attribute_set__get_attribute_list_value.borrow_args(3)
  args.set_i32(0, index)
  let held1 = options.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, default_value)
  let value = m_attribute_set__get_attribute_list_value.invoke_i32(self.0, args)
  m_attribute_set__get_attribute_list_value.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_attribute_set__get_attribute_list_value_string_string_array_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AttributeSet", b"getAttributeListValue", b"(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)I",
  false,
)

///|
/// Return the index of the value of 'attribute' in the list 'options'.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeListValue(java.lang.String,%20java.lang.String,%20java.lang.String[],%20int)>
pub fn AttributeSet::get_attribute_list_value_string_string_array_string_int(
  self : AttributeSet,
  namespace_ : String,
  attribute : String,
  options : @JniRuntime.JObjectArray[@JavaLang.JString],
  default_value : Int32,
) -> Int32 {
  let args = m_attribute_set__get_attribute_list_value_string_string_array_string_int.borrow_args(
    4,
  )
  args.set_string(0, namespace_)
  args.set_string(1, attribute)
  let held2 = options.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, default_value)
  let value = m_attribute_set__get_attribute_list_value_string_string_array_string_int.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_attribute_set__get_attribute_list_value_string_string_array_string_int.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_attribute_set__get_attribute_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AttributeSet", b"getAttributeName", b"(I)Ljava/lang/String;", false,
)

///|
/// Returns the name of the specified attribute.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeName(int)>
pub fn AttributeSet::get_attribute_name(
  self : AttributeSet,
  index : Int32,
) -> String? {
  let value = m_attribute_set__get_attribute_name.invoke_string_i32(
    self.0,
    index,
  )
  value
}

///|
let m_attribute_set__get_attribute_name_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AttributeSet", b"getAttributeNameResource", b"(I)I", false,
)

///|
/// Return the resource ID associated with the given attribute name.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeNameResource(int)>
pub fn AttributeSet::get_attribute_name_resource(
  self : AttributeSet,
  index : Int32,
) -> Int32 {
  let value = m_attribute_set__get_attribute_name_resource.invoke_i32_i32(
    self.0,
    index,
  )
  value
}

///|
let m_attribute_set__get_attribute_namespace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AttributeSet", b"getAttributeNamespace", b"(I)Ljava/lang/String;",
  false,
)

///|
/// Returns the namespace of the specified attribute.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeNamespace(int)>
pub fn AttributeSet::get_attribute_namespace(
  self : AttributeSet,
  index : Int32,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_attribute_set__get_attribute_namespace.invoke_string_i32(
    self.0,
    index,
  )
  value
}

///|
pub fn AttributeSet::get_attribute_namespace_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_attribute_set__get_attribute_resource_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AttributeSet", b"getAttributeResourceValue", b"(II)I", false,
)

///|
/// Return the value of attribute at 'index' as a resource identifier.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeResourceValue(int,%20int)>
pub fn AttributeSet::get_attribute_resource_value(
  self : AttributeSet,
  index : Int32,
  default_value : Int32,
) -> Int32 {
  let value = m_attribute_set__get_attribute_resource_value.invoke_i32_i32_i32(
    self.0,
    index,
    default_value,
  )
  value
}

///|
let m_attribute_set__get_attribute_resource_value_string_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AttributeSet", b"getAttributeResourceValue", b"(Ljava/lang/String;Ljava/lang/String;I)I",
  false,
)

///|
/// Return the value of 'attribute' as a resource identifier.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeResourceValue(java.lang.String,%20java.lang.String,%20int)>
pub fn AttributeSet::get_attribute_resource_value_string_string_int(
  self : AttributeSet,
  namespace_ : String,
  attribute : String,
  default_value : Int32,
) -> Int32 {
  let args = m_attribute_set__get_attribute_resource_value_string_string_int.borrow_args(
    3,
  )
  args.set_string(0, namespace_)
  args.set_string(1, attribute)
  args.set_i32(2, default_value)
  let value = m_attribute_set__get_attribute_resource_value_string_string_int.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_attribute_set__get_attribute_resource_value_string_string_int.release_args()
  value
}

///|
let m_attribute_set__get_attribute_unsigned_int_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AttributeSet", b"getAttributeUnsignedIntValue", b"(II)I", false,
)

///|
/// Return the integer value of attribute at 'index' that is formatted as an unsigned value.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeUnsignedIntValue(int,%20int)>
pub fn AttributeSet::get_attribute_unsigned_int_value(
  self : AttributeSet,
  index : Int32,
  default_value : Int32,
) -> Int32 {
  let value = m_attribute_set__get_attribute_unsigned_int_value.invoke_i32_i32_i32(
    self.0,
    index,
    default_value,
  )
  value
}

///|
let m_attribute_set__get_attribute_unsigned_int_value_string_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AttributeSet", b"getAttributeUnsignedIntValue", b"(Ljava/lang/String;Ljava/lang/String;I)I",
  false,
)

///|
/// Return the boolean value of 'attribute' that is formatted as an unsigned value.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeUnsignedIntValue(java.lang.String,%20java.lang.String,%20int)>
pub fn AttributeSet::get_attribute_unsigned_int_value_string_string_int(
  self : AttributeSet,
  namespace_ : String,
  attribute : String,
  default_value : Int32,
) -> Int32 {
  let args = m_attribute_set__get_attribute_unsigned_int_value_string_string_int.borrow_args(
    3,
  )
  args.set_string(0, namespace_)
  args.set_string(1, attribute)
  args.set_i32(2, default_value)
  let value = m_attribute_set__get_attribute_unsigned_int_value_string_string_int.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_attribute_set__get_attribute_unsigned_int_value_string_string_int.release_args()
  value
}

///|
let m_attribute_set__get_attribute_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AttributeSet", b"getAttributeValue", b"(I)Ljava/lang/String;", false,
)

///|
/// Returns the value of the specified attribute as a string representation.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeValue(int)>
pub fn AttributeSet::get_attribute_value(
  self : AttributeSet,
  index : Int32,
) -> String? {
  let value = m_attribute_set__get_attribute_value.invoke_string_i32(
    self.0,
    index,
  )
  value
}

///|
let m_attribute_set__get_attribute_value_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AttributeSet", b"getAttributeValue", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Returns the value of the specified attribute as a string representation.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeValue(java.lang.String,%20java.lang.String)>
pub fn AttributeSet::get_attribute_value_string_string(
  self : AttributeSet,
  namespace_ : String,
  name : String,
) -> String? {
  let args = m_attribute_set__get_attribute_value_string_string.borrow_args(2)
  args.set_string(0, namespace_)
  args.set_string(1, name)
  let value = m_attribute_set__get_attribute_value_string_string.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_attribute_set__get_attribute_value_string_string.release_args()
  value
}

///|
let m_attribute_set__get_id_attribute_resource_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AttributeSet", b"getIdAttributeResourceValue", b"(I)I", false,
)

///|
/// Return the integer value of the "id" attribute or defaultValue if there is none.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getIdAttributeResourceValue(int)>
pub fn AttributeSet::get_id_attribute_resource_value(
  self : AttributeSet,
  default_value : Int32,
) -> Int32 {
  let value = m_attribute_set__get_id_attribute_resource_value.invoke_i32_i32(
    self.0,
    default_value,
  )
  value
}

///|
let m_attribute_set__id_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AttributeSet", b"getIdAttribute", b"()Ljava/lang/String;", false,
)

///|
/// Return the value of the "id" attribute or null if there is not one.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getIdAttribute()>
pub fn AttributeSet::id_attribute(self : AttributeSet) -> String? {
  let value = m_attribute_set__id_attribute.invoke_string_0(self.0)
  value
}

///|
let m_attribute_set__position_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AttributeSet", b"getPositionDescription", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns a description of the current position of the attribute set.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getPositionDescription()>
pub fn AttributeSet::position_description(self : AttributeSet) -> String? {
  let value = m_attribute_set__position_description.invoke_string_0(self.0)
  value
}

///|
let m_attribute_set__style_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AttributeSet", b"getStyleAttribute", b"()I", false,
)

///|
/// Return the value of the "style" attribute or 0 if there is not one.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getStyleAttribute()>
pub fn AttributeSet::style_attribute(self : AttributeSet) -> Int32 {
  let value = m_attribute_set__style_attribute.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AttributeSet::cast(obj : T) -> AttributeSet? {
  @JniRuntime.cast(obj.as_jobject())
}
