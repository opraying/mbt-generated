///|
/// signature: Ljava/lang/Object;Landroid/animation/TypeEvaluator<Landroid/graphics/Rect;>;
/// Docs: <https://developer.android.com/reference/android/animation/RectEvaluator>
/// java: android.animation.RectEvaluator
pub struct RectEvaluator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RectEvaluator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RectEvaluator with fn from_jobject(obj) {
  RectEvaluator(obj)
}

///|
pub impl @JniRuntime.JavaObject for RectEvaluator with fn static_class_name() {
  Some(b"android/animation/RectEvaluator")
}

///|
pub impl Eq for RectEvaluator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RectEvaluator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RectEvaluator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RectEvaluator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RectEvaluator with Eq::{equal, not_equal}

///|
pub extend RectEvaluator with Hash::{hash_combine, hash}

///|
pub extend RectEvaluator with Show::{output, to_string}

///|
pub impl @debug.Debug for RectEvaluator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RectEvaluator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RectEvaluator with @debug.Debug::{to_repr}

///|
pub(open) trait IsRectEvaluator {
  fn as_rect_evaluator(Self) -> RectEvaluator
}

///|
pub impl IsRectEvaluator for RectEvaluator with fn as_rect_evaluator(self) {
  self
}

///|
pub extend RectEvaluator with IsRectEvaluator::{as_rect_evaluator}

///|
pub impl IsTypeEvaluator for RectEvaluator with fn as_type_evaluator(self) {
  TypeEvaluator::from_jobject(self.0)
}

///|
pub extend RectEvaluator with IsTypeEvaluator::{as_type_evaluator}

///|
pub impl @JavaLang.IsObject for RectEvaluator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RectEvaluator with @JavaLang.IsObject::{as_object}

///|
let m_rect_evaluator__evaluate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/RectEvaluator", b"evaluate", b"(FLandroid/graphics/Rect;Landroid/graphics/Rect;)Landroid/graphics/Rect;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/RectEvaluator#evaluate(float,%20android.graphics.Rect,%20android.graphics.Rect)>
pub fn[T1 : @AndroidGraphics.IsRect, T2 : @AndroidGraphics.IsRect] RectEvaluator::evaluate(
  self : RectEvaluator,
  fraction : Float,
  start_value : T1,
  end_value : T2,
) -> @AndroidGraphics.Rect? {
  let args = m_rect_evaluator__evaluate.borrow_args(3)
  args.set_f32(0, fraction)
  let held1 = start_value.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = end_value.as_rect().as_jobject()
  args.set_obj(2, held2)
  let value = m_rect_evaluator__evaluate.invoke_obj(self.0, args)
  m_rect_evaluator__evaluate.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
  }
}

///|
let m_rect_evaluator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/RectEvaluator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/RectEvaluator#RectEvaluator()>
pub fn RectEvaluator::new() -> RectEvaluator {
  let made = m_rect_evaluator__new.invoke_new_0()
  match made {
    Some(obj) => RectEvaluator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RectEvaluator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_rect_evaluator__new_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/RectEvaluator", b"<init>", b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/RectEvaluator#RectEvaluator(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RectEvaluator::new_rect(
  reuse_rect : T,
) -> RectEvaluator {
  let made = m_rect_evaluator__new_rect.invoke_new_obj(
    reuse_rect.as_rect().as_jobject(),
  )
  match made {
    Some(obj) => RectEvaluator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RectEvaluator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RectEvaluator::cast(
  obj : T,
) -> RectEvaluator? {
  @JniRuntime.cast(obj.as_jobject())
}
