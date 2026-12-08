///|
/// signature: Ljava/lang/Enum<Landroidx/lifecycle/Lifecycle$State;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.State>
/// java: androidx.lifecycle.Lifecycle$State
pub struct Lifecycle_State(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Lifecycle_State with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Lifecycle_State with fn from_jobject(obj) {
  Lifecycle_State(obj)
}

///|
pub impl @JniRuntime.JavaObject for Lifecycle_State with fn static_class_name() {
  Some(b"androidx/lifecycle/Lifecycle$State")
}

///|
pub impl Eq for Lifecycle_State with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Lifecycle_State with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Lifecycle_State with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Lifecycle_State with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Lifecycle_State with Eq::{equal, not_equal}

///|
pub extend Lifecycle_State with Hash::{hash_combine, hash}

///|
pub extend Lifecycle_State with Show::{output, to_string}

///|
pub impl @debug.Debug for Lifecycle_State with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Lifecycle_State",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Lifecycle_State with @debug.Debug::{to_repr}

///|
pub(open) trait IsLifecycle_State {
  fn as_lifecycle_state(Self) -> Lifecycle_State
}

///|
pub impl IsLifecycle_State for Lifecycle_State with fn as_lifecycle_state(self) {
  self
}

///|
pub extend Lifecycle_State with IsLifecycle_State::{as_lifecycle_state}

///|
pub impl @JavaIo.IsSerializable for Lifecycle_State with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Lifecycle_State with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Lifecycle_State with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Lifecycle_State with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for Lifecycle_State with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Lifecycle_State with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Lifecycle_State with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Lifecycle_State with @JavaLang.IsObject::{as_object}

///|
let f_lifecycle_state__created : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/Lifecycle$State", b"CREATED", b"Landroidx/lifecycle/Lifecycle$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.State#CREATED>
pub fn Lifecycle_State::get_created() -> Lifecycle_State {
  match f_lifecycle_state__created.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Lifecycle_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Lifecycle_State::from_jobject(obj)
  }
}

///|
let f_lifecycle_state__destroyed : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/Lifecycle$State", b"DESTROYED", b"Landroidx/lifecycle/Lifecycle$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.State#DESTROYED>
pub fn Lifecycle_State::get_destroyed() -> Lifecycle_State {
  match f_lifecycle_state__destroyed.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Lifecycle_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Lifecycle_State::from_jobject(obj)
  }
}

///|
let f_lifecycle_state__initialized : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/Lifecycle$State", b"INITIALIZED", b"Landroidx/lifecycle/Lifecycle$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.State#INITIALIZED>
pub fn Lifecycle_State::get_initialized() -> Lifecycle_State {
  match f_lifecycle_state__initialized.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Lifecycle_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Lifecycle_State::from_jobject(obj)
  }
}

///|
let f_lifecycle_state__resumed : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/Lifecycle$State", b"RESUMED", b"Landroidx/lifecycle/Lifecycle$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.State#RESUMED>
pub fn Lifecycle_State::get_resumed() -> Lifecycle_State {
  match f_lifecycle_state__resumed.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Lifecycle_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Lifecycle_State::from_jobject(obj)
  }
}

///|
let f_lifecycle_state__started : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/Lifecycle$State", b"STARTED", b"Landroidx/lifecycle/Lifecycle$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.State#STARTED>
pub fn Lifecycle_State::get_started() -> Lifecycle_State {
  match f_lifecycle_state__started.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Lifecycle_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Lifecycle_State::from_jobject(obj)
  }
}

///|
let m_lifecycle_state__entries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycle$State", b"getEntries", b"()Lkotlin/enums/EnumEntries;",
  true,
)

///|
/// signature: ()Lkotlin/enums/EnumEntries<Landroidx/lifecycle/Lifecycle$State;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.State#getEntries()>
pub fn Lifecycle_State::entries() -> @KotlinEnums.EnumEntries[Lifecycle_State] {
  let value = m_lifecycle_state__entries.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinEnums.EnumEntries::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinEnums.EnumEntries::from_jobject(obj)
  }
}

///|
let m_lifecycle_state__is_at_least : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycle$State", b"isAtLeast", b"(Landroidx/lifecycle/Lifecycle$State;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.State#isAtLeast(androidx.lifecycle.Lifecycle.State)>
pub fn[T : IsLifecycle_State] Lifecycle_State::is_at_least(
  self : Lifecycle_State,
  state : T,
) -> Bool {
  let value = m_lifecycle_state__is_at_least.invoke_bool_obj(
    self.0,
    state.as_lifecycle_state().as_jobject(),
  )
  value
}

///|
let m_lifecycle_state__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycle$State", b"valueOf", b"(Ljava/lang/String;)Landroidx/lifecycle/Lifecycle$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.State#valueOf(java.lang.String)>
pub fn Lifecycle_State::value_of(name : String) -> Lifecycle_State? {
  let args = m_lifecycle_state__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_lifecycle_state__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_lifecycle_state__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Lifecycle_State::from_jobject(obj))
  }
}

///|
let m_lifecycle_state__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycle$State", b"values", b"()[Landroidx/lifecycle/Lifecycle$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.State#values()>
pub fn Lifecycle_State::values() -> @JniRuntime.JObjectArray[Lifecycle_State]? {
  let value = m_lifecycle_state__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Lifecycle_State::cast(
  obj : T,
) -> Lifecycle_State? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Lifecycle_State::name(self : Lifecycle_State) -> String {
  let super_ : @JavaLang.Enum[Lifecycle_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Lifecycle_State::ordinal(self : Lifecycle_State) -> Int32 {
  let super_ : @JavaLang.Enum[Lifecycle_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Lifecycle_State::to_string_(self : Lifecycle_State) -> String {
  let super_ : @JavaLang.Enum[Lifecycle_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Lifecycle_State::equals(
  self : Lifecycle_State,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Lifecycle_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Lifecycle_State::hash_code(self : Lifecycle_State) -> Int32 {
  let super_ : @JavaLang.Enum[Lifecycle_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Lifecycle_State::clone(
  self : Lifecycle_State,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Lifecycle_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsLifecycle_State] Lifecycle_State::compare_to(
  self : Lifecycle_State,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[Lifecycle_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_lifecycle_state())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Lifecycle_State::declaring_class(
  self : Lifecycle_State,
) -> @JavaLang.Class[Lifecycle_State] {
  let super_ : @JavaLang.Enum[Lifecycle_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Lifecycle_State::finalize(self : Lifecycle_State) -> Unit {
  let super_ : @JavaLang.Enum[Lifecycle_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
