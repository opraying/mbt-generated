///|
/// A `Parcelable` wrapper for a `ColorSpace`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ParcelableColorSpace>
/// java: android.graphics.ParcelableColorSpace
pub struct ParcelableColorSpace(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ParcelableColorSpace with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ParcelableColorSpace with fn from_jobject(
  obj,
) {
  ParcelableColorSpace(obj)
}

///|
pub impl @JniRuntime.JavaObject for ParcelableColorSpace with fn static_class_name() {
  Some(b"android/graphics/ParcelableColorSpace")
}

///|
pub impl Eq for ParcelableColorSpace with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ParcelableColorSpace with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ParcelableColorSpace with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ParcelableColorSpace with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ParcelableColorSpace with Eq::{equal, not_equal}

///|
pub extend ParcelableColorSpace with Hash::{hash_combine, hash}

///|
pub extend ParcelableColorSpace with Show::{output, to_string}

///|
pub impl @debug.Debug for ParcelableColorSpace with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ParcelableColorSpace",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ParcelableColorSpace with @debug.Debug::{to_repr}

///|
pub(open) trait IsParcelableColorSpace {
  fn as_parcelable_color_space(Self) -> ParcelableColorSpace
}

///|
pub impl IsParcelableColorSpace for ParcelableColorSpace with fn as_parcelable_color_space(
  self,
) {
  self
}

///|
pub extend ParcelableColorSpace with IsParcelableColorSpace::{
  as_parcelable_color_space,
}

///|
pub impl @AndroidOs.IsParcelable for ParcelableColorSpace with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ParcelableColorSpace with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ParcelableColorSpace with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ParcelableColorSpace with @JavaLang.IsObject::{as_object}

///|
let f_parcelable_color_space__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ParcelableColorSpace", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/graphics/ParcelableColorSpace;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ParcelableColorSpace#CREATOR>
pub fn ParcelableColorSpace::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_parcelable_color_space__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn ParcelableColorSpace::creator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_parcelable_color_space__color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ParcelableColorSpace", b"getColorSpace", b"()Landroid/graphics/ColorSpace;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ParcelableColorSpace#getColorSpace()>
pub fn ParcelableColorSpace::color_space(
  self : ParcelableColorSpace,
) -> ColorSpace raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_parcelable_color_space__color_space.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorSpace::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace::from_jobject(obj)
  }
}

///|
pub fn ParcelableColorSpace::color_space_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_parcelable_color_space__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ParcelableColorSpace", b"describeContents", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ParcelableColorSpace#describeContents()>
pub fn ParcelableColorSpace::describe_contents(
  self : ParcelableColorSpace,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_parcelable_color_space__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn ParcelableColorSpace::describe_contents_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_parcelable_color_space__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ParcelableColorSpace", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ParcelableColorSpace#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ParcelableColorSpace::equals(
  self : ParcelableColorSpace,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_parcelable_color_space__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn ParcelableColorSpace::equals_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_parcelable_color_space__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ParcelableColorSpace", b"hashCode", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ParcelableColorSpace#hashCode()>
pub fn ParcelableColorSpace::hash_code(
  self : ParcelableColorSpace,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_parcelable_color_space__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn ParcelableColorSpace::hash_code_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_parcelable_color_space__is_parcelable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ParcelableColorSpace", b"isParcelable", b"(Landroid/graphics/ColorSpace;)Z",
  true,
)

///|
/// Checks if the given ColorSpace is able to be parceled.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ParcelableColorSpace#isParcelable(android.graphics.ColorSpace)>
pub fn[T : IsColorSpace] ParcelableColorSpace::is_parcelable(
  color_space : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_parcelable_color_space__is_parcelable.invoke_static_bool_obj(
    color_space.as_color_space().as_jobject(),
  )
  value
}

///|
pub fn ParcelableColorSpace::is_parcelable_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_parcelable_color_space__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ParcelableColorSpace", b"<init>", b"(Landroid/graphics/ColorSpace;)V",
  false,
)

///|
/// Constructs a new ParcelableColorSpace that wraps the provided ColorSpace.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ParcelableColorSpace#ParcelableColorSpace(android.graphics.ColorSpace)>
pub fn[T : IsColorSpace] ParcelableColorSpace::new(
  color_space : T,
) -> ParcelableColorSpace raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_parcelable_color_space__new.invoke_new_obj(
    color_space.as_color_space().as_jobject(),
  )
  match made {
    Some(obj) => ParcelableColorSpace::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ParcelableColorSpace::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ParcelableColorSpace::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_parcelable_color_space__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ParcelableColorSpace", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ParcelableColorSpace#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ParcelableColorSpace::write_to_parcel(
  self : ParcelableColorSpace,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_parcelable_color_space__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn ParcelableColorSpace::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] ParcelableColorSpace::cast(
  obj : T,
) -> ParcelableColorSpace? {
  @JniRuntime.cast(obj.as_jobject())
}
