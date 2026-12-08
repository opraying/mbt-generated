///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/Attribution>
/// java: android.content.pm.Attribution
pub struct Attribution(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Attribution with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Attribution with fn from_jobject(obj) {
  Attribution(obj)
}

///|
pub impl @JniRuntime.JavaObject for Attribution with fn static_class_name() {
  Some(b"android/content/pm/Attribution")
}

///|
pub impl Eq for Attribution with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Attribution with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Attribution with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Attribution with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Attribution with Eq::{equal, not_equal}

///|
pub extend Attribution with Hash::{hash_combine, hash}

///|
pub extend Attribution with Show::{output, to_string}

///|
pub impl @debug.Debug for Attribution with fn to_repr(self) {
  @debug.Repr::opaque_("Attribution", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Attribution with @debug.Debug::{to_repr}

///|
pub(open) trait IsAttribution {
  fn as_attribution(Self) -> Attribution
}

///|
pub impl IsAttribution for Attribution with fn as_attribution(self) {
  self
}

///|
pub extend Attribution with IsAttribution::{as_attribution}

///|
pub impl @AndroidOs.IsParcelable for Attribution with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Attribution with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Attribution with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Attribution with @JavaLang.IsObject::{as_object}

///|
let f_attribution__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/Attribution", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/Attribution;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/Attribution#CREATOR>
pub fn Attribution::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_attribution__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn Attribution::creator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_attribution__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/Attribution", b"describeContents", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/Attribution#describeContents()>
pub fn Attribution::describe_contents(
  self : Attribution,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_attribution__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn Attribution::describe_contents_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_attribution__label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/Attribution", b"getLabel", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/Attribution#getLabel()>
pub fn Attribution::label(
  self : Attribution,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_attribution__label.invoke_i32_0(self.0)
  value
}

///|
pub fn Attribution::label_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_attribution__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/Attribution", b"getTag", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/Attribution#getTag()>
pub fn Attribution::tag(
  self : Attribution,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_attribution__tag.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn Attribution::tag_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_attribution__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/Attribution", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/Attribution#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Attribution::write_to_parcel(
  self : Attribution,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_attribution__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn Attribution::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] Attribution::cast(obj : T) -> Attribution? {
  @JniRuntime.cast(obj.as_jobject())
}
