///|
/// Docs: <https://developer.android.com/reference/android/graphics/Interpolator>
/// java: android.graphics.Interpolator
pub struct Interpolator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Interpolator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Interpolator with fn from_jobject(obj) {
  Interpolator(obj)
}

///|
pub impl @JniRuntime.JavaObject for Interpolator with fn static_class_name() {
  Some(b"android/graphics/Interpolator")
}

///|
pub impl Eq for Interpolator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Interpolator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Interpolator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Interpolator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Interpolator with Eq::{equal, not_equal}

///|
pub extend Interpolator with Hash::{hash_combine, hash}

///|
pub extend Interpolator with Show::{output, to_string}

///|
pub impl @debug.Debug for Interpolator with fn to_repr(self) {
  @debug.Repr::opaque_("Interpolator", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Interpolator with @debug.Debug::{to_repr}

///|
pub(open) trait IsInterpolator {
  fn as_interpolator(Self) -> Interpolator
}

///|
pub impl IsInterpolator for Interpolator with fn as_interpolator(self) {
  self
}

///|
pub extend Interpolator with IsInterpolator::{as_interpolator}

///|
pub impl @JavaLang.IsObject for Interpolator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Interpolator with @JavaLang.IsObject::{as_object}

///|
let m_interpolator__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Interpolator", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Interpolator#finalize()>
pub fn Interpolator::finalize(
  self : Interpolator,
) -> Unit raise @JniRuntime.JniError {
  m_interpolator__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_interpolator__key_frame_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Interpolator", b"getKeyFrameCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Interpolator#getKeyFrameCount()>
pub fn Interpolator::key_frame_count(self : Interpolator) -> Int32 {
  let value = m_interpolator__key_frame_count.invoke_i32_0(self.0)
  value
}

///|
let m_interpolator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Interpolator", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Interpolator#Interpolator(int)>
pub fn Interpolator::new(value_count : Int32) -> Interpolator {
  let made = m_interpolator__new.invoke_new_i32(value_count)
  match made {
    Some(obj) => Interpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Interpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_interpolator__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Interpolator", b"<init>", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Interpolator#Interpolator(int,%20int)>
pub fn Interpolator::new_int(
  value_count : Int32,
  frame_count : Int32,
) -> Interpolator {
  let args = m_interpolator__new_int.borrow_args(2)
  args.set_i32(0, value_count)
  args.set_i32(1, frame_count)
  let made = m_interpolator__new_int.invoke_new(args)
  m_interpolator__new_int.release_args()
  match made {
    Some(obj) => Interpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Interpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_interpolator__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Interpolator", b"reset", b"(I)V", false,
)

///|
/// Reset the Interpolator to have the specified number of values and an implicit keyFrame count of 2 (just a start and end).
/// Docs: <https://developer.android.com/reference/android/graphics/Interpolator#reset(int)>
pub fn Interpolator::reset(self : Interpolator, value_count : Int32) -> Unit {
  m_interpolator__reset.invoke_void_i32(self.0, value_count)
}

///|
let m_interpolator__reset_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Interpolator", b"reset", b"(II)V", false,
)

///|
/// Reset the Interpolator to have the specified number of values and keyFrames.
/// Docs: <https://developer.android.com/reference/android/graphics/Interpolator#reset(int,%20int)>
pub fn Interpolator::reset_int(
  self : Interpolator,
  value_count : Int32,
  frame_count : Int32,
) -> Unit {
  m_interpolator__reset_int.invoke_void_i32_i32(
    self.0,
    value_count,
    frame_count,
  )
}

///|
let m_interpolator__set_key_frame : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Interpolator", b"setKeyFrame", b"(II[F)V", false,
)

///|
/// Assign the keyFrame (specified by index) a time value and an array of key values (with an implicitly blend array of [0, 0, 1, 1] giving linear transition to the next set of key values).
/// Docs: <https://developer.android.com/reference/android/graphics/Interpolator#setKeyFrame(int,%20int,%20float[])>
pub fn Interpolator::set_key_frame(
  self : Interpolator,
  index : Int32,
  msec : Int32,
  values : @JniRuntime.JFloatArray,
) -> Unit {
  let args = m_interpolator__set_key_frame.borrow_args(3)
  args.set_i32(0, index)
  args.set_i32(1, msec)
  let held2 = values.as_jobject()
  args.set_obj(2, held2)
  m_interpolator__set_key_frame.invoke_void(self.0, args)
  m_interpolator__set_key_frame.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_interpolator__set_key_frame_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Interpolator", b"setKeyFrame", b"(II[F[F)V", false,
)

///|
/// Assign the keyFrame (specified by index) a time value and an array of key values and blend array.
/// Docs: <https://developer.android.com/reference/android/graphics/Interpolator#setKeyFrame(int,%20int,%20float[],%20float[])>
pub fn Interpolator::set_key_frame_array_float(
  self : Interpolator,
  index : Int32,
  msec : Int32,
  values : @JniRuntime.JFloatArray,
  blend : @JniRuntime.JFloatArray,
) -> Unit {
  let args = m_interpolator__set_key_frame_array_float.borrow_args(4)
  args.set_i32(0, index)
  args.set_i32(1, msec)
  let held2 = values.as_jobject()
  args.set_obj(2, held2)
  let held3 = blend.as_jobject()
  args.set_obj(3, held3)
  m_interpolator__set_key_frame_array_float.invoke_void(self.0, args)
  m_interpolator__set_key_frame_array_float.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_interpolator__set_repeat_mirror : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Interpolator", b"setRepeatMirror", b"(FZ)V", false,
)

///|
/// Set a repeat count (which may be fractional) for the interpolator, and whether the interpolator should mirror its repeats.
/// Docs: <https://developer.android.com/reference/android/graphics/Interpolator#setRepeatMirror(float,%20boolean)>
pub fn Interpolator::set_repeat_mirror(
  self : Interpolator,
  repeat_count : Float,
  mirror : Bool,
) -> Unit {
  let args = m_interpolator__set_repeat_mirror.borrow_args(2)
  args.set_f32(0, repeat_count)
  args.set_bool(1, mirror)
  m_interpolator__set_repeat_mirror.invoke_void(self.0, args)
  m_interpolator__set_repeat_mirror.release_args()
}

///|
let m_interpolator__time_to_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Interpolator", b"timeToValues", b"([F)Landroid/graphics/Interpolator$Result;",
  false,
)

///|
/// Calls timeToValues(msec, values) with the msec set to now (by calling (int)SystemClock.uptimeMillis().)
/// Docs: <https://developer.android.com/reference/android/graphics/Interpolator#timeToValues(float[])>
pub fn Interpolator::time_to_values(
  self : Interpolator,
  values : @JniRuntime.JFloatArray,
) -> Interpolator_Result? {
  let value = m_interpolator__time_to_values.invoke_obj_obj(
    self.0,
    values.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Interpolator_Result::from_jobject(obj))
  }
}

///|
let m_interpolator__time_to_values_int_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Interpolator", b"timeToValues", b"(I[F)Landroid/graphics/Interpolator$Result;",
  false,
)

///|
/// Given a millisecond time value (msec), return the interpolated values and return whether the specified time was within the range of key times (NORMAL), was before the first key time
/// Docs: <https://developer.android.com/reference/android/graphics/Interpolator#timeToValues(int,%20float[])>
pub fn Interpolator::time_to_values_int_array_float(
  self : Interpolator,
  msec : Int32,
  values : @JniRuntime.JFloatArray,
) -> Interpolator_Result? {
  let value = m_interpolator__time_to_values_int_array_float.invoke_obj_i32_obj(
    self.0,
    msec,
    values.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Interpolator_Result::from_jobject(obj))
  }
}

///|
let m_interpolator__value_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Interpolator", b"getValueCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Interpolator#getValueCount()>
pub fn Interpolator::value_count(self : Interpolator) -> Int32 {
  let value = m_interpolator__value_count.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Interpolator::cast(obj : T) -> Interpolator? {
  @JniRuntime.cast(obj.as_jobject())
}
