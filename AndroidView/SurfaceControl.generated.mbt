///|
/// Handle to an on-screen Surface managed by the system compositor.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl>
/// java: android.view.SurfaceControl
pub struct SurfaceControl(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SurfaceControl with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SurfaceControl with fn from_jobject(obj) {
  SurfaceControl(obj)
}

///|
pub impl @JniRuntime.JavaObject for SurfaceControl with fn static_class_name() {
  Some(b"android/view/SurfaceControl")
}

///|
pub impl Eq for SurfaceControl with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SurfaceControl with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SurfaceControl with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SurfaceControl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SurfaceControl with Eq::{equal, not_equal}

///|
pub extend SurfaceControl with Hash::{hash_combine, hash}

///|
pub extend SurfaceControl with Show::{output, to_string}

///|
pub impl @debug.Debug for SurfaceControl with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SurfaceControl",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SurfaceControl with @debug.Debug::{to_repr}

///|
pub(open) trait IsSurfaceControl {
  fn as_surface_control(Self) -> SurfaceControl
}

///|
pub impl IsSurfaceControl for SurfaceControl with fn as_surface_control(self) {
  self
}

///|
pub extend SurfaceControl with IsSurfaceControl::{as_surface_control}

///|
pub impl @AndroidOs.IsParcelable for SurfaceControl with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend SurfaceControl with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for SurfaceControl with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SurfaceControl with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl#BUFFER_TRANSFORM_IDENTITY>
pub const SurfaceControl_BUFFER_TRANSFORM_IDENTITY : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl#BUFFER_TRANSFORM_MIRROR_HORIZONTAL>
pub const SurfaceControl_BUFFER_TRANSFORM_MIRROR_HORIZONTAL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl#BUFFER_TRANSFORM_MIRROR_VERTICAL>
pub const SurfaceControl_BUFFER_TRANSFORM_MIRROR_VERTICAL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl#BUFFER_TRANSFORM_ROTATE_180>
pub const SurfaceControl_BUFFER_TRANSFORM_ROTATE_180 : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl#BUFFER_TRANSFORM_ROTATE_270>
pub const SurfaceControl_BUFFER_TRANSFORM_ROTATE_270 : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl#BUFFER_TRANSFORM_ROTATE_90>
pub const SurfaceControl_BUFFER_TRANSFORM_ROTATE_90 : Int32 = 4

///|
let f_surface_control__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/SurfaceControl", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/SurfaceControl;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl#CREATOR>
pub fn SurfaceControl::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_surface_control__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn SurfaceControl::creator_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_surface_control__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControl", b"describeContents", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl#describeContents()>
pub fn SurfaceControl::describe_contents(
  self : SurfaceControl,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_surface_control__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn SurfaceControl::describe_contents_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_surface_control__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControl", b"finalize", b"()V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl#finalize()>
pub fn SurfaceControl::finalize(
  self : SurfaceControl,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_surface_control__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
pub fn SurfaceControl::finalize_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_surface_control__is_valid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControl", b"isValid", b"()Z", false,
)

///|
/// Check whether this instance points to a valid layer with the system-compositor.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl#isValid()>
pub fn SurfaceControl::is_valid(
  self : SurfaceControl,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_surface_control__is_valid.invoke_bool_0(self.0)
  value
}

///|
pub fn SurfaceControl::is_valid_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_surface_control__read_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControl", b"readFromParcel", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl#readFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] SurfaceControl::read_from_parcel(
  self : SurfaceControl,
  in_ : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_surface_control__read_from_parcel.invoke_void_obj(
    self.0,
    in_.as_parcel().as_jobject(),
  )
}

///|
pub fn SurfaceControl::read_from_parcel_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_surface_control__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControl", b"release", b"()V", false,
)

///|
/// Release the local reference to the server-side surface.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl#release()>
pub fn SurfaceControl::release(
  self : SurfaceControl,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_surface_control__release.invoke_void_0(self.0)
}

///|
pub fn SurfaceControl::release_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_surface_control__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControl", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl#toString()>
pub fn SurfaceControl::to_string_(
  self : SurfaceControl,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_surface_control__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn SurfaceControl::to_string__available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_surface_control__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControl", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] SurfaceControl::write_to_parcel(
  self : SurfaceControl,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_surface_control__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn SurfaceControl::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] SurfaceControl::cast(
  obj : T,
) -> SurfaceControl? {
  @JniRuntime.cast(obj.as_jobject())
}
