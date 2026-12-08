///|
/// Docs: <https://developer.android.com/reference/android/graphics/ComposePathEffect>
/// java: android.graphics.ComposePathEffect
pub struct ComposePathEffect(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComposePathEffect with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComposePathEffect with fn from_jobject(obj) {
  ComposePathEffect(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComposePathEffect with fn static_class_name() {
  Some(b"android/graphics/ComposePathEffect")
}

///|
pub impl Eq for ComposePathEffect with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComposePathEffect with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComposePathEffect with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComposePathEffect with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComposePathEffect with Eq::{equal, not_equal}

///|
pub extend ComposePathEffect with Hash::{hash_combine, hash}

///|
pub extend ComposePathEffect with Show::{output, to_string}

///|
pub impl @debug.Debug for ComposePathEffect with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComposePathEffect",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComposePathEffect with @debug.Debug::{to_repr}

///|
pub(open) trait IsComposePathEffect {
  fn as_compose_path_effect(Self) -> ComposePathEffect
}

///|
pub impl IsComposePathEffect for ComposePathEffect with fn as_compose_path_effect(
  self,
) {
  self
}

///|
pub extend ComposePathEffect with IsComposePathEffect::{as_compose_path_effect}

///|
pub impl IsPathEffect for ComposePathEffect with fn as_path_effect(self) {
  PathEffect::from_jobject(self.0)
}

///|
pub extend ComposePathEffect with IsPathEffect::{as_path_effect}

///|
pub impl @JavaLang.IsObject for ComposePathEffect with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComposePathEffect with @JavaLang.IsObject::{as_object}

///|
let m_compose_path_effect__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ComposePathEffect", b"<init>", b"(Landroid/graphics/PathEffect;Landroid/graphics/PathEffect;)V",
  false,
)

///|
/// Construct a PathEffect whose effect is to apply first the inner effect and the outer pathEffect (e.g.
/// Docs: <https://developer.android.com/reference/android/graphics/ComposePathEffect#ComposePathEffect(android.graphics.PathEffect,%20android.graphics.PathEffect)>
pub fn[T0 : IsPathEffect, T1 : IsPathEffect] ComposePathEffect::new(
  outerpe : T0,
  innerpe : T1,
) -> ComposePathEffect {
  let args = m_compose_path_effect__new.borrow_args(2)
  let held0 = outerpe.as_path_effect().as_jobject()
  args.set_obj(0, held0)
  let held1 = innerpe.as_path_effect().as_jobject()
  args.set_obj(1, held1)
  let made = m_compose_path_effect__new.invoke_new(args)
  m_compose_path_effect__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ComposePathEffect::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComposePathEffect::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ComposePathEffect::cast(
  obj : T,
) -> ComposePathEffect? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PathEffect#finalize()>
pub fn ComposePathEffect::finalize(
  self : ComposePathEffect,
) -> Unit raise @JniRuntime.JniError {
  self.as_path_effect().finalize()
}
