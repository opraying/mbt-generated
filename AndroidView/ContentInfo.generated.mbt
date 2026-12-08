///|
/// Holds all the relevant data for a request to `View#performReceiveContent`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo>
/// java: android.view.ContentInfo
pub struct ContentInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentInfo with fn from_jobject(obj) {
  ContentInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentInfo with fn static_class_name() {
  Some(b"android/view/ContentInfo")
}

///|
pub impl Eq for ContentInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentInfo with Eq::{equal, not_equal}

///|
pub extend ContentInfo with Hash::{hash_combine, hash}

///|
pub extend ContentInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentInfo with fn to_repr(self) {
  @debug.Repr::opaque_("ContentInfo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ContentInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentInfo {
  fn as_content_info(Self) -> ContentInfo
}

///|
pub impl IsContentInfo for ContentInfo with fn as_content_info(self) {
  self
}

///|
pub extend ContentInfo with IsContentInfo::{as_content_info}

///|
pub impl @AndroidOs.IsParcelable for ContentInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ContentInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ContentInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentInfo with @JavaLang.IsObject::{as_object}

///|
let f_content_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ContentInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/ContentInfo;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo#CREATOR>
pub fn ContentInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_content_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn ContentInfo::creator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo#FLAG_CONVERT_TO_PLAIN_TEXT>
pub const ContentInfo_FLAG_CONVERT_TO_PLAIN_TEXT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo#SOURCE_APP>
pub const ContentInfo_SOURCE_APP : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo#SOURCE_AUTOFILL>
pub const ContentInfo_SOURCE_AUTOFILL : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo#SOURCE_CLIPBOARD>
pub const ContentInfo_SOURCE_CLIPBOARD : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo#SOURCE_DRAG_AND_DROP>
pub const ContentInfo_SOURCE_DRAG_AND_DROP : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo#SOURCE_INPUT_METHOD>
pub const ContentInfo_SOURCE_INPUT_METHOD : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo#SOURCE_PROCESS_TEXT>
pub const ContentInfo_SOURCE_PROCESS_TEXT : Int32 = 5

///|
let m_content_info__clip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ContentInfo", b"getClip", b"()Landroid/content/ClipData;", false,
)

///|
/// The data to be inserted.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo#getClip()>
pub fn ContentInfo::clip(
  self : ContentInfo,
) -> @AndroidContent.ClipData raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_content_info__clip.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.ClipData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.ClipData::from_jobject(obj)
  }
}

///|
pub fn ContentInfo::clip_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_content_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ContentInfo", b"describeContents", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo#describeContents()>
pub fn ContentInfo::describe_contents(
  self : ContentInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_content_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn ContentInfo::describe_contents_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_content_info__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ContentInfo", b"getExtras", b"()Landroid/os/Bundle;", false,
)

///|
/// Optional additional metadata.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo#getExtras()>
pub fn ContentInfo::extras(
  self : ContentInfo,
) -> @AndroidOs.Bundle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_content_info__extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
pub fn ContentInfo::extras_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_content_info__flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ContentInfo", b"getFlags", b"()I", false,
)

///|
/// Optional flags that control the insertion behavior.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo#getFlags()>
pub fn ContentInfo::flags(
  self : ContentInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_content_info__flags.invoke_i32_0(self.0)
  value
}

///|
pub fn ContentInfo::flags_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_content_info__link_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ContentInfo", b"getLinkUri", b"()Landroid/net/Uri;", false,
)

///|
/// Optional http/https URI for the content that may be provided by the IME.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo#getLinkUri()>
pub fn ContentInfo::link_uri(
  self : ContentInfo,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_content_info__link_uri.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn ContentInfo::link_uri_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_content_info__source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ContentInfo", b"getSource", b"()I", false,
)

///|
/// The source of the operation.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo#getSource()>
pub fn ContentInfo::source(
  self : ContentInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_content_info__source.invoke_i32_0(self.0)
  value
}

///|
pub fn ContentInfo::source_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_content_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ContentInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo#toString()>
pub fn ContentInfo::to_string_(
  self : ContentInfo,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_content_info__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn ContentInfo::to_string__available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_content_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ContentInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Writes this object into the given parcel.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ContentInfo::write_to_parcel(
  self : ContentInfo,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_content_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn ContentInfo::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentInfo::cast(obj : T) -> ContentInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
