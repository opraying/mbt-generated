///|
/// signature: Ljava/lang/Enum<Landroidx/work/DirectExecutor;>;Ljava/util/concurrent/Executor;
/// Docs: <https://developer.android.com/reference/androidx/work/DirectExecutor>
/// java: androidx.work.DirectExecutor
pub struct DirectExecutor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DirectExecutor with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DirectExecutor with fn from_jobject(obj) {
  DirectExecutor(obj)
}

///|
pub impl @JniRuntime.JavaObject for DirectExecutor with fn static_class_name() {
  Some(b"androidx/work/DirectExecutor")
}

///|
pub impl Eq for DirectExecutor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DirectExecutor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DirectExecutor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DirectExecutor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DirectExecutor with Eq::{equal, not_equal}

///|
pub extend DirectExecutor with Hash::{hash_combine, hash}

///|
pub extend DirectExecutor with Show::{output, to_string}

///|
pub impl @debug.Debug for DirectExecutor with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DirectExecutor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DirectExecutor with @debug.Debug::{to_repr}

///|
pub(open) trait IsDirectExecutor {
  fn as_direct_executor(Self) -> DirectExecutor
}

///|
pub impl IsDirectExecutor for DirectExecutor with fn as_direct_executor(self) {
  self
}

///|
pub extend DirectExecutor with IsDirectExecutor::{as_direct_executor}

///|
pub impl @JavaIo.IsSerializable for DirectExecutor with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DirectExecutor with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for DirectExecutor with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend DirectExecutor with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for DirectExecutor with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend DirectExecutor with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for DirectExecutor with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DirectExecutor with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilConcurrent.IsExecutor for DirectExecutor with fn as_executor(
  self,
) {
  @JavaUtilConcurrent.Executor::from_jobject(self.0)
}

///|
pub extend DirectExecutor with @JavaUtilConcurrent.IsExecutor::{as_executor}

///|
let f_direct_executor__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/DirectExecutor", b"INSTANCE", b"Landroidx/work/DirectExecutor;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/DirectExecutor#INSTANCE>
pub fn DirectExecutor::get_instance() -> DirectExecutor {
  match f_direct_executor__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DirectExecutor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DirectExecutor::from_jobject(obj)
  }
}

///|
let m_direct_executor__entries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/DirectExecutor", b"getEntries", b"()Lkotlin/enums/EnumEntries;",
  true,
)

///|
/// signature: ()Lkotlin/enums/EnumEntries<Landroidx/work/DirectExecutor;>;
/// Docs: <https://developer.android.com/reference/androidx/work/DirectExecutor#getEntries()>
pub fn DirectExecutor::entries() -> @KotlinEnums.EnumEntries[DirectExecutor] {
  let value = m_direct_executor__entries.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinEnums.EnumEntries::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinEnums.EnumEntries::from_jobject(obj)
  }
}

///|
let m_direct_executor__execute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/DirectExecutor", b"execute", b"(Ljava/lang/Runnable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/DirectExecutor#execute(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] DirectExecutor::execute(
  self : DirectExecutor,
  command : T,
) -> Unit {
  m_direct_executor__execute.invoke_void_obj(
    self.0,
    command.as_runnable().as_jobject(),
  )
}

///|
let m_direct_executor__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/DirectExecutor", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/DirectExecutor#toString()>
pub fn DirectExecutor::to_string_(self : DirectExecutor) -> String {
  let value = m_direct_executor__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_direct_executor__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/DirectExecutor", b"valueOf", b"(Ljava/lang/String;)Landroidx/work/DirectExecutor;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/DirectExecutor#valueOf(java.lang.String)>
pub fn DirectExecutor::value_of(name : String) -> DirectExecutor? {
  let args = m_direct_executor__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_direct_executor__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_direct_executor__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(DirectExecutor::from_jobject(obj))
  }
}

///|
let m_direct_executor__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/DirectExecutor", b"values", b"()[Landroidx/work/DirectExecutor;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/DirectExecutor#values()>
pub fn DirectExecutor::values() -> @JniRuntime.JObjectArray[DirectExecutor]? {
  let value = m_direct_executor__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DirectExecutor::cast(
  obj : T,
) -> DirectExecutor? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn DirectExecutor::name(self : DirectExecutor) -> String {
  let super_ : @JavaLang.Enum[DirectExecutor] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn DirectExecutor::ordinal(self : DirectExecutor) -> Int32 {
  let super_ : @JavaLang.Enum[DirectExecutor] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DirectExecutor::equals(
  self : DirectExecutor,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[DirectExecutor] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn DirectExecutor::hash_code(self : DirectExecutor) -> Int32 {
  let super_ : @JavaLang.Enum[DirectExecutor] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn DirectExecutor::clone(
  self : DirectExecutor,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[DirectExecutor] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsDirectExecutor] DirectExecutor::compare_to(
  self : DirectExecutor,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[DirectExecutor] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_direct_executor())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn DirectExecutor::declaring_class(
  self : DirectExecutor,
) -> @JavaLang.Class[DirectExecutor] {
  let super_ : @JavaLang.Enum[DirectExecutor] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn DirectExecutor::finalize(self : DirectExecutor) -> Unit {
  let super_ : @JavaLang.Enum[DirectExecutor] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
