///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/DefaultLifecycleObserver>
/// java: androidx.lifecycle.DefaultLifecycleObserver
pub struct DefaultLifecycleObserver(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DefaultLifecycleObserver with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DefaultLifecycleObserver with fn from_jobject(
  obj,
) {
  DefaultLifecycleObserver(obj)
}

///|
pub impl @JniRuntime.JavaObject for DefaultLifecycleObserver with fn static_class_name() {
  Some(b"androidx/lifecycle/DefaultLifecycleObserver")
}

///|
pub impl Eq for DefaultLifecycleObserver with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DefaultLifecycleObserver with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DefaultLifecycleObserver with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DefaultLifecycleObserver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DefaultLifecycleObserver with Eq::{equal, not_equal}

///|
pub extend DefaultLifecycleObserver with Hash::{hash_combine, hash}

///|
pub extend DefaultLifecycleObserver with Show::{output, to_string}

///|
pub impl @debug.Debug for DefaultLifecycleObserver with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DefaultLifecycleObserver",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DefaultLifecycleObserver with @debug.Debug::{to_repr}

///|
pub(open) trait IsDefaultLifecycleObserver {
  fn as_default_lifecycle_observer(Self) -> DefaultLifecycleObserver
}

///|
pub impl IsDefaultLifecycleObserver for DefaultLifecycleObserver with fn as_default_lifecycle_observer(
  self,
) {
  self
}

///|
pub extend DefaultLifecycleObserver with IsDefaultLifecycleObserver::{
  as_default_lifecycle_observer,
}

///|
pub impl IsLifecycleObserver for DefaultLifecycleObserver with fn as_lifecycle_observer(
  self,
) {
  LifecycleObserver::from_jobject(self.0)
}

///|
pub extend DefaultLifecycleObserver with IsLifecycleObserver::{
  as_lifecycle_observer,
}

///|
pub impl @JavaLang.IsObject for DefaultLifecycleObserver with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DefaultLifecycleObserver with @JavaLang.IsObject::{as_object}

///|
let m_default_lifecycle_observer__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/DefaultLifecycleObserver", b"onCreate", b"(Landroidx/lifecycle/LifecycleOwner;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/DefaultLifecycleObserver#onCreate(androidx.lifecycle.LifecycleOwner)>
pub fn[T : IsLifecycleOwner] DefaultLifecycleObserver::on_create(
  self : DefaultLifecycleObserver,
  owner : T,
) -> Unit {
  m_default_lifecycle_observer__on_create.invoke_void_obj(
    self.0,
    owner.as_lifecycle_owner().as_jobject(),
  )
}

///|
let m_default_lifecycle_observer__on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/DefaultLifecycleObserver", b"onDestroy", b"(Landroidx/lifecycle/LifecycleOwner;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/DefaultLifecycleObserver#onDestroy(androidx.lifecycle.LifecycleOwner)>
pub fn[T : IsLifecycleOwner] DefaultLifecycleObserver::on_destroy(
  self : DefaultLifecycleObserver,
  owner : T,
) -> Unit {
  m_default_lifecycle_observer__on_destroy.invoke_void_obj(
    self.0,
    owner.as_lifecycle_owner().as_jobject(),
  )
}

///|
let m_default_lifecycle_observer__on_pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/DefaultLifecycleObserver", b"onPause", b"(Landroidx/lifecycle/LifecycleOwner;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/DefaultLifecycleObserver#onPause(androidx.lifecycle.LifecycleOwner)>
pub fn[T : IsLifecycleOwner] DefaultLifecycleObserver::on_pause(
  self : DefaultLifecycleObserver,
  owner : T,
) -> Unit {
  m_default_lifecycle_observer__on_pause.invoke_void_obj(
    self.0,
    owner.as_lifecycle_owner().as_jobject(),
  )
}

///|
let m_default_lifecycle_observer__on_resume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/DefaultLifecycleObserver", b"onResume", b"(Landroidx/lifecycle/LifecycleOwner;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/DefaultLifecycleObserver#onResume(androidx.lifecycle.LifecycleOwner)>
pub fn[T : IsLifecycleOwner] DefaultLifecycleObserver::on_resume(
  self : DefaultLifecycleObserver,
  owner : T,
) -> Unit {
  m_default_lifecycle_observer__on_resume.invoke_void_obj(
    self.0,
    owner.as_lifecycle_owner().as_jobject(),
  )
}

///|
let m_default_lifecycle_observer__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/DefaultLifecycleObserver", b"onStart", b"(Landroidx/lifecycle/LifecycleOwner;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/DefaultLifecycleObserver#onStart(androidx.lifecycle.LifecycleOwner)>
pub fn[T : IsLifecycleOwner] DefaultLifecycleObserver::on_start(
  self : DefaultLifecycleObserver,
  owner : T,
) -> Unit {
  m_default_lifecycle_observer__on_start.invoke_void_obj(
    self.0,
    owner.as_lifecycle_owner().as_jobject(),
  )
}

///|
let m_default_lifecycle_observer__on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/DefaultLifecycleObserver", b"onStop", b"(Landroidx/lifecycle/LifecycleOwner;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/DefaultLifecycleObserver#onStop(androidx.lifecycle.LifecycleOwner)>
pub fn[T : IsLifecycleOwner] DefaultLifecycleObserver::on_stop(
  self : DefaultLifecycleObserver,
  owner : T,
) -> Unit {
  m_default_lifecycle_observer__on_stop.invoke_void_obj(
    self.0,
    owner.as_lifecycle_owner().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] DefaultLifecycleObserver::cast(
  obj : T,
) -> DefaultLifecycleObserver? {
  @JniRuntime.cast(obj.as_jobject())
}
