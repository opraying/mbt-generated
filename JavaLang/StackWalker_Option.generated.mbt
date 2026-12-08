///|
/// Stack walker option to configure the `StackFrame stack frame` information obtained by a `StackWalker`.
/// signature: Ljava/lang/Enum<Ljava/lang/StackWalker$Option;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker.Option>
/// java: java.lang.StackWalker$Option
pub struct StackWalker_Option(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StackWalker_Option with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StackWalker_Option with fn from_jobject(obj) {
  StackWalker_Option(obj)
}

///|
pub impl @JniRuntime.JavaObject for StackWalker_Option with fn static_class_name() {
  Some(b"java/lang/StackWalker$Option")
}

///|
pub impl Eq for StackWalker_Option with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StackWalker_Option with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StackWalker_Option with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StackWalker_Option with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StackWalker_Option with Eq::{equal, not_equal}

///|
pub extend StackWalker_Option with Hash::{hash_combine, hash}

///|
pub extend StackWalker_Option with Show::{output, to_string}

///|
pub impl @debug.Debug for StackWalker_Option with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StackWalker_Option",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StackWalker_Option with @debug.Debug::{to_repr}

///|
pub(open) trait IsStackWalker_Option {
  fn as_stack_walker_option(Self) -> StackWalker_Option
}

///|
pub impl IsStackWalker_Option for StackWalker_Option with fn as_stack_walker_option(
  self,
) {
  self
}

///|
pub extend StackWalker_Option with IsStackWalker_Option::{
  as_stack_walker_option,
}

///|
pub fn StackWalker_Option::as_serializable(
  self : StackWalker_Option,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsComparable for StackWalker_Option with fn as_comparable(self) {
  Comparable::from_jobject(self.0)
}

///|
pub extend StackWalker_Option with IsComparable::{as_comparable}

///|
pub impl IsEnum for StackWalker_Option with fn as_enum(self) {
  Enum::from_jobject(self.0)
}

///|
pub extend StackWalker_Option with IsEnum::{as_enum}

///|
pub impl IsObject for StackWalker_Option with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend StackWalker_Option with IsObject::{as_object}

///|
let f_stack_walker_option__retain_class_reference : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/StackWalker$Option", b"RETAIN_CLASS_REFERENCE", b"Ljava/lang/StackWalker$Option;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker.Option#RETAIN_CLASS_REFERENCE>
pub fn StackWalker_Option::get_retain_class_reference() -> StackWalker_Option raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_stack_walker_option__retain_class_reference.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      StackWalker_Option::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StackWalker_Option::from_jobject(obj)
  }
}

///|
pub fn StackWalker_Option::retain_class_reference_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_stack_walker_option__show_hidden_frames : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/StackWalker$Option", b"SHOW_HIDDEN_FRAMES", b"Ljava/lang/StackWalker$Option;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker.Option#SHOW_HIDDEN_FRAMES>
pub fn StackWalker_Option::get_show_hidden_frames() -> StackWalker_Option raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_stack_walker_option__show_hidden_frames.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      StackWalker_Option::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StackWalker_Option::from_jobject(obj)
  }
}

///|
pub fn StackWalker_Option::show_hidden_frames_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_stack_walker_option__show_reflect_frames : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/StackWalker$Option", b"SHOW_REFLECT_FRAMES", b"Ljava/lang/StackWalker$Option;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker.Option#SHOW_REFLECT_FRAMES>
pub fn StackWalker_Option::get_show_reflect_frames() -> StackWalker_Option raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_stack_walker_option__show_reflect_frames.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      StackWalker_Option::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StackWalker_Option::from_jobject(obj)
  }
}

///|
pub fn StackWalker_Option::show_reflect_frames_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_stack_walker_option__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackWalker$Option", b"valueOf", b"(Ljava/lang/String;)Ljava/lang/StackWalker$Option;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker.Option#valueOf(java.lang.String)>
pub fn StackWalker_Option::value_of(
  name : String,
) -> StackWalker_Option? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_stack_walker_option__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_stack_walker_option__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_stack_walker_option__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(StackWalker_Option::from_jobject(obj))
  }
}

///|
pub fn StackWalker_Option::value_of_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_stack_walker_option__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackWalker$Option", b"values", b"()[Ljava/lang/StackWalker$Option;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker.Option#values()>
pub fn StackWalker_Option::values() -> @JniRuntime.JObjectArray[
  StackWalker_Option,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_stack_walker_option__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn StackWalker_Option::values_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] StackWalker_Option::cast(
  obj : T,
) -> StackWalker_Option? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn StackWalker_Option::name(self : StackWalker_Option) -> String {
  let super_ : Enum[StackWalker_Option] = Enum::from_jobject(self.0)
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn StackWalker_Option::ordinal(self : StackWalker_Option) -> Int32 {
  let super_ : Enum[StackWalker_Option] = Enum::from_jobject(self.0)
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn StackWalker_Option::to_string_(self : StackWalker_Option) -> String {
  let super_ : Enum[StackWalker_Option] = Enum::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : IsObject] StackWalker_Option::equals(
  self : StackWalker_Option,
  other : T?,
) -> Bool {
  let super_ : Enum[StackWalker_Option] = Enum::from_jobject(self.0)
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn StackWalker_Option::hash_code(self : StackWalker_Option) -> Int32 {
  let super_ : Enum[StackWalker_Option] = Enum::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn StackWalker_Option::clone(
  self : StackWalker_Option,
) -> Object raise @JniRuntime.JniError {
  let super_ : Enum[StackWalker_Option] = Enum::from_jobject(self.0)
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsStackWalker_Option] StackWalker_Option::compare_to(
  self : StackWalker_Option,
  o : T,
) -> Int32 {
  let super_ : Enum[StackWalker_Option] = Enum::from_jobject(self.0)
  super_.compare_to(o.as_stack_walker_option())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn StackWalker_Option::declaring_class(
  self : StackWalker_Option,
) -> Class[StackWalker_Option] {
  let super_ : Enum[StackWalker_Option] = Enum::from_jobject(self.0)
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn StackWalker_Option::finalize(self : StackWalker_Option) -> Unit {
  let super_ : Enum[StackWalker_Option] = Enum::from_jobject(self.0)
  super_.finalize()
}
