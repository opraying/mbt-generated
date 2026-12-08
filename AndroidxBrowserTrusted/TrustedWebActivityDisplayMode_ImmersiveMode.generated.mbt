///|
/// Immersive mode: both the browser controls and the system UI (status bar, navigation bar) is hidden while the user is on a verified origin.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode.ImmersiveMode>
/// java: androidx.browser.trusted.TrustedWebActivityDisplayMode$ImmersiveMode
pub struct TrustedWebActivityDisplayMode_ImmersiveMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityDisplayMode_ImmersiveMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityDisplayMode_ImmersiveMode with fn from_jobject(
  obj,
) {
  TrustedWebActivityDisplayMode_ImmersiveMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityDisplayMode_ImmersiveMode with fn static_class_name() {
  Some(b"androidx/browser/trusted/TrustedWebActivityDisplayMode$ImmersiveMode")
}

///|
pub impl Eq for TrustedWebActivityDisplayMode_ImmersiveMode with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for TrustedWebActivityDisplayMode_ImmersiveMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TrustedWebActivityDisplayMode_ImmersiveMode with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TrustedWebActivityDisplayMode_ImmersiveMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TrustedWebActivityDisplayMode_ImmersiveMode with Eq::{
  equal,
  not_equal,
}

///|
pub extend TrustedWebActivityDisplayMode_ImmersiveMode with Hash::{
  hash_combine,
  hash,
}

///|
pub extend TrustedWebActivityDisplayMode_ImmersiveMode with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for TrustedWebActivityDisplayMode_ImmersiveMode with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TrustedWebActivityDisplayMode_ImmersiveMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TrustedWebActivityDisplayMode_ImmersiveMode with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsTrustedWebActivityDisplayMode_ImmersiveMode {
  fn as_trusted_web_activity_display_mode_immersive_mode(Self) -> TrustedWebActivityDisplayMode_ImmersiveMode
}

///|
pub impl IsTrustedWebActivityDisplayMode_ImmersiveMode for TrustedWebActivityDisplayMode_ImmersiveMode with fn as_trusted_web_activity_display_mode_immersive_mode(
  self,
) {
  self
}

///|
pub extend TrustedWebActivityDisplayMode_ImmersiveMode with IsTrustedWebActivityDisplayMode_ImmersiveMode::{
  as_trusted_web_activity_display_mode_immersive_mode,
}

///|
pub impl IsTrustedWebActivityDisplayMode for TrustedWebActivityDisplayMode_ImmersiveMode with fn as_trusted_web_activity_display_mode(
  self,
) {
  TrustedWebActivityDisplayMode::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityDisplayMode_ImmersiveMode with IsTrustedWebActivityDisplayMode::{
  as_trusted_web_activity_display_mode,
}

///|
pub impl @JavaLang.IsObject for TrustedWebActivityDisplayMode_ImmersiveMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityDisplayMode_ImmersiveMode with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode.ImmersiveMode#KEY_CUTOUT_MODE>
pub const TrustedWebActivityDisplayMode_ImmersiveMode_KEY_CUTOUT_MODE : String = "androidx.browser.trusted.displaymode.KEY_CUTOUT_MODE"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode.ImmersiveMode#KEY_STICKY>
pub const TrustedWebActivityDisplayMode_ImmersiveMode_KEY_STICKY : String = "androidx.browser.trusted.displaymode.KEY_STICKY"

///|
let m_trusted_web_activity_display_mode_immersive_mode__is_sticky : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityDisplayMode$ImmersiveMode", b"isSticky",
  b"()Z", false,
)

///|
/// Returns whether sticky immersive mode is enabled.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode.ImmersiveMode#isSticky()>
pub fn TrustedWebActivityDisplayMode_ImmersiveMode::is_sticky(
  self : TrustedWebActivityDisplayMode_ImmersiveMode,
) -> Bool {
  let value = m_trusted_web_activity_display_mode_immersive_mode__is_sticky.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_trusted_web_activity_display_mode_immersive_mode__layout_in_display_cutout_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityDisplayMode$ImmersiveMode", b"layoutInDisplayCutoutMode",
  b"()I", false,
)

///|
/// Returns the cutout mode.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode.ImmersiveMode#layoutInDisplayCutoutMode()>
pub fn TrustedWebActivityDisplayMode_ImmersiveMode::layout_in_display_cutout_mode(
  self : TrustedWebActivityDisplayMode_ImmersiveMode,
) -> Int32 {
  let value = m_trusted_web_activity_display_mode_immersive_mode__layout_in_display_cutout_mode.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_trusted_web_activity_display_mode_immersive_mode__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityDisplayMode$ImmersiveMode", b"<init>",
  b"(ZI)V", false,
)

///|
/// Constructor.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode.ImmersiveMode#ImmersiveMode(boolean,%20int)>
pub fn TrustedWebActivityDisplayMode_ImmersiveMode::new(
  is_sticky : Bool,
  layout_in_display_cutout_mode : Int32,
) -> TrustedWebActivityDisplayMode_ImmersiveMode {
  let args = m_trusted_web_activity_display_mode_immersive_mode__new.borrow_args(
    2,
  )
  args.set_bool(0, is_sticky)
  args.set_i32(1, layout_in_display_cutout_mode)
  let made = m_trusted_web_activity_display_mode_immersive_mode__new.invoke_new(
    args,
  )
  m_trusted_web_activity_display_mode_immersive_mode__new.release_args()
  match made {
    Some(obj) => TrustedWebActivityDisplayMode_ImmersiveMode::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityDisplayMode_ImmersiveMode::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_trusted_web_activity_display_mode_immersive_mode__to_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityDisplayMode$ImmersiveMode", b"toBundle",
  b"()Landroid/os/Bundle;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityDisplayMode.ImmersiveMode#toBundle()>
pub fn TrustedWebActivityDisplayMode_ImmersiveMode::to_bundle(
  self : TrustedWebActivityDisplayMode_ImmersiveMode,
) -> @AndroidOs.Bundle {
  let value = m_trusted_web_activity_display_mode_immersive_mode__to_bundle.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TrustedWebActivityDisplayMode_ImmersiveMode::cast(
  obj : T,
) -> TrustedWebActivityDisplayMode_ImmersiveMode? {
  @JniRuntime.cast(obj.as_jobject())
}
