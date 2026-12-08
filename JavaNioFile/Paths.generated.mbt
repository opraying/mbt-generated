///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Paths>
/// java: java.nio.file.Paths
pub struct Paths(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Paths with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Paths with fn from_jobject(obj) {
  Paths(obj)
}

///|
pub impl @JniRuntime.JavaObject for Paths with fn static_class_name() {
  Some(b"java/nio/file/Paths")
}

///|
pub impl Eq for Paths with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Paths with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Paths with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Paths with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Paths with Eq::{equal, not_equal}

///|
pub extend Paths with Hash::{hash_combine, hash}

///|
pub extend Paths with Show::{output, to_string}

///|
pub impl @debug.Debug for Paths with fn to_repr(self) {
  @debug.Repr::opaque_("Paths", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Paths with @debug.Debug::{to_repr}

///|
pub(open) trait IsPaths {
  fn as_paths(Self) -> Paths
}

///|
pub impl IsPaths for Paths with fn as_paths(self) {
  self
}

///|
pub extend Paths with IsPaths::{as_paths}

///|
pub impl @JavaLang.IsObject for Paths with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Paths with @JavaLang.IsObject::{as_object}

///|
let m_paths__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Paths", b"get", b"(Ljava/net/URI;)Ljava/nio/file/Path;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Paths#get(java.net.URI)>
pub fn[T : @JavaNet.IsURI] Paths::get(uri : T) -> Path {
  let value = m_paths__get.invoke_static_obj_obj(uri.as_uri().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      Path::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Path::from_jobject(obj)
  }
}

///|
let m_paths__get_string_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Paths", b"get", b"(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Paths#get(java.lang.String,%20java.lang.String[])>
pub fn Paths::get_string_array_string(
  first : String,
  more : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Path {
  let args = m_paths__get_string_array_string.borrow_args(2)
  args.set_string(0, first)
  let held1 = more.as_jobject()
  args.set_obj(1, held1)
  let value = m_paths__get_string_array_string.invoke_static_obj(args)
  args.drop_locals()
  m_paths__get_string_array_string.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Path::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Path::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Paths::cast(obj : T) -> Paths? {
  @JniRuntime.cast(obj.as_jobject())
}
