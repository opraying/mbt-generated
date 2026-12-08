///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OisSample>
/// java: android.hardware.camera2.params.OisSample
pub struct OisSample(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OisSample with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OisSample with fn from_jobject(obj) {
  OisSample(obj)
}

///|
pub impl @JniRuntime.JavaObject for OisSample with fn static_class_name() {
  Some(b"android/hardware/camera2/params/OisSample")
}

///|
pub impl Eq for OisSample with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OisSample with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OisSample with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OisSample with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OisSample with Eq::{equal, not_equal}

///|
pub extend OisSample with Hash::{hash_combine, hash}

///|
pub extend OisSample with Show::{output, to_string}

///|
pub impl @debug.Debug for OisSample with fn to_repr(self) {
  @debug.Repr::opaque_("OisSample", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend OisSample with @debug.Debug::{to_repr}

///|
pub(open) trait IsOisSample {
  fn as_ois_sample(Self) -> OisSample
}

///|
pub impl IsOisSample for OisSample with fn as_ois_sample(self) {
  self
}

///|
pub extend OisSample with IsOisSample::{as_ois_sample}

///|
pub impl @JavaLang.IsObject for OisSample with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OisSample with @JavaLang.IsObject::{as_object}

///|
let m_ois_sample__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OisSample", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OisSample#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] OisSample::equals(
  self : OisSample,
  obj : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ois_sample__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
pub fn OisSample::equals_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ois_sample__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OisSample", b"hashCode", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OisSample#hashCode()>
pub fn OisSample::hash_code(
  self : OisSample,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ois_sample__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn OisSample::hash_code_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ois_sample__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OisSample", b"<init>", b"(JFF)V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OisSample#OisSample(long,%20float,%20float)>
pub fn OisSample::new(
  timestamp : Int64,
  x_shift : Float,
  y_shift : Float,
) -> OisSample raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_ois_sample__new.borrow_args(3)
  args.set_i64(0, timestamp)
  args.set_f32(1, x_shift)
  args.set_f32(2, y_shift)
  let made = m_ois_sample__new.invoke_new(args)
  m_ois_sample__new.release_args()
  match made {
    Some(obj) => OisSample::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OisSample::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn OisSample::new_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ois_sample__timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OisSample", b"getTimestamp", b"()J", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OisSample#getTimestamp()>
pub fn OisSample::timestamp(
  self : OisSample,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ois_sample__timestamp.invoke_i64_0(self.0)
  value
}

///|
pub fn OisSample::timestamp_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ois_sample__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OisSample", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OisSample#toString()>
pub fn OisSample::to_string_(
  self : OisSample,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ois_sample__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn OisSample::to_string__available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ois_sample__xshift : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OisSample", b"getXshift", b"()F", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OisSample#getXshift()>
pub fn OisSample::xshift(self : OisSample) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ois_sample__xshift.invoke_f32_0(self.0)
  value
}

///|
pub fn OisSample::xshift_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ois_sample__yshift : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OisSample", b"getYshift", b"()F", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OisSample#getYshift()>
pub fn OisSample::yshift(self : OisSample) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ois_sample__yshift.invoke_f32_0(self.0)
  value
}

///|
pub fn OisSample::yshift_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] OisSample::cast(obj : T) -> OisSample? {
  @JniRuntime.cast(obj.as_jobject())
}
