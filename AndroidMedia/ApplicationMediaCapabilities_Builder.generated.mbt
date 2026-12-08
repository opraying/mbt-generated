///|
/// Builder class for `ApplicationMediaCapabilities` objects.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ApplicationMediaCapabilities.Builder>
/// java: android.media.ApplicationMediaCapabilities$Builder
pub struct ApplicationMediaCapabilities_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ApplicationMediaCapabilities_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ApplicationMediaCapabilities_Builder with fn from_jobject(
  obj,
) {
  ApplicationMediaCapabilities_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ApplicationMediaCapabilities_Builder with fn static_class_name() {
  Some(b"android/media/ApplicationMediaCapabilities$Builder")
}

///|
pub impl Eq for ApplicationMediaCapabilities_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ApplicationMediaCapabilities_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ApplicationMediaCapabilities_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ApplicationMediaCapabilities_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ApplicationMediaCapabilities_Builder with Eq::{equal, not_equal}

///|
pub extend ApplicationMediaCapabilities_Builder with Hash::{hash_combine, hash}

///|
pub extend ApplicationMediaCapabilities_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ApplicationMediaCapabilities_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ApplicationMediaCapabilities_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ApplicationMediaCapabilities_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsApplicationMediaCapabilities_Builder {
  fn as_application_media_capabilities_builder(Self) -> ApplicationMediaCapabilities_Builder
}

///|
pub impl IsApplicationMediaCapabilities_Builder for ApplicationMediaCapabilities_Builder with fn as_application_media_capabilities_builder(
  self,
) {
  self
}

///|
pub extend ApplicationMediaCapabilities_Builder with IsApplicationMediaCapabilities_Builder::{
  as_application_media_capabilities_builder,
}

///|
pub impl @JavaLang.IsObject for ApplicationMediaCapabilities_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ApplicationMediaCapabilities_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_application_media_capabilities_builder__add_supported_hdr_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ApplicationMediaCapabilities$Builder", b"addSupportedHdrType",
  b"(Ljava/lang/String;)Landroid/media/ApplicationMediaCapabilities$Builder;", false,
)

///|
/// Adds a supported hdr type.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ApplicationMediaCapabilities.Builder#addSupportedHdrType(java.lang.String)>
pub fn ApplicationMediaCapabilities_Builder::add_supported_hdr_type(
  self : ApplicationMediaCapabilities_Builder,
  hdr_type : String,
) -> ApplicationMediaCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_application_media_capabilities_builder__add_supported_hdr_type.borrow_args(
    1,
  )
  args.set_string(0, hdr_type)
  let value = m_application_media_capabilities_builder__add_supported_hdr_type.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_application_media_capabilities_builder__add_supported_hdr_type.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ApplicationMediaCapabilities_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ApplicationMediaCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn ApplicationMediaCapabilities_Builder::add_supported_hdr_type_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_application_media_capabilities_builder__add_supported_video_mime_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ApplicationMediaCapabilities$Builder", b"addSupportedVideoMimeType",
  b"(Ljava/lang/String;)Landroid/media/ApplicationMediaCapabilities$Builder;", false,
)

///|
/// Adds a supported video codec mime type.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ApplicationMediaCapabilities.Builder#addSupportedVideoMimeType(java.lang.String)>
pub fn ApplicationMediaCapabilities_Builder::add_supported_video_mime_type(
  self : ApplicationMediaCapabilities_Builder,
  codec_mime : String,
) -> ApplicationMediaCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_application_media_capabilities_builder__add_supported_video_mime_type.borrow_args(
    1,
  )
  args.set_string(0, codec_mime)
  let value = m_application_media_capabilities_builder__add_supported_video_mime_type.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_application_media_capabilities_builder__add_supported_video_mime_type.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ApplicationMediaCapabilities_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ApplicationMediaCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn ApplicationMediaCapabilities_Builder::add_supported_video_mime_type_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_application_media_capabilities_builder__add_unsupported_hdr_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ApplicationMediaCapabilities$Builder", b"addUnsupportedHdrType",
  b"(Ljava/lang/String;)Landroid/media/ApplicationMediaCapabilities$Builder;", false,
)

///|
/// Adds an unsupported hdr type.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ApplicationMediaCapabilities.Builder#addUnsupportedHdrType(java.lang.String)>
pub fn ApplicationMediaCapabilities_Builder::add_unsupported_hdr_type(
  self : ApplicationMediaCapabilities_Builder,
  hdr_type : String,
) -> ApplicationMediaCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_application_media_capabilities_builder__add_unsupported_hdr_type.borrow_args(
    1,
  )
  args.set_string(0, hdr_type)
  let value = m_application_media_capabilities_builder__add_unsupported_hdr_type.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_application_media_capabilities_builder__add_unsupported_hdr_type.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ApplicationMediaCapabilities_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ApplicationMediaCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn ApplicationMediaCapabilities_Builder::add_unsupported_hdr_type_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_application_media_capabilities_builder__add_unsupported_video_mime_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ApplicationMediaCapabilities$Builder", b"addUnsupportedVideoMimeType",
  b"(Ljava/lang/String;)Landroid/media/ApplicationMediaCapabilities$Builder;", false,
)

///|
/// Adds an unsupported video codec mime type.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ApplicationMediaCapabilities.Builder#addUnsupportedVideoMimeType(java.lang.String)>
pub fn ApplicationMediaCapabilities_Builder::add_unsupported_video_mime_type(
  self : ApplicationMediaCapabilities_Builder,
  codec_mime : String,
) -> ApplicationMediaCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_application_media_capabilities_builder__add_unsupported_video_mime_type.borrow_args(
    1,
  )
  args.set_string(0, codec_mime)
  let value = m_application_media_capabilities_builder__add_unsupported_video_mime_type.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_application_media_capabilities_builder__add_unsupported_video_mime_type.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ApplicationMediaCapabilities_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ApplicationMediaCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn ApplicationMediaCapabilities_Builder::add_unsupported_video_mime_type_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_application_media_capabilities_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ApplicationMediaCapabilities$Builder", b"build", b"()Landroid/media/ApplicationMediaCapabilities;",
  false,
)

///|
/// Builds a `ApplicationMediaCapabilities` object.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ApplicationMediaCapabilities.Builder#build()>
pub fn ApplicationMediaCapabilities_Builder::build(
  self : ApplicationMediaCapabilities_Builder,
) -> ApplicationMediaCapabilities raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_application_media_capabilities_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ApplicationMediaCapabilities::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ApplicationMediaCapabilities::from_jobject(obj)
  }
}

///|
pub fn ApplicationMediaCapabilities_Builder::build_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_application_media_capabilities_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ApplicationMediaCapabilities$Builder", b"<init>", b"()V", false,
)

///|
/// Constructs a new Builder with all the supports default to false.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ApplicationMediaCapabilities.Builder#Builder()>
pub fn ApplicationMediaCapabilities_Builder::new() -> ApplicationMediaCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_application_media_capabilities_builder__new.invoke_new_0()
  match made {
    Some(obj) => ApplicationMediaCapabilities_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ApplicationMediaCapabilities_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn ApplicationMediaCapabilities_Builder::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] ApplicationMediaCapabilities_Builder::cast(
  obj : T,
) -> ApplicationMediaCapabilities_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
