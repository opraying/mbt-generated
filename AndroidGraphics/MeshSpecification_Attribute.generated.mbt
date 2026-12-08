///|
/// Data class to represent a single attribute in a shader.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification.Attribute>
/// java: android.graphics.MeshSpecification$Attribute
pub struct MeshSpecification_Attribute(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MeshSpecification_Attribute with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MeshSpecification_Attribute with fn from_jobject(
  obj,
) {
  MeshSpecification_Attribute(obj)
}

///|
pub impl @JniRuntime.JavaObject for MeshSpecification_Attribute with fn static_class_name() {
  Some(b"android/graphics/MeshSpecification$Attribute")
}

///|
pub impl Eq for MeshSpecification_Attribute with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MeshSpecification_Attribute with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MeshSpecification_Attribute with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MeshSpecification_Attribute with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MeshSpecification_Attribute with Eq::{equal, not_equal}

///|
pub extend MeshSpecification_Attribute with Hash::{hash_combine, hash}

///|
pub extend MeshSpecification_Attribute with Show::{output, to_string}

///|
pub impl @debug.Debug for MeshSpecification_Attribute with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MeshSpecification_Attribute",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MeshSpecification_Attribute with @debug.Debug::{to_repr}

///|
pub(open) trait IsMeshSpecification_Attribute {
  fn as_mesh_specification_attribute(Self) -> MeshSpecification_Attribute
}

///|
pub impl IsMeshSpecification_Attribute for MeshSpecification_Attribute with fn as_mesh_specification_attribute(
  self,
) {
  self
}

///|
pub extend MeshSpecification_Attribute with IsMeshSpecification_Attribute::{
  as_mesh_specification_attribute,
}

///|
pub impl @JavaLang.IsObject for MeshSpecification_Attribute with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MeshSpecification_Attribute with @JavaLang.IsObject::{as_object}

///|
let m_mesh_specification_attribute__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/MeshSpecification$Attribute", b"getType", b"()I", false,
)

///|
/// Return the corresponding data type for this `Attribute`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification.Attribute#getType()>
pub fn MeshSpecification_Attribute::get_type(
  self : MeshSpecification_Attribute,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_mesh_specification_attribute__get_type.invoke_i32_0(self.0)
  value
}

///|
pub fn MeshSpecification_Attribute::get_type_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_mesh_specification_attribute__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/MeshSpecification$Attribute", b"getName", b"()Ljava/lang/String;",
  false,
)

///|
/// Return the name of this `Attribute`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification.Attribute#getName()>
pub fn MeshSpecification_Attribute::name(
  self : MeshSpecification_Attribute,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_mesh_specification_attribute__name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn MeshSpecification_Attribute::name_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_mesh_specification_attribute__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/MeshSpecification$Attribute", b"<init>", b"(IILjava/lang/String;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification.Attribute#Attribute(int,%20int,%20java.lang.String)>
pub fn MeshSpecification_Attribute::new(
  type_ : Int32,
  offset : Int32,
  name : String,
) -> MeshSpecification_Attribute raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_mesh_specification_attribute__new.borrow_args(3)
  args.set_i32(0, type_)
  args.set_i32(1, offset)
  args.set_string(2, name)
  let made = m_mesh_specification_attribute__new.invoke_new(args)
  args.drop_locals()
  m_mesh_specification_attribute__new.release_args()
  match made {
    Some(obj) => MeshSpecification_Attribute::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MeshSpecification_Attribute::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn MeshSpecification_Attribute::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_mesh_specification_attribute__offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/MeshSpecification$Attribute", b"getOffset", b"()I", false,
)

///|
/// Return the offset of the attribute in bytes
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification.Attribute#getOffset()>
pub fn MeshSpecification_Attribute::offset(
  self : MeshSpecification_Attribute,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_mesh_specification_attribute__offset.invoke_i32_0(self.0)
  value
}

///|
pub fn MeshSpecification_Attribute::offset_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_mesh_specification_attribute__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/MeshSpecification$Attribute", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification.Attribute#toString()>
pub fn MeshSpecification_Attribute::to_string_(
  self : MeshSpecification_Attribute,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_mesh_specification_attribute__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn MeshSpecification_Attribute::to_string__available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] MeshSpecification_Attribute::cast(
  obj : T,
) -> MeshSpecification_Attribute? {
  @JniRuntime.cast(obj.as_jobject())
}
