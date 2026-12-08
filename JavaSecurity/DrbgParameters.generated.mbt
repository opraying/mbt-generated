///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters>
/// java: java.security.DrbgParameters
pub struct DrbgParameters(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DrbgParameters with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DrbgParameters with fn from_jobject(obj) {
  DrbgParameters(obj)
}

///|
pub impl @JniRuntime.JavaObject for DrbgParameters with fn static_class_name() {
  Some(b"java/security/DrbgParameters")
}

///|
pub impl Eq for DrbgParameters with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DrbgParameters with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DrbgParameters with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DrbgParameters with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DrbgParameters with Eq::{equal, not_equal}

///|
pub extend DrbgParameters with Hash::{hash_combine, hash}

///|
pub extend DrbgParameters with Show::{output, to_string}

///|
pub impl @debug.Debug for DrbgParameters with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DrbgParameters",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DrbgParameters with @debug.Debug::{to_repr}

///|
pub(open) trait IsDrbgParameters {
  fn as_drbg_parameters(Self) -> DrbgParameters
}

///|
pub impl IsDrbgParameters for DrbgParameters with fn as_drbg_parameters(self) {
  self
}

///|
pub extend DrbgParameters with IsDrbgParameters::{as_drbg_parameters}

///|
pub fn DrbgParameters::as_object(self : DrbgParameters) -> @JniRuntime.JObject {
  self.0
}

///|
let m_drbg_parameters__instantiation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DrbgParameters", b"instantiation", b"(ILjava/security/DrbgParameters$Capability;[B)Ljava/security/DrbgParameters$Instantiation;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters#instantiation(int,%20java.security.DrbgParameters.Capability,%20byte[])>
pub fn[T : IsDrbgParameters_Capability] DrbgParameters::instantiation(
  strength : Int32,
  capability : T,
  personalization_string : @JniRuntime.JByteArray,
) -> DrbgParameters_Instantiation? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_drbg_parameters__instantiation.borrow_args(3)
  args.set_i32(0, strength)
  let held1 = capability.as_drbg_parameters_capability().as_jobject()
  args.set_obj(1, held1)
  let held2 = personalization_string.as_jobject()
  args.set_obj(2, held2)
  let value = m_drbg_parameters__instantiation.invoke_static_obj(args)
  m_drbg_parameters__instantiation.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(DrbgParameters_Instantiation::from_jobject(obj))
  }
}

///|
pub fn DrbgParameters::instantiation_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_drbg_parameters__next_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DrbgParameters", b"nextBytes", b"(IZ[B)Ljava/security/DrbgParameters$NextBytes;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters#nextBytes(int,%20boolean,%20byte[])>
pub fn DrbgParameters::next_bytes(
  strength : Int32,
  prediction_resistance : Bool,
  additional_input : @JniRuntime.JByteArray,
) -> DrbgParameters_NextBytes? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_drbg_parameters__next_bytes.borrow_args(3)
  args.set_i32(0, strength)
  args.set_bool(1, prediction_resistance)
  let held2 = additional_input.as_jobject()
  args.set_obj(2, held2)
  let value = m_drbg_parameters__next_bytes.invoke_static_obj(args)
  m_drbg_parameters__next_bytes.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(DrbgParameters_NextBytes::from_jobject(obj))
  }
}

///|
pub fn DrbgParameters::next_bytes_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_drbg_parameters__reseed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DrbgParameters", b"reseed", b"(Z[B)Ljava/security/DrbgParameters$Reseed;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters#reseed(boolean,%20byte[])>
pub fn DrbgParameters::reseed(
  prediction_resistance : Bool,
  additional_input : @JniRuntime.JByteArray,
) -> DrbgParameters_Reseed? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_drbg_parameters__reseed.borrow_args(2)
  args.set_bool(0, prediction_resistance)
  let held1 = additional_input.as_jobject()
  args.set_obj(1, held1)
  let value = m_drbg_parameters__reseed.invoke_static_obj(args)
  m_drbg_parameters__reseed.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(DrbgParameters_Reseed::from_jobject(obj))
  }
}

///|
pub fn DrbgParameters::reseed_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] DrbgParameters::cast(
  obj : T,
) -> DrbgParameters? {
  @JniRuntime.cast(obj.as_jobject())
}
