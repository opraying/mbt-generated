///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RggbChannelVector>
/// java: android.hardware.camera2.params.RggbChannelVector
pub struct RggbChannelVector(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RggbChannelVector with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RggbChannelVector with fn from_jobject(obj) {
  RggbChannelVector(obj)
}

///|
pub impl @JniRuntime.JavaObject for RggbChannelVector with fn static_class_name() {
  Some(b"android/hardware/camera2/params/RggbChannelVector")
}

///|
pub impl Eq for RggbChannelVector with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RggbChannelVector with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RggbChannelVector with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RggbChannelVector with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RggbChannelVector with Eq::{equal, not_equal}

///|
pub extend RggbChannelVector with Hash::{hash_combine, hash}

///|
pub extend RggbChannelVector with Show::{output, to_string}

///|
pub impl @debug.Debug for RggbChannelVector with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RggbChannelVector",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RggbChannelVector with @debug.Debug::{to_repr}

///|
pub(open) trait IsRggbChannelVector {
  fn as_rggb_channel_vector(Self) -> RggbChannelVector
}

///|
pub impl IsRggbChannelVector for RggbChannelVector with fn as_rggb_channel_vector(
  self,
) {
  self
}

///|
pub extend RggbChannelVector with IsRggbChannelVector::{as_rggb_channel_vector}

///|
pub impl @JavaLang.IsObject for RggbChannelVector with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RggbChannelVector with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RggbChannelVector#BLUE>
pub const RggbChannelVector_BLUE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RggbChannelVector#COUNT>
pub const RggbChannelVector_COUNT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RggbChannelVector#GREEN_EVEN>
pub const RggbChannelVector_GREEN_EVEN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RggbChannelVector#GREEN_ODD>
pub const RggbChannelVector_GREEN_ODD : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RggbChannelVector#RED>
pub const RggbChannelVector_RED : Int32 = 0

///|
let m_rggb_channel_vector__blue : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RggbChannelVector", b"getBlue", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RggbChannelVector#getBlue()>
pub fn RggbChannelVector::blue(self : RggbChannelVector) -> Float {
  let value = m_rggb_channel_vector__blue.invoke_f32_0(self.0)
  value
}

///|
let m_rggb_channel_vector__copy_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RggbChannelVector", b"copyTo", b"([FI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RggbChannelVector#copyTo(float[],%20int)>
pub fn RggbChannelVector::copy_to(
  self : RggbChannelVector,
  destination : @JniRuntime.JFloatArray,
  offset : Int32,
) -> Unit {
  m_rggb_channel_vector__copy_to.invoke_void_obj_i32(
    self.0,
    destination.as_jobject(),
    offset,
  )
}

///|
let m_rggb_channel_vector__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RggbChannelVector", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RggbChannelVector#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RggbChannelVector::equals(
  self : RggbChannelVector,
  obj : T,
) -> Bool {
  let value = m_rggb_channel_vector__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_rggb_channel_vector__get_component : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RggbChannelVector", b"getComponent", b"(I)F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RggbChannelVector#getComponent(int)>
pub fn RggbChannelVector::get_component(
  self : RggbChannelVector,
  color_channel : Int32,
) -> Float {
  let value = m_rggb_channel_vector__get_component.invoke_f32_i32(
    self.0,
    color_channel,
  )
  value
}

///|
let m_rggb_channel_vector__green_even : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RggbChannelVector", b"getGreenEven", b"()F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RggbChannelVector#getGreenEven()>
pub fn RggbChannelVector::green_even(self : RggbChannelVector) -> Float {
  let value = m_rggb_channel_vector__green_even.invoke_f32_0(self.0)
  value
}

///|
let m_rggb_channel_vector__green_odd : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RggbChannelVector", b"getGreenOdd", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RggbChannelVector#getGreenOdd()>
pub fn RggbChannelVector::green_odd(self : RggbChannelVector) -> Float {
  let value = m_rggb_channel_vector__green_odd.invoke_f32_0(self.0)
  value
}

///|
let m_rggb_channel_vector__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RggbChannelVector", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RggbChannelVector#hashCode()>
pub fn RggbChannelVector::hash_code(self : RggbChannelVector) -> Int32 {
  let value = m_rggb_channel_vector__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_rggb_channel_vector__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RggbChannelVector", b"<init>", b"(FFFF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RggbChannelVector#RggbChannelVector(float,%20float,%20float,%20float)>
pub fn RggbChannelVector::new(
  red : Float,
  green_even : Float,
  green_odd : Float,
  blue : Float,
) -> RggbChannelVector {
  let args = m_rggb_channel_vector__new.borrow_args(4)
  args.set_f32(0, red)
  args.set_f32(1, green_even)
  args.set_f32(2, green_odd)
  args.set_f32(3, blue)
  let made = m_rggb_channel_vector__new.invoke_new(args)
  m_rggb_channel_vector__new.release_args()
  match made {
    Some(obj) => RggbChannelVector::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RggbChannelVector::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_rggb_channel_vector__red : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RggbChannelVector", b"getRed", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RggbChannelVector#getRed()>
pub fn RggbChannelVector::red(self : RggbChannelVector) -> Float {
  let value = m_rggb_channel_vector__red.invoke_f32_0(self.0)
  value
}

///|
let m_rggb_channel_vector__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RggbChannelVector", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RggbChannelVector#toString()>
pub fn RggbChannelVector::to_string_(self : RggbChannelVector) -> String? {
  let value = m_rggb_channel_vector__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] RggbChannelVector::cast(
  obj : T,
) -> RggbChannelVector? {
  @JniRuntime.cast(obj.as_jobject())
}
