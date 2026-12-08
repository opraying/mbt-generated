///|
/// Data class to represent a single varying variable.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification.Varying>
/// java: android.graphics.MeshSpecification$Varying
pub struct MeshSpecification_Varying(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MeshSpecification_Varying with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MeshSpecification_Varying with fn from_jobject(
  obj,
) {
  MeshSpecification_Varying(obj)
}

///|
pub impl @JniRuntime.JavaObject for MeshSpecification_Varying with fn static_class_name() {
  Some(b"android/graphics/MeshSpecification$Varying")
}

///|
pub impl Eq for MeshSpecification_Varying with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MeshSpecification_Varying with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MeshSpecification_Varying with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MeshSpecification_Varying with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MeshSpecification_Varying with Eq::{equal, not_equal}

///|
pub extend MeshSpecification_Varying with Hash::{hash_combine, hash}

///|
pub extend MeshSpecification_Varying with Show::{output, to_string}

///|
pub impl @debug.Debug for MeshSpecification_Varying with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MeshSpecification_Varying",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MeshSpecification_Varying with @debug.Debug::{to_repr}

///|
pub(open) trait IsMeshSpecification_Varying {
  fn as_mesh_specification_varying(Self) -> MeshSpecification_Varying
}

///|
pub impl IsMeshSpecification_Varying for MeshSpecification_Varying with fn as_mesh_specification_varying(
  self,
) {
  self
}

///|
pub extend MeshSpecification_Varying with IsMeshSpecification_Varying::{
  as_mesh_specification_varying,
}

///|
pub impl @JavaLang.IsObject for MeshSpecification_Varying with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MeshSpecification_Varying with @JavaLang.IsObject::{as_object}

///|
let m_mesh_specification_varying__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/MeshSpecification$Varying", b"getType", b"()I", false,
)

///|
/// Return the corresponding data type for this `Varying`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification.Varying#getType()>
pub fn MeshSpecification_Varying::get_type(
  self : MeshSpecification_Varying,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_mesh_specification_varying__get_type.invoke_i32_0(self.0)
  value
}

///|
pub fn MeshSpecification_Varying::get_type_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_mesh_specification_varying__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/MeshSpecification$Varying", b"getName", b"()Ljava/lang/String;",
  false,
)

///|
/// Return the name of this `Varying`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification.Varying#getName()>
pub fn MeshSpecification_Varying::name(
  self : MeshSpecification_Varying,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_mesh_specification_varying__name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn MeshSpecification_Varying::name_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_mesh_specification_varying__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/MeshSpecification$Varying", b"<init>", b"(ILjava/lang/String;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification.Varying#Varying(int,%20java.lang.String)>
pub fn MeshSpecification_Varying::new(
  type_ : Int32,
  name : String,
) -> MeshSpecification_Varying raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_mesh_specification_varying__new.borrow_args(2)
  args.set_i32(0, type_)
  args.set_string(1, name)
  let made = m_mesh_specification_varying__new.invoke_new(args)
  args.drop_locals()
  m_mesh_specification_varying__new.release_args()
  match made {
    Some(obj) => MeshSpecification_Varying::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MeshSpecification_Varying::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn MeshSpecification_Varying::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_mesh_specification_varying__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/MeshSpecification$Varying", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification.Varying#toString()>
pub fn MeshSpecification_Varying::to_string_(
  self : MeshSpecification_Varying,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_mesh_specification_varying__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn MeshSpecification_Varying::to_string__available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] MeshSpecification_Varying::cast(
  obj : T,
) -> MeshSpecification_Varying? {
  @JniRuntime.cast(obj.as_jobject())
}
