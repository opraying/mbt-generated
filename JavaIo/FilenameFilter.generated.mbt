///|
/// Docs: <https://developer.android.com/reference/java/io/FilenameFilter>
/// java: java.io.FilenameFilter
pub struct FilenameFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FilenameFilter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FilenameFilter with fn from_jobject(obj) {
  FilenameFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for FilenameFilter with fn static_class_name() {
  Some(b"java/io/FilenameFilter")
}

///|
pub impl Eq for FilenameFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FilenameFilter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FilenameFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FilenameFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FilenameFilter with Eq::{equal, not_equal}

///|
pub extend FilenameFilter with Hash::{hash_combine, hash}

///|
pub extend FilenameFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for FilenameFilter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FilenameFilter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FilenameFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsFilenameFilter {
  fn as_filename_filter(Self) -> FilenameFilter
}

///|
pub impl IsFilenameFilter for FilenameFilter with fn as_filename_filter(self) {
  self
}

///|
pub extend FilenameFilter with IsFilenameFilter::{as_filename_filter}

///|
pub impl @JavaLang.IsObject for FilenameFilter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FilenameFilter with @JavaLang.IsObject::{as_object}

///|
let m_filename_filter__accept : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilenameFilter", b"accept", b"(Ljava/io/File;Ljava/lang/String;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilenameFilter#accept(java.io.File,%20java.lang.String)>
pub fn[T : IsFile] FilenameFilter::accept(
  self : FilenameFilter,
  arg0 : T,
  arg1 : String,
) -> Bool {
  let args = m_filename_filter__accept.borrow_args(2)
  let held0 = arg0.as_file().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, arg1)
  let value = m_filename_filter__accept.invoke_bool(self.0, args)
  args.drop_locals()
  m_filename_filter__accept.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] FilenameFilter::cast(
  obj : T,
) -> FilenameFilter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.io.FilenameFilter.accept`.
pub fn FilenameFilter::implement(
  accept : (File?, String?) -> Bool raise?,
) -> FilenameFilter raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/io/FilenameFilter"], (
    __sig,
    __args,
  ) => {
    if __sig == "accept(Ljava/io/File;Ljava/lang/String;)Z" &&
      __args.length() >= 2 {
      let __a0 : File? = match __args[0] {
        None => None
        Some(obj) => Some(File::from_jobject(obj))
      }
      let __a1 : String? = match __args[1] {
        None => None
        Some(obj) => Some(obj.as_string())
      }
      Some(@JniRuntime.box_bool(accept(__a0, __a1)))
    } else {
      None
    }
  })
  FilenameFilter::from_jobject(__proxy)
}
