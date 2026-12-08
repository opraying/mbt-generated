///|
/// Represents an abstract action that can be perform on this app.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/DirectAction>
/// java: android.app.DirectAction
pub struct DirectAction(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DirectAction with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DirectAction with fn from_jobject(obj) {
  DirectAction(obj)
}

///|
pub impl @JniRuntime.JavaObject for DirectAction with fn static_class_name() {
  Some(b"android/app/DirectAction")
}

///|
pub impl Eq for DirectAction with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DirectAction with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DirectAction with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DirectAction with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DirectAction with Eq::{equal, not_equal}

///|
pub extend DirectAction with Hash::{hash_combine, hash}

///|
pub extend DirectAction with Show::{output, to_string}

///|
pub impl @debug.Debug for DirectAction with fn to_repr(self) {
  @debug.Repr::opaque_("DirectAction", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DirectAction with @debug.Debug::{to_repr}

///|
pub(open) trait IsDirectAction {
  fn as_direct_action(Self) -> DirectAction
}

///|
pub impl IsDirectAction for DirectAction with fn as_direct_action(self) {
  self
}

///|
pub extend DirectAction with IsDirectAction::{as_direct_action}

///|
pub impl @AndroidOs.IsParcelable for DirectAction with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend DirectAction with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for DirectAction with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DirectAction with @JavaLang.IsObject::{as_object}

///|
let f_direct_action__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/DirectAction", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/DirectAction;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/DirectAction#CREATOR>
pub fn DirectAction::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_direct_action__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn DirectAction::creator_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_direct_action__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DirectAction", b"describeContents", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/DirectAction#describeContents()>
pub fn DirectAction::describe_contents(
  self : DirectAction,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_direct_action__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn DirectAction::describe_contents_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_direct_action__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DirectAction", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/DirectAction#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DirectAction::equals(
  self : DirectAction,
  other : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_direct_action__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn DirectAction::equals_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_direct_action__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DirectAction", b"getExtras", b"()Landroid/os/Bundle;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/DirectAction#getExtras()>
pub fn DirectAction::extras(
  self : DirectAction,
) -> @AndroidOs.Bundle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_direct_action__extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
pub fn DirectAction::extras_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_direct_action__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DirectAction", b"hashCode", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/DirectAction#hashCode()>
pub fn DirectAction::hash_code(
  self : DirectAction,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_direct_action__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn DirectAction::hash_code_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_direct_action__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DirectAction", b"getId", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/DirectAction#getId()>
pub fn DirectAction::id(
  self : DirectAction,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_direct_action__id.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn DirectAction::id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_direct_action__locus_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DirectAction", b"getLocusId", b"()Landroid/content/LocusId;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/DirectAction#getLocusId()>
pub fn DirectAction::locus_id(
  self : DirectAction,
) -> @AndroidContent.LocusId? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_direct_action__locus_id.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.LocusId::from_jobject(obj))
  }
}

///|
pub fn DirectAction::locus_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_direct_action__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DirectAction", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/DirectAction#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] DirectAction::write_to_parcel(
  self : DirectAction,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_direct_action__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn DirectAction::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] DirectAction::cast(obj : T) -> DirectAction? {
  @JniRuntime.cast(obj.as_jobject())
}
