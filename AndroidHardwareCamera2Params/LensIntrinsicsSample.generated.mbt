///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/LensIntrinsicsSample>
/// java: android.hardware.camera2.params.LensIntrinsicsSample
pub struct LensIntrinsicsSample(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LensIntrinsicsSample with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LensIntrinsicsSample with fn from_jobject(
  obj,
) {
  LensIntrinsicsSample(obj)
}

///|
pub impl @JniRuntime.JavaObject for LensIntrinsicsSample with fn static_class_name() {
  Some(b"android/hardware/camera2/params/LensIntrinsicsSample")
}

///|
pub impl Eq for LensIntrinsicsSample with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LensIntrinsicsSample with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LensIntrinsicsSample with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LensIntrinsicsSample with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LensIntrinsicsSample with Eq::{equal, not_equal}

///|
pub extend LensIntrinsicsSample with Hash::{hash_combine, hash}

///|
pub extend LensIntrinsicsSample with Show::{output, to_string}

///|
pub impl @debug.Debug for LensIntrinsicsSample with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LensIntrinsicsSample",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LensIntrinsicsSample with @debug.Debug::{to_repr}

///|
pub(open) trait IsLensIntrinsicsSample {
  fn as_lens_intrinsics_sample(Self) -> LensIntrinsicsSample
}

///|
pub impl IsLensIntrinsicsSample for LensIntrinsicsSample with fn as_lens_intrinsics_sample(
  self,
) {
  self
}

///|
pub extend LensIntrinsicsSample with IsLensIntrinsicsSample::{
  as_lens_intrinsics_sample,
}

///|
pub impl @JavaLang.IsObject for LensIntrinsicsSample with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LensIntrinsicsSample with @JavaLang.IsObject::{as_object}

///|
let m_lens_intrinsics_sample__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/LensIntrinsicsSample", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/LensIntrinsicsSample#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] LensIntrinsicsSample::equals(
  self : LensIntrinsicsSample,
  obj : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_lens_intrinsics_sample__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
pub fn LensIntrinsicsSample::equals_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_lens_intrinsics_sample__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/LensIntrinsicsSample", b"hashCode", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/LensIntrinsicsSample#hashCode()>
pub fn LensIntrinsicsSample::hash_code(
  self : LensIntrinsicsSample,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_lens_intrinsics_sample__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn LensIntrinsicsSample::hash_code_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_lens_intrinsics_sample__lens_intrinsics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/LensIntrinsicsSample", b"getLensIntrinsics",
  b"()[F", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/LensIntrinsicsSample#getLensIntrinsics()>
pub fn LensIntrinsicsSample::lens_intrinsics(
  self : LensIntrinsicsSample,
) -> @JniRuntime.JFloatArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_lens_intrinsics_sample__lens_intrinsics.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
pub fn LensIntrinsicsSample::lens_intrinsics_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_lens_intrinsics_sample__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/LensIntrinsicsSample", b"<init>", b"(J[F)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/LensIntrinsicsSample#LensIntrinsicsSample(long,%20float[])>
pub fn LensIntrinsicsSample::new(
  timestamp_ns : Int64,
  lens_intrinsics : @JniRuntime.JFloatArray,
) -> LensIntrinsicsSample raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_lens_intrinsics_sample__new.borrow_args(2)
  args.set_i64(0, timestamp_ns)
  let held1 = lens_intrinsics.as_jobject()
  args.set_obj(1, held1)
  let made = m_lens_intrinsics_sample__new.invoke_new(args)
  m_lens_intrinsics_sample__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => LensIntrinsicsSample::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LensIntrinsicsSample::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn LensIntrinsicsSample::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_lens_intrinsics_sample__timestamp_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/LensIntrinsicsSample", b"getTimestampNanos",
  b"()J", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/LensIntrinsicsSample#getTimestampNanos()>
pub fn LensIntrinsicsSample::timestamp_nanos(
  self : LensIntrinsicsSample,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_lens_intrinsics_sample__timestamp_nanos.invoke_i64_0(self.0)
  value
}

///|
pub fn LensIntrinsicsSample::timestamp_nanos_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_lens_intrinsics_sample__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/LensIntrinsicsSample", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/LensIntrinsicsSample#toString()>
pub fn LensIntrinsicsSample::to_string_(
  self : LensIntrinsicsSample,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_lens_intrinsics_sample__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn LensIntrinsicsSample::to_string__available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] LensIntrinsicsSample::cast(
  obj : T,
) -> LensIntrinsicsSample? {
  @JniRuntime.cast(obj.as_jobject())
}
