///|
/// signature: Ljava/lang/Object;Landroid/animation/TypeEvaluator<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/animation/IntEvaluator>
/// java: android.animation.IntEvaluator
pub struct IntEvaluator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IntEvaluator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IntEvaluator with fn from_jobject(obj) {
  IntEvaluator(obj)
}

///|
pub impl @JniRuntime.JavaObject for IntEvaluator with fn static_class_name() {
  Some(b"android/animation/IntEvaluator")
}

///|
pub impl Eq for IntEvaluator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IntEvaluator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IntEvaluator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IntEvaluator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IntEvaluator with Eq::{equal, not_equal}

///|
pub extend IntEvaluator with Hash::{hash_combine, hash}

///|
pub extend IntEvaluator with Show::{output, to_string}

///|
pub impl @debug.Debug for IntEvaluator with fn to_repr(self) {
  @debug.Repr::opaque_("IntEvaluator", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend IntEvaluator with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntEvaluator {
  fn as_int_evaluator(Self) -> IntEvaluator
}

///|
pub impl IsIntEvaluator for IntEvaluator with fn as_int_evaluator(self) {
  self
}

///|
pub extend IntEvaluator with IsIntEvaluator::{as_int_evaluator}

///|
pub impl IsTypeEvaluator for IntEvaluator with fn as_type_evaluator(self) {
  TypeEvaluator::from_jobject(self.0)
}

///|
pub extend IntEvaluator with IsTypeEvaluator::{as_type_evaluator}

///|
pub impl @JavaLang.IsObject for IntEvaluator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IntEvaluator with @JavaLang.IsObject::{as_object}

///|
let m_int_evaluator__evaluate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/IntEvaluator", b"evaluate", b"(FLjava/lang/Integer;Ljava/lang/Integer;)Ljava/lang/Integer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/IntEvaluator#evaluate(float,%20java.lang.Integer,%20java.lang.Integer)>
pub fn[T1 : @JavaLang.IsInteger, T2 : @JavaLang.IsInteger] IntEvaluator::evaluate(
  self : IntEvaluator,
  fraction : Float,
  start_value : T1,
  end_value : T2,
) -> @JavaLang.Integer? {
  let args = m_int_evaluator__evaluate.borrow_args(3)
  args.set_f32(0, fraction)
  let held1 = start_value.as_integer().as_jobject()
  args.set_obj(1, held1)
  let held2 = end_value.as_integer().as_jobject()
  args.set_obj(2, held2)
  let value = m_int_evaluator__evaluate.invoke_obj(self.0, args)
  m_int_evaluator__evaluate.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
let m_int_evaluator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/IntEvaluator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/IntEvaluator#IntEvaluator()>
pub fn IntEvaluator::new() -> IntEvaluator {
  let made = m_int_evaluator__new.invoke_new_0()
  match made {
    Some(obj) => IntEvaluator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IntEvaluator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IntEvaluator::cast(obj : T) -> IntEvaluator? {
  @JniRuntime.cast(obj.as_jobject())
}
