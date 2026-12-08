///|
/// Docs: <https://developer.android.com/reference/android/graphics/DashPathEffect>
/// java: android.graphics.DashPathEffect
pub struct DashPathEffect(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DashPathEffect with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DashPathEffect with fn from_jobject(obj) {
  DashPathEffect(obj)
}

///|
pub impl @JniRuntime.JavaObject for DashPathEffect with fn static_class_name() {
  Some(b"android/graphics/DashPathEffect")
}

///|
pub impl Eq for DashPathEffect with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DashPathEffect with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DashPathEffect with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DashPathEffect with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DashPathEffect with Eq::{equal, not_equal}

///|
pub extend DashPathEffect with Hash::{hash_combine, hash}

///|
pub extend DashPathEffect with Show::{output, to_string}

///|
pub impl @debug.Debug for DashPathEffect with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DashPathEffect",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DashPathEffect with @debug.Debug::{to_repr}

///|
pub(open) trait IsDashPathEffect {
  fn as_dash_path_effect(Self) -> DashPathEffect
}

///|
pub impl IsDashPathEffect for DashPathEffect with fn as_dash_path_effect(self) {
  self
}

///|
pub extend DashPathEffect with IsDashPathEffect::{as_dash_path_effect}

///|
pub impl IsPathEffect for DashPathEffect with fn as_path_effect(self) {
  PathEffect::from_jobject(self.0)
}

///|
pub extend DashPathEffect with IsPathEffect::{as_path_effect}

///|
pub impl @JavaLang.IsObject for DashPathEffect with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DashPathEffect with @JavaLang.IsObject::{as_object}

///|
let m_dash_path_effect__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/DashPathEffect", b"<init>", b"([FF)V", false,
)

///|
/// The intervals array must contain an even number of entries (>=2), with the even indices specifying the "on" intervals, and the odd indices specifying the "off" intervals.
/// Docs: <https://developer.android.com/reference/android/graphics/DashPathEffect#DashPathEffect(float[],%20float)>
pub fn DashPathEffect::new(
  intervals : @JniRuntime.JFloatArray,
  phase : Float,
) -> DashPathEffect {
  let args = m_dash_path_effect__new.borrow_args(2)
  let held0 = intervals.as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, phase)
  let made = m_dash_path_effect__new.invoke_new(args)
  m_dash_path_effect__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => DashPathEffect::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DashPathEffect::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DashPathEffect::cast(
  obj : T,
) -> DashPathEffect? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PathEffect#finalize()>
pub fn DashPathEffect::finalize(
  self : DashPathEffect,
) -> Unit raise @JniRuntime.JniError {
  self.as_path_effect().finalize()
}
