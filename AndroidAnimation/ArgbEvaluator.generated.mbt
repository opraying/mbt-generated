///|
/// Docs: <https://developer.android.com/reference/android/animation/ArgbEvaluator>
/// java: android.animation.ArgbEvaluator
pub struct ArgbEvaluator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ArgbEvaluator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ArgbEvaluator with fn from_jobject(obj) {
  ArgbEvaluator(obj)
}

///|
pub impl @JniRuntime.JavaObject for ArgbEvaluator with fn static_class_name() {
  Some(b"android/animation/ArgbEvaluator")
}

///|
pub impl Eq for ArgbEvaluator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ArgbEvaluator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ArgbEvaluator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ArgbEvaluator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ArgbEvaluator with Eq::{equal, not_equal}

///|
pub extend ArgbEvaluator with Hash::{hash_combine, hash}

///|
pub extend ArgbEvaluator with Show::{output, to_string}

///|
pub impl @debug.Debug for ArgbEvaluator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ArgbEvaluator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ArgbEvaluator with @debug.Debug::{to_repr}

///|
pub(open) trait IsArgbEvaluator {
  fn as_argb_evaluator(Self) -> ArgbEvaluator
}

///|
pub impl IsArgbEvaluator for ArgbEvaluator with fn as_argb_evaluator(self) {
  self
}

///|
pub extend ArgbEvaluator with IsArgbEvaluator::{as_argb_evaluator}

///|
pub impl IsTypeEvaluator for ArgbEvaluator with fn as_type_evaluator(self) {
  TypeEvaluator::from_jobject(self.0)
}

///|
pub extend ArgbEvaluator with IsTypeEvaluator::{as_type_evaluator}

///|
pub impl @JavaLang.IsObject for ArgbEvaluator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ArgbEvaluator with @JavaLang.IsObject::{as_object}

///|
let m_argb_evaluator__evaluate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ArgbEvaluator", b"evaluate", b"(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ArgbEvaluator#evaluate(float,%20java.lang.Object,%20java.lang.Object)>
pub fn[T1 : @JavaLang.IsObject, T2 : @JavaLang.IsObject] ArgbEvaluator::evaluate(
  self : ArgbEvaluator,
  fraction : Float,
  start_value : T1,
  end_value : T2,
) -> @JavaLang.Object? {
  let args = m_argb_evaluator__evaluate.borrow_args(3)
  args.set_f32(0, fraction)
  let held1 = start_value.as_object().as_jobject()
  args.set_obj(1, held1)
  let held2 = end_value.as_object().as_jobject()
  args.set_obj(2, held2)
  let value = m_argb_evaluator__evaluate.invoke_obj(self.0, args)
  m_argb_evaluator__evaluate.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_argb_evaluator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ArgbEvaluator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ArgbEvaluator#ArgbEvaluator()>
pub fn ArgbEvaluator::new() -> ArgbEvaluator {
  let made = m_argb_evaluator__new.invoke_new_0()
  match made {
    Some(obj) => ArgbEvaluator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArgbEvaluator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ArgbEvaluator::cast(
  obj : T,
) -> ArgbEvaluator? {
  @JniRuntime.cast(obj.as_jobject())
}
