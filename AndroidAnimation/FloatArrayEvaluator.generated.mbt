///|
/// signature: Ljava/lang/Object;Landroid/animation/TypeEvaluator<[F>;
/// Docs: <https://developer.android.com/reference/android/animation/FloatArrayEvaluator>
/// java: android.animation.FloatArrayEvaluator
pub struct FloatArrayEvaluator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FloatArrayEvaluator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FloatArrayEvaluator with fn from_jobject(
  obj,
) {
  FloatArrayEvaluator(obj)
}

///|
pub impl @JniRuntime.JavaObject for FloatArrayEvaluator with fn static_class_name() {
  Some(b"android/animation/FloatArrayEvaluator")
}

///|
pub impl Eq for FloatArrayEvaluator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FloatArrayEvaluator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FloatArrayEvaluator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FloatArrayEvaluator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FloatArrayEvaluator with Eq::{equal, not_equal}

///|
pub extend FloatArrayEvaluator with Hash::{hash_combine, hash}

///|
pub extend FloatArrayEvaluator with Show::{output, to_string}

///|
pub impl @debug.Debug for FloatArrayEvaluator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FloatArrayEvaluator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FloatArrayEvaluator with @debug.Debug::{to_repr}

///|
pub(open) trait IsFloatArrayEvaluator {
  fn as_float_array_evaluator(Self) -> FloatArrayEvaluator
}

///|
pub impl IsFloatArrayEvaluator for FloatArrayEvaluator with fn as_float_array_evaluator(
  self,
) {
  self
}

///|
pub extend FloatArrayEvaluator with IsFloatArrayEvaluator::{
  as_float_array_evaluator,
}

///|
pub impl IsTypeEvaluator for FloatArrayEvaluator with fn as_type_evaluator(self) {
  TypeEvaluator::from_jobject(self.0)
}

///|
pub extend FloatArrayEvaluator with IsTypeEvaluator::{as_type_evaluator}

///|
pub impl @JavaLang.IsObject for FloatArrayEvaluator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FloatArrayEvaluator with @JavaLang.IsObject::{as_object}

///|
let m_float_array_evaluator__evaluate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/FloatArrayEvaluator", b"evaluate", b"(F[F[F)[F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/FloatArrayEvaluator#evaluate(float,%20float[],%20float[])>
pub fn FloatArrayEvaluator::evaluate(
  self : FloatArrayEvaluator,
  fraction : Float,
  start_value : @JniRuntime.JFloatArray,
  end_value : @JniRuntime.JFloatArray,
) -> @JniRuntime.JFloatArray? {
  let args = m_float_array_evaluator__evaluate.borrow_args(3)
  args.set_f32(0, fraction)
  let held1 = start_value.as_jobject()
  args.set_obj(1, held1)
  let held2 = end_value.as_jobject()
  args.set_obj(2, held2)
  let value = m_float_array_evaluator__evaluate.invoke_obj(self.0, args)
  m_float_array_evaluator__evaluate.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JFloatArray::from_jobject(obj))
  }
}

///|
let m_float_array_evaluator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/FloatArrayEvaluator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/FloatArrayEvaluator#FloatArrayEvaluator()>
pub fn FloatArrayEvaluator::new() -> FloatArrayEvaluator {
  let made = m_float_array_evaluator__new.invoke_new_0()
  match made {
    Some(obj) => FloatArrayEvaluator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FloatArrayEvaluator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_float_array_evaluator__new_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/FloatArrayEvaluator", b"<init>", b"([F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/FloatArrayEvaluator#FloatArrayEvaluator(float[])>
pub fn FloatArrayEvaluator::new_array_float(
  reuse_array : @JniRuntime.JFloatArray,
) -> FloatArrayEvaluator {
  let made = m_float_array_evaluator__new_array_float.invoke_new_obj(
    reuse_array.as_jobject(),
  )
  match made {
    Some(obj) => FloatArrayEvaluator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FloatArrayEvaluator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FloatArrayEvaluator::cast(
  obj : T,
) -> FloatArrayEvaluator? {
  @JniRuntime.cast(obj.as_jobject())
}
