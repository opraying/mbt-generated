///|
/// Builder for `ContentInfo`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo.Builder>
/// java: android.view.ContentInfo$Builder
pub struct ContentInfo_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentInfo_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentInfo_Builder with fn from_jobject(
  obj,
) {
  ContentInfo_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentInfo_Builder with fn static_class_name() {
  Some(b"android/view/ContentInfo$Builder")
}

///|
pub impl Eq for ContentInfo_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentInfo_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentInfo_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentInfo_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentInfo_Builder with Eq::{equal, not_equal}

///|
pub extend ContentInfo_Builder with Hash::{hash_combine, hash}

///|
pub extend ContentInfo_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentInfo_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentInfo_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentInfo_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentInfo_Builder {
  fn as_content_info_builder(Self) -> ContentInfo_Builder
}

///|
pub impl IsContentInfo_Builder for ContentInfo_Builder with fn as_content_info_builder(
  self,
) {
  self
}

///|
pub extend ContentInfo_Builder with IsContentInfo_Builder::{
  as_content_info_builder,
}

///|
pub impl @JavaLang.IsObject for ContentInfo_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentInfo_Builder with @JavaLang.IsObject::{as_object}

///|
let m_content_info_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ContentInfo$Builder", b"build", b"()Landroid/view/ContentInfo;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo.Builder#build()>
pub fn ContentInfo_Builder::build(
  self : ContentInfo_Builder,
) -> ContentInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_content_info_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentInfo::from_jobject(obj)
  }
}

///|
pub fn ContentInfo_Builder::build_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_content_info_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ContentInfo$Builder", b"<init>", b"(Landroid/view/ContentInfo;)V",
  false,
)

///|
/// Creates a new builder initialized with the data from the given builder.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo.Builder#Builder(android.view.ContentInfo)>
pub fn[T : IsContentInfo] ContentInfo_Builder::new(
  other : T,
) -> ContentInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_content_info_builder__new.invoke_new_obj(
    other.as_content_info().as_jobject(),
  )
  match made {
    Some(obj) => ContentInfo_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContentInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ContentInfo_Builder::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_content_info_builder__new_clip_data_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ContentInfo$Builder", b"<init>", b"(Landroid/content/ClipData;I)V",
  false,
)

///|
/// Creates a new builder.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo.Builder#Builder(android.content.ClipData,%20int)>
pub fn[T : @AndroidContent.IsClipData] ContentInfo_Builder::new_clip_data_int(
  clip : T,
  source : Int32,
) -> ContentInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_content_info_builder__new_clip_data_int.borrow_args(2)
  let held0 = clip.as_clip_data().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, source)
  let made = m_content_info_builder__new_clip_data_int.invoke_new(args)
  m_content_info_builder__new_clip_data_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ContentInfo_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContentInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ContentInfo_Builder::new_clip_data_int_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_content_info_builder__set_clip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ContentInfo$Builder", b"setClip", b"(Landroid/content/ClipData;)Landroid/view/ContentInfo$Builder;",
  false,
)

///|
/// Sets the data to be inserted.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo.Builder#setClip(android.content.ClipData)>
pub fn[T : @AndroidContent.IsClipData] ContentInfo_Builder::set_clip(
  self : ContentInfo_Builder,
  clip : T,
) -> ContentInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_content_info_builder__set_clip.invoke_obj_obj(
    self.0,
    clip.as_clip_data().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn ContentInfo_Builder::set_clip_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_content_info_builder__set_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ContentInfo$Builder", b"setExtras", b"(Landroid/os/Bundle;)Landroid/view/ContentInfo$Builder;",
  false,
)

///|
/// Sets additional metadata.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo.Builder#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ContentInfo_Builder::set_extras(
  self : ContentInfo_Builder,
  extras : T?,
) -> ContentInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held0 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let value = m_content_info_builder__set_extras.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn ContentInfo_Builder::set_extras_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_content_info_builder__set_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ContentInfo$Builder", b"setFlags", b"(I)Landroid/view/ContentInfo$Builder;",
  false,
)

///|
/// Sets flags that control content insertion behavior.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo.Builder#setFlags(int)>
pub fn ContentInfo_Builder::set_flags(
  self : ContentInfo_Builder,
  flags : Int32,
) -> ContentInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_content_info_builder__set_flags.invoke_obj_i32(self.0, flags)
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn ContentInfo_Builder::set_flags_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_content_info_builder__set_link_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ContentInfo$Builder", b"setLinkUri", b"(Landroid/net/Uri;)Landroid/view/ContentInfo$Builder;",
  false,
)

///|
/// Sets the http/https URI for the content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo.Builder#setLinkUri(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentInfo_Builder::set_link_uri(
  self : ContentInfo_Builder,
  link_uri : T?,
) -> ContentInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held0 = match link_uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  let value = m_content_info_builder__set_link_uri.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn ContentInfo_Builder::set_link_uri_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_content_info_builder__set_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ContentInfo$Builder", b"setSource", b"(I)Landroid/view/ContentInfo$Builder;",
  false,
)

///|
/// Sets the source of the operation.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContentInfo.Builder#setSource(int)>
pub fn ContentInfo_Builder::set_source(
  self : ContentInfo_Builder,
  source : Int32,
) -> ContentInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_content_info_builder__set_source.invoke_obj_i32(self.0, source)
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn ContentInfo_Builder::set_source_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentInfo_Builder::cast(
  obj : T,
) -> ContentInfo_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
