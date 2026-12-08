///|
/// signature: Ljava/lang/Object;Landroid/animation/TypeEvaluator<[I>;
/// Docs: <https://developer.android.com/reference/android/animation/IntArrayEvaluator>
/// java: android.animation.IntArrayEvaluator
pub struct IntArrayEvaluator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IntArrayEvaluator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IntArrayEvaluator with fn from_jobject(obj) {
  IntArrayEvaluator(obj)
}

///|
pub impl @JniRuntime.JavaObject for IntArrayEvaluator with fn static_class_name() {
  Some(b"android/animation/IntArrayEvaluator")
}

///|
pub impl Eq for IntArrayEvaluator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IntArrayEvaluator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IntArrayEvaluator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IntArrayEvaluator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IntArrayEvaluator with Eq::{equal, not_equal}

///|
pub extend IntArrayEvaluator with Hash::{hash_combine, hash}

///|
pub extend IntArrayEvaluator with Show::{output, to_string}

///|
pub impl @debug.Debug for IntArrayEvaluator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IntArrayEvaluator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IntArrayEvaluator with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntArrayEvaluator {
  fn as_int_array_evaluator(Self) -> IntArrayEvaluator
}

///|
pub impl IsIntArrayEvaluator for IntArrayEvaluator with fn as_int_array_evaluator(
  self,
) {
  self
}

///|
pub extend IntArrayEvaluator with IsIntArrayEvaluator::{as_int_array_evaluator}

///|
pub impl IsTypeEvaluator for IntArrayEvaluator with fn as_type_evaluator(self) {
  TypeEvaluator::from_jobject(self.0)
}

///|
pub extend IntArrayEvaluator with IsTypeEvaluator::{as_type_evaluator}

///|
pub impl @JavaLang.IsObject for IntArrayEvaluator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IntArrayEvaluator with @JavaLang.IsObject::{as_object}

///|
let m_int_array_evaluator__evaluate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/IntArrayEvaluator", b"evaluate", b"(F[I[I)[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/IntArrayEvaluator#evaluate(float,%20int[],%20int[])>
pub fn IntArrayEvaluator::evaluate(
  self : IntArrayEvaluator,
  fraction : Float,
  start_value : @JniRuntime.JIntArray,
  end_value : @JniRuntime.JIntArray,
) -> @JniRuntime.JIntArray? {
  let args = m_int_array_evaluator__evaluate.borrow_args(3)
  args.set_f32(0, fraction)
  let held1 = start_value.as_jobject()
  args.set_obj(1, held1)
  let held2 = end_value.as_jobject()
  args.set_obj(2, held2)
  let value = m_int_array_evaluator__evaluate.invoke_obj(self.0, args)
  m_int_array_evaluator__evaluate.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_int_array_evaluator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/IntArrayEvaluator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/IntArrayEvaluator#IntArrayEvaluator()>
pub fn IntArrayEvaluator::new() -> IntArrayEvaluator {
  let made = m_int_array_evaluator__new.invoke_new_0()
  match made {
    Some(obj) => IntArrayEvaluator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IntArrayEvaluator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_int_array_evaluator__new_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/IntArrayEvaluator", b"<init>", b"([I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/IntArrayEvaluator#IntArrayEvaluator(int[])>
pub fn IntArrayEvaluator::new_array_int(
  reuse_array : @JniRuntime.JIntArray,
) -> IntArrayEvaluator {
  let made = m_int_array_evaluator__new_array_int.invoke_new_obj(
    reuse_array.as_jobject(),
  )
  match made {
    Some(obj) => IntArrayEvaluator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IntArrayEvaluator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IntArrayEvaluator::cast(
  obj : T,
) -> IntArrayEvaluator? {
  @JniRuntime.cast(obj.as_jobject())
}
