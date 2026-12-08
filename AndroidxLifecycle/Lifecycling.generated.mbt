///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycling>
/// java: androidx.lifecycle.Lifecycling
pub struct Lifecycling(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Lifecycling with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Lifecycling with fn from_jobject(obj) {
  Lifecycling(obj)
}

///|
pub impl @JniRuntime.JavaObject for Lifecycling with fn static_class_name() {
  Some(b"androidx/lifecycle/Lifecycling")
}

///|
pub impl Eq for Lifecycling with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Lifecycling with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Lifecycling with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Lifecycling with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Lifecycling with Eq::{equal, not_equal}

///|
pub extend Lifecycling with Hash::{hash_combine, hash}

///|
pub extend Lifecycling with Show::{output, to_string}

///|
pub impl @debug.Debug for Lifecycling with fn to_repr(self) {
  @debug.Repr::opaque_("Lifecycling", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Lifecycling with @debug.Debug::{to_repr}

///|
pub(open) trait IsLifecycling {
  fn as_lifecycling(Self) -> Lifecycling
}

///|
pub impl IsLifecycling for Lifecycling with fn as_lifecycling(self) {
  self
}

///|
pub extend Lifecycling with IsLifecycling::{as_lifecycling}

///|
pub impl @JavaLang.IsObject for Lifecycling with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Lifecycling with @JavaLang.IsObject::{as_object}

///|
let f_lifecycling__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/Lifecycling", b"INSTANCE", b"Landroidx/lifecycle/Lifecycling;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycling#INSTANCE>
pub fn Lifecycling::get_instance() -> Lifecycling {
  match f_lifecycling__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Lifecycling::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Lifecycling::from_jobject(obj)
  }
}

///|
let m_lifecycling__get_adapter_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycling", b"getAdapterName", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycling#getAdapterName(java.lang.String)>
pub fn Lifecycling::get_adapter_name(class_name : String) -> String {
  let args = m_lifecycling__get_adapter_name.borrow_args(1)
  args.set_string(0, class_name)
  let value = m_lifecycling__get_adapter_name.invoke_static_string(args)
  args.drop_locals()
  m_lifecycling__get_adapter_name.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_lifecycling__lifecycle_event_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycling", b"lifecycleEventObserver", b"(Ljava/lang/Object;)Landroidx/lifecycle/LifecycleEventObserver;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycling#lifecycleEventObserver(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Lifecycling::lifecycle_event_observer(
  object : T,
) -> LifecycleEventObserver {
  let value = m_lifecycling__lifecycle_event_observer.invoke_static_obj_obj(
    object.as_object().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LifecycleEventObserver::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LifecycleEventObserver::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Lifecycling::cast(obj : T) -> Lifecycling? {
  @JniRuntime.cast(obj.as_jobject())
}
