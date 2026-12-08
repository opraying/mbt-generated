///|
/// Point holds two integer coordinates
/// Docs: <https://developer.android.com/reference/android/graphics/Point>
/// java: android.graphics.Point
pub struct Point(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Point with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Point with fn from_jobject(obj) {
  Point(obj)
}

///|
pub impl @JniRuntime.JavaObject for Point with fn static_class_name() {
  Some(b"android/graphics/Point")
}

///|
pub impl Eq for Point with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Point with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Point with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Point with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Point with Eq::{equal, not_equal}

///|
pub extend Point with Hash::{hash_combine, hash}

///|
pub extend Point with Show::{output, to_string}

///|
pub impl @debug.Debug for Point with fn to_repr(self) {
  @debug.Repr::opaque_("Point", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Point with @debug.Debug::{to_repr}

///|
pub(open) trait IsPoint {
  fn as_point(Self) -> Point
}

///|
pub impl IsPoint for Point with fn as_point(self) {
  self
}

///|
pub extend Point with IsPoint::{as_point}

///|
pub impl @AndroidOs.IsParcelable for Point with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Point with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Point with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Point with @JavaLang.IsObject::{as_object}

///|
let f_point__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Point", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/graphics/Point;>;
/// Docs: <https://developer.android.com/reference/android/graphics/Point#CREATOR>
pub fn Point::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_point__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_point__x : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Point", b"x", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Point#x>
pub fn Point::get_x(self : Point) -> Int32 {
  f_point__x.get_i32(self.0)
}

///|
pub fn Point::set_x(self : Point, value : Int32) -> Unit {
  f_point__x.set_i32(self.0, value)
}

///|
let f_point__y : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Point", b"y", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Point#y>
pub fn Point::get_y(self : Point) -> Int32 {
  f_point__y.get_i32(self.0)
}

///|
pub fn Point::set_y(self : Point, value : Int32) -> Unit {
  f_point__y.set_i32(self.0, value)
}

///|
let m_point__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Point", b"describeContents", b"()I", false,
)

///|
/// Parcelable interface methods
/// Docs: <https://developer.android.com/reference/android/graphics/Point#describeContents()>
pub fn Point::describe_contents(self : Point) -> Int32 {
  let value = m_point__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_point__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Point", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Point#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Point::equals(self : Point, o : T) -> Bool {
  let value = m_point__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_point__equals_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Point", b"equals", b"(II)Z", false,
)

///|
/// Returns true if the point's coordinates equal (x,y)
/// Docs: <https://developer.android.com/reference/android/graphics/Point#equals(int,%20int)>
pub fn Point::equals_int_int(self : Point, x : Int32, y : Int32) -> Bool {
  let args = m_point__equals_int_int.borrow_args(2)
  args.set_i32(0, x)
  args.set_i32(1, y)
  let value = m_point__equals_int_int.invoke_bool(self.0, args)
  m_point__equals_int_int.release_args()
  value
}

///|
let m_point__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Point", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Point#hashCode()>
pub fn Point::hash_code(self : Point) -> Int32 {
  let value = m_point__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_point__negate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Point", b"negate", b"()V", false,
)

///|
/// Negate the point's coordinates
/// Docs: <https://developer.android.com/reference/android/graphics/Point#negate()>
pub fn Point::negate(self : Point) -> Unit {
  m_point__negate.invoke_void_0(self.0)
}

///|
let m_point__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Point", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Point#Point()>
pub fn Point::new() -> Point {
  let made = m_point__new.invoke_new_0()
  match made {
    Some(obj) => Point::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Point::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_point__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Point", b"<init>", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Point#Point(int,%20int)>
pub fn Point::new_int_int(x : Int32, y : Int32) -> Point {
  let args = m_point__new_int_int.borrow_args(2)
  args.set_i32(0, x)
  args.set_i32(1, y)
  let made = m_point__new_int_int.invoke_new(args)
  m_point__new_int_int.release_args()
  match made {
    Some(obj) => Point::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Point::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_point__new_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Point", b"<init>", b"(Landroid/graphics/Point;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Point#Point(android.graphics.Point)>
pub fn[T : IsPoint] Point::new_point(src : T) -> Point {
  let made = m_point__new_point.invoke_new_obj(src.as_point().as_jobject())
  match made {
    Some(obj) => Point::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Point::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_point__offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Point", b"offset", b"(II)V", false,
)

///|
/// Offset the point's coordinates by dx, dy
/// Docs: <https://developer.android.com/reference/android/graphics/Point#offset(int,%20int)>
pub fn Point::offset(self : Point, dx : Int32, dy : Int32) -> Unit {
  m_point__offset.invoke_void_i32_i32(self.0, dx, dy)
}

///|
let m_point__read_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Point", b"readFromParcel", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Set the point's coordinates from the data stored in the specified parcel.
/// Docs: <https://developer.android.com/reference/android/graphics/Point#readFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] Point::read_from_parcel(
  self : Point,
  in_ : T,
) -> Unit {
  m_point__read_from_parcel.invoke_void_obj(
    self.0,
    in_.as_parcel().as_jobject(),
  )
}

///|
let m_point__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Point", b"set", b"(II)V", false,
)

///|
/// Set the point's x and y coordinates
/// Docs: <https://developer.android.com/reference/android/graphics/Point#set(int,%20int)>
pub fn Point::set(self : Point, x : Int32, y : Int32) -> Unit {
  m_point__set.invoke_void_i32_i32(self.0, x, y)
}

///|
let m_point__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Point", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Point#toString()>
pub fn Point::to_string_(self : Point) -> String? {
  let value = m_point__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_point__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Point", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Write this point to the specified parcel.
/// Docs: <https://developer.android.com/reference/android/graphics/Point#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Point::write_to_parcel(
  self : Point,
  out : T,
  flags : Int32,
) -> Unit {
  m_point__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Point::cast(obj : T) -> Point? {
  @JniRuntime.cast(obj.as_jobject())
}
