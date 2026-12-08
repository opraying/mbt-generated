///|
/// Docs: <https://developer.android.com/reference/android/graphics/SumPathEffect>
/// java: android.graphics.SumPathEffect
pub struct SumPathEffect(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SumPathEffect with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SumPathEffect with fn from_jobject(obj) {
  SumPathEffect(obj)
}

///|
pub impl @JniRuntime.JavaObject for SumPathEffect with fn static_class_name() {
  Some(b"android/graphics/SumPathEffect")
}

///|
pub impl Eq for SumPathEffect with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SumPathEffect with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SumPathEffect with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SumPathEffect with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SumPathEffect with Eq::{equal, not_equal}

///|
pub extend SumPathEffect with Hash::{hash_combine, hash}

///|
pub extend SumPathEffect with Show::{output, to_string}

///|
pub impl @debug.Debug for SumPathEffect with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SumPathEffect",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SumPathEffect with @debug.Debug::{to_repr}

///|
pub(open) trait IsSumPathEffect {
  fn as_sum_path_effect(Self) -> SumPathEffect
}

///|
pub impl IsSumPathEffect for SumPathEffect with fn as_sum_path_effect(self) {
  self
}

///|
pub extend SumPathEffect with IsSumPathEffect::{as_sum_path_effect}

///|
pub impl IsPathEffect for SumPathEffect with fn as_path_effect(self) {
  PathEffect::from_jobject(self.0)
}

///|
pub extend SumPathEffect with IsPathEffect::{as_path_effect}

///|
pub impl @JavaLang.IsObject for SumPathEffect with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SumPathEffect with @JavaLang.IsObject::{as_object}

///|
let m_sum_path_effect__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/SumPathEffect", b"<init>", b"(Landroid/graphics/PathEffect;Landroid/graphics/PathEffect;)V",
  false,
)

///|
/// Construct a PathEffect whose effect is to apply two effects, in sequence.
/// Docs: <https://developer.android.com/reference/android/graphics/SumPathEffect#SumPathEffect(android.graphics.PathEffect,%20android.graphics.PathEffect)>
pub fn[T0 : IsPathEffect, T1 : IsPathEffect] SumPathEffect::new(
  first : T0,
  second : T1,
) -> SumPathEffect {
  let args = m_sum_path_effect__new.borrow_args(2)
  let held0 = first.as_path_effect().as_jobject()
  args.set_obj(0, held0)
  let held1 = second.as_path_effect().as_jobject()
  args.set_obj(1, held1)
  let made = m_sum_path_effect__new.invoke_new(args)
  m_sum_path_effect__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SumPathEffect::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SumPathEffect::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SumPathEffect::cast(
  obj : T,
) -> SumPathEffect? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PathEffect#finalize()>
pub fn SumPathEffect::finalize(
  self : SumPathEffect,
) -> Unit raise @JniRuntime.JniError {
  self.as_path_effect().finalize()
}
