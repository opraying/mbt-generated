///|
/// Immutable class for describing width and height dimensions in some arbitrary unit.
/// Docs: <https://developer.android.com/reference/android/util/SizeF>
/// java: android.util.SizeF
pub struct SizeF(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SizeF with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SizeF with fn from_jobject(obj) {
  SizeF(obj)
}

///|
pub impl @JniRuntime.JavaObject for SizeF with fn static_class_name() {
  Some(b"android/util/SizeF")
}

///|
pub impl Eq for SizeF with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SizeF with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SizeF with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SizeF with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SizeF with Eq::{equal, not_equal}

///|
pub extend SizeF with Hash::{hash_combine, hash}

///|
pub extend SizeF with Show::{output, to_string}

///|
pub impl @debug.Debug for SizeF with fn to_repr(self) {
  @debug.Repr::opaque_("SizeF", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SizeF with @debug.Debug::{to_repr}

///|
pub(open) trait IsSizeF {
  fn as_size_f(Self) -> SizeF
}

///|
pub impl IsSizeF for SizeF with fn as_size_f(self) {
  self
}

///|
pub extend SizeF with IsSizeF::{as_size_f}

///|
pub fn SizeF::as_parcelable(self : SizeF) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @JavaLang.IsObject for SizeF with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SizeF with @JavaLang.IsObject::{as_object}

///|
let f_size_f__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/SizeF", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/util/SizeF;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/SizeF#CREATOR>
pub fn SizeF::get_creator() -> @JniRuntime.JObject raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_size_f__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

///|
pub fn SizeF::creator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_size_f__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SizeF", b"describeContents", b"()I", false,
)

///|
/// Parcelable interface methods
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/SizeF#describeContents()>
pub fn SizeF::describe_contents(
  self : SizeF,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_size_f__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn SizeF::describe_contents_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_size_f__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SizeF", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Check if this size is equal to another size.
/// Docs: <https://developer.android.com/reference/android/util/SizeF#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SizeF::equals(self : SizeF, obj : T) -> Bool {
  let value = m_size_f__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_size_f__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SizeF", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/SizeF#hashCode()>
pub fn SizeF::hash_code(self : SizeF) -> Int32 {
  let value = m_size_f__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_size_f__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SizeF", b"getHeight", b"()F", false,
)

///|
/// Get the height of the size (as an arbitrary unit).
/// Docs: <https://developer.android.com/reference/android/util/SizeF#getHeight()>
pub fn SizeF::height(self : SizeF) -> Float {
  let value = m_size_f__height.invoke_f32_0(self.0)
  value
}

///|
let m_size_f__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SizeF", b"<init>", b"(FF)V", false,
)

///|
/// Create a new immutable SizeF instance.
/// Docs: <https://developer.android.com/reference/android/util/SizeF#SizeF(float,%20float)>
pub fn SizeF::new(width : Float, height : Float) -> SizeF {
  let args = m_size_f__new.borrow_args(2)
  args.set_f32(0, width)
  args.set_f32(1, height)
  let made = m_size_f__new.invoke_new(args)
  m_size_f__new.release_args()
  match made {
    Some(obj) => SizeF::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SizeF::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_size_f__parse_size_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SizeF", b"parseSizeF", b"(Ljava/lang/String;)Landroid/util/SizeF;",
  true,
)

///|
/// Parses the specified string as a size value.
/// Docs: <https://developer.android.com/reference/android/util/SizeF#parseSizeF(java.lang.String)>
pub fn SizeF::parse_size_f(string : String) -> SizeF? {
  let args = m_size_f__parse_size_f.borrow_args(1)
  args.set_string(0, string)
  let value = m_size_f__parse_size_f.invoke_static_obj(args)
  args.drop_locals()
  m_size_f__parse_size_f.release_args()
  match value {
    None => None
    Some(obj) => Some(SizeF::from_jobject(obj))
  }
}

///|
let m_size_f__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SizeF", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Return the size represented as a string with the format `"WxH"`
/// Docs: <https://developer.android.com/reference/android/util/SizeF#toString()>
pub fn SizeF::to_string_(self : SizeF) -> String? {
  let value = m_size_f__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_size_f__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SizeF", b"getWidth", b"()F", false,
)

///|
/// Get the width of the size (as an arbitrary unit).
/// Docs: <https://developer.android.com/reference/android/util/SizeF#getWidth()>
pub fn SizeF::width(self : SizeF) -> Float {
  let value = m_size_f__width.invoke_f32_0(self.0)
  value
}

///|
let m_size_f__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/SizeF", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Write this size to the specified parcel.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/SizeF#writeToParcel(android.os.Parcel,%20int)>
pub fn SizeF::write_to_parcel(
  self : SizeF,
  out : @JniRuntime.JObject,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_size_f__write_to_parcel.invoke_void_obj_i32(self.0, out.as_jobject(), flags)
}

///|
pub fn SizeF::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] SizeF::cast(obj : T) -> SizeF? {
  @JniRuntime.cast(obj.as_jobject())
}
