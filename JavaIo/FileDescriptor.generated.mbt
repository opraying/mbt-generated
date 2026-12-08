///|
/// Docs: <https://developer.android.com/reference/java/io/FileDescriptor>
/// java: java.io.FileDescriptor
pub struct FileDescriptor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FileDescriptor with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FileDescriptor with fn from_jobject(obj) {
  FileDescriptor(obj)
}

///|
pub impl @JniRuntime.JavaObject for FileDescriptor with fn static_class_name() {
  Some(b"java/io/FileDescriptor")
}

///|
pub impl Eq for FileDescriptor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FileDescriptor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FileDescriptor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileDescriptor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileDescriptor with Eq::{equal, not_equal}

///|
pub extend FileDescriptor with Hash::{hash_combine, hash}

///|
pub extend FileDescriptor with Show::{output, to_string}

///|
pub impl @debug.Debug for FileDescriptor with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FileDescriptor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FileDescriptor with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileDescriptor {
  fn as_file_descriptor(Self) -> FileDescriptor
}

///|
pub impl IsFileDescriptor for FileDescriptor with fn as_file_descriptor(self) {
  self
}

///|
pub extend FileDescriptor with IsFileDescriptor::{as_file_descriptor}

///|
pub impl @JavaLang.IsObject for FileDescriptor with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FileDescriptor with @JavaLang.IsObject::{as_object}

///|
let f_file_descriptor__err : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/FileDescriptor", b"err", b"Ljava/io/FileDescriptor;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileDescriptor#err>
pub fn FileDescriptor::get_err() -> FileDescriptor? {
  match f_file_descriptor__err.get_static_obj() {
    None => None
    Some(obj) => Some(FileDescriptor::from_jobject(obj))
  }
}

///|
let f_file_descriptor__in : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/FileDescriptor", b"in", b"Ljava/io/FileDescriptor;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileDescriptor#in>
pub fn FileDescriptor::get_in() -> FileDescriptor? {
  match f_file_descriptor__in.get_static_obj() {
    None => None
    Some(obj) => Some(FileDescriptor::from_jobject(obj))
  }
}

///|
let f_file_descriptor__out : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/FileDescriptor", b"out", b"Ljava/io/FileDescriptor;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileDescriptor#out>
pub fn FileDescriptor::get_out() -> FileDescriptor? {
  match f_file_descriptor__out.get_static_obj() {
    None => None
    Some(obj) => Some(FileDescriptor::from_jobject(obj))
  }
}

///|
let m_file_descriptor__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileDescriptor", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileDescriptor#FileDescriptor()>
pub fn FileDescriptor::new() -> FileDescriptor {
  let made = m_file_descriptor__new.invoke_new_0()
  match made {
    Some(obj) => FileDescriptor::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FileDescriptor::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_file_descriptor__sync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileDescriptor", b"sync", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileDescriptor#sync()>
pub fn FileDescriptor::sync(
  self : FileDescriptor,
) -> Unit raise @JniRuntime.JniError {
  m_file_descriptor__sync.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_file_descriptor__valid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileDescriptor", b"valid", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileDescriptor#valid()>
pub fn FileDescriptor::valid(self : FileDescriptor) -> Bool {
  let value = m_file_descriptor__valid.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] FileDescriptor::cast(
  obj : T,
) -> FileDescriptor? {
  @JniRuntime.cast(obj.as_jobject())
}
