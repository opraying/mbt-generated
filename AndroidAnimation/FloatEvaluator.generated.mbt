///|
/// signature: Ljava/lang/Object;Landroid/animation/TypeEvaluator<Ljava/lang/Number;>;
/// Docs: <https://developer.android.com/reference/android/animation/FloatEvaluator>
/// java: android.animation.FloatEvaluator
pub struct FloatEvaluator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FloatEvaluator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FloatEvaluator with fn from_jobject(obj) {
  FloatEvaluator(obj)
}

///|
pub impl @JniRuntime.JavaObject for FloatEvaluator with fn static_class_name() {
  Some(b"android/animation/FloatEvaluator")
}

///|
pub impl Eq for FloatEvaluator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FloatEvaluator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FloatEvaluator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FloatEvaluator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FloatEvaluator with Eq::{equal, not_equal}

///|
pub extend FloatEvaluator with Hash::{hash_combine, hash}

///|
pub extend FloatEvaluator with Show::{output, to_string}

///|
pub impl @debug.Debug for FloatEvaluator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FloatEvaluator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FloatEvaluator with @debug.Debug::{to_repr}

///|
pub(open) trait IsFloatEvaluator {
  fn as_float_evaluator(Self) -> FloatEvaluator
}

///|
pub impl IsFloatEvaluator for FloatEvaluator with fn as_float_evaluator(self) {
  self
}

///|
pub extend FloatEvaluator with IsFloatEvaluator::{as_float_evaluator}

///|
pub impl IsTypeEvaluator for FloatEvaluator with fn as_type_evaluator(self) {
  TypeEvaluator::from_jobject(self.0)
}

///|
pub extend FloatEvaluator with IsTypeEvaluator::{as_type_evaluator}

///|
pub impl @JavaLang.IsObject for FloatEvaluator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FloatEvaluator with @JavaLang.IsObject::{as_object}

///|
let m_float_evaluator__evaluate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/FloatEvaluator", b"evaluate", b"(FLjava/lang/Number;Ljava/lang/Number;)Ljava/lang/Float;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/FloatEvaluator#evaluate(float,%20java.lang.Number,%20java.lang.Number)>
pub fn[T1 : @JavaLang.IsNumber, T2 : @JavaLang.IsNumber] FloatEvaluator::evaluate(
  self : FloatEvaluator,
  fraction : Float,
  start_value : T1,
  end_value : T2,
) -> @JavaLang.JFloat? {
  let args = m_float_evaluator__evaluate.borrow_args(3)
  args.set_f32(0, fraction)
  let held1 = start_value.as_number().as_jobject()
  args.set_obj(1, held1)
  let held2 = end_value.as_number().as_jobject()
  args.set_obj(2, held2)
  let value = m_float_evaluator__evaluate.invoke_obj(self.0, args)
  m_float_evaluator__evaluate.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.JFloat::from_jobject(obj))
  }
}

///|
let m_float_evaluator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/FloatEvaluator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/FloatEvaluator#FloatEvaluator()>
pub fn FloatEvaluator::new() -> FloatEvaluator {
  let made = m_float_evaluator__new.invoke_new_0()
  match made {
    Some(obj) => FloatEvaluator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FloatEvaluator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FloatEvaluator::cast(
  obj : T,
) -> FloatEvaluator? {
  @JniRuntime.cast(obj.as_jobject())
}
