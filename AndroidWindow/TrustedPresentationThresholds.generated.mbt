///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/TrustedPresentationThresholds>
/// java: android.window.TrustedPresentationThresholds
pub struct TrustedPresentationThresholds(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TrustedPresentationThresholds with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TrustedPresentationThresholds with fn from_jobject(
  obj,
) {
  TrustedPresentationThresholds(obj)
}

///|
pub impl @JniRuntime.JavaObject for TrustedPresentationThresholds with fn static_class_name() {
  Some(b"android/window/TrustedPresentationThresholds")
}

///|
pub impl Eq for TrustedPresentationThresholds with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TrustedPresentationThresholds with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TrustedPresentationThresholds with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TrustedPresentationThresholds with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TrustedPresentationThresholds with Eq::{equal, not_equal}

///|
pub extend TrustedPresentationThresholds with Hash::{hash_combine, hash}

///|
pub extend TrustedPresentationThresholds with Show::{output, to_string}

///|
pub impl @debug.Debug for TrustedPresentationThresholds with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TrustedPresentationThresholds",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TrustedPresentationThresholds with @debug.Debug::{to_repr}

///|
pub(open) trait IsTrustedPresentationThresholds {
  fn as_trusted_presentation_thresholds(Self) -> TrustedPresentationThresholds
}

///|
pub impl IsTrustedPresentationThresholds for TrustedPresentationThresholds with fn as_trusted_presentation_thresholds(
  self,
) {
  self
}

///|
pub extend TrustedPresentationThresholds with IsTrustedPresentationThresholds::{
  as_trusted_presentation_thresholds,
}

///|
pub impl @AndroidOs.IsParcelable for TrustedPresentationThresholds with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend TrustedPresentationThresholds with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for TrustedPresentationThresholds with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TrustedPresentationThresholds with @JavaLang.IsObject::{as_object}

///|
let f_trusted_presentation_thresholds__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/window/TrustedPresentationThresholds", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/window/TrustedPresentationThresholds;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/TrustedPresentationThresholds#CREATOR>
pub fn TrustedPresentationThresholds::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_trusted_presentation_thresholds__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn TrustedPresentationThresholds::creator_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_trusted_presentation_thresholds__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/TrustedPresentationThresholds", b"describeContents", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/TrustedPresentationThresholds#describeContents()>
pub fn TrustedPresentationThresholds::describe_contents(
  self : TrustedPresentationThresholds,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_trusted_presentation_thresholds__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn TrustedPresentationThresholds::describe_contents_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_trusted_presentation_thresholds__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/TrustedPresentationThresholds", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/TrustedPresentationThresholds#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TrustedPresentationThresholds::equals(
  self : TrustedPresentationThresholds,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_trusted_presentation_thresholds__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn TrustedPresentationThresholds::equals_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_trusted_presentation_thresholds__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/TrustedPresentationThresholds", b"hashCode", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/TrustedPresentationThresholds#hashCode()>
pub fn TrustedPresentationThresholds::hash_code(
  self : TrustedPresentationThresholds,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_trusted_presentation_thresholds__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn TrustedPresentationThresholds::hash_code_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_trusted_presentation_thresholds__min_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/TrustedPresentationThresholds", b"getMinAlpha", b"()F", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/TrustedPresentationThresholds#getMinAlpha()>
pub fn TrustedPresentationThresholds::min_alpha(
  self : TrustedPresentationThresholds,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_trusted_presentation_thresholds__min_alpha.invoke_f32_0(self.0)
  value
}

///|
pub fn TrustedPresentationThresholds::min_alpha_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_trusted_presentation_thresholds__min_fraction_rendered : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/TrustedPresentationThresholds", b"getMinFractionRendered", b"()F",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/TrustedPresentationThresholds#getMinFractionRendered()>
pub fn TrustedPresentationThresholds::min_fraction_rendered(
  self : TrustedPresentationThresholds,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_trusted_presentation_thresholds__min_fraction_rendered.invoke_f32_0(
    self.0,
  )
  value
}

///|
pub fn TrustedPresentationThresholds::min_fraction_rendered_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_trusted_presentation_thresholds__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/TrustedPresentationThresholds", b"<init>", b"(FFI)V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/TrustedPresentationThresholds#TrustedPresentationThresholds(float,%20float,%20int)>
pub fn TrustedPresentationThresholds::new(
  min_alpha : Float,
  min_fraction_rendered : Float,
  stability_requirement_ms : Int32,
) -> TrustedPresentationThresholds raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_trusted_presentation_thresholds__new.borrow_args(3)
  args.set_f32(0, min_alpha)
  args.set_f32(1, min_fraction_rendered)
  args.set_i32(2, stability_requirement_ms)
  let made = m_trusted_presentation_thresholds__new.invoke_new(args)
  m_trusted_presentation_thresholds__new.release_args()
  match made {
    Some(obj) => TrustedPresentationThresholds::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TrustedPresentationThresholds::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn TrustedPresentationThresholds::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_trusted_presentation_thresholds__stability_requirement_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/TrustedPresentationThresholds", b"getStabilityRequirementMillis",
  b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/TrustedPresentationThresholds#getStabilityRequirementMillis()>
pub fn TrustedPresentationThresholds::stability_requirement_millis(
  self : TrustedPresentationThresholds,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_trusted_presentation_thresholds__stability_requirement_millis.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn TrustedPresentationThresholds::stability_requirement_millis_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_trusted_presentation_thresholds__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/TrustedPresentationThresholds", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/TrustedPresentationThresholds#toString()>
pub fn TrustedPresentationThresholds::to_string_(
  self : TrustedPresentationThresholds,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_trusted_presentation_thresholds__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn TrustedPresentationThresholds::to_string__available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_trusted_presentation_thresholds__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/TrustedPresentationThresholds", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/TrustedPresentationThresholds#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] TrustedPresentationThresholds::write_to_parcel(
  self : TrustedPresentationThresholds,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_trusted_presentation_thresholds__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn TrustedPresentationThresholds::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] TrustedPresentationThresholds::cast(
  obj : T,
) -> TrustedPresentationThresholds? {
  @JniRuntime.cast(obj.as_jobject())
}
