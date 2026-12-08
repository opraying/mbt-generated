///|
/// A class representing the shape of a display.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayShape>
/// java: android.view.DisplayShape
pub struct DisplayShape(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayShape with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayShape with fn from_jobject(obj) {
  DisplayShape(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayShape with fn static_class_name() {
  Some(b"android/view/DisplayShape")
}

///|
pub impl Eq for DisplayShape with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayShape with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayShape with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayShape with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayShape with Eq::{equal, not_equal}

///|
pub extend DisplayShape with Hash::{hash_combine, hash}

///|
pub extend DisplayShape with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayShape with fn to_repr(self) {
  @debug.Repr::opaque_("DisplayShape", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DisplayShape with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayShape {
  fn as_display_shape(Self) -> DisplayShape
}

///|
pub impl IsDisplayShape for DisplayShape with fn as_display_shape(self) {
  self
}

///|
pub extend DisplayShape with IsDisplayShape::{as_display_shape}

///|
pub impl @AndroidOs.IsParcelable for DisplayShape with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend DisplayShape with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for DisplayShape with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DisplayShape with @JavaLang.IsObject::{as_object}

///|
let f_display_shape__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/DisplayShape", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/DisplayShape;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayShape#CREATOR>
pub fn DisplayShape::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_display_shape__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn DisplayShape::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_display_shape__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayShape", b"describeContents", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayShape#describeContents()>
pub fn DisplayShape::describe_contents(
  self : DisplayShape,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_display_shape__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn DisplayShape::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_display_shape__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayShape", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayShape#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DisplayShape::equals(
  self : DisplayShape,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_display_shape__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn DisplayShape::equals_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_display_shape__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayShape", b"hashCode", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayShape#hashCode()>
pub fn DisplayShape::hash_code(
  self : DisplayShape,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_display_shape__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn DisplayShape::hash_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_display_shape__path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayShape", b"getPath", b"()Landroid/graphics/Path;", false,
)

///|
/// Returns a `Path` of the display shape.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayShape#getPath()>
pub fn DisplayShape::path(
  self : DisplayShape,
) -> @AndroidGraphics.Path raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_display_shape__path.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Path::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Path::from_jobject(obj)
  }
}

///|
pub fn DisplayShape::path_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_display_shape__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayShape", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayShape#toString()>
pub fn DisplayShape::to_string_(
  self : DisplayShape,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_display_shape__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn DisplayShape::to_string__available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_display_shape__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayShape", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayShape#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] DisplayShape::write_to_parcel(
  self : DisplayShape,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_display_shape__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn DisplayShape::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] DisplayShape::cast(obj : T) -> DisplayShape? {
  @JniRuntime.cast(obj.as_jobject())
}
