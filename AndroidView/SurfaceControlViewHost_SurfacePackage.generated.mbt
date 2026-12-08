///|
/// Package encapsulating a Surface hierarchy which contains interactive view elements.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControlViewHost.SurfacePackage>
/// java: android.view.SurfaceControlViewHost$SurfacePackage
pub struct SurfaceControlViewHost_SurfacePackage(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SurfaceControlViewHost_SurfacePackage with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SurfaceControlViewHost_SurfacePackage with fn from_jobject(
  obj,
) {
  SurfaceControlViewHost_SurfacePackage(obj)
}

///|
pub impl @JniRuntime.JavaObject for SurfaceControlViewHost_SurfacePackage with fn static_class_name() {
  Some(b"android/view/SurfaceControlViewHost$SurfacePackage")
}

///|
pub impl Eq for SurfaceControlViewHost_SurfacePackage with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SurfaceControlViewHost_SurfacePackage with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SurfaceControlViewHost_SurfacePackage with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SurfaceControlViewHost_SurfacePackage with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SurfaceControlViewHost_SurfacePackage with Eq::{equal, not_equal}

///|
pub extend SurfaceControlViewHost_SurfacePackage with Hash::{hash_combine, hash}

///|
pub extend SurfaceControlViewHost_SurfacePackage with Show::{output, to_string}

///|
pub impl @debug.Debug for SurfaceControlViewHost_SurfacePackage with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SurfaceControlViewHost_SurfacePackage",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SurfaceControlViewHost_SurfacePackage with @debug.Debug::{to_repr}

///|
pub(open) trait IsSurfaceControlViewHost_SurfacePackage {
  fn as_surface_control_view_host_surface_package(Self) -> SurfaceControlViewHost_SurfacePackage
}

///|
pub impl IsSurfaceControlViewHost_SurfacePackage for SurfaceControlViewHost_SurfacePackage with fn as_surface_control_view_host_surface_package(
  self,
) {
  self
}

///|
pub extend SurfaceControlViewHost_SurfacePackage with IsSurfaceControlViewHost_SurfacePackage::{
  as_surface_control_view_host_surface_package,
}

///|
pub impl @AndroidOs.IsParcelable for SurfaceControlViewHost_SurfacePackage with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend SurfaceControlViewHost_SurfacePackage with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for SurfaceControlViewHost_SurfacePackage with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SurfaceControlViewHost_SurfacePackage with @JavaLang.IsObject::{
  as_object,
}

///|
let f_surface_control_view_host_surface_package__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/SurfaceControlViewHost$SurfacePackage", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/SurfaceControlViewHost$SurfacePackage;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControlViewHost.SurfacePackage#CREATOR>
pub fn SurfaceControlViewHost_SurfacePackage::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_surface_control_view_host_surface_package__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn SurfaceControlViewHost_SurfacePackage::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_surface_control_view_host_surface_package__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControlViewHost$SurfacePackage", b"describeContents", b"()I",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControlViewHost.SurfacePackage#describeContents()>
pub fn SurfaceControlViewHost_SurfacePackage::describe_contents(
  self : SurfaceControlViewHost_SurfacePackage,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_surface_control_view_host_surface_package__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn SurfaceControlViewHost_SurfacePackage::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_surface_control_view_host_surface_package__input_transfer_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControlViewHost$SurfacePackage", b"getInputTransferToken",
  b"()Landroid/window/InputTransferToken;", false,
)

///|
/// Gets an `InputTransferToken` which can be used to request focus on the embedded surface or to transfer touch gesture to the embedded surface.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControlViewHost.SurfacePackage#getInputTransferToken()>
pub fn SurfaceControlViewHost_SurfacePackage::input_transfer_token(
  self : SurfaceControlViewHost_SurfacePackage,
) -> @AndroidWindow.InputTransferToken? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_surface_control_view_host_surface_package__input_transfer_token.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidWindow.InputTransferToken::from_jobject(obj))
  }
}

///|
pub fn SurfaceControlViewHost_SurfacePackage::input_transfer_token_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_surface_control_view_host_surface_package__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControlViewHost$SurfacePackage", b"<init>", b"(Landroid/view/SurfaceControlViewHost$SurfacePackage;)V",
  false,
)

///|
/// Constructs a copy of `SurfacePackage` with an independent lifetime.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControlViewHost.SurfacePackage#SurfacePackage(android.view.SurfaceControlViewHost.SurfacePackage)>
pub fn[T : IsSurfaceControlViewHost_SurfacePackage] SurfaceControlViewHost_SurfacePackage::new(
  other : T,
) -> SurfaceControlViewHost_SurfacePackage raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_surface_control_view_host_surface_package__new.invoke_new_obj(
    other.as_surface_control_view_host_surface_package().as_jobject(),
  )
  match made {
    Some(obj) => SurfaceControlViewHost_SurfacePackage::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SurfaceControlViewHost_SurfacePackage::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn SurfaceControlViewHost_SurfacePackage::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_surface_control_view_host_surface_package__notify_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControlViewHost$SurfacePackage", b"notifyConfigurationChanged",
  b"(Landroid/content/res/Configuration;)V", false,
)

///|
/// Forward a configuration to the remote SurfaceControlViewHost.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControlViewHost.SurfacePackage#notifyConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] SurfaceControlViewHost_SurfacePackage::notify_configuration_changed(
  self : SurfaceControlViewHost_SurfacePackage,
  c : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_surface_control_view_host_surface_package__notify_configuration_changed.invoke_void_obj(
    self.0,
    c.as_configuration().as_jobject(),
  )
}

///|
pub fn SurfaceControlViewHost_SurfacePackage::notify_configuration_changed_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_surface_control_view_host_surface_package__notify_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControlViewHost$SurfacePackage", b"notifyDetachedFromWindow",
  b"()V", false,
)

///|
/// Tear down the remote SurfaceControlViewHost and cause View#onDetachedFromWindow to be invoked on the other side.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControlViewHost.SurfacePackage#notifyDetachedFromWindow()>
pub fn SurfaceControlViewHost_SurfacePackage::notify_detached_from_window(
  self : SurfaceControlViewHost_SurfacePackage,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_surface_control_view_host_surface_package__notify_detached_from_window.invoke_void_0(
    self.0,
  )
}

///|
pub fn SurfaceControlViewHost_SurfacePackage::notify_detached_from_window_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_surface_control_view_host_surface_package__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControlViewHost$SurfacePackage", b"release", b"()V", false,
)

///|
/// Release the `SurfaceControl` associated with this package.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControlViewHost.SurfacePackage#release()>
pub fn SurfaceControlViewHost_SurfacePackage::release(
  self : SurfaceControlViewHost_SurfacePackage,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_surface_control_view_host_surface_package__release.invoke_void_0(self.0)
}

///|
pub fn SurfaceControlViewHost_SurfacePackage::release_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_surface_control_view_host_surface_package__surface_control : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControlViewHost$SurfacePackage", b"getSurfaceControl", b"()Landroid/view/SurfaceControl;",
  false,
)

///|
/// Returns the `android.view.SurfaceControl` associated with this SurfacePackage for cases where more control is required.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControlViewHost.SurfacePackage#getSurfaceControl()>
pub fn SurfaceControlViewHost_SurfacePackage::surface_control(
  self : SurfaceControlViewHost_SurfacePackage,
) -> SurfaceControl raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_surface_control_view_host_surface_package__surface_control.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl::from_jobject(obj)
  }
}

///|
pub fn SurfaceControlViewHost_SurfacePackage::surface_control_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_surface_control_view_host_surface_package__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControlViewHost$SurfacePackage", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControlViewHost.SurfacePackage#toString()>
pub fn SurfaceControlViewHost_SurfacePackage::to_string_(
  self : SurfaceControlViewHost_SurfacePackage,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_surface_control_view_host_surface_package__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn SurfaceControlViewHost_SurfacePackage::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_surface_control_view_host_surface_package__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControlViewHost$SurfacePackage", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControlViewHost.SurfacePackage#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] SurfaceControlViewHost_SurfacePackage::write_to_parcel(
  self : SurfaceControlViewHost_SurfacePackage,
  out : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_surface_control_view_host_surface_package__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn SurfaceControlViewHost_SurfacePackage::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] SurfaceControlViewHost_SurfacePackage::cast(
  obj : T,
) -> SurfaceControlViewHost_SurfacePackage? {
  @JniRuntime.cast(obj.as_jobject())
}
