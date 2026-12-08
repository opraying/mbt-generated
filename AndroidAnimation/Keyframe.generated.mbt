///|
/// Docs: <https://developer.android.com/reference/android/animation/Keyframe>
/// java: android.animation.Keyframe
pub struct Keyframe(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Keyframe with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Keyframe with fn from_jobject(obj) {
  Keyframe(obj)
}

///|
pub impl @JniRuntime.JavaObject for Keyframe with fn static_class_name() {
  Some(b"android/animation/Keyframe")
}

///|
pub impl Eq for Keyframe with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Keyframe with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Keyframe with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Keyframe with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Keyframe with Eq::{equal, not_equal}

///|
pub extend Keyframe with Hash::{hash_combine, hash}

///|
pub extend Keyframe with Show::{output, to_string}

///|
pub impl @debug.Debug for Keyframe with fn to_repr(self) {
  @debug.Repr::opaque_("Keyframe", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Keyframe with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyframe {
  fn as_keyframe(Self) -> Keyframe
}

///|
pub impl IsKeyframe for Keyframe with fn as_keyframe(self) {
  self
}

///|
pub extend Keyframe with IsKeyframe::{as_keyframe}

///|
pub impl @JavaLang.IsCloneable for Keyframe with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend Keyframe with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for Keyframe with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Keyframe with @JavaLang.IsObject::{as_object}

///|
let m_keyframe__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Keyframe", b"clone", b"()Landroid/animation/Keyframe;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Keyframe#clone()>
pub fn Keyframe::clone(self : Keyframe) -> Keyframe? {
  let value = m_keyframe__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Keyframe::from_jobject(obj))
  }
}

///|
let m_keyframe__fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Keyframe", b"getFraction", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Keyframe#getFraction()>
pub fn Keyframe::fraction(self : Keyframe) -> Float {
  let value = m_keyframe__fraction.invoke_f32_0(self.0)
  value
}

///|
let m_keyframe__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Keyframe", b"getType", b"()Ljava/lang/Class;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Keyframe#getType()>
pub fn Keyframe::get_type(
  self : Keyframe,
) -> @JavaLang.Class[@JniRuntime.JObject]? {
  let value = m_keyframe__get_type.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Class::from_jobject(obj))
  }
}

///|
let m_keyframe__has_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Keyframe", b"hasValue", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Keyframe#hasValue()>
pub fn Keyframe::has_value(self : Keyframe) -> Bool {
  let value = m_keyframe__has_value.invoke_bool_0(self.0)
  value
}

///|
let m_keyframe__interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Keyframe", b"getInterpolator", b"()Landroid/animation/TimeInterpolator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Keyframe#getInterpolator()>
pub fn Keyframe::interpolator(self : Keyframe) -> TimeInterpolator? {
  let value = m_keyframe__interpolator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TimeInterpolator::from_jobject(obj))
  }
}

///|
let m_keyframe__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Keyframe", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Keyframe#Keyframe()>
pub fn Keyframe::new() -> Keyframe {
  let made = m_keyframe__new.invoke_new_0()
  match made {
    Some(obj) => Keyframe::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Keyframe::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_keyframe__of_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Keyframe", b"ofFloat", b"(F)Landroid/animation/Keyframe;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Keyframe#ofFloat(float)>
pub fn Keyframe::of_float(fraction : Float) -> Keyframe? {
  let args = m_keyframe__of_float.borrow_args(1)
  args.set_f32(0, fraction)
  let value = m_keyframe__of_float.invoke_static_obj(args)
  m_keyframe__of_float.release_args()
  match value {
    None => None
    Some(obj) => Some(Keyframe::from_jobject(obj))
  }
}

///|
let m_keyframe__of_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Keyframe", b"ofFloat", b"(FF)Landroid/animation/Keyframe;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Keyframe#ofFloat(float,%20float)>
pub fn Keyframe::of_float_float(fraction : Float, value : Float) -> Keyframe? {
  let args = m_keyframe__of_float_float.borrow_args(2)
  args.set_f32(0, fraction)
  args.set_f32(1, value)
  let value = m_keyframe__of_float_float.invoke_static_obj(args)
  m_keyframe__of_float_float.release_args()
  match value {
    None => None
    Some(obj) => Some(Keyframe::from_jobject(obj))
  }
}

///|
let m_keyframe__of_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Keyframe", b"ofInt", b"(F)Landroid/animation/Keyframe;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Keyframe#ofInt(float)>
pub fn Keyframe::of_int(fraction : Float) -> Keyframe? {
  let args = m_keyframe__of_int.borrow_args(1)
  args.set_f32(0, fraction)
  let value = m_keyframe__of_int.invoke_static_obj(args)
  m_keyframe__of_int.release_args()
  match value {
    None => None
    Some(obj) => Some(Keyframe::from_jobject(obj))
  }
}

///|
let m_keyframe__of_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Keyframe", b"ofInt", b"(FI)Landroid/animation/Keyframe;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Keyframe#ofInt(float,%20int)>
pub fn Keyframe::of_int_int(fraction : Float, value : Int32) -> Keyframe? {
  let args = m_keyframe__of_int_int.borrow_args(2)
  args.set_f32(0, fraction)
  args.set_i32(1, value)
  let value = m_keyframe__of_int_int.invoke_static_obj(args)
  m_keyframe__of_int_int.release_args()
  match value {
    None => None
    Some(obj) => Some(Keyframe::from_jobject(obj))
  }
}

///|
let m_keyframe__of_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Keyframe", b"ofObject", b"(F)Landroid/animation/Keyframe;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Keyframe#ofObject(float)>
pub fn Keyframe::of_object(fraction : Float) -> Keyframe? {
  let args = m_keyframe__of_object.borrow_args(1)
  args.set_f32(0, fraction)
  let value = m_keyframe__of_object.invoke_static_obj(args)
  m_keyframe__of_object.release_args()
  match value {
    None => None
    Some(obj) => Some(Keyframe::from_jobject(obj))
  }
}

///|
let m_keyframe__of_object_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Keyframe", b"ofObject", b"(FLjava/lang/Object;)Landroid/animation/Keyframe;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Keyframe#ofObject(float,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Keyframe::of_object_object(
  fraction : Float,
  value : T,
) -> Keyframe? {
  let args = m_keyframe__of_object_object.borrow_args(2)
  args.set_f32(0, fraction)
  let held1 = value.as_object().as_jobject()
  args.set_obj(1, held1)
  let value = m_keyframe__of_object_object.invoke_static_obj(args)
  m_keyframe__of_object_object.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Keyframe::from_jobject(obj))
  }
}

///|
let m_keyframe__set_fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Keyframe", b"setFraction", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Keyframe#setFraction(float)>
pub fn Keyframe::set_fraction(self : Keyframe, fraction : Float) -> Unit {
  m_keyframe__set_fraction.invoke_void_f32(self.0, fraction)
}

///|
let m_keyframe__set_interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Keyframe", b"setInterpolator", b"(Landroid/animation/TimeInterpolator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Keyframe#setInterpolator(android.animation.TimeInterpolator)>
pub fn[T : IsTimeInterpolator] Keyframe::set_interpolator(
  self : Keyframe,
  interpolator : T,
) -> Unit {
  m_keyframe__set_interpolator.invoke_void_obj(
    self.0,
    interpolator.as_time_interpolator().as_jobject(),
  )
}

///|
let m_keyframe__set_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Keyframe", b"setValue", b"(Ljava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Keyframe#setValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Keyframe::set_value(
  self : Keyframe,
  arg0 : T,
) -> Unit {
  m_keyframe__set_value.invoke_void_obj(self.0, arg0.as_object().as_jobject())
}

///|
let m_keyframe__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Keyframe", b"getValue", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Keyframe#getValue()>
pub fn Keyframe::value(self : Keyframe) -> @JavaLang.Object? {
  let value = m_keyframe__value.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Keyframe::cast(obj : T) -> Keyframe? {
  @JniRuntime.cast(obj.as_jobject())
}
