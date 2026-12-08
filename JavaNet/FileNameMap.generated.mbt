///|
/// Docs: <https://developer.android.com/reference/java/net/FileNameMap>
/// java: java.net.FileNameMap
pub struct FileNameMap(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FileNameMap with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FileNameMap with fn from_jobject(obj) {
  FileNameMap(obj)
}

///|
pub impl @JniRuntime.JavaObject for FileNameMap with fn static_class_name() {
  Some(b"java/net/FileNameMap")
}

///|
pub impl Eq for FileNameMap with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FileNameMap with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FileNameMap with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileNameMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileNameMap with Eq::{equal, not_equal}

///|
pub extend FileNameMap with Hash::{hash_combine, hash}

///|
pub extend FileNameMap with Show::{output, to_string}

///|
pub impl @debug.Debug for FileNameMap with fn to_repr(self) {
  @debug.Repr::opaque_("FileNameMap", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FileNameMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileNameMap {
  fn as_file_name_map(Self) -> FileNameMap
}

///|
pub impl IsFileNameMap for FileNameMap with fn as_file_name_map(self) {
  self
}

///|
pub extend FileNameMap with IsFileNameMap::{as_file_name_map}

///|
pub impl @JavaLang.IsObject for FileNameMap with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FileNameMap with @JavaLang.IsObject::{as_object}

///|
let m_file_name_map__get_content_type_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/FileNameMap", b"getContentTypeFor", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/FileNameMap#getContentTypeFor(java.lang.String)>
pub fn FileNameMap::get_content_type_for(
  self : FileNameMap,
  arg0 : String,
) -> String? {
  let args = m_file_name_map__get_content_type_for.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_file_name_map__get_content_type_for.invoke_string(self.0, args)
  args.drop_locals()
  m_file_name_map__get_content_type_for.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] FileNameMap::cast(obj : T) -> FileNameMap? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.net.FileNameMap.getContentTypeFor`.
pub fn FileNameMap::implement(
  get_content_type_for : (String?) -> String? raise?,
) -> FileNameMap raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/net/FileNameMap"], (
    __sig,
    __args,
  ) => {
    if __sig == "getContentTypeFor(Ljava/lang/String;)Ljava/lang/String;" &&
      __args.length() >= 1 {
      let __a0 : String? = match __args[0] {
        None => None
        Some(obj) => Some(obj.as_string())
      }
      match get_content_type_for(__a0) {
        None => None
        Some(__s) => @JniRuntime.jstring(__s)
      }
    } else {
      None
    }
  })
  FileNameMap::from_jobject(__proxy)
}
