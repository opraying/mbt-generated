///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/SetFrameRateHelper.Companion>
/// java: androidx.wear.watchface.SetFrameRateHelper$Companion
pub struct SetFrameRateHelper_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SetFrameRateHelper_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SetFrameRateHelper_Companion with fn from_jobject(
  obj,
) {
  SetFrameRateHelper_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for SetFrameRateHelper_Companion with fn static_class_name() {
  Some(b"androidx/wear/watchface/SetFrameRateHelper$Companion")
}

///|
pub impl Eq for SetFrameRateHelper_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SetFrameRateHelper_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SetFrameRateHelper_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SetFrameRateHelper_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SetFrameRateHelper_Companion with Eq::{equal, not_equal}

///|
pub extend SetFrameRateHelper_Companion with Hash::{hash_combine, hash}

///|
pub extend SetFrameRateHelper_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for SetFrameRateHelper_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SetFrameRateHelper_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SetFrameRateHelper_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsSetFrameRateHelper_Companion {
  fn as_set_frame_rate_helper_companion(Self) -> SetFrameRateHelper_Companion
}

///|
pub impl IsSetFrameRateHelper_Companion for SetFrameRateHelper_Companion with fn as_set_frame_rate_helper_companion(
  self,
) {
  self
}

///|
pub extend SetFrameRateHelper_Companion with IsSetFrameRateHelper_Companion::{
  as_set_frame_rate_helper_companion,
}

///|
pub impl @JavaLang.IsObject for SetFrameRateHelper_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SetFrameRateHelper_Companion with @JavaLang.IsObject::{as_object}

///|
let m_set_frame_rate_helper_companion__set_frame_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/SetFrameRateHelper$Companion", b"setFrameRate", b"(Landroid/view/Surface;F)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/SetFrameRateHelper.Companion#setFrameRate(android.view.Surface,%20float)>
pub fn[T : @AndroidView.IsSurface] SetFrameRateHelper_Companion::set_frame_rate(
  self : SetFrameRateHelper_Companion,
  surface : T,
  frame_rate : Float,
) -> Unit {
  let args = m_set_frame_rate_helper_companion__set_frame_rate.borrow_args(2)
  let held0 = surface.as_surface().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, frame_rate)
  m_set_frame_rate_helper_companion__set_frame_rate.invoke_void(self.0, args)
  m_set_frame_rate_helper_companion__set_frame_rate.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] SetFrameRateHelper_Companion::cast(
  obj : T,
) -> SetFrameRateHelper_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
