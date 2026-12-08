///|
/// signature: Ljava/lang/Enum<Ljava/nio/file/FileVisitResult;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/FileVisitResult>
/// java: java.nio.file.FileVisitResult
pub struct FileVisitResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FileVisitResult with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FileVisitResult with fn from_jobject(obj) {
  FileVisitResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for FileVisitResult with fn static_class_name() {
  Some(b"java/nio/file/FileVisitResult")
}

///|
pub impl Eq for FileVisitResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FileVisitResult with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FileVisitResult with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileVisitResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileVisitResult with Eq::{equal, not_equal}

///|
pub extend FileVisitResult with Hash::{hash_combine, hash}

///|
pub extend FileVisitResult with Show::{output, to_string}

///|
pub impl @debug.Debug for FileVisitResult with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FileVisitResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FileVisitResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileVisitResult {
  fn as_file_visit_result(Self) -> FileVisitResult
}

///|
pub impl IsFileVisitResult for FileVisitResult with fn as_file_visit_result(
  self,
) {
  self
}

///|
pub extend FileVisitResult with IsFileVisitResult::{as_file_visit_result}

///|
pub impl @JavaIo.IsSerializable for FileVisitResult with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend FileVisitResult with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for FileVisitResult with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend FileVisitResult with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for FileVisitResult with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend FileVisitResult with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for FileVisitResult with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FileVisitResult with @JavaLang.IsObject::{as_object}

///|
let f_file_visit_result__continue : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/FileVisitResult", b"CONTINUE", b"Ljava/nio/file/FileVisitResult;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileVisitResult#CONTINUE>
pub fn FileVisitResult::get_continue() -> FileVisitResult {
  match f_file_visit_result__continue.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      FileVisitResult::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => FileVisitResult::from_jobject(obj)
  }
}

///|
let f_file_visit_result__skip_siblings : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/FileVisitResult", b"SKIP_SIBLINGS", b"Ljava/nio/file/FileVisitResult;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileVisitResult#SKIP_SIBLINGS>
pub fn FileVisitResult::get_skip_siblings() -> FileVisitResult {
  match f_file_visit_result__skip_siblings.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      FileVisitResult::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => FileVisitResult::from_jobject(obj)
  }
}

///|
let f_file_visit_result__skip_subtree : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/FileVisitResult", b"SKIP_SUBTREE", b"Ljava/nio/file/FileVisitResult;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileVisitResult#SKIP_SUBTREE>
pub fn FileVisitResult::get_skip_subtree() -> FileVisitResult {
  match f_file_visit_result__skip_subtree.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      FileVisitResult::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => FileVisitResult::from_jobject(obj)
  }
}

///|
let f_file_visit_result__terminate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/FileVisitResult", b"TERMINATE", b"Ljava/nio/file/FileVisitResult;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileVisitResult#TERMINATE>
pub fn FileVisitResult::get_terminate() -> FileVisitResult {
  match f_file_visit_result__terminate.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      FileVisitResult::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => FileVisitResult::from_jobject(obj)
  }
}

///|
let m_file_visit_result__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileVisitResult", b"valueOf", b"(Ljava/lang/String;)Ljava/nio/file/FileVisitResult;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileVisitResult#valueOf(java.lang.String)>
pub fn FileVisitResult::value_of(name : String) -> FileVisitResult? {
  let args = m_file_visit_result__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_file_visit_result__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_file_visit_result__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(FileVisitResult::from_jobject(obj))
  }
}

///|
let m_file_visit_result__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileVisitResult", b"values", b"()[Ljava/nio/file/FileVisitResult;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileVisitResult#values()>
pub fn FileVisitResult::values() -> @JniRuntime.JObjectArray[FileVisitResult]? {
  let value = m_file_visit_result__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FileVisitResult::cast(
  obj : T,
) -> FileVisitResult? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn FileVisitResult::name(self : FileVisitResult) -> String {
  let super_ : @JavaLang.Enum[FileVisitResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn FileVisitResult::ordinal(self : FileVisitResult) -> Int32 {
  let super_ : @JavaLang.Enum[FileVisitResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn FileVisitResult::to_string_(self : FileVisitResult) -> String {
  let super_ : @JavaLang.Enum[FileVisitResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] FileVisitResult::equals(
  self : FileVisitResult,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[FileVisitResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn FileVisitResult::hash_code(self : FileVisitResult) -> Int32 {
  let super_ : @JavaLang.Enum[FileVisitResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn FileVisitResult::clone(
  self : FileVisitResult,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[FileVisitResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsFileVisitResult] FileVisitResult::compare_to(
  self : FileVisitResult,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[FileVisitResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_file_visit_result())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn FileVisitResult::declaring_class(
  self : FileVisitResult,
) -> @JavaLang.Class[FileVisitResult] {
  let super_ : @JavaLang.Enum[FileVisitResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn FileVisitResult::finalize(self : FileVisitResult) -> Unit {
  let super_ : @JavaLang.Enum[FileVisitResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
