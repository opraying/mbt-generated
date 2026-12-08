///|
/// signature: Ljava/lang/Object;Landroid/animation/TypeEvaluator<Landroid/graphics/PointF;>;
/// Docs: <https://developer.android.com/reference/android/animation/PointFEvaluator>
/// java: android.animation.PointFEvaluator
pub struct PointFEvaluator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PointFEvaluator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PointFEvaluator with fn from_jobject(obj) {
  PointFEvaluator(obj)
}

///|
pub impl @JniRuntime.JavaObject for PointFEvaluator with fn static_class_name() {
  Some(b"android/animation/PointFEvaluator")
}

///|
pub impl Eq for PointFEvaluator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PointFEvaluator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PointFEvaluator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PointFEvaluator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PointFEvaluator with Eq::{equal, not_equal}

///|
pub extend PointFEvaluator with Hash::{hash_combine, hash}

///|
pub extend PointFEvaluator with Show::{output, to_string}

///|
pub impl @debug.Debug for PointFEvaluator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PointFEvaluator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PointFEvaluator with @debug.Debug::{to_repr}

///|
pub(open) trait IsPointFEvaluator {
  fn as_point_f_evaluator(Self) -> PointFEvaluator
}

///|
pub impl IsPointFEvaluator for PointFEvaluator with fn as_point_f_evaluator(
  self,
) {
  self
}

///|
pub extend PointFEvaluator with IsPointFEvaluator::{as_point_f_evaluator}

///|
pub impl IsTypeEvaluator for PointFEvaluator with fn as_type_evaluator(self) {
  TypeEvaluator::from_jobject(self.0)
}

///|
pub extend PointFEvaluator with IsTypeEvaluator::{as_type_evaluator}

///|
pub impl @JavaLang.IsObject for PointFEvaluator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PointFEvaluator with @JavaLang.IsObject::{as_object}

///|
let m_point_f_evaluator__evaluate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PointFEvaluator", b"evaluate", b"(FLandroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/graphics/PointF;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/PointFEvaluator#evaluate(float,%20android.graphics.PointF,%20android.graphics.PointF)>
pub fn[T1 : @AndroidGraphics.IsPointF, T2 : @AndroidGraphics.IsPointF] PointFEvaluator::evaluate(
  self : PointFEvaluator,
  fraction : Float,
  start_value : T1,
  end_value : T2,
) -> @AndroidGraphics.PointF? {
  let args = m_point_f_evaluator__evaluate.borrow_args(3)
  args.set_f32(0, fraction)
  let held1 = start_value.as_point_f().as_jobject()
  args.set_obj(1, held1)
  let held2 = end_value.as_point_f().as_jobject()
  args.set_obj(2, held2)
  let value = m_point_f_evaluator__evaluate.invoke_obj(self.0, args)
  m_point_f_evaluator__evaluate.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PointF::from_jobject(obj))
  }
}

///|
let m_point_f_evaluator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PointFEvaluator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/PointFEvaluator#PointFEvaluator()>
pub fn PointFEvaluator::new() -> PointFEvaluator {
  let made = m_point_f_evaluator__new.invoke_new_0()
  match made {
    Some(obj) => PointFEvaluator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PointFEvaluator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_point_f_evaluator__new_point_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/PointFEvaluator", b"<init>", b"(Landroid/graphics/PointF;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/PointFEvaluator#PointFEvaluator(android.graphics.PointF)>
pub fn[T : @AndroidGraphics.IsPointF] PointFEvaluator::new_point_f(
  reuse : T,
) -> PointFEvaluator {
  let made = m_point_f_evaluator__new_point_f.invoke_new_obj(
    reuse.as_point_f().as_jobject(),
  )
  match made {
    Some(obj) => PointFEvaluator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PointFEvaluator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PointFEvaluator::cast(
  obj : T,
) -> PointFEvaluator? {
  @JniRuntime.cast(obj.as_jobject())
}
