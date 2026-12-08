///|
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;Ljava/io/Closeable;Ljava/lang/Iterable<TT;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/DirectoryStream>
/// java: java.nio.file.DirectoryStream
pub struct DirectoryStream[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for DirectoryStream[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for DirectoryStream[T] with fn from_jobject(
  obj,
) {
  DirectoryStream(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for DirectoryStream[T] with fn static_class_name() {
  Some(b"java/nio/file/DirectoryStream")
}

///|
pub impl[T] Eq for DirectoryStream[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for DirectoryStream[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for DirectoryStream[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DirectoryStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DirectoryStream with Eq::{equal, not_equal}

///|
pub extend DirectoryStream with Hash::{hash_combine, hash}

///|
pub extend DirectoryStream with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for DirectoryStream[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DirectoryStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DirectoryStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsDirectoryStream {
  fn as_directory_stream(Self) -> DirectoryStream[@JniRuntime.JObject]
}

///|
pub impl[T] IsDirectoryStream for DirectoryStream[T] with fn as_directory_stream(
  self,
) {
  DirectoryStream::from_jobject(self.0)
}

///|
pub extend DirectoryStream with IsDirectoryStream::{as_directory_stream}

///|
pub impl[T] @JavaIo.IsCloseable for DirectoryStream[T] with fn as_closeable(
  self,
) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend DirectoryStream with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl[T] @JavaLang.IsAutoCloseable for DirectoryStream[T] with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend DirectoryStream with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl[T] @JavaLang.IsIterable for DirectoryStream[T] with fn as_iterable(
  self,
) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend DirectoryStream with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[T] @JavaLang.IsObject for DirectoryStream[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DirectoryStream with @JavaLang.IsObject::{as_object}

///|
let m_directory_stream__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/DirectoryStream", b"iterator", b"()Ljava/util/Iterator;", false,
)

///|
/// signature: ()Ljava/util/Iterator<TT;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/DirectoryStream#iterator()>
pub fn[T] DirectoryStream::iterator(
  self : DirectoryStream[T],
) -> @JavaUtil.Iterator[T]? {
  let value = m_directory_stream__iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Iterator::from_jobject(obj))
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] DirectoryStream::cast(
  obj : W,
) -> DirectoryStream[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Closeable#close()>
pub fn[T] DirectoryStream::close(
  self : DirectoryStream[T],
) -> Unit raise @JniRuntime.JniError {
  self.as_closeable().close()
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[T, W : @JavaUtilFunction.IsConsumer] DirectoryStream::for_each(
  self : DirectoryStream[T],
  action : W,
) -> Unit {
  let super_ : @JavaLang.Iterable[T] = @JavaLang.Iterable::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `T?` (`None` for Java `null`).
pub fn[T : @JniRuntime.JavaObject] DirectoryStream::iter(
  self : DirectoryStream[T],
) -> Iter[T?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(T::from_jobject(x))
    }
  })
}
