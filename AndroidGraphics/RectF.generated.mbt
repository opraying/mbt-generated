///|
/// RectF holds four float coordinates for a rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF>
/// java: android.graphics.RectF
pub struct RectF(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RectF with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RectF with fn from_jobject(obj) {
  RectF(obj)
}

///|
pub impl @JniRuntime.JavaObject for RectF with fn static_class_name() {
  Some(b"android/graphics/RectF")
}

///|
pub impl Eq for RectF with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RectF with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RectF with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RectF with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RectF with Eq::{equal, not_equal}

///|
pub extend RectF with Hash::{hash_combine, hash}

///|
pub extend RectF with Show::{output, to_string}

///|
pub impl @debug.Debug for RectF with fn to_repr(self) {
  @debug.Repr::opaque_("RectF", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend RectF with @debug.Debug::{to_repr}

///|
pub(open) trait IsRectF {
  fn as_rect_f(Self) -> RectF
}

///|
pub impl IsRectF for RectF with fn as_rect_f(self) {
  self
}

///|
pub extend RectF with IsRectF::{as_rect_f}

///|
pub impl @AndroidOs.IsParcelable for RectF with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend RectF with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for RectF with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RectF with @JavaLang.IsObject::{as_object}

///|
let f_rect_f__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/RectF", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/graphics/RectF;>;
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#CREATOR>
pub fn RectF::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_rect_f__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_rect_f__bottom : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/RectF", b"bottom", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#bottom>
pub fn RectF::get_bottom(self : RectF) -> Float {
  f_rect_f__bottom.get_f32(self.0)
}

///|
pub fn RectF::set_bottom(self : RectF, value : Float) -> Unit {
  f_rect_f__bottom.set_f32(self.0, value)
}

///|
let f_rect_f__left : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/RectF", b"left", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#left>
pub fn RectF::get_left(self : RectF) -> Float {
  f_rect_f__left.get_f32(self.0)
}

///|
pub fn RectF::set_left(self : RectF, value : Float) -> Unit {
  f_rect_f__left.set_f32(self.0, value)
}

///|
let f_rect_f__right : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/RectF", b"right", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#right>
pub fn RectF::get_right(self : RectF) -> Float {
  f_rect_f__right.get_f32(self.0)
}

///|
pub fn RectF::set_right(self : RectF, value : Float) -> Unit {
  f_rect_f__right.set_f32(self.0, value)
}

///|
let f_rect_f__top : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/RectF", b"top", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#top>
pub fn RectF::get_top(self : RectF) -> Float {
  f_rect_f__top.get_f32(self.0)
}

///|
pub fn RectF::set_top(self : RectF, value : Float) -> Unit {
  f_rect_f__top.set_f32(self.0, value)
}

///|
let m_rect_f__center_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"centerX", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#centerX()>
pub fn RectF::center_x(self : RectF) -> Float {
  let value = m_rect_f__center_x.invoke_f32_0(self.0)
  value
}

///|
let m_rect_f__center_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"centerY", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#centerY()>
pub fn RectF::center_y(self : RectF) -> Float {
  let value = m_rect_f__center_y.invoke_f32_0(self.0)
  value
}

///|
let m_rect_f__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"contains", b"(Landroid/graphics/RectF;)Z", false,
)

///|
/// Returns true iff the specified rectangle r is inside or equal to this rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#contains(android.graphics.RectF)>
pub fn[T : IsRectF] RectF::contains(self : RectF, r : T) -> Bool {
  let value = m_rect_f__contains.invoke_bool_obj(
    self.0,
    r.as_rect_f().as_jobject(),
  )
  value
}

///|
let m_rect_f__contains_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"contains", b"(FF)Z", false,
)

///|
/// Returns true if (x,y) is inside the rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#contains(float,%20float)>
pub fn RectF::contains_float_float(self : RectF, x : Float, y : Float) -> Bool {
  let args = m_rect_f__contains_float_float.borrow_args(2)
  args.set_f32(0, x)
  args.set_f32(1, y)
  let value = m_rect_f__contains_float_float.invoke_bool(self.0, args)
  m_rect_f__contains_float_float.release_args()
  value
}

///|
let m_rect_f__contains_float_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"contains", b"(FFFF)Z", false,
)

///|
/// Returns true iff the 4 specified sides of a rectangle are inside or equal to this rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#contains(float,%20float,%20float,%20float)>
pub fn RectF::contains_float_float_float_float(
  self : RectF,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
) -> Bool {
  let args = m_rect_f__contains_float_float_float_float.borrow_args(4)
  args.set_f32(0, left)
  args.set_f32(1, top)
  args.set_f32(2, right)
  args.set_f32(3, bottom)
  let value = m_rect_f__contains_float_float_float_float.invoke_bool(
    self.0,
    args,
  )
  m_rect_f__contains_float_float_float_float.release_args()
  value
}

///|
let m_rect_f__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"describeContents", b"()I", false,
)

///|
/// Parcelable interface methods
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#describeContents()>
pub fn RectF::describe_contents(self : RectF) -> Int32 {
  let value = m_rect_f__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_rect_f__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RectF::equals(self : RectF, o : T) -> Bool {
  let value = m_rect_f__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_rect_f__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#hashCode()>
pub fn RectF::hash_code(self : RectF) -> Int32 {
  let value = m_rect_f__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_rect_f__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"height", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#height()>
pub fn RectF::height(self : RectF) -> Float {
  let value = m_rect_f__height.invoke_f32_0(self.0)
  value
}

///|
let m_rect_f__inset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"inset", b"(FF)V", false,
)

///|
/// Inset the rectangle by (dx,dy).
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#inset(float,%20float)>
pub fn RectF::inset(self : RectF, dx : Float, dy : Float) -> Unit {
  m_rect_f__inset.invoke_void_f32_f32(self.0, dx, dy)
}

///|
let m_rect_f__intersect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"intersect", b"(Landroid/graphics/RectF;)Z", false,
)

///|
/// If the specified rectangle intersects this rectangle, return true and set this rectangle to that intersection, otherwise return false and do not change this rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#intersect(android.graphics.RectF)>
pub fn[T : IsRectF] RectF::intersect(self : RectF, r : T) -> Bool {
  let value = m_rect_f__intersect.invoke_bool_obj(
    self.0,
    r.as_rect_f().as_jobject(),
  )
  value
}

///|
let m_rect_f__intersect_float_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"intersect", b"(FFFF)Z", false,
)

///|
/// If the rectangle specified by left,top,right,bottom intersects this rectangle, return true and set this rectangle to that intersection, otherwise return false and do not change this
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#intersect(float,%20float,%20float,%20float)>
pub fn RectF::intersect_float_float_float_float(
  self : RectF,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
) -> Bool {
  let args = m_rect_f__intersect_float_float_float_float.borrow_args(4)
  args.set_f32(0, left)
  args.set_f32(1, top)
  args.set_f32(2, right)
  args.set_f32(3, bottom)
  let value = m_rect_f__intersect_float_float_float_float.invoke_bool(
    self.0,
    args,
  )
  m_rect_f__intersect_float_float_float_float.release_args()
  value
}

///|
let m_rect_f__intersects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"intersects", b"(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z",
  true,
)

///|
/// Returns true iff the two specified rectangles intersect.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#intersects(android.graphics.RectF,%20android.graphics.RectF)>
pub fn[T0 : IsRectF, T1 : IsRectF] RectF::intersects(a : T0, b : T1) -> Bool {
  let args = m_rect_f__intersects.borrow_args(2)
  let held0 = a.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = b.as_rect_f().as_jobject()
  args.set_obj(1, held1)
  let value = m_rect_f__intersects.invoke_static_bool(args)
  m_rect_f__intersects.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_rect_f__intersects_float_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"intersects", b"(FFFF)Z", false,
)

///|
/// Returns true if this rectangle intersects the specified rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#intersects(float,%20float,%20float,%20float)>
pub fn RectF::intersects_float_float_float_float(
  self : RectF,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
) -> Bool {
  let args = m_rect_f__intersects_float_float_float_float.borrow_args(4)
  args.set_f32(0, left)
  args.set_f32(1, top)
  args.set_f32(2, right)
  args.set_f32(3, bottom)
  let value = m_rect_f__intersects_float_float_float_float.invoke_bool(
    self.0,
    args,
  )
  m_rect_f__intersects_float_float_float_float.release_args()
  value
}

///|
let m_rect_f__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"isEmpty", b"()Z", false,
)

///|
/// Returns true if the rectangle is empty (left >= right or top >= bottom)
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#isEmpty()>
pub fn RectF::is_empty(self : RectF) -> Bool {
  let value = m_rect_f__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_rect_f__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"<init>", b"()V", false,
)

///|
/// Create a new empty RectF.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#RectF()>
pub fn RectF::new() -> RectF {
  let made = m_rect_f__new.invoke_new_0()
  match made {
    Some(obj) => RectF::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RectF::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_rect_f__new_float_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"<init>", b"(FFFF)V", false,
)

///|
/// Create a new rectangle with the specified coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#RectF(float,%20float,%20float,%20float)>
pub fn RectF::new_float_float_float_float(
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
) -> RectF {
  let args = m_rect_f__new_float_float_float_float.borrow_args(4)
  args.set_f32(0, left)
  args.set_f32(1, top)
  args.set_f32(2, right)
  args.set_f32(3, bottom)
  let made = m_rect_f__new_float_float_float_float.invoke_new(args)
  m_rect_f__new_float_float_float_float.release_args()
  match made {
    Some(obj) => RectF::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RectF::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_rect_f__new_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"<init>", b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#RectF(android.graphics.Rect)>
pub fn[T : IsRect] RectF::new_rect(r : T?) -> RectF {
  let held0 = match r {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  let made = m_rect_f__new_rect.invoke_new_obj(held0)
  match made {
    Some(obj) => RectF::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RectF::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_rect_f__new_rect_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"<init>", b"(Landroid/graphics/RectF;)V", false,
)

///|
/// Create a new rectangle, initialized with the values in the specified rectangle (which is left unmodified).
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#RectF(android.graphics.RectF)>
pub fn[T : IsRectF] RectF::new_rect_f(r : T?) -> RectF {
  let held0 = match r {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect_f().as_jobject()
  }
  let made = m_rect_f__new_rect_f.invoke_new_obj(held0)
  match made {
    Some(obj) => RectF::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RectF::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_rect_f__offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"offset", b"(FF)V", false,
)

///|
/// Offset the rectangle by adding dx to its left and right coordinates, and adding dy to its top and bottom coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#offset(float,%20float)>
pub fn RectF::offset(self : RectF, dx : Float, dy : Float) -> Unit {
  m_rect_f__offset.invoke_void_f32_f32(self.0, dx, dy)
}

///|
let m_rect_f__offset_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"offsetTo", b"(FF)V", false,
)

///|
/// Offset the rectangle to a specific (left, top) position, keeping its width and height the same.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#offsetTo(float,%20float)>
pub fn RectF::offset_to(
  self : RectF,
  new_left : Float,
  new_top : Float,
) -> Unit {
  m_rect_f__offset_to.invoke_void_f32_f32(self.0, new_left, new_top)
}

///|
let m_rect_f__read_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"readFromParcel", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Set the rectangle's coordinates from the data stored in the specified parcel.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#readFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] RectF::read_from_parcel(
  self : RectF,
  in_ : T,
) -> Unit {
  m_rect_f__read_from_parcel.invoke_void_obj(
    self.0,
    in_.as_parcel().as_jobject(),
  )
}

///|
let m_rect_f__round : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"round", b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Set the dst integer Rect by rounding this rectangle's coordinates to their nearest integer values.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#round(android.graphics.Rect)>
pub fn[T : IsRect] RectF::round(self : RectF, dst : T) -> Unit {
  m_rect_f__round.invoke_void_obj(self.0, dst.as_rect().as_jobject())
}

///|
let m_rect_f__round_out : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"roundOut", b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Set the dst integer Rect by rounding "out" this rectangle, choosing the floor of top and left, and the ceiling of right and bottom.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#roundOut(android.graphics.Rect)>
pub fn[T : IsRect] RectF::round_out(self : RectF, dst : T) -> Unit {
  m_rect_f__round_out.invoke_void_obj(self.0, dst.as_rect().as_jobject())
}

///|
let m_rect_f__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"set", b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Copy the coordinates from src into this rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#set(android.graphics.Rect)>
pub fn[T : IsRect] RectF::set(self : RectF, src : T) -> Unit {
  m_rect_f__set.invoke_void_obj(self.0, src.as_rect().as_jobject())
}

///|
let m_rect_f__set_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"setEmpty", b"()V", false,
)

///|
/// Set the rectangle to (0,0,0,0)
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#setEmpty()>
pub fn RectF::set_empty(self : RectF) -> Unit {
  m_rect_f__set_empty.invoke_void_0(self.0)
}

///|
let m_rect_f__set_float_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"set", b"(FFFF)V", false,
)

///|
/// Set the rectangle's coordinates to the specified values.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#set(float,%20float,%20float,%20float)>
pub fn RectF::set_float_float_float_float(
  self : RectF,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
) -> Unit {
  m_rect_f__set_float_float_float_float.invoke_void_f32_f32_f32_f32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
let m_rect_f__set_intersect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"setIntersect", b"(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z",
  false,
)

///|
/// If rectangles a and b intersect, return true and set this rectangle to that intersection, otherwise return false and do not change this rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#setIntersect(android.graphics.RectF,%20android.graphics.RectF)>
pub fn[T0 : IsRectF, T1 : IsRectF] RectF::set_intersect(
  self : RectF,
  a : T0,
  b : T1,
) -> Bool {
  let args = m_rect_f__set_intersect.borrow_args(2)
  let held0 = a.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = b.as_rect_f().as_jobject()
  args.set_obj(1, held1)
  let value = m_rect_f__set_intersect.invoke_bool(self.0, args)
  m_rect_f__set_intersect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_rect_f__set_rect_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"set", b"(Landroid/graphics/RectF;)V", false,
)

///|
/// Copy the coordinates from src into this rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#set(android.graphics.RectF)>
pub fn[T : IsRectF] RectF::set_rect_f(self : RectF, src : T) -> Unit {
  m_rect_f__set_rect_f.invoke_void_obj(self.0, src.as_rect_f().as_jobject())
}

///|
let m_rect_f__sort : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"sort", b"()V", false,
)

///|
/// Swap top/bottom or left/right if there are flipped (i.e.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#sort()>
pub fn RectF::sort(self : RectF) -> Unit {
  m_rect_f__sort.invoke_void_0(self.0)
}

///|
let m_rect_f__to_short_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"toShortString", b"()Ljava/lang/String;", false,
)

///|
/// Return a string representation of the rectangle in a compact form.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#toShortString()>
pub fn RectF::to_short_string(self : RectF) -> String {
  let value = m_rect_f__to_short_string.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_rect_f__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#toString()>
pub fn RectF::to_string_(self : RectF) -> String? {
  let value = m_rect_f__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_rect_f__union : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"union", b"(Landroid/graphics/RectF;)V", false,
)

///|
/// Update this Rect to enclose itself and the specified rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#union(android.graphics.RectF)>
pub fn[T : IsRectF] RectF::union(self : RectF, r : T) -> Unit {
  m_rect_f__union.invoke_void_obj(self.0, r.as_rect_f().as_jobject())
}

///|
let m_rect_f__union_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"union", b"(FF)V", false,
)

///|
/// Update this Rect to enclose itself and the [x,y] coordinate.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#union(float,%20float)>
pub fn RectF::union_float_float(self : RectF, x : Float, y : Float) -> Unit {
  m_rect_f__union_float_float.invoke_void_f32_f32(self.0, x, y)
}

///|
let m_rect_f__union_float_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"union", b"(FFFF)V", false,
)

///|
/// Update this Rect to enclose itself and the specified rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#union(float,%20float,%20float,%20float)>
pub fn RectF::union_float_float_float_float(
  self : RectF,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
) -> Unit {
  m_rect_f__union_float_float_float_float.invoke_void_f32_f32_f32_f32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
let m_rect_f__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"width", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#width()>
pub fn RectF::width(self : RectF) -> Float {
  let value = m_rect_f__width.invoke_f32_0(self.0)
  value
}

///|
let m_rect_f__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RectF", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Write this rectangle to the specified parcel.
/// Docs: <https://developer.android.com/reference/android/graphics/RectF#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] RectF::write_to_parcel(
  self : RectF,
  out : T,
  flags : Int32,
) -> Unit {
  m_rect_f__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] RectF::cast(obj : T) -> RectF? {
  @JniRuntime.cast(obj.as_jobject())
}
