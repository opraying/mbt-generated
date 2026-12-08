///|
/// signature: Ljava/lang/Enum<Landroidx/lifecycle/Lifecycle$Event;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.Event>
/// java: androidx.lifecycle.Lifecycle$Event
pub struct Lifecycle_Event(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Lifecycle_Event with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Lifecycle_Event with fn from_jobject(obj) {
  Lifecycle_Event(obj)
}

///|
pub impl @JniRuntime.JavaObject for Lifecycle_Event with fn static_class_name() {
  Some(b"androidx/lifecycle/Lifecycle$Event")
}

///|
pub impl Eq for Lifecycle_Event with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Lifecycle_Event with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Lifecycle_Event with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Lifecycle_Event with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Lifecycle_Event with Eq::{equal, not_equal}

///|
pub extend Lifecycle_Event with Hash::{hash_combine, hash}

///|
pub extend Lifecycle_Event with Show::{output, to_string}

///|
pub impl @debug.Debug for Lifecycle_Event with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Lifecycle_Event",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Lifecycle_Event with @debug.Debug::{to_repr}

///|
pub(open) trait IsLifecycle_Event {
  fn as_lifecycle_event(Self) -> Lifecycle_Event
}

///|
pub impl IsLifecycle_Event for Lifecycle_Event with fn as_lifecycle_event(self) {
  self
}

///|
pub extend Lifecycle_Event with IsLifecycle_Event::{as_lifecycle_event}

///|
pub impl @JavaIo.IsSerializable for Lifecycle_Event with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Lifecycle_Event with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Lifecycle_Event with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Lifecycle_Event with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for Lifecycle_Event with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Lifecycle_Event with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Lifecycle_Event with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Lifecycle_Event with @JavaLang.IsObject::{as_object}

///|
let f_lifecycle_event__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/Lifecycle$Event", b"Companion", b"Landroidx/lifecycle/Lifecycle$Event$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.Event#Companion>
pub fn Lifecycle_Event::get_companion() -> Lifecycle_Event_Companion {
  match f_lifecycle_event__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Lifecycle_Event_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Lifecycle_Event_Companion::from_jobject(obj)
  }
}

///|
let f_lifecycle_event__on_any : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/Lifecycle$Event", b"ON_ANY", b"Landroidx/lifecycle/Lifecycle$Event;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.Event#ON_ANY>
pub fn Lifecycle_Event::get_on_any() -> Lifecycle_Event {
  match f_lifecycle_event__on_any.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Lifecycle_Event::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Lifecycle_Event::from_jobject(obj)
  }
}

///|
let f_lifecycle_event__on_create : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/Lifecycle$Event", b"ON_CREATE", b"Landroidx/lifecycle/Lifecycle$Event;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.Event#ON_CREATE>
pub fn Lifecycle_Event::get_on_create() -> Lifecycle_Event {
  match f_lifecycle_event__on_create.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Lifecycle_Event::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Lifecycle_Event::from_jobject(obj)
  }
}

///|
let f_lifecycle_event__on_destroy : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/Lifecycle$Event", b"ON_DESTROY", b"Landroidx/lifecycle/Lifecycle$Event;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.Event#ON_DESTROY>
pub fn Lifecycle_Event::get_on_destroy() -> Lifecycle_Event {
  match f_lifecycle_event__on_destroy.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Lifecycle_Event::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Lifecycle_Event::from_jobject(obj)
  }
}

///|
let f_lifecycle_event__on_pause : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/Lifecycle$Event", b"ON_PAUSE", b"Landroidx/lifecycle/Lifecycle$Event;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.Event#ON_PAUSE>
pub fn Lifecycle_Event::get_on_pause() -> Lifecycle_Event {
  match f_lifecycle_event__on_pause.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Lifecycle_Event::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Lifecycle_Event::from_jobject(obj)
  }
}

///|
let f_lifecycle_event__on_resume : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/Lifecycle$Event", b"ON_RESUME", b"Landroidx/lifecycle/Lifecycle$Event;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.Event#ON_RESUME>
pub fn Lifecycle_Event::get_on_resume() -> Lifecycle_Event {
  match f_lifecycle_event__on_resume.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Lifecycle_Event::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Lifecycle_Event::from_jobject(obj)
  }
}

///|
let f_lifecycle_event__on_start : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/Lifecycle$Event", b"ON_START", b"Landroidx/lifecycle/Lifecycle$Event;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.Event#ON_START>
pub fn Lifecycle_Event::get_on_start() -> Lifecycle_Event {
  match f_lifecycle_event__on_start.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Lifecycle_Event::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Lifecycle_Event::from_jobject(obj)
  }
}

///|
let f_lifecycle_event__on_stop : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/Lifecycle$Event", b"ON_STOP", b"Landroidx/lifecycle/Lifecycle$Event;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.Event#ON_STOP>
pub fn Lifecycle_Event::get_on_stop() -> Lifecycle_Event {
  match f_lifecycle_event__on_stop.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Lifecycle_Event::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Lifecycle_Event::from_jobject(obj)
  }
}

///|
let m_lifecycle_event__down_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycle$Event", b"downFrom", b"(Landroidx/lifecycle/Lifecycle$State;)Landroidx/lifecycle/Lifecycle$Event;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.Event#downFrom(androidx.lifecycle.Lifecycle.State)>
pub fn[T : IsLifecycle_State] Lifecycle_Event::down_from(
  state : T,
) -> Lifecycle_Event? {
  let value = m_lifecycle_event__down_from.invoke_static_obj_obj(
    state.as_lifecycle_state().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Lifecycle_Event::from_jobject(obj))
  }
}

///|
let m_lifecycle_event__down_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycle$Event", b"downTo", b"(Landroidx/lifecycle/Lifecycle$State;)Landroidx/lifecycle/Lifecycle$Event;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.Event#downTo(androidx.lifecycle.Lifecycle.State)>
pub fn[T : IsLifecycle_State] Lifecycle_Event::down_to(
  state : T,
) -> Lifecycle_Event? {
  let value = m_lifecycle_event__down_to.invoke_static_obj_obj(
    state.as_lifecycle_state().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Lifecycle_Event::from_jobject(obj))
  }
}

///|
let m_lifecycle_event__entries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycle$Event", b"getEntries", b"()Lkotlin/enums/EnumEntries;",
  true,
)

///|
/// signature: ()Lkotlin/enums/EnumEntries<Landroidx/lifecycle/Lifecycle$Event;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.Event#getEntries()>
pub fn Lifecycle_Event::entries() -> @KotlinEnums.EnumEntries[Lifecycle_Event] {
  let value = m_lifecycle_event__entries.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinEnums.EnumEntries::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinEnums.EnumEntries::from_jobject(obj)
  }
}

///|
let m_lifecycle_event__target_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycle$Event", b"getTargetState", b"()Landroidx/lifecycle/Lifecycle$State;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.Event#getTargetState()>
pub fn Lifecycle_Event::target_state(self : Lifecycle_Event) -> Lifecycle_State {
  let value = m_lifecycle_event__target_state.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Lifecycle_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Lifecycle_State::from_jobject(obj)
  }
}

///|
let m_lifecycle_event__up_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycle$Event", b"upFrom", b"(Landroidx/lifecycle/Lifecycle$State;)Landroidx/lifecycle/Lifecycle$Event;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.Event#upFrom(androidx.lifecycle.Lifecycle.State)>
pub fn[T : IsLifecycle_State] Lifecycle_Event::up_from(
  state : T,
) -> Lifecycle_Event? {
  let value = m_lifecycle_event__up_from.invoke_static_obj_obj(
    state.as_lifecycle_state().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Lifecycle_Event::from_jobject(obj))
  }
}

///|
let m_lifecycle_event__up_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycle$Event", b"upTo", b"(Landroidx/lifecycle/Lifecycle$State;)Landroidx/lifecycle/Lifecycle$Event;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.Event#upTo(androidx.lifecycle.Lifecycle.State)>
pub fn[T : IsLifecycle_State] Lifecycle_Event::up_to(
  state : T,
) -> Lifecycle_Event? {
  let value = m_lifecycle_event__up_to.invoke_static_obj_obj(
    state.as_lifecycle_state().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Lifecycle_Event::from_jobject(obj))
  }
}

///|
let m_lifecycle_event__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycle$Event", b"valueOf", b"(Ljava/lang/String;)Landroidx/lifecycle/Lifecycle$Event;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.Event#valueOf(java.lang.String)>
pub fn Lifecycle_Event::value_of(name : String) -> Lifecycle_Event? {
  let args = m_lifecycle_event__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_lifecycle_event__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_lifecycle_event__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Lifecycle_Event::from_jobject(obj))
  }
}

///|
let m_lifecycle_event__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycle$Event", b"values", b"()[Landroidx/lifecycle/Lifecycle$Event;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.Event#values()>
pub fn Lifecycle_Event::values() -> @JniRuntime.JObjectArray[Lifecycle_Event]? {
  let value = m_lifecycle_event__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Lifecycle_Event::cast(
  obj : T,
) -> Lifecycle_Event? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Lifecycle_Event::name(self : Lifecycle_Event) -> String {
  let super_ : @JavaLang.Enum[Lifecycle_Event] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Lifecycle_Event::ordinal(self : Lifecycle_Event) -> Int32 {
  let super_ : @JavaLang.Enum[Lifecycle_Event] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Lifecycle_Event::to_string_(self : Lifecycle_Event) -> String {
  let super_ : @JavaLang.Enum[Lifecycle_Event] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Lifecycle_Event::equals(
  self : Lifecycle_Event,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Lifecycle_Event] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Lifecycle_Event::hash_code(self : Lifecycle_Event) -> Int32 {
  let super_ : @JavaLang.Enum[Lifecycle_Event] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Lifecycle_Event::clone(
  self : Lifecycle_Event,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Lifecycle_Event] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsLifecycle_Event] Lifecycle_Event::compare_to(
  self : Lifecycle_Event,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[Lifecycle_Event] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_lifecycle_event())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Lifecycle_Event::declaring_class(
  self : Lifecycle_Event,
) -> @JavaLang.Class[Lifecycle_Event] {
  let super_ : @JavaLang.Enum[Lifecycle_Event] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Lifecycle_Event::finalize(self : Lifecycle_Event) -> Unit {
  let super_ : @JavaLang.Enum[Lifecycle_Event] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
