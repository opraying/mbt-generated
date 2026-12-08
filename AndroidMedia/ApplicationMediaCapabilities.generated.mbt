///|
/// ApplicationMediaCapabilities is an immutable class that encapsulates an application's capabilities for handling newer video codec format and media features.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ApplicationMediaCapabilities>
/// java: android.media.ApplicationMediaCapabilities
pub struct ApplicationMediaCapabilities(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ApplicationMediaCapabilities with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ApplicationMediaCapabilities with fn from_jobject(
  obj,
) {
  ApplicationMediaCapabilities(obj)
}

///|
pub impl @JniRuntime.JavaObject for ApplicationMediaCapabilities with fn static_class_name() {
  Some(b"android/media/ApplicationMediaCapabilities")
}

///|
pub impl Eq for ApplicationMediaCapabilities with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ApplicationMediaCapabilities with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ApplicationMediaCapabilities with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ApplicationMediaCapabilities with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ApplicationMediaCapabilities with Eq::{equal, not_equal}

///|
pub extend ApplicationMediaCapabilities with Hash::{hash_combine, hash}

///|
pub extend ApplicationMediaCapabilities with Show::{output, to_string}

///|
pub impl @debug.Debug for ApplicationMediaCapabilities with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ApplicationMediaCapabilities",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ApplicationMediaCapabilities with @debug.Debug::{to_repr}

///|
pub(open) trait IsApplicationMediaCapabilities {
  fn as_application_media_capabilities(Self) -> ApplicationMediaCapabilities
}

///|
pub impl IsApplicationMediaCapabilities for ApplicationMediaCapabilities with fn as_application_media_capabilities(
  self,
) {
  self
}

///|
pub extend ApplicationMediaCapabilities with IsApplicationMediaCapabilities::{
  as_application_media_capabilities,
}

///|
pub impl @AndroidOs.IsParcelable for ApplicationMediaCapabilities with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ApplicationMediaCapabilities with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for ApplicationMediaCapabilities with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ApplicationMediaCapabilities with @JavaLang.IsObject::{as_object}

///|
let f_application_media_capabilities__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/ApplicationMediaCapabilities", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/ApplicationMediaCapabilities;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ApplicationMediaCapabilities#CREATOR>
pub fn ApplicationMediaCapabilities::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_application_media_capabilities__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn ApplicationMediaCapabilities::creator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_application_media_capabilities__create_from_xml : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ApplicationMediaCapabilities", b"createFromXml", b"(Lorg/xmlpull/v1/XmlPullParser;)Landroid/media/ApplicationMediaCapabilities;",
  true,
)

///|
/// Creates `ApplicationMediaCapabilities` from an xml.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ApplicationMediaCapabilities#createFromXml(org.xmlpull.v1.XmlPullParser)>
pub fn[T : @OrgXmlpullV1.IsXmlPullParser] ApplicationMediaCapabilities::create_from_xml(
  xml_parser : T,
) -> ApplicationMediaCapabilities raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_application_media_capabilities__create_from_xml.invoke_static_obj_obj(
    xml_parser.as_xml_pull_parser().as_jobject(),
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
pub fn ApplicationMediaCapabilities::create_from_xml_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_application_media_capabilities__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ApplicationMediaCapabilities", b"describeContents", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ApplicationMediaCapabilities#describeContents()>
pub fn ApplicationMediaCapabilities::describe_contents(
  self : ApplicationMediaCapabilities,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_application_media_capabilities__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn ApplicationMediaCapabilities::describe_contents_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_application_media_capabilities__is_format_specified : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ApplicationMediaCapabilities", b"isFormatSpecified", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Query if a format is specified by the application.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ApplicationMediaCapabilities#isFormatSpecified(java.lang.String)>
pub fn ApplicationMediaCapabilities::is_format_specified(
  self : ApplicationMediaCapabilities,
  format : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_application_media_capabilities__is_format_specified.borrow_args(
    1,
  )
  args.set_string(0, format)
  let value = m_application_media_capabilities__is_format_specified.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_application_media_capabilities__is_format_specified.release_args()
  value
}

///|
pub fn ApplicationMediaCapabilities::is_format_specified_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_application_media_capabilities__is_hdr_type_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ApplicationMediaCapabilities", b"isHdrTypeSupported", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Query if a HDR type is supported by the application.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ApplicationMediaCapabilities#isHdrTypeSupported(java.lang.String)>
pub fn ApplicationMediaCapabilities::is_hdr_type_supported(
  self : ApplicationMediaCapabilities,
  hdr_type : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_application_media_capabilities__is_hdr_type_supported.borrow_args(
    1,
  )
  args.set_string(0, hdr_type)
  let value = m_application_media_capabilities__is_hdr_type_supported.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_application_media_capabilities__is_hdr_type_supported.release_args()
  value
}

///|
pub fn ApplicationMediaCapabilities::is_hdr_type_supported_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_application_media_capabilities__is_video_mime_type_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ApplicationMediaCapabilities", b"isVideoMimeTypeSupported", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Query if a video codec format is supported by the application.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ApplicationMediaCapabilities#isVideoMimeTypeSupported(java.lang.String)>
pub fn ApplicationMediaCapabilities::is_video_mime_type_supported(
  self : ApplicationMediaCapabilities,
  video_mime : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_application_media_capabilities__is_video_mime_type_supported.borrow_args(
    1,
  )
  args.set_string(0, video_mime)
  let value = m_application_media_capabilities__is_video_mime_type_supported.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_application_media_capabilities__is_video_mime_type_supported.release_args()
  value
}

///|
pub fn ApplicationMediaCapabilities::is_video_mime_type_supported_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_application_media_capabilities__supported_hdr_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ApplicationMediaCapabilities", b"getSupportedHdrTypes", b"()Ljava/util/List;",
  false,
)

///|
/// Query all hdr types that are supported by the application.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ApplicationMediaCapabilities#getSupportedHdrTypes()>
pub fn ApplicationMediaCapabilities::supported_hdr_types(
  self : ApplicationMediaCapabilities,
) -> @JavaUtil.List[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_application_media_capabilities__supported_hdr_types.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn ApplicationMediaCapabilities::supported_hdr_types_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_application_media_capabilities__supported_video_mime_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ApplicationMediaCapabilities", b"getSupportedVideoMimeTypes", b"()Ljava/util/List;",
  false,
)

///|
/// Query the video codec mime types supported by the application.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ApplicationMediaCapabilities#getSupportedVideoMimeTypes()>
pub fn ApplicationMediaCapabilities::supported_video_mime_types(
  self : ApplicationMediaCapabilities,
) -> @JavaUtil.List[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_application_media_capabilities__supported_video_mime_types.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn ApplicationMediaCapabilities::supported_video_mime_types_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_application_media_capabilities__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ApplicationMediaCapabilities", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ApplicationMediaCapabilities#toString()>
pub fn ApplicationMediaCapabilities::to_string_(
  self : ApplicationMediaCapabilities,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_application_media_capabilities__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn ApplicationMediaCapabilities::to_string__available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_application_media_capabilities__unsupported_hdr_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ApplicationMediaCapabilities", b"getUnsupportedHdrTypes", b"()Ljava/util/List;",
  false,
)

///|
/// Query all hdr types that are not supported by the application.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ApplicationMediaCapabilities#getUnsupportedHdrTypes()>
pub fn ApplicationMediaCapabilities::unsupported_hdr_types(
  self : ApplicationMediaCapabilities,
) -> @JavaUtil.List[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_application_media_capabilities__unsupported_hdr_types.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn ApplicationMediaCapabilities::unsupported_hdr_types_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_application_media_capabilities__unsupported_video_mime_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ApplicationMediaCapabilities", b"getUnsupportedVideoMimeTypes",
  b"()Ljava/util/List;", false,
)

///|
/// Query the video codec mime types that are not supported by the application.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ApplicationMediaCapabilities#getUnsupportedVideoMimeTypes()>
pub fn ApplicationMediaCapabilities::unsupported_video_mime_types(
  self : ApplicationMediaCapabilities,
) -> @JavaUtil.List[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_application_media_capabilities__unsupported_video_mime_types.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn ApplicationMediaCapabilities::unsupported_video_mime_types_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_application_media_capabilities__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ApplicationMediaCapabilities", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ApplicationMediaCapabilities#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ApplicationMediaCapabilities::write_to_parcel(
  self : ApplicationMediaCapabilities,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_application_media_capabilities__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn ApplicationMediaCapabilities::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] ApplicationMediaCapabilities::cast(
  obj : T,
) -> ApplicationMediaCapabilities? {
  @JniRuntime.cast(obj.as_jobject())
}
