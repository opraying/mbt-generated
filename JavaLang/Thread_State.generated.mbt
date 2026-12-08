///|
/// A thread state. A thread can be in one of the following states: `#NEW` A thread that has not yet started is in this state.
/// signature: Ljava/lang/Enum<Ljava/lang/Thread$State;>;
/// Docs: <https://developer.android.com/reference/java/lang/Thread.State>
/// java: java.lang.Thread$State
pub struct Thread_State(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Thread_State with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Thread_State with fn from_jobject(obj) {
  Thread_State(obj)
}

///|
pub impl @JniRuntime.JavaObject for Thread_State with fn static_class_name() {
  Some(b"java/lang/Thread$State")
}

///|
pub impl Eq for Thread_State with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Thread_State with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Thread_State with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Thread_State with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Thread_State with Eq::{equal, not_equal}

///|
pub extend Thread_State with Hash::{hash_combine, hash}

///|
pub extend Thread_State with Show::{output, to_string}

///|
pub impl @debug.Debug for Thread_State with fn to_repr(self) {
  @debug.Repr::opaque_("Thread_State", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Thread_State with @debug.Debug::{to_repr}

///|
pub(open) trait IsThread_State {
  fn as_thread_state(Self) -> Thread_State
}

///|
pub impl IsThread_State for Thread_State with fn as_thread_state(self) {
  self
}

///|
pub extend Thread_State with IsThread_State::{as_thread_state}

///|
pub fn Thread_State::as_serializable(
  self : Thread_State,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsComparable for Thread_State with fn as_comparable(self) {
  Comparable::from_jobject(self.0)
}

///|
pub extend Thread_State with IsComparable::{as_comparable}

///|
pub impl IsEnum for Thread_State with fn as_enum(self) {
  Enum::from_jobject(self.0)
}

///|
pub extend Thread_State with IsEnum::{as_enum}

///|
pub impl IsObject for Thread_State with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Thread_State with IsObject::{as_object}

///|
let f_thread_state__blocked : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Thread$State", b"BLOCKED", b"Ljava/lang/Thread$State;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Thread.State#BLOCKED>
pub fn Thread_State::get_blocked() -> Thread_State {
  match f_thread_state__blocked.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Thread_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Thread_State::from_jobject(obj)
  }
}

///|
let f_thread_state__new : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Thread$State", b"NEW", b"Ljava/lang/Thread$State;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Thread.State#NEW>
pub fn Thread_State::get_new() -> Thread_State {
  match f_thread_state__new.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Thread_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Thread_State::from_jobject(obj)
  }
}

///|
let f_thread_state__runnable : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Thread$State", b"RUNNABLE", b"Ljava/lang/Thread$State;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Thread.State#RUNNABLE>
pub fn Thread_State::get_runnable() -> Thread_State {
  match f_thread_state__runnable.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Thread_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Thread_State::from_jobject(obj)
  }
}

///|
let f_thread_state__terminated : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Thread$State", b"TERMINATED", b"Ljava/lang/Thread$State;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Thread.State#TERMINATED>
pub fn Thread_State::get_terminated() -> Thread_State {
  match f_thread_state__terminated.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Thread_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Thread_State::from_jobject(obj)
  }
}

///|
let f_thread_state__timed_waiting : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Thread$State", b"TIMED_WAITING", b"Ljava/lang/Thread$State;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Thread.State#TIMED_WAITING>
pub fn Thread_State::get_timed_waiting() -> Thread_State {
  match f_thread_state__timed_waiting.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Thread_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Thread_State::from_jobject(obj)
  }
}

///|
let f_thread_state__waiting : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Thread$State", b"WAITING", b"Ljava/lang/Thread$State;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Thread.State#WAITING>
pub fn Thread_State::get_waiting() -> Thread_State {
  match f_thread_state__waiting.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Thread_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Thread_State::from_jobject(obj)
  }
}

///|
let m_thread_state__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread$State", b"valueOf", b"(Ljava/lang/String;)Ljava/lang/Thread$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Thread.State#valueOf(java.lang.String)>
pub fn Thread_State::value_of(name : String) -> Thread_State? {
  let args = m_thread_state__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_thread_state__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_thread_state__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Thread_State::from_jobject(obj))
  }
}

///|
let m_thread_state__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread$State", b"values", b"()[Ljava/lang/Thread$State;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Thread.State#values()>
pub fn Thread_State::values() -> @JniRuntime.JObjectArray[Thread_State]? {
  let value = m_thread_state__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Thread_State::cast(obj : T) -> Thread_State? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Thread_State::name(self : Thread_State) -> String {
  let super_ : Enum[Thread_State] = Enum::from_jobject(self.0)
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Thread_State::ordinal(self : Thread_State) -> Int32 {
  let super_ : Enum[Thread_State] = Enum::from_jobject(self.0)
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Thread_State::to_string_(self : Thread_State) -> String {
  let super_ : Enum[Thread_State] = Enum::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : IsObject] Thread_State::equals(
  self : Thread_State,
  other : T?,
) -> Bool {
  let super_ : Enum[Thread_State] = Enum::from_jobject(self.0)
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Thread_State::hash_code(self : Thread_State) -> Int32 {
  let super_ : Enum[Thread_State] = Enum::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Thread_State::clone(
  self : Thread_State,
) -> Object raise @JniRuntime.JniError {
  let super_ : Enum[Thread_State] = Enum::from_jobject(self.0)
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsThread_State] Thread_State::compare_to(
  self : Thread_State,
  o : T,
) -> Int32 {
  let super_ : Enum[Thread_State] = Enum::from_jobject(self.0)
  super_.compare_to(o.as_thread_state())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Thread_State::declaring_class(
  self : Thread_State,
) -> Class[Thread_State] {
  let super_ : Enum[Thread_State] = Enum::from_jobject(self.0)
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Thread_State::finalize(self : Thread_State) -> Unit {
  let super_ : Enum[Thread_State] = Enum::from_jobject(self.0)
  super_.finalize()
}
