///|
/// Represents a rounded corner of the display.
/// Docs: <https://developer.android.com/reference/androidx/core/view/RoundedCornerCompat>
/// java: androidx.core.view.RoundedCornerCompat
pub struct RoundedCornerCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RoundedCornerCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RoundedCornerCompat with fn from_jobject(
  obj,
) {
  RoundedCornerCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for RoundedCornerCompat with fn static_class_name() {
  Some(b"androidx/core/view/RoundedCornerCompat")
}

///|
pub impl Eq for RoundedCornerCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RoundedCornerCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RoundedCornerCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RoundedCornerCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RoundedCornerCompat with Eq::{equal, not_equal}

///|
pub extend RoundedCornerCompat with Hash::{hash_combine, hash}

///|
pub extend RoundedCornerCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for RoundedCornerCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RoundedCornerCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RoundedCornerCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsRoundedCornerCompat {
  fn as_rounded_corner_compat(Self) -> RoundedCornerCompat
}

///|
pub impl IsRoundedCornerCompat for RoundedCornerCompat with fn as_rounded_corner_compat(
  self,
) {
  self
}

///|
pub extend RoundedCornerCompat with IsRoundedCornerCompat::{
  as_rounded_corner_compat,
}

///|
pub impl @JavaLang.IsObject for RoundedCornerCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RoundedCornerCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/RoundedCornerCompat#POSITION_BOTTOM_LEFT>
pub const RoundedCornerCompat_POSITION_BOTTOM_LEFT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/RoundedCornerCompat#POSITION_BOTTOM_RIGHT>
pub const RoundedCornerCompat_POSITION_BOTTOM_RIGHT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/RoundedCornerCompat#POSITION_TOP_LEFT>
pub const RoundedCornerCompat_POSITION_TOP_LEFT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/RoundedCornerCompat#POSITION_TOP_RIGHT>
pub const RoundedCornerCompat_POSITION_TOP_RIGHT : Int32 = 1

///|
let m_rounded_corner_compat__center : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/RoundedCornerCompat", b"getCenter", b"()Landroid/graphics/Point;",
  false,
)

///|
/// Returns the circle center of a quarter circle approximation of this `RoundedCornerCompat`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/RoundedCornerCompat#getCenter()>
pub fn RoundedCornerCompat::center(
  self : RoundedCornerCompat,
) -> @AndroidGraphics.Point {
  let value = m_rounded_corner_compat__center.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Point::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Point::from_jobject(obj)
  }
}

///|
let m_rounded_corner_compat__center_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/RoundedCornerCompat", b"getCenterX", b"()I", false,
)

///|
/// Returns the x-coordinate of the circle center of a quarter circle approximation of this `RoundedCornerCompat`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/RoundedCornerCompat#getCenterX()>
pub fn RoundedCornerCompat::center_x(self : RoundedCornerCompat) -> Int32 {
  let value = m_rounded_corner_compat__center_x.invoke_i32_0(self.0)
  value
}

///|
let m_rounded_corner_compat__center_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/RoundedCornerCompat", b"getCenterY", b"()I", false,
)

///|
/// Returns the y-coordinate of the circle center of a quarter circle approximation of this `RoundedCornerCompat`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/RoundedCornerCompat#getCenterY()>
pub fn RoundedCornerCompat::center_y(self : RoundedCornerCompat) -> Int32 {
  let value = m_rounded_corner_compat__center_y.invoke_i32_0(self.0)
  value
}

///|
let m_rounded_corner_compat__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/RoundedCornerCompat", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/RoundedCornerCompat#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RoundedCornerCompat::equals(
  self : RoundedCornerCompat,
  o : T,
) -> Bool {
  let value = m_rounded_corner_compat__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_rounded_corner_compat__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/RoundedCornerCompat", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/RoundedCornerCompat#hashCode()>
pub fn RoundedCornerCompat::hash_code(self : RoundedCornerCompat) -> Int32 {
  let value = m_rounded_corner_compat__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_rounded_corner_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/RoundedCornerCompat", b"<init>", b"(IIII)V", false,
)

///|
/// Creates a `RoundedCornerCompat`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/RoundedCornerCompat#RoundedCornerCompat(int,%20int,%20int,%20int)>
pub fn RoundedCornerCompat::new(
  position : Int32,
  radius : Int32,
  center_x : Int32,
  center_y : Int32,
) -> RoundedCornerCompat {
  let args = m_rounded_corner_compat__new.borrow_args(4)
  args.set_i32(0, position)
  args.set_i32(1, radius)
  args.set_i32(2, center_x)
  args.set_i32(3, center_y)
  let made = m_rounded_corner_compat__new.invoke_new(args)
  m_rounded_corner_compat__new.release_args()
  match made {
    Some(obj) => RoundedCornerCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RoundedCornerCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_rounded_corner_compat__position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/RoundedCornerCompat", b"getPosition", b"()I", false,
)

///|
/// Get the position of this `RoundedCornerCompat`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/RoundedCornerCompat#getPosition()>
pub fn RoundedCornerCompat::position(self : RoundedCornerCompat) -> Int32 {
  let value = m_rounded_corner_compat__position.invoke_i32_0(self.0)
  value
}

///|
let m_rounded_corner_compat__radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/RoundedCornerCompat", b"getRadius", b"()I", false,
)

///|
/// Returns the radius of a quarter circle approximation of this `RoundedCornerCompat`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/RoundedCornerCompat#getRadius()>
pub fn RoundedCornerCompat::radius(self : RoundedCornerCompat) -> Int32 {
  let value = m_rounded_corner_compat__radius.invoke_i32_0(self.0)
  value
}

///|
let m_rounded_corner_compat__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/RoundedCornerCompat", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/RoundedCornerCompat#toString()>
pub fn RoundedCornerCompat::to_string_(self : RoundedCornerCompat) -> String {
  let value = m_rounded_corner_compat__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RoundedCornerCompat::cast(
  obj : T,
) -> RoundedCornerCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
