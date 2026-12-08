///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MeteringRectangle>
/// java: android.hardware.camera2.params.MeteringRectangle
pub struct MeteringRectangle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MeteringRectangle with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MeteringRectangle with fn from_jobject(obj) {
  MeteringRectangle(obj)
}

///|
pub impl @JniRuntime.JavaObject for MeteringRectangle with fn static_class_name() {
  Some(b"android/hardware/camera2/params/MeteringRectangle")
}

///|
pub impl Eq for MeteringRectangle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MeteringRectangle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MeteringRectangle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MeteringRectangle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MeteringRectangle with Eq::{equal, not_equal}

///|
pub extend MeteringRectangle with Hash::{hash_combine, hash}

///|
pub extend MeteringRectangle with Show::{output, to_string}

///|
pub impl @debug.Debug for MeteringRectangle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MeteringRectangle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MeteringRectangle with @debug.Debug::{to_repr}

///|
pub(open) trait IsMeteringRectangle {
  fn as_metering_rectangle(Self) -> MeteringRectangle
}

///|
pub impl IsMeteringRectangle for MeteringRectangle with fn as_metering_rectangle(
  self,
) {
  self
}

///|
pub extend MeteringRectangle with IsMeteringRectangle::{as_metering_rectangle}

///|
pub impl @JavaLang.IsObject for MeteringRectangle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MeteringRectangle with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MeteringRectangle#METERING_WEIGHT_DONT_CARE>
pub const MeteringRectangle_METERING_WEIGHT_DONT_CARE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MeteringRectangle#METERING_WEIGHT_MAX>
pub const MeteringRectangle_METERING_WEIGHT_MAX : Int32 = 1000

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MeteringRectangle#METERING_WEIGHT_MIN>
pub const MeteringRectangle_METERING_WEIGHT_MIN : Int32 = 0

///|
let m_metering_rectangle__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MeteringRectangle", b"equals", b"(Landroid/hardware/camera2/params/MeteringRectangle;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MeteringRectangle#equals(android.hardware.camera2.params.MeteringRectangle)>
pub fn[T : IsMeteringRectangle] MeteringRectangle::equals(
  self : MeteringRectangle,
  other : T,
) -> Bool {
  let value = m_metering_rectangle__equals.invoke_bool_obj(
    self.0,
    other.as_metering_rectangle().as_jobject(),
  )
  value
}

///|
let m_metering_rectangle__equals_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MeteringRectangle", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MeteringRectangle#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MeteringRectangle::equals_object(
  self : MeteringRectangle,
  other : T,
) -> Bool {
  let value = m_metering_rectangle__equals_object.invoke_bool_obj(
    self.0,
    other.as_object().as_jobject(),
  )
  value
}

///|
let m_metering_rectangle__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MeteringRectangle", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MeteringRectangle#hashCode()>
pub fn MeteringRectangle::hash_code(self : MeteringRectangle) -> Int32 {
  let value = m_metering_rectangle__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_metering_rectangle__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MeteringRectangle", b"getHeight", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MeteringRectangle#getHeight()>
pub fn MeteringRectangle::height(self : MeteringRectangle) -> Int32 {
  let value = m_metering_rectangle__height.invoke_i32_0(self.0)
  value
}

///|
let m_metering_rectangle__metering_weight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MeteringRectangle", b"getMeteringWeight", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MeteringRectangle#getMeteringWeight()>
pub fn MeteringRectangle::metering_weight(self : MeteringRectangle) -> Int32 {
  let value = m_metering_rectangle__metering_weight.invoke_i32_0(self.0)
  value
}

///|
let m_metering_rectangle__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MeteringRectangle", b"<init>", b"(Landroid/graphics/Rect;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MeteringRectangle#MeteringRectangle(android.graphics.Rect,%20int)>
pub fn[T : @AndroidGraphics.IsRect] MeteringRectangle::new(
  rect : T,
  metering_weight : Int32,
) -> MeteringRectangle {
  let args = m_metering_rectangle__new.borrow_args(2)
  let held0 = rect.as_rect().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, metering_weight)
  let made = m_metering_rectangle__new.invoke_new(args)
  m_metering_rectangle__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => MeteringRectangle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MeteringRectangle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_metering_rectangle__new_int_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MeteringRectangle", b"<init>", b"(IIIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MeteringRectangle#MeteringRectangle(int,%20int,%20int,%20int,%20int)>
pub fn MeteringRectangle::new_int_int_int_int_int(
  x : Int32,
  y : Int32,
  width : Int32,
  height : Int32,
  metering_weight : Int32,
) -> MeteringRectangle {
  let args = m_metering_rectangle__new_int_int_int_int_int.borrow_args(5)
  args.set_i32(0, x)
  args.set_i32(1, y)
  args.set_i32(2, width)
  args.set_i32(3, height)
  args.set_i32(4, metering_weight)
  let made = m_metering_rectangle__new_int_int_int_int_int.invoke_new(args)
  m_metering_rectangle__new_int_int_int_int_int.release_args()
  match made {
    Some(obj) => MeteringRectangle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MeteringRectangle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_metering_rectangle__new_point_size_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MeteringRectangle", b"<init>", b"(Landroid/graphics/Point;Landroid/util/Size;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MeteringRectangle#MeteringRectangle(android.graphics.Point,%20android.util.Size,%20int)>
pub fn[T0 : @AndroidGraphics.IsPoint, T1 : @AndroidUtil.IsSize] MeteringRectangle::new_point_size_int(
  xy : T0,
  dimensions : T1,
  metering_weight : Int32,
) -> MeteringRectangle {
  let args = m_metering_rectangle__new_point_size_int.borrow_args(3)
  let held0 = xy.as_point().as_jobject()
  args.set_obj(0, held0)
  let held1 = dimensions.as_size().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, metering_weight)
  let made = m_metering_rectangle__new_point_size_int.invoke_new(args)
  m_metering_rectangle__new_point_size_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => MeteringRectangle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MeteringRectangle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_metering_rectangle__rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MeteringRectangle", b"getRect", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MeteringRectangle#getRect()>
pub fn MeteringRectangle::rect(
  self : MeteringRectangle,
) -> @AndroidGraphics.Rect? {
  let value = m_metering_rectangle__rect.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
  }
}

///|
let m_metering_rectangle__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MeteringRectangle", b"getSize", b"()Landroid/util/Size;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MeteringRectangle#getSize()>
pub fn MeteringRectangle::size(self : MeteringRectangle) -> @AndroidUtil.Size? {
  let value = m_metering_rectangle__size.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Size::from_jobject(obj))
  }
}

///|
let m_metering_rectangle__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MeteringRectangle", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MeteringRectangle#toString()>
pub fn MeteringRectangle::to_string_(self : MeteringRectangle) -> String? {
  let value = m_metering_rectangle__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_metering_rectangle__upper_left_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MeteringRectangle", b"getUpperLeftPoint", b"()Landroid/graphics/Point;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MeteringRectangle#getUpperLeftPoint()>
pub fn MeteringRectangle::upper_left_point(
  self : MeteringRectangle,
) -> @AndroidGraphics.Point? {
  let value = m_metering_rectangle__upper_left_point.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Point::from_jobject(obj))
  }
}

///|
let m_metering_rectangle__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MeteringRectangle", b"getWidth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MeteringRectangle#getWidth()>
pub fn MeteringRectangle::width(self : MeteringRectangle) -> Int32 {
  let value = m_metering_rectangle__width.invoke_i32_0(self.0)
  value
}

///|
let m_metering_rectangle__x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MeteringRectangle", b"getX", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MeteringRectangle#getX()>
pub fn MeteringRectangle::x(self : MeteringRectangle) -> Int32 {
  let value = m_metering_rectangle__x.invoke_i32_0(self.0)
  value
}

///|
let m_metering_rectangle__y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MeteringRectangle", b"getY", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MeteringRectangle#getY()>
pub fn MeteringRectangle::y(self : MeteringRectangle) -> Int32 {
  let value = m_metering_rectangle__y.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MeteringRectangle::cast(
  obj : T,
) -> MeteringRectangle? {
  @JniRuntime.cast(obj.as_jobject())
}
