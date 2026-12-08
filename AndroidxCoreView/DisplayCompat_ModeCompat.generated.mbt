///|
/// Compat class which provides access to the underlying display mode, if there is one, and a more reliable display mode size.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCompat.ModeCompat>
/// java: androidx.core.view.DisplayCompat$ModeCompat
pub struct DisplayCompat_ModeCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayCompat_ModeCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayCompat_ModeCompat with fn from_jobject(
  obj,
) {
  DisplayCompat_ModeCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayCompat_ModeCompat with fn static_class_name() {
  Some(b"androidx/core/view/DisplayCompat$ModeCompat")
}

///|
pub impl Eq for DisplayCompat_ModeCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayCompat_ModeCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayCompat_ModeCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayCompat_ModeCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayCompat_ModeCompat with Eq::{equal, not_equal}

///|
pub extend DisplayCompat_ModeCompat with Hash::{hash_combine, hash}

///|
pub extend DisplayCompat_ModeCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayCompat_ModeCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DisplayCompat_ModeCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DisplayCompat_ModeCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayCompat_ModeCompat {
  fn as_display_compat_mode_compat(Self) -> DisplayCompat_ModeCompat
}

///|
pub impl IsDisplayCompat_ModeCompat for DisplayCompat_ModeCompat with fn as_display_compat_mode_compat(
  self,
) {
  self
}

///|
pub extend DisplayCompat_ModeCompat with IsDisplayCompat_ModeCompat::{
  as_display_compat_mode_compat,
}

///|
pub impl @JavaLang.IsObject for DisplayCompat_ModeCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DisplayCompat_ModeCompat with @JavaLang.IsObject::{as_object}

///|
let m_display_compat_mode_compat__is_native : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayCompat$ModeCompat", b"isNative", b"()Z", false,
)

///|
/// This field indicates whether a mode has the same resolution as the current display mode.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCompat.ModeCompat#isNative()>
pub fn DisplayCompat_ModeCompat::is_native(
  self : DisplayCompat_ModeCompat,
) -> Bool {
  let value = m_display_compat_mode_compat__is_native.invoke_bool_0(self.0)
  value
}

///|
let m_display_compat_mode_compat__physical_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayCompat$ModeCompat", b"getPhysicalHeight", b"()I", false,
)

///|
/// Returns the physical height of the given display when configured in this mode.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCompat.ModeCompat#getPhysicalHeight()>
pub fn DisplayCompat_ModeCompat::physical_height(
  self : DisplayCompat_ModeCompat,
) -> Int32 {
  let value = m_display_compat_mode_compat__physical_height.invoke_i32_0(self.0)
  value
}

///|
let m_display_compat_mode_compat__physical_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayCompat$ModeCompat", b"getPhysicalWidth", b"()I", false,
)

///|
/// Returns the physical width of the given display when configured in this mode.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCompat.ModeCompat#getPhysicalWidth()>
pub fn DisplayCompat_ModeCompat::physical_width(
  self : DisplayCompat_ModeCompat,
) -> Int32 {
  let value = m_display_compat_mode_compat__physical_width.invoke_i32_0(self.0)
  value
}

///|
let m_display_compat_mode_compat__to_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayCompat$ModeCompat", b"toMode", b"()Landroid/view/Display$Mode;",
  false,
)

///|
/// Returns the wrapped object Display.Mode, which may be null if no mode is available.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCompat.ModeCompat#toMode()>
pub fn DisplayCompat_ModeCompat::to_mode(
  self : DisplayCompat_ModeCompat,
) -> @AndroidView.Display_Mode? {
  let value = m_display_compat_mode_compat__to_mode.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.Display_Mode::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DisplayCompat_ModeCompat::cast(
  obj : T,
) -> DisplayCompat_ModeCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
