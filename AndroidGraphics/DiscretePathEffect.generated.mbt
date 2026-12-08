///|
/// Docs: <https://developer.android.com/reference/android/graphics/DiscretePathEffect>
/// java: android.graphics.DiscretePathEffect
pub struct DiscretePathEffect(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DiscretePathEffect with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DiscretePathEffect with fn from_jobject(obj) {
  DiscretePathEffect(obj)
}

///|
pub impl @JniRuntime.JavaObject for DiscretePathEffect with fn static_class_name() {
  Some(b"android/graphics/DiscretePathEffect")
}

///|
pub impl Eq for DiscretePathEffect with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DiscretePathEffect with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DiscretePathEffect with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DiscretePathEffect with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DiscretePathEffect with Eq::{equal, not_equal}

///|
pub extend DiscretePathEffect with Hash::{hash_combine, hash}

///|
pub extend DiscretePathEffect with Show::{output, to_string}

///|
pub impl @debug.Debug for DiscretePathEffect with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DiscretePathEffect",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DiscretePathEffect with @debug.Debug::{to_repr}

///|
pub(open) trait IsDiscretePathEffect {
  fn as_discrete_path_effect(Self) -> DiscretePathEffect
}

///|
pub impl IsDiscretePathEffect for DiscretePathEffect with fn as_discrete_path_effect(
  self,
) {
  self
}

///|
pub extend DiscretePathEffect with IsDiscretePathEffect::{
  as_discrete_path_effect,
}

///|
pub impl IsPathEffect for DiscretePathEffect with fn as_path_effect(self) {
  PathEffect::from_jobject(self.0)
}

///|
pub extend DiscretePathEffect with IsPathEffect::{as_path_effect}

///|
pub impl @JavaLang.IsObject for DiscretePathEffect with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DiscretePathEffect with @JavaLang.IsObject::{as_object}

///|
let m_discrete_path_effect__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/DiscretePathEffect", b"<init>", b"(FF)V", false,
)

///|
/// Chop the path into lines of segmentLength, randomly deviating from the original path by deviation.
/// Docs: <https://developer.android.com/reference/android/graphics/DiscretePathEffect#DiscretePathEffect(float,%20float)>
pub fn DiscretePathEffect::new(
  segment_length : Float,
  deviation : Float,
) -> DiscretePathEffect {
  let args = m_discrete_path_effect__new.borrow_args(2)
  args.set_f32(0, segment_length)
  args.set_f32(1, deviation)
  let made = m_discrete_path_effect__new.invoke_new(args)
  m_discrete_path_effect__new.release_args()
  match made {
    Some(obj) => DiscretePathEffect::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DiscretePathEffect::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DiscretePathEffect::cast(
  obj : T,
) -> DiscretePathEffect? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PathEffect#finalize()>
pub fn DiscretePathEffect::finalize(
  self : DiscretePathEffect,
) -> Unit raise @JniRuntime.JniError {
  self.as_path_effect().finalize()
}
