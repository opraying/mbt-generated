///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.Event.Companion>
/// java: androidx.lifecycle.Lifecycle$Event$Companion
pub struct Lifecycle_Event_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Lifecycle_Event_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Lifecycle_Event_Companion with fn from_jobject(
  obj,
) {
  Lifecycle_Event_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for Lifecycle_Event_Companion with fn static_class_name() {
  Some(b"androidx/lifecycle/Lifecycle$Event$Companion")
}

///|
pub impl Eq for Lifecycle_Event_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Lifecycle_Event_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Lifecycle_Event_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Lifecycle_Event_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Lifecycle_Event_Companion with Eq::{equal, not_equal}

///|
pub extend Lifecycle_Event_Companion with Hash::{hash_combine, hash}

///|
pub extend Lifecycle_Event_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for Lifecycle_Event_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Lifecycle_Event_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Lifecycle_Event_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsLifecycle_Event_Companion {
  fn as_lifecycle_event_companion(Self) -> Lifecycle_Event_Companion
}

///|
pub impl IsLifecycle_Event_Companion for Lifecycle_Event_Companion with fn as_lifecycle_event_companion(
  self,
) {
  self
}

///|
pub extend Lifecycle_Event_Companion with IsLifecycle_Event_Companion::{
  as_lifecycle_event_companion,
}

///|
pub impl @JavaLang.IsObject for Lifecycle_Event_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Lifecycle_Event_Companion with @JavaLang.IsObject::{as_object}

///|
let m_lifecycle_event_companion__down_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycle$Event$Companion", b"downFrom", b"(Landroidx/lifecycle/Lifecycle$State;)Landroidx/lifecycle/Lifecycle$Event;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.Event.Companion#downFrom(androidx.lifecycle.Lifecycle.State)>
pub fn[T : IsLifecycle_State] Lifecycle_Event_Companion::down_from(
  self : Lifecycle_Event_Companion,
  state : T,
) -> Lifecycle_Event? {
  let value = m_lifecycle_event_companion__down_from.invoke_obj_obj(
    self.0,
    state.as_lifecycle_state().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Lifecycle_Event::from_jobject(obj))
  }
}

///|
let m_lifecycle_event_companion__down_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycle$Event$Companion", b"downTo", b"(Landroidx/lifecycle/Lifecycle$State;)Landroidx/lifecycle/Lifecycle$Event;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.Event.Companion#downTo(androidx.lifecycle.Lifecycle.State)>
pub fn[T : IsLifecycle_State] Lifecycle_Event_Companion::down_to(
  self : Lifecycle_Event_Companion,
  state : T,
) -> Lifecycle_Event? {
  let value = m_lifecycle_event_companion__down_to.invoke_obj_obj(
    self.0,
    state.as_lifecycle_state().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Lifecycle_Event::from_jobject(obj))
  }
}

///|
let m_lifecycle_event_companion__up_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycle$Event$Companion", b"upFrom", b"(Landroidx/lifecycle/Lifecycle$State;)Landroidx/lifecycle/Lifecycle$Event;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.Event.Companion#upFrom(androidx.lifecycle.Lifecycle.State)>
pub fn[T : IsLifecycle_State] Lifecycle_Event_Companion::up_from(
  self : Lifecycle_Event_Companion,
  state : T,
) -> Lifecycle_Event? {
  let value = m_lifecycle_event_companion__up_from.invoke_obj_obj(
    self.0,
    state.as_lifecycle_state().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Lifecycle_Event::from_jobject(obj))
  }
}

///|
let m_lifecycle_event_companion__up_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycle$Event$Companion", b"upTo", b"(Landroidx/lifecycle/Lifecycle$State;)Landroidx/lifecycle/Lifecycle$Event;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle.Event.Companion#upTo(androidx.lifecycle.Lifecycle.State)>
pub fn[T : IsLifecycle_State] Lifecycle_Event_Companion::up_to(
  self : Lifecycle_Event_Companion,
  state : T,
) -> Lifecycle_Event? {
  let value = m_lifecycle_event_companion__up_to.invoke_obj_obj(
    self.0,
    state.as_lifecycle_state().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Lifecycle_Event::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Lifecycle_Event_Companion::cast(
  obj : T,
) -> Lifecycle_Event_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
