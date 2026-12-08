///|
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/nio/file/DirectoryStream.Filter>
/// java: java.nio.file.DirectoryStream$Filter
pub struct DirectoryStream_Filter[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for DirectoryStream_Filter[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for DirectoryStream_Filter[T] with fn from_jobject(
  obj,
) {
  DirectoryStream_Filter(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for DirectoryStream_Filter[T] with fn static_class_name() {
  Some(b"java/nio/file/DirectoryStream$Filter")
}

///|
pub impl[T] Eq for DirectoryStream_Filter[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for DirectoryStream_Filter[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for DirectoryStream_Filter[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DirectoryStream_Filter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DirectoryStream_Filter with Eq::{equal, not_equal}

///|
pub extend DirectoryStream_Filter with Hash::{hash_combine, hash}

///|
pub extend DirectoryStream_Filter with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for DirectoryStream_Filter[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DirectoryStream_Filter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DirectoryStream_Filter with @debug.Debug::{to_repr}

///|
pub(open) trait IsDirectoryStream_Filter {
  fn as_directory_stream_filter(Self) -> DirectoryStream_Filter[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsDirectoryStream_Filter for DirectoryStream_Filter[T] with fn as_directory_stream_filter(
  self,
) {
  DirectoryStream_Filter::from_jobject(self.0)
}

///|
pub extend DirectoryStream_Filter with IsDirectoryStream_Filter::{
  as_directory_stream_filter,
}

///|
pub impl[T] @JavaLang.IsObject for DirectoryStream_Filter[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DirectoryStream_Filter with @JavaLang.IsObject::{as_object}

///|
let m_directory_stream_filter__accept : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/DirectoryStream$Filter", b"accept", b"(Ljava/lang/Object;)Z", false,
)

///|
/// signature: (TT;)Z
/// Docs: <https://developer.android.com/reference/java/nio/file/DirectoryStream.Filter#accept(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] DirectoryStream_Filter::accept(
  self : DirectoryStream_Filter[T],
  arg0 : T,
) -> Bool raise @JniRuntime.JniError {
  let value = m_directory_stream_filter__accept.invoke_bool_obj(
    self.0,
    arg0.as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
pub fn[W : @JniRuntime.JavaObject, T] DirectoryStream_Filter::cast(
  obj : W,
) -> DirectoryStream_Filter[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.nio.file.DirectoryStream$Filter.accept`.
pub fn[T : @JniRuntime.JavaObject] DirectoryStream_Filter::implement(
  accept : (T?) -> Bool raise?,
) -> DirectoryStream_Filter[T] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"java/nio/file/DirectoryStream$Filter"],
    (__sig, __args) => {
      if __sig == "accept(Ljava/lang/Object;)Z" && __args.length() >= 1 {
        let __a0 : T? = match __args[0] {
          None => None
          Some(obj) => Some(T::from_jobject(obj))
        }
        Some(@JniRuntime.box_bool(accept(__a0)))
      } else {
        None
      }
    },
  )
  DirectoryStream_Filter::from_jobject(__proxy)
}
