///|
/// Rect holds four integer coordinates for a rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Rect>
/// java: android.graphics.Rect
pub struct Rect(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Rect with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Rect with fn from_jobject(obj) {
  Rect(obj)
}

///|
pub impl @JniRuntime.JavaObject for Rect with fn static_class_name() {
  Some(b"android/graphics/Rect")
}

///|
pub impl Eq for Rect with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Rect with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Rect with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Rect with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Rect with Eq::{equal, not_equal}

///|
pub extend Rect with Hash::{hash_combine, hash}

///|
pub extend Rect with Show::{output, to_string}

///|
pub impl @debug.Debug for Rect with fn to_repr(self) {
  @debug.Repr::opaque_("Rect", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Rect with @debug.Debug::{to_repr}

///|
pub(open) trait IsRect {
  fn as_rect(Self) -> Rect
}

///|
pub impl IsRect for Rect with fn as_rect(self) {
  self
}

///|
pub extend Rect with IsRect::{as_rect}

///|
pub impl @AndroidOs.IsParcelable for Rect with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Rect with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Rect with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Rect with @JavaLang.IsObject::{as_object}

///|
let f_rect__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Rect", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/graphics/Rect;>;
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#CREATOR>
pub fn Rect::get_creator() -> @AndroidOs.Parcelable_Creator[@JniRuntime.JObject] {
  match f_rect__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_rect__bottom : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Rect", b"bottom", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#bottom>
pub fn Rect::get_bottom(self : Rect) -> Int32 {
  f_rect__bottom.get_i32(self.0)
}

///|
pub fn Rect::set_bottom(self : Rect, value : Int32) -> Unit {
  f_rect__bottom.set_i32(self.0, value)
}

///|
let f_rect__left : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Rect", b"left", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#left>
pub fn Rect::get_left(self : Rect) -> Int32 {
  f_rect__left.get_i32(self.0)
}

///|
pub fn Rect::set_left(self : Rect, value : Int32) -> Unit {
  f_rect__left.set_i32(self.0, value)
}

///|
let f_rect__right : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Rect", b"right", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#right>
pub fn Rect::get_right(self : Rect) -> Int32 {
  f_rect__right.get_i32(self.0)
}

///|
pub fn Rect::set_right(self : Rect, value : Int32) -> Unit {
  f_rect__right.set_i32(self.0, value)
}

///|
let f_rect__top : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Rect", b"top", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#top>
pub fn Rect::get_top(self : Rect) -> Int32 {
  f_rect__top.get_i32(self.0)
}

///|
pub fn Rect::set_top(self : Rect, value : Int32) -> Unit {
  f_rect__top.set_i32(self.0, value)
}

///|
let m_rect__center_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"centerX", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#centerX()>
pub fn Rect::center_x(self : Rect) -> Int32 {
  let value = m_rect__center_x.invoke_i32_0(self.0)
  value
}

///|
let m_rect__center_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"centerY", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#centerY()>
pub fn Rect::center_y(self : Rect) -> Int32 {
  let value = m_rect__center_y.invoke_i32_0(self.0)
  value
}

///|
let m_rect__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"contains", b"(Landroid/graphics/Rect;)Z", false,
)

///|
/// Returns true iff the specified rectangle r is inside or equal to this rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#contains(android.graphics.Rect)>
pub fn[T : IsRect] Rect::contains(self : Rect, r : T) -> Bool {
  let value = m_rect__contains.invoke_bool_obj(self.0, r.as_rect().as_jobject())
  value
}

///|
let m_rect__contains_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"contains", b"(II)Z", false,
)

///|
/// Returns true if (x,y) is inside the rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#contains(int,%20int)>
pub fn Rect::contains_int_int(self : Rect, x : Int32, y : Int32) -> Bool {
  let args = m_rect__contains_int_int.borrow_args(2)
  args.set_i32(0, x)
  args.set_i32(1, y)
  let value = m_rect__contains_int_int.invoke_bool(self.0, args)
  m_rect__contains_int_int.release_args()
  value
}

///|
let m_rect__contains_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"contains", b"(IIII)Z", false,
)

///|
/// Returns true iff the 4 specified sides of a rectangle are inside or equal to this rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#contains(int,%20int,%20int,%20int)>
pub fn Rect::contains_int_int_int_int(
  self : Rect,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Bool {
  let args = m_rect__contains_int_int_int_int.borrow_args(4)
  args.set_i32(0, left)
  args.set_i32(1, top)
  args.set_i32(2, right)
  args.set_i32(3, bottom)
  let value = m_rect__contains_int_int_int_int.invoke_bool(self.0, args)
  m_rect__contains_int_int_int_int.release_args()
  value
}

///|
let m_rect__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"describeContents", b"()I", false,
)

///|
/// Parcelable interface methods
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#describeContents()>
pub fn Rect::describe_contents(self : Rect) -> Int32 {
  let value = m_rect__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_rect__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Rect::equals(self : Rect, o : T) -> Bool {
  let value = m_rect__equals.invoke_bool_obj(self.0, o.as_object().as_jobject())
  value
}

///|
let m_rect__exact_center_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"exactCenterX", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#exactCenterX()>
pub fn Rect::exact_center_x(self : Rect) -> Float {
  let value = m_rect__exact_center_x.invoke_f32_0(self.0)
  value
}

///|
let m_rect__exact_center_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"exactCenterY", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#exactCenterY()>
pub fn Rect::exact_center_y(self : Rect) -> Float {
  let value = m_rect__exact_center_y.invoke_f32_0(self.0)
  value
}

///|
let m_rect__flatten_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"flattenToString", b"()Ljava/lang/String;", false,
)

///|
/// Return a string representation of the rectangle in a well-defined format.
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#flattenToString()>
pub fn Rect::flatten_to_string(self : Rect) -> String {
  let value = m_rect__flatten_to_string.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_rect__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#hashCode()>
pub fn Rect::hash_code(self : Rect) -> Int32 {
  let value = m_rect__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_rect__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"height", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#height()>
pub fn Rect::height(self : Rect) -> Int32 {
  let value = m_rect__height.invoke_i32_0(self.0)
  value
}

///|
let m_rect__inset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"inset", b"(II)V", false,
)

///|
/// Inset the rectangle by (dx,dy).
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#inset(int,%20int)>
pub fn Rect::inset(self : Rect, dx : Int32, dy : Int32) -> Unit {
  m_rect__inset.invoke_void_i32_i32(self.0, dx, dy)
}

///|
let m_rect__inset_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"inset", b"(Landroid/graphics/Insets;)V", false,
)

///|
/// Insets the rectangle on all sides specified by the dimensions of `insets`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#inset(android.graphics.Insets)>
pub fn[T : IsInsets] Rect::inset_insets(
  self : Rect,
  insets : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_rect__inset_insets.invoke_void_obj(self.0, insets.as_insets().as_jobject())
}

///|
pub fn Rect::inset_insets_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_rect__inset_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"inset", b"(IIII)V", false,
)

///|
/// Insets the rectangle on all sides specified by the insets.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#inset(int,%20int,%20int,%20int)>
pub fn Rect::inset_int_int(
  self : Rect,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_rect__inset_int_int.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
pub fn Rect::inset_int_int_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_rect__intersect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"intersect", b"(Landroid/graphics/Rect;)Z", false,
)

///|
/// If the specified rectangle intersects this rectangle, return true and set this rectangle to that intersection, otherwise return false and do not change this rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#intersect(android.graphics.Rect)>
pub fn[T : IsRect] Rect::intersect(self : Rect, r : T) -> Bool {
  let value = m_rect__intersect.invoke_bool_obj(
    self.0,
    r.as_rect().as_jobject(),
  )
  value
}

///|
let m_rect__intersect_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"intersect", b"(IIII)Z", false,
)

///|
/// If the rectangle specified by left,top,right,bottom intersects this rectangle, return true and set this rectangle to that intersection, otherwise return false and do not change this
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#intersect(int,%20int,%20int,%20int)>
pub fn Rect::intersect_int_int_int_int(
  self : Rect,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Bool {
  let args = m_rect__intersect_int_int_int_int.borrow_args(4)
  args.set_i32(0, left)
  args.set_i32(1, top)
  args.set_i32(2, right)
  args.set_i32(3, bottom)
  let value = m_rect__intersect_int_int_int_int.invoke_bool(self.0, args)
  m_rect__intersect_int_int_int_int.release_args()
  value
}

///|
let m_rect__intersects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"intersects", b"(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z",
  true,
)

///|
/// Returns true iff the two specified rectangles intersect.
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#intersects(android.graphics.Rect,%20android.graphics.Rect)>
pub fn[T0 : IsRect, T1 : IsRect] Rect::intersects(a : T0, b : T1) -> Bool {
  let args = m_rect__intersects.borrow_args(2)
  let held0 = a.as_rect().as_jobject()
  args.set_obj(0, held0)
  let held1 = b.as_rect().as_jobject()
  args.set_obj(1, held1)
  let value = m_rect__intersects.invoke_static_bool(args)
  m_rect__intersects.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_rect__intersects_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"intersects", b"(IIII)Z", false,
)

///|
/// Returns true if this rectangle intersects the specified rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#intersects(int,%20int,%20int,%20int)>
pub fn Rect::intersects_int_int_int_int(
  self : Rect,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Bool {
  let args = m_rect__intersects_int_int_int_int.borrow_args(4)
  args.set_i32(0, left)
  args.set_i32(1, top)
  args.set_i32(2, right)
  args.set_i32(3, bottom)
  let value = m_rect__intersects_int_int_int_int.invoke_bool(self.0, args)
  m_rect__intersects_int_int_int_int.release_args()
  value
}

///|
let m_rect__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"isEmpty", b"()Z", false,
)

///|
/// Returns true if the rectangle is empty (left >= right or top >= bottom)
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#isEmpty()>
pub fn Rect::is_empty(self : Rect) -> Bool {
  let value = m_rect__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_rect__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"<init>", b"()V", false,
)

///|
/// Create a new empty Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#Rect()>
pub fn Rect::new() -> Rect {
  let made = m_rect__new.invoke_new_0()
  match made {
    Some(obj) => Rect::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Rect::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_rect__new_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"<init>", b"(IIII)V", false,
)

///|
/// Create a new rectangle with the specified coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#Rect(int,%20int,%20int,%20int)>
pub fn Rect::new_int_int_int_int(
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Rect {
  let args = m_rect__new_int_int_int_int.borrow_args(4)
  args.set_i32(0, left)
  args.set_i32(1, top)
  args.set_i32(2, right)
  args.set_i32(3, bottom)
  let made = m_rect__new_int_int_int_int.invoke_new(args)
  m_rect__new_int_int_int_int.release_args()
  match made {
    Some(obj) => Rect::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Rect::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_rect__new_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"<init>", b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Create a new rectangle, initialized with the values in the specified rectangle (which is left unmodified).
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#Rect(android.graphics.Rect)>
pub fn[T : IsRect] Rect::new_rect(r : T?) -> Rect {
  let held0 = match r {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  let made = m_rect__new_rect.invoke_new_obj(held0)
  match made {
    Some(obj) => Rect::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Rect::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_rect__offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"offset", b"(II)V", false,
)

///|
/// Offset the rectangle by adding dx to its left and right coordinates, and adding dy to its top and bottom coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#offset(int,%20int)>
pub fn Rect::offset(self : Rect, dx : Int32, dy : Int32) -> Unit {
  m_rect__offset.invoke_void_i32_i32(self.0, dx, dy)
}

///|
let m_rect__offset_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"offsetTo", b"(II)V", false,
)

///|
/// Offset the rectangle to a specific (left, top) position, keeping its width and height the same.
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#offsetTo(int,%20int)>
pub fn Rect::offset_to(self : Rect, new_left : Int32, new_top : Int32) -> Unit {
  m_rect__offset_to.invoke_void_i32_i32(self.0, new_left, new_top)
}

///|
let m_rect__read_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"readFromParcel", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Set the rectangle's coordinates from the data stored in the specified parcel.
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#readFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] Rect::read_from_parcel(
  self : Rect,
  in_ : T,
) -> Unit {
  m_rect__read_from_parcel.invoke_void_obj(self.0, in_.as_parcel().as_jobject())
}

///|
let m_rect__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"set", b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Copy the coordinates from src into this rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#set(android.graphics.Rect)>
pub fn[T : IsRect] Rect::set(self : Rect, src : T) -> Unit {
  m_rect__set.invoke_void_obj(self.0, src.as_rect().as_jobject())
}

///|
let m_rect__set_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"setEmpty", b"()V", false,
)

///|
/// Set the rectangle to (0,0,0,0)
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#setEmpty()>
pub fn Rect::set_empty(self : Rect) -> Unit {
  m_rect__set_empty.invoke_void_0(self.0)
}

///|
let m_rect__set_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"set", b"(IIII)V", false,
)

///|
/// Set the rectangle's coordinates to the specified values.
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#set(int,%20int,%20int,%20int)>
pub fn Rect::set_int_int_int_int(
  self : Rect,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  m_rect__set_int_int_int_int.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
let m_rect__set_intersect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"setIntersect", b"(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z",
  false,
)

///|
/// If rectangles a and b intersect, return true and set this rectangle to that intersection, otherwise return false and do not change this rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#setIntersect(android.graphics.Rect,%20android.graphics.Rect)>
pub fn[T0 : IsRect, T1 : IsRect] Rect::set_intersect(
  self : Rect,
  a : T0,
  b : T1,
) -> Bool {
  let args = m_rect__set_intersect.borrow_args(2)
  let held0 = a.as_rect().as_jobject()
  args.set_obj(0, held0)
  let held1 = b.as_rect().as_jobject()
  args.set_obj(1, held1)
  let value = m_rect__set_intersect.invoke_bool(self.0, args)
  m_rect__set_intersect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_rect__sort : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"sort", b"()V", false,
)

///|
/// Swap top/bottom or left/right if there are flipped (i.e.
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#sort()>
pub fn Rect::sort(self : Rect) -> Unit {
  m_rect__sort.invoke_void_0(self.0)
}

///|
let m_rect__to_short_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"toShortString", b"()Ljava/lang/String;", false,
)

///|
/// Return a string representation of the rectangle in a compact form.
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#toShortString()>
pub fn Rect::to_short_string(self : Rect) -> String {
  let value = m_rect__to_short_string.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_rect__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#toString()>
pub fn Rect::to_string_(self : Rect) -> String? {
  let value = m_rect__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_rect__unflatten_from_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"unflattenFromString", b"(Ljava/lang/String;)Landroid/graphics/Rect;",
  true,
)

///|
/// Returns a Rect from a string of the form returned by `#flattenToString`, or null if the string is not of that form.
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#unflattenFromString(java.lang.String)>
pub fn Rect::unflatten_from_string(str : String?) -> Rect? {
  let args = m_rect__unflatten_from_string.borrow_args(1)
  args.set_string_opt(0, str)
  let value = m_rect__unflatten_from_string.invoke_static_obj(args)
  args.drop_locals()
  m_rect__unflatten_from_string.release_args()
  match value {
    None => None
    Some(obj) => Some(Rect::from_jobject(obj))
  }
}

///|
let m_rect__union : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"union", b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Update this Rect to enclose itself and the specified rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#union(android.graphics.Rect)>
pub fn[T : IsRect] Rect::union(self : Rect, r : T) -> Unit {
  m_rect__union.invoke_void_obj(self.0, r.as_rect().as_jobject())
}

///|
let m_rect__union_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"union", b"(II)V", false,
)

///|
/// Update this Rect to enclose itself and the [x,y] coordinate.
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#union(int,%20int)>
pub fn Rect::union_int_int(self : Rect, x : Int32, y : Int32) -> Unit {
  m_rect__union_int_int.invoke_void_i32_i32(self.0, x, y)
}

///|
let m_rect__union_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"union", b"(IIII)V", false,
)

///|
/// Update this Rect to enclose itself and the specified rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#union(int,%20int,%20int,%20int)>
pub fn Rect::union_int_int_int_int(
  self : Rect,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  m_rect__union_int_int_int_int.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
let m_rect__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"width", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#width()>
pub fn Rect::width(self : Rect) -> Int32 {
  let value = m_rect__width.invoke_i32_0(self.0)
  value
}

///|
let m_rect__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Rect", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Write this rectangle to the specified parcel.
/// Docs: <https://developer.android.com/reference/android/graphics/Rect#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Rect::write_to_parcel(
  self : Rect,
  out : T,
  flags : Int32,
) -> Unit {
  m_rect__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Rect::cast(obj : T) -> Rect? {
  @JniRuntime.cast(obj.as_jobject())
}
