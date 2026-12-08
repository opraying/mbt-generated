///|
/// signature: Ljava/lang/Enum<Ljava/nio/file/LinkOption;>;Ljava/nio/file/OpenOption;Ljava/nio/file/CopyOption;
/// Docs: <https://developer.android.com/reference/java/nio/file/LinkOption>
/// java: java.nio.file.LinkOption
pub struct LinkOption(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LinkOption with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LinkOption with fn from_jobject(obj) {
  LinkOption(obj)
}

///|
pub impl @JniRuntime.JavaObject for LinkOption with fn static_class_name() {
  Some(b"java/nio/file/LinkOption")
}

///|
pub impl Eq for LinkOption with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LinkOption with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LinkOption with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LinkOption with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LinkOption with Eq::{equal, not_equal}

///|
pub extend LinkOption with Hash::{hash_combine, hash}

///|
pub extend LinkOption with Show::{output, to_string}

///|
pub impl @debug.Debug for LinkOption with fn to_repr(self) {
  @debug.Repr::opaque_("LinkOption", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LinkOption with @debug.Debug::{to_repr}

///|
pub(open) trait IsLinkOption {
  fn as_link_option(Self) -> LinkOption
}

///|
pub impl IsLinkOption for LinkOption with fn as_link_option(self) {
  self
}

///|
pub extend LinkOption with IsLinkOption::{as_link_option}

///|
pub impl @JavaIo.IsSerializable for LinkOption with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend LinkOption with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for LinkOption with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend LinkOption with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for LinkOption with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend LinkOption with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for LinkOption with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LinkOption with @JavaLang.IsObject::{as_object}

///|
pub impl IsCopyOption for LinkOption with fn as_copy_option(self) {
  CopyOption::from_jobject(self.0)
}

///|
pub extend LinkOption with IsCopyOption::{as_copy_option}

///|
pub impl IsOpenOption for LinkOption with fn as_open_option(self) {
  OpenOption::from_jobject(self.0)
}

///|
pub extend LinkOption with IsOpenOption::{as_open_option}

///|
let f_link_option__nofollow_links : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/LinkOption", b"NOFOLLOW_LINKS", b"Ljava/nio/file/LinkOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/LinkOption#NOFOLLOW_LINKS>
pub fn LinkOption::get_nofollow_links() -> LinkOption {
  match f_link_option__nofollow_links.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      LinkOption::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LinkOption::from_jobject(obj)
  }
}

///|
let m_link_option__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/LinkOption", b"valueOf", b"(Ljava/lang/String;)Ljava/nio/file/LinkOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/LinkOption#valueOf(java.lang.String)>
pub fn LinkOption::value_of(name : String) -> LinkOption? {
  let args = m_link_option__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_link_option__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_link_option__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(LinkOption::from_jobject(obj))
  }
}

///|
let m_link_option__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/LinkOption", b"values", b"()[Ljava/nio/file/LinkOption;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/LinkOption#values()>
pub fn LinkOption::values() -> @JniRuntime.JObjectArray[LinkOption]? {
  let value = m_link_option__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LinkOption::cast(obj : T) -> LinkOption? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn LinkOption::name(self : LinkOption) -> String {
  let super_ : @JavaLang.Enum[LinkOption] = @JavaLang.Enum::from_jobject(self.0)
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn LinkOption::ordinal(self : LinkOption) -> Int32 {
  let super_ : @JavaLang.Enum[LinkOption] = @JavaLang.Enum::from_jobject(self.0)
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn LinkOption::to_string_(self : LinkOption) -> String {
  let super_ : @JavaLang.Enum[LinkOption] = @JavaLang.Enum::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] LinkOption::equals(
  self : LinkOption,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[LinkOption] = @JavaLang.Enum::from_jobject(self.0)
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn LinkOption::hash_code(self : LinkOption) -> Int32 {
  let super_ : @JavaLang.Enum[LinkOption] = @JavaLang.Enum::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn LinkOption::clone(
  self : LinkOption,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[LinkOption] = @JavaLang.Enum::from_jobject(self.0)
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsLinkOption] LinkOption::compare_to(
  self : LinkOption,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[LinkOption] = @JavaLang.Enum::from_jobject(self.0)
  super_.compare_to(o.as_link_option())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn LinkOption::declaring_class(
  self : LinkOption,
) -> @JavaLang.Class[LinkOption] {
  let super_ : @JavaLang.Enum[LinkOption] = @JavaLang.Enum::from_jobject(self.0)
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn LinkOption::finalize(self : LinkOption) -> Unit {
  let super_ : @JavaLang.Enum[LinkOption] = @JavaLang.Enum::from_jobject(self.0)
  super_.finalize()
}
