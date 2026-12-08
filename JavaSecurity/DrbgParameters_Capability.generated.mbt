///|
/// signature: Ljava/lang/Enum<Ljava/security/DrbgParameters$Capability;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters.Capability>
/// java: java.security.DrbgParameters$Capability
pub struct DrbgParameters_Capability(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DrbgParameters_Capability with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DrbgParameters_Capability with fn from_jobject(
  obj,
) {
  DrbgParameters_Capability(obj)
}

///|
pub impl @JniRuntime.JavaObject for DrbgParameters_Capability with fn static_class_name() {
  Some(b"java/security/DrbgParameters$Capability")
}

///|
pub impl Eq for DrbgParameters_Capability with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DrbgParameters_Capability with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DrbgParameters_Capability with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DrbgParameters_Capability with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DrbgParameters_Capability with Eq::{equal, not_equal}

///|
pub extend DrbgParameters_Capability with Hash::{hash_combine, hash}

///|
pub extend DrbgParameters_Capability with Show::{output, to_string}

///|
pub impl @debug.Debug for DrbgParameters_Capability with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DrbgParameters_Capability",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DrbgParameters_Capability with @debug.Debug::{to_repr}

///|
pub(open) trait IsDrbgParameters_Capability {
  fn as_drbg_parameters_capability(Self) -> DrbgParameters_Capability
}

///|
pub impl IsDrbgParameters_Capability for DrbgParameters_Capability with fn as_drbg_parameters_capability(
  self,
) {
  self
}

///|
pub extend DrbgParameters_Capability with IsDrbgParameters_Capability::{
  as_drbg_parameters_capability,
}

///|
pub fn DrbgParameters_Capability::as_serializable(
  self : DrbgParameters_Capability,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn DrbgParameters_Capability::as_comparable(
  self : DrbgParameters_Capability,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn DrbgParameters_Capability::as_enum(
  self : DrbgParameters_Capability,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn DrbgParameters_Capability::as_object(
  self : DrbgParameters_Capability,
) -> @JniRuntime.JObject {
  self.0
}

///|
let f_drbg_parameters_capability__none : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/security/DrbgParameters$Capability", b"NONE", b"Ljava/security/DrbgParameters$Capability;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters.Capability#NONE>
pub fn DrbgParameters_Capability::get_none() -> DrbgParameters_Capability raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_drbg_parameters_capability__none.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DrbgParameters_Capability::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DrbgParameters_Capability::from_jobject(obj)
  }
}

///|
pub fn DrbgParameters_Capability::none_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_drbg_parameters_capability__pr_and_reseed : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/security/DrbgParameters$Capability", b"PR_AND_RESEED", b"Ljava/security/DrbgParameters$Capability;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters.Capability#PR_AND_RESEED>
pub fn DrbgParameters_Capability::get_pr_and_reseed() -> DrbgParameters_Capability raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_drbg_parameters_capability__pr_and_reseed.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DrbgParameters_Capability::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DrbgParameters_Capability::from_jobject(obj)
  }
}

///|
pub fn DrbgParameters_Capability::pr_and_reseed_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_drbg_parameters_capability__reseed_only : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/security/DrbgParameters$Capability", b"RESEED_ONLY", b"Ljava/security/DrbgParameters$Capability;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters.Capability#RESEED_ONLY>
pub fn DrbgParameters_Capability::get_reseed_only() -> DrbgParameters_Capability raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_drbg_parameters_capability__reseed_only.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DrbgParameters_Capability::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DrbgParameters_Capability::from_jobject(obj)
  }
}

///|
pub fn DrbgParameters_Capability::reseed_only_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_drbg_parameters_capability__supports_prediction_resistance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DrbgParameters$Capability", b"supportsPredictionResistance", b"()Z",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters.Capability#supportsPredictionResistance()>
pub fn DrbgParameters_Capability::supports_prediction_resistance(
  self : DrbgParameters_Capability,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_drbg_parameters_capability__supports_prediction_resistance.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn DrbgParameters_Capability::supports_prediction_resistance_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_drbg_parameters_capability__supports_reseeding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DrbgParameters$Capability", b"supportsReseeding", b"()Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters.Capability#supportsReseeding()>
pub fn DrbgParameters_Capability::supports_reseeding(
  self : DrbgParameters_Capability,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_drbg_parameters_capability__supports_reseeding.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn DrbgParameters_Capability::supports_reseeding_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_drbg_parameters_capability__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DrbgParameters$Capability", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters.Capability#toString()>
pub fn DrbgParameters_Capability::to_string_(
  self : DrbgParameters_Capability,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_drbg_parameters_capability__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn DrbgParameters_Capability::to_string__available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_drbg_parameters_capability__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DrbgParameters$Capability", b"valueOf", b"(Ljava/lang/String;)Ljava/security/DrbgParameters$Capability;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters.Capability#valueOf(java.lang.String)>
pub fn DrbgParameters_Capability::value_of(
  name : String,
) -> DrbgParameters_Capability? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_drbg_parameters_capability__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_drbg_parameters_capability__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_drbg_parameters_capability__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(DrbgParameters_Capability::from_jobject(obj))
  }
}

///|
pub fn DrbgParameters_Capability::value_of_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_drbg_parameters_capability__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DrbgParameters$Capability", b"values", b"()[Ljava/security/DrbgParameters$Capability;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters.Capability#values()>
pub fn DrbgParameters_Capability::values() -> @JniRuntime.JObjectArray[
  DrbgParameters_Capability,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_drbg_parameters_capability__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn DrbgParameters_Capability::values_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] DrbgParameters_Capability::cast(
  obj : T,
) -> DrbgParameters_Capability? {
  @JniRuntime.cast(obj.as_jobject())
}
