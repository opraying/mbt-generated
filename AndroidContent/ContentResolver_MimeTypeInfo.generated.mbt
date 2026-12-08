///|
/// Detailed description of a specific MIME type, including an icon and label that describe the type.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver.MimeTypeInfo>
/// java: android.content.ContentResolver$MimeTypeInfo
pub struct ContentResolver_MimeTypeInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentResolver_MimeTypeInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentResolver_MimeTypeInfo with fn from_jobject(
  obj,
) {
  ContentResolver_MimeTypeInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentResolver_MimeTypeInfo with fn static_class_name() {
  Some(b"android/content/ContentResolver$MimeTypeInfo")
}

///|
pub impl Eq for ContentResolver_MimeTypeInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentResolver_MimeTypeInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentResolver_MimeTypeInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentResolver_MimeTypeInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentResolver_MimeTypeInfo with Eq::{equal, not_equal}

///|
pub extend ContentResolver_MimeTypeInfo with Hash::{hash_combine, hash}

///|
pub extend ContentResolver_MimeTypeInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentResolver_MimeTypeInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentResolver_MimeTypeInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentResolver_MimeTypeInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentResolver_MimeTypeInfo {
  fn as_content_resolver_mime_type_info(Self) -> ContentResolver_MimeTypeInfo
}

///|
pub impl IsContentResolver_MimeTypeInfo for ContentResolver_MimeTypeInfo with fn as_content_resolver_mime_type_info(
  self,
) {
  self
}

///|
pub extend ContentResolver_MimeTypeInfo with IsContentResolver_MimeTypeInfo::{
  as_content_resolver_mime_type_info,
}

///|
pub impl @JavaLang.IsObject for ContentResolver_MimeTypeInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentResolver_MimeTypeInfo with @JavaLang.IsObject::{as_object}

///|
let m_content_resolver_mime_type_info__content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver$MimeTypeInfo", b"getContentDescription", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Return a content description for this MIME type.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver.MimeTypeInfo#getContentDescription()>
pub fn ContentResolver_MimeTypeInfo::content_description(
  self : ContentResolver_MimeTypeInfo,
) -> @JavaLang.CharSequence raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_content_resolver_mime_type_info__content_description.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
pub fn ContentResolver_MimeTypeInfo::content_description_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_content_resolver_mime_type_info__icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver$MimeTypeInfo", b"getIcon", b"()Landroid/graphics/drawable/Icon;",
  false,
)

///|
/// Return a visual representation of this MIME type.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver.MimeTypeInfo#getIcon()>
pub fn ContentResolver_MimeTypeInfo::icon(
  self : ContentResolver_MimeTypeInfo,
) -> @AndroidGraphicsDrawable.Icon raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_content_resolver_mime_type_info__icon.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphicsDrawable.Icon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphicsDrawable.Icon::from_jobject(obj)
  }
}

///|
pub fn ContentResolver_MimeTypeInfo::icon_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_content_resolver_mime_type_info__label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentResolver$MimeTypeInfo", b"getLabel", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Return a textual representation of this MIME type.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentResolver.MimeTypeInfo#getLabel()>
pub fn ContentResolver_MimeTypeInfo::label(
  self : ContentResolver_MimeTypeInfo,
) -> @JavaLang.CharSequence raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_content_resolver_mime_type_info__label.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
pub fn ContentResolver_MimeTypeInfo::label_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentResolver_MimeTypeInfo::cast(
  obj : T,
) -> ContentResolver_MimeTypeInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
