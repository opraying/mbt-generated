///|
/// Two-way map that maps MIME-types to file extensions and vice versa.
/// Docs: <https://developer.android.com/reference/android/webkit/MimeTypeMap>
/// java: android.webkit.MimeTypeMap
pub struct MimeTypeMap(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MimeTypeMap with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MimeTypeMap with fn from_jobject(obj) {
  MimeTypeMap(obj)
}

///|
pub impl @JniRuntime.JavaObject for MimeTypeMap with fn static_class_name() {
  Some(b"android/webkit/MimeTypeMap")
}

///|
pub impl Eq for MimeTypeMap with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MimeTypeMap with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MimeTypeMap with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MimeTypeMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MimeTypeMap with Eq::{equal, not_equal}

///|
pub extend MimeTypeMap with Hash::{hash_combine, hash}

///|
pub extend MimeTypeMap with Show::{output, to_string}

///|
pub impl @debug.Debug for MimeTypeMap with fn to_repr(self) {
  @debug.Repr::opaque_("MimeTypeMap", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MimeTypeMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsMimeTypeMap {
  fn as_mime_type_map(Self) -> MimeTypeMap
}

///|
pub impl IsMimeTypeMap for MimeTypeMap with fn as_mime_type_map(self) {
  self
}

///|
pub extend MimeTypeMap with IsMimeTypeMap::{as_mime_type_map}

///|
pub impl @JavaLang.IsObject for MimeTypeMap with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MimeTypeMap with @JavaLang.IsObject::{as_object}

///|
let m_mime_type_map__get_extension_from_mime_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/MimeTypeMap", b"getExtensionFromMimeType", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Return the registered extension for the given MIME type.
/// Docs: <https://developer.android.com/reference/android/webkit/MimeTypeMap#getExtensionFromMimeType(java.lang.String)>
pub fn MimeTypeMap::get_extension_from_mime_type(
  self : MimeTypeMap,
  mime_type : String,
) -> String? {
  let args = m_mime_type_map__get_extension_from_mime_type.borrow_args(1)
  args.set_string(0, mime_type)
  let value = m_mime_type_map__get_extension_from_mime_type.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_mime_type_map__get_extension_from_mime_type.release_args()
  value
}

///|
let m_mime_type_map__get_file_extension_from_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/MimeTypeMap", b"getFileExtensionFromUrl", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Returns the file extension or an empty string if there is no extension.
/// Docs: <https://developer.android.com/reference/android/webkit/MimeTypeMap#getFileExtensionFromUrl(java.lang.String)>
pub fn MimeTypeMap::get_file_extension_from_url(url : String) -> String? {
  let args = m_mime_type_map__get_file_extension_from_url.borrow_args(1)
  args.set_string(0, url)
  let value = m_mime_type_map__get_file_extension_from_url.invoke_static_string(
    args,
  )
  args.drop_locals()
  m_mime_type_map__get_file_extension_from_url.release_args()
  value
}

///|
let m_mime_type_map__get_mime_type_from_extension : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/MimeTypeMap", b"getMimeTypeFromExtension", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Return the MIME type for the given extension.
/// Docs: <https://developer.android.com/reference/android/webkit/MimeTypeMap#getMimeTypeFromExtension(java.lang.String)>
pub fn MimeTypeMap::get_mime_type_from_extension(
  self : MimeTypeMap,
  extension : String,
) -> String? {
  let args = m_mime_type_map__get_mime_type_from_extension.borrow_args(1)
  args.set_string(0, extension)
  let value = m_mime_type_map__get_mime_type_from_extension.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_mime_type_map__get_mime_type_from_extension.release_args()
  value
}

///|
let m_mime_type_map__has_extension : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/MimeTypeMap", b"hasExtension", b"(Ljava/lang/String;)Z", false,
)

///|
/// Return `true` if the given extension has a registered MIME type.
/// Docs: <https://developer.android.com/reference/android/webkit/MimeTypeMap#hasExtension(java.lang.String)>
pub fn MimeTypeMap::has_extension(
  self : MimeTypeMap,
  extension : String,
) -> Bool {
  let args = m_mime_type_map__has_extension.borrow_args(1)
  args.set_string(0, extension)
  let value = m_mime_type_map__has_extension.invoke_bool(self.0, args)
  args.drop_locals()
  m_mime_type_map__has_extension.release_args()
  value
}

///|
let m_mime_type_map__has_mime_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/MimeTypeMap", b"hasMimeType", b"(Ljava/lang/String;)Z", false,
)

///|
/// Return `true` if the given MIME type has an entry in the map.
/// Docs: <https://developer.android.com/reference/android/webkit/MimeTypeMap#hasMimeType(java.lang.String)>
pub fn MimeTypeMap::has_mime_type(
  self : MimeTypeMap,
  mime_type : String,
) -> Bool {
  let args = m_mime_type_map__has_mime_type.borrow_args(1)
  args.set_string(0, mime_type)
  let value = m_mime_type_map__has_mime_type.invoke_bool(self.0, args)
  args.drop_locals()
  m_mime_type_map__has_mime_type.release_args()
  value
}

///|
let m_mime_type_map__singleton : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/MimeTypeMap", b"getSingleton", b"()Landroid/webkit/MimeTypeMap;",
  true,
)

///|
/// Get the singleton instance of MimeTypeMap.
/// Docs: <https://developer.android.com/reference/android/webkit/MimeTypeMap#getSingleton()>
pub fn MimeTypeMap::singleton() -> MimeTypeMap? {
  let value = m_mime_type_map__singleton.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(MimeTypeMap::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MimeTypeMap::cast(obj : T) -> MimeTypeMap? {
  @JniRuntime.cast(obj.as_jobject())
}
