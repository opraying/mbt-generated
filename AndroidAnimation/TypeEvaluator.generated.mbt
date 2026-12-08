///|
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/android/animation/TypeEvaluator>
/// java: android.animation.TypeEvaluator
pub struct TypeEvaluator[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for TypeEvaluator[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for TypeEvaluator[T] with fn from_jobject(
  obj,
) {
  TypeEvaluator(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for TypeEvaluator[T] with fn static_class_name() {
  Some(b"android/animation/TypeEvaluator")
}

///|
pub impl[T] Eq for TypeEvaluator[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for TypeEvaluator[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for TypeEvaluator[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypeEvaluator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypeEvaluator with Eq::{equal, not_equal}

///|
pub extend TypeEvaluator with Hash::{hash_combine, hash}

///|
pub extend TypeEvaluator with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for TypeEvaluator[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypeEvaluator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypeEvaluator with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypeEvaluator {
  fn as_type_evaluator(Self) -> TypeEvaluator[@JniRuntime.JObject]
}

///|
pub impl[T] IsTypeEvaluator for TypeEvaluator[T] with fn as_type_evaluator(self) {
  TypeEvaluator::from_jobject(self.0)
}

///|
pub extend TypeEvaluator with IsTypeEvaluator::{as_type_evaluator}

///|
pub impl[T] @JavaLang.IsObject for TypeEvaluator[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TypeEvaluator with @JavaLang.IsObject::{as_object}

///|
let m_type_evaluator__evaluate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/TypeEvaluator", b"evaluate", b"(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// signature: (FTT;TT;)TT;
/// Docs: <https://developer.android.com/reference/android/animation/TypeEvaluator#evaluate(float,%20java.lang.Object,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] TypeEvaluator::evaluate(
  self : TypeEvaluator[T],
  arg0 : Float,
  arg1 : T,
  arg2 : T,
) -> T? {
  let args = m_type_evaluator__evaluate.borrow_args(3)
  args.set_f32(0, arg0)
  let held1 = arg1.as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_jobject()
  args.set_obj(2, held2)
  let value = m_type_evaluator__evaluate.invoke_obj(self.0, args)
  m_type_evaluator__evaluate.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] TypeEvaluator::cast(
  obj : W,
) -> TypeEvaluator[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.animation.TypeEvaluator.evaluate`.
pub fn[T : @JniRuntime.JavaObject] TypeEvaluator::implement(
  evaluate : (Float, T?, T?) -> T? raise?,
) -> TypeEvaluator[T] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/animation/TypeEvaluator"],
    (__sig, __args) => {
      if __sig ==
        "evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;" &&
        __args.length() >= 3 {
        let __a0 = @JniRuntime.unbox_float(__args[0])
        let __a1 : T? = match __args[1] {
          None => None
          Some(obj) => Some(T::from_jobject(obj))
        }
        let __a2 : T? = match __args[2] {
          None => None
          Some(obj) => Some(T::from_jobject(obj))
        }
        match evaluate(__a0, __a1, __a2) {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  TypeEvaluator::from_jobject(__proxy)
}
