///|
/// Represents a rounded corner of the display.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/RoundedCorner>
/// java: android.view.RoundedCorner
pub struct RoundedCorner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RoundedCorner with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RoundedCorner with fn from_jobject(obj) {
  RoundedCorner(obj)
}

///|
pub impl @JniRuntime.JavaObject for RoundedCorner with fn static_class_name() {
  Some(b"android/view/RoundedCorner")
}

///|
pub impl Eq for RoundedCorner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RoundedCorner with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RoundedCorner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RoundedCorner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RoundedCorner with Eq::{equal, not_equal}

///|
pub extend RoundedCorner with Hash::{hash_combine, hash}

///|
pub extend RoundedCorner with Show::{output, to_string}

///|
pub impl @debug.Debug for RoundedCorner with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RoundedCorner",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RoundedCorner with @debug.Debug::{to_repr}

///|
pub(open) trait IsRoundedCorner {
  fn as_rounded_corner(Self) -> RoundedCorner
}

///|
pub impl IsRoundedCorner for RoundedCorner with fn as_rounded_corner(self) {
  self
}

///|
pub extend RoundedCorner with IsRoundedCorner::{as_rounded_corner}

///|
pub impl @AndroidOs.IsParcelable for RoundedCorner with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend RoundedCorner with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for RoundedCorner with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RoundedCorner with @JavaLang.IsObject::{as_object}

///|
let f_rounded_corner__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/RoundedCorner", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/RoundedCorner;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/RoundedCorner#CREATOR>
pub fn RoundedCorner::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_rounded_corner__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn RoundedCorner::creator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/RoundedCorner#POSITION_BOTTOM_LEFT>
pub const RoundedCorner_POSITION_BOTTOM_LEFT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/RoundedCorner#POSITION_BOTTOM_RIGHT>
pub const RoundedCorner_POSITION_BOTTOM_RIGHT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/RoundedCorner#POSITION_TOP_LEFT>
pub const RoundedCorner_POSITION_TOP_LEFT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/RoundedCorner#POSITION_TOP_RIGHT>
pub const RoundedCorner_POSITION_TOP_RIGHT : Int32 = 1

///|
let m_rounded_corner__center : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/RoundedCorner", b"getCenter", b"()Landroid/graphics/Point;", false,
)

///|
/// Returns the circle center of a quarter circle approximation of this `RoundedCorner`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/RoundedCorner#getCenter()>
pub fn RoundedCorner::center(
  self : RoundedCorner,
) -> @AndroidGraphics.Point raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_rounded_corner__center.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Point::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Point::from_jobject(obj)
  }
}

///|
pub fn RoundedCorner::center_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_rounded_corner__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/RoundedCorner", b"describeContents", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/RoundedCorner#describeContents()>
pub fn RoundedCorner::describe_contents(
  self : RoundedCorner,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_rounded_corner__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn RoundedCorner::describe_contents_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_rounded_corner__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/RoundedCorner", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/RoundedCorner#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RoundedCorner::equals(
  self : RoundedCorner,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_rounded_corner__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn RoundedCorner::equals_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_rounded_corner__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/RoundedCorner", b"hashCode", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/RoundedCorner#hashCode()>
pub fn RoundedCorner::hash_code(
  self : RoundedCorner,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_rounded_corner__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn RoundedCorner::hash_code_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_rounded_corner__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/RoundedCorner", b"<init>", b"(IIII)V", false,
)

///|
/// Creates a `RoundedCorner`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/RoundedCorner#RoundedCorner(int,%20int,%20int,%20int)>
pub fn RoundedCorner::new(
  position : Int32,
  radius : Int32,
  center_x : Int32,
  center_y : Int32,
) -> RoundedCorner raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_rounded_corner__new.borrow_args(4)
  args.set_i32(0, position)
  args.set_i32(1, radius)
  args.set_i32(2, center_x)
  args.set_i32(3, center_y)
  let made = m_rounded_corner__new.invoke_new(args)
  m_rounded_corner__new.release_args()
  match made {
    Some(obj) => RoundedCorner::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RoundedCorner::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn RoundedCorner::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_rounded_corner__position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/RoundedCorner", b"getPosition", b"()I", false,
)

///|
/// Get the position of this `RoundedCorner`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/RoundedCorner#getPosition()>
pub fn RoundedCorner::position(
  self : RoundedCorner,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_rounded_corner__position.invoke_i32_0(self.0)
  value
}

///|
pub fn RoundedCorner::position_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_rounded_corner__radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/RoundedCorner", b"getRadius", b"()I", false,
)

///|
/// Returns the radius of a quarter circle approximation of this `RoundedCorner`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/RoundedCorner#getRadius()>
pub fn RoundedCorner::radius(
  self : RoundedCorner,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_rounded_corner__radius.invoke_i32_0(self.0)
  value
}

///|
pub fn RoundedCorner::radius_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_rounded_corner__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/RoundedCorner", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/RoundedCorner#toString()>
pub fn RoundedCorner::to_string_(
  self : RoundedCorner,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_rounded_corner__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn RoundedCorner::to_string__available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_rounded_corner__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/RoundedCorner", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/RoundedCorner#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] RoundedCorner::write_to_parcel(
  self : RoundedCorner,
  out : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_rounded_corner__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn RoundedCorner::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] RoundedCorner::cast(
  obj : T,
) -> RoundedCorner? {
  @JniRuntime.cast(obj.as_jobject())
}
