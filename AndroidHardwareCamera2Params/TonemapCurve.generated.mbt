///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/TonemapCurve>
/// java: android.hardware.camera2.params.TonemapCurve
pub struct TonemapCurve(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TonemapCurve with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TonemapCurve with fn from_jobject(obj) {
  TonemapCurve(obj)
}

///|
pub impl @JniRuntime.JavaObject for TonemapCurve with fn static_class_name() {
  Some(b"android/hardware/camera2/params/TonemapCurve")
}

///|
pub impl Eq for TonemapCurve with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TonemapCurve with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TonemapCurve with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TonemapCurve with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TonemapCurve with Eq::{equal, not_equal}

///|
pub extend TonemapCurve with Hash::{hash_combine, hash}

///|
pub extend TonemapCurve with Show::{output, to_string}

///|
pub impl @debug.Debug for TonemapCurve with fn to_repr(self) {
  @debug.Repr::opaque_("TonemapCurve", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TonemapCurve with @debug.Debug::{to_repr}

///|
pub(open) trait IsTonemapCurve {
  fn as_tonemap_curve(Self) -> TonemapCurve
}

///|
pub impl IsTonemapCurve for TonemapCurve with fn as_tonemap_curve(self) {
  self
}

///|
pub extend TonemapCurve with IsTonemapCurve::{as_tonemap_curve}

///|
pub impl @JavaLang.IsObject for TonemapCurve with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TonemapCurve with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/TonemapCurve#CHANNEL_BLUE>
pub const TonemapCurve_CHANNEL_BLUE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/TonemapCurve#CHANNEL_GREEN>
pub const TonemapCurve_CHANNEL_GREEN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/TonemapCurve#CHANNEL_RED>
pub const TonemapCurve_CHANNEL_RED : Int32 = 0

///|
let f_tonemap_curve__level_black : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/params/TonemapCurve", b"LEVEL_BLACK", b"F", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/TonemapCurve#LEVEL_BLACK>
pub fn TonemapCurve::get_level_black() -> Float {
  f_tonemap_curve__level_black.get_static_f32()
}

///|
let f_tonemap_curve__level_white : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/params/TonemapCurve", b"LEVEL_WHITE", b"F", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/TonemapCurve#LEVEL_WHITE>
pub fn TonemapCurve::get_level_white() -> Float {
  f_tonemap_curve__level_white.get_static_f32()
}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/TonemapCurve#POINT_SIZE>
pub const TonemapCurve_POINT_SIZE : Int32 = 2

///|
let m_tonemap_curve__copy_color_curve : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/TonemapCurve", b"copyColorCurve", b"(I[FI)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/TonemapCurve#copyColorCurve(int,%20float[],%20int)>
pub fn TonemapCurve::copy_color_curve(
  self : TonemapCurve,
  color_channel : Int32,
  destination : @JniRuntime.JFloatArray,
  offset : Int32,
) -> Unit {
  let args = m_tonemap_curve__copy_color_curve.borrow_args(3)
  args.set_i32(0, color_channel)
  let held1 = destination.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  m_tonemap_curve__copy_color_curve.invoke_void(self.0, args)
  m_tonemap_curve__copy_color_curve.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_tonemap_curve__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/TonemapCurve", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/TonemapCurve#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TonemapCurve::equals(
  self : TonemapCurve,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_tonemap_curve__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_tonemap_curve__get_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/TonemapCurve", b"getPoint", b"(II)Landroid/graphics/PointF;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/TonemapCurve#getPoint(int,%20int)>
pub fn TonemapCurve::get_point(
  self : TonemapCurve,
  color_channel : Int32,
  index : Int32,
) -> @AndroidGraphics.PointF? {
  let value = m_tonemap_curve__get_point.invoke_obj_i32_i32(
    self.0,
    color_channel,
    index,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PointF::from_jobject(obj))
  }
}

///|
let m_tonemap_curve__get_point_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/TonemapCurve", b"getPointCount", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/TonemapCurve#getPointCount(int)>
pub fn TonemapCurve::get_point_count(
  self : TonemapCurve,
  color_channel : Int32,
) -> Int32 {
  let value = m_tonemap_curve__get_point_count.invoke_i32_i32(
    self.0,
    color_channel,
  )
  value
}

///|
let m_tonemap_curve__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/TonemapCurve", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/TonemapCurve#hashCode()>
pub fn TonemapCurve::hash_code(self : TonemapCurve) -> Int32 {
  let value = m_tonemap_curve__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_tonemap_curve__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/TonemapCurve", b"<init>", b"([F[F[F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/TonemapCurve#TonemapCurve(float[],%20float[],%20float[])>
pub fn TonemapCurve::new(
  red : @JniRuntime.JFloatArray,
  green : @JniRuntime.JFloatArray,
  blue : @JniRuntime.JFloatArray,
) -> TonemapCurve {
  let args = m_tonemap_curve__new.borrow_args(3)
  let held0 = red.as_jobject()
  args.set_obj(0, held0)
  let held1 = green.as_jobject()
  args.set_obj(1, held1)
  let held2 = blue.as_jobject()
  args.set_obj(2, held2)
  let made = m_tonemap_curve__new.invoke_new(args)
  m_tonemap_curve__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => TonemapCurve::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TonemapCurve::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tonemap_curve__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/TonemapCurve", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/TonemapCurve#toString()>
pub fn TonemapCurve::to_string_(self : TonemapCurve) -> String? {
  let value = m_tonemap_curve__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TonemapCurve::cast(obj : T) -> TonemapCurve? {
  @JniRuntime.cast(obj.as_jobject())
}
