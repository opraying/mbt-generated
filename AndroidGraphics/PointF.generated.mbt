///|
/// PointF holds two float coordinates
/// Docs: <https://developer.android.com/reference/android/graphics/PointF>
/// java: android.graphics.PointF
pub struct PointF(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PointF with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PointF with fn from_jobject(obj) {
  PointF(obj)
}

///|
pub impl @JniRuntime.JavaObject for PointF with fn static_class_name() {
  Some(b"android/graphics/PointF")
}

///|
pub impl Eq for PointF with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PointF with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PointF with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PointF with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PointF with Eq::{equal, not_equal}

///|
pub extend PointF with Hash::{hash_combine, hash}

///|
pub extend PointF with Show::{output, to_string}

///|
pub impl @debug.Debug for PointF with fn to_repr(self) {
  @debug.Repr::opaque_("PointF", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PointF with @debug.Debug::{to_repr}

///|
pub(open) trait IsPointF {
  fn as_point_f(Self) -> PointF
}

///|
pub impl IsPointF for PointF with fn as_point_f(self) {
  self
}

///|
pub extend PointF with IsPointF::{as_point_f}

///|
pub impl @AndroidOs.IsParcelable for PointF with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PointF with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for PointF with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PointF with @JavaLang.IsObject::{as_object}

///|
let f_point_f__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PointF", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/graphics/PointF;>;
/// Docs: <https://developer.android.com/reference/android/graphics/PointF#CREATOR>
pub fn PointF::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_point_f__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_point_f__x : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PointF", b"x", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PointF#x>
pub fn PointF::get_x(self : PointF) -> Float {
  f_point_f__x.get_f32(self.0)
}

///|
pub fn PointF::set_x(self : PointF, value : Float) -> Unit {
  f_point_f__x.set_f32(self.0, value)
}

///|
let f_point_f__y : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PointF", b"y", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PointF#y>
pub fn PointF::get_y(self : PointF) -> Float {
  f_point_f__y.get_f32(self.0)
}

///|
pub fn PointF::set_y(self : PointF, value : Float) -> Unit {
  f_point_f__y.set_f32(self.0, value)
}

///|
let m_point_f__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PointF", b"describeContents", b"()I", false,
)

///|
/// Parcelable interface methods
/// Docs: <https://developer.android.com/reference/android/graphics/PointF#describeContents()>
pub fn PointF::describe_contents(self : PointF) -> Int32 {
  let value = m_point_f__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_point_f__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PointF", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PointF#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PointF::equals(self : PointF, o : T) -> Bool {
  let value = m_point_f__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_point_f__equals_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PointF", b"equals", b"(FF)Z", false,
)

///|
/// Returns true if the point's coordinates equal (x,y)
/// Docs: <https://developer.android.com/reference/android/graphics/PointF#equals(float,%20float)>
pub fn PointF::equals_float_float(self : PointF, x : Float, y : Float) -> Bool {
  let args = m_point_f__equals_float_float.borrow_args(2)
  args.set_f32(0, x)
  args.set_f32(1, y)
  let value = m_point_f__equals_float_float.invoke_bool(self.0, args)
  m_point_f__equals_float_float.release_args()
  value
}

///|
let m_point_f__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PointF", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PointF#hashCode()>
pub fn PointF::hash_code(self : PointF) -> Int32 {
  let value = m_point_f__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_point_f__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PointF", b"length", b"()F", false,
)

///|
/// Return the euclidian distance from (0,0) to the point
/// Docs: <https://developer.android.com/reference/android/graphics/PointF#length()>
pub fn PointF::length(self : PointF) -> Float {
  let value = m_point_f__length.invoke_f32_0(self.0)
  value
}

///|
let m_point_f__length_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PointF", b"length", b"(FF)F", true,
)

///|
/// Returns the euclidian distance from (0,0) to (x,y)
/// Docs: <https://developer.android.com/reference/android/graphics/PointF#length(float,%20float)>
pub fn PointF::length_float_float(x : Float, y : Float) -> Float {
  let args = m_point_f__length_float_float.borrow_args(2)
  args.set_f32(0, x)
  args.set_f32(1, y)
  let value = m_point_f__length_float_float.invoke_static_f32(args)
  m_point_f__length_float_float.release_args()
  value
}

///|
let m_point_f__negate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PointF", b"negate", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PointF#negate()>
pub fn PointF::negate(self : PointF) -> Unit {
  m_point_f__negate.invoke_void_0(self.0)
}

///|
let m_point_f__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PointF", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PointF#PointF()>
pub fn PointF::new() -> PointF {
  let made = m_point_f__new.invoke_new_0()
  match made {
    Some(obj) => PointF::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PointF::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_point_f__new_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PointF", b"<init>", b"(FF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PointF#PointF(float,%20float)>
pub fn PointF::new_float_float(x : Float, y : Float) -> PointF {
  let args = m_point_f__new_float_float.borrow_args(2)
  args.set_f32(0, x)
  args.set_f32(1, y)
  let made = m_point_f__new_float_float.invoke_new(args)
  m_point_f__new_float_float.release_args()
  match made {
    Some(obj) => PointF::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PointF::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_point_f__new_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PointF", b"<init>", b"(Landroid/graphics/Point;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PointF#PointF(android.graphics.Point)>
pub fn[T : IsPoint] PointF::new_point(p : T) -> PointF {
  let made = m_point_f__new_point.invoke_new_obj(p.as_point().as_jobject())
  match made {
    Some(obj) => PointF::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PointF::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_point_f__new_point_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PointF", b"<init>", b"(Landroid/graphics/PointF;)V", false,
)

///|
/// Create a new PointF initialized with the values in the specified PointF (which is left unmodified).
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/PointF#PointF(android.graphics.PointF)>
pub fn[T : IsPointF] PointF::new_point_f(
  p : T,
) -> PointF raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_point_f__new_point_f.invoke_new_obj(p.as_point_f().as_jobject())
  match made {
    Some(obj) => PointF::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PointF::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn PointF::new_point_f_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_point_f__offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PointF", b"offset", b"(FF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PointF#offset(float,%20float)>
pub fn PointF::offset(self : PointF, dx : Float, dy : Float) -> Unit {
  m_point_f__offset.invoke_void_f32_f32(self.0, dx, dy)
}

///|
let m_point_f__read_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PointF", b"readFromParcel", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Set the point's coordinates from the data stored in the specified parcel.
/// Docs: <https://developer.android.com/reference/android/graphics/PointF#readFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] PointF::read_from_parcel(
  self : PointF,
  in_ : T,
) -> Unit {
  m_point_f__read_from_parcel.invoke_void_obj(
    self.0,
    in_.as_parcel().as_jobject(),
  )
}

///|
let m_point_f__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PointF", b"set", b"(Landroid/graphics/PointF;)V", false,
)

///|
/// Set the point's x and y coordinates to the coordinates of p
/// Docs: <https://developer.android.com/reference/android/graphics/PointF#set(android.graphics.PointF)>
pub fn[T : IsPointF] PointF::set(self : PointF, p : T) -> Unit {
  m_point_f__set.invoke_void_obj(self.0, p.as_point_f().as_jobject())
}

///|
let m_point_f__set_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PointF", b"set", b"(FF)V", false,
)

///|
/// Set the point's x and y coordinates
/// Docs: <https://developer.android.com/reference/android/graphics/PointF#set(float,%20float)>
pub fn PointF::set_float_float(self : PointF, x : Float, y : Float) -> Unit {
  m_point_f__set_float_float.invoke_void_f32_f32(self.0, x, y)
}

///|
let m_point_f__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PointF", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PointF#toString()>
pub fn PointF::to_string_(self : PointF) -> String? {
  let value = m_point_f__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_point_f__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PointF", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Write this point to the specified parcel.
/// Docs: <https://developer.android.com/reference/android/graphics/PointF#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PointF::write_to_parcel(
  self : PointF,
  out : T,
  flags : Int32,
) -> Unit {
  m_point_f__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PointF::cast(obj : T) -> PointF? {
  @JniRuntime.cast(obj.as_jobject())
}
