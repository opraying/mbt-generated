///|
/// An implementation of a ContentObserver that takes care of connecting it to the Loader to have the loader re-load its data when the observer is told it has changed.
/// Docs: <https://developer.android.com/reference/android/content/Loader.ForceLoadContentObserver>
/// java: android.content.Loader$ForceLoadContentObserver
pub struct Loader_ForceLoadContentObserver(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Loader_ForceLoadContentObserver with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Loader_ForceLoadContentObserver with fn from_jobject(
  obj,
) {
  Loader_ForceLoadContentObserver(obj)
}

///|
pub impl @JniRuntime.JavaObject for Loader_ForceLoadContentObserver with fn static_class_name() {
  Some(b"android/content/Loader$ForceLoadContentObserver")
}

///|
pub impl Eq for Loader_ForceLoadContentObserver with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Loader_ForceLoadContentObserver with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Loader_ForceLoadContentObserver with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Loader_ForceLoadContentObserver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Loader_ForceLoadContentObserver with Eq::{equal, not_equal}

///|
pub extend Loader_ForceLoadContentObserver with Hash::{hash_combine, hash}

///|
pub extend Loader_ForceLoadContentObserver with Show::{output, to_string}

///|
pub impl @debug.Debug for Loader_ForceLoadContentObserver with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Loader_ForceLoadContentObserver",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Loader_ForceLoadContentObserver with @debug.Debug::{to_repr}

///|
pub(open) trait IsLoader_ForceLoadContentObserver {
  fn as_loader_force_load_content_observer(Self) -> Loader_ForceLoadContentObserver
}

///|
pub impl IsLoader_ForceLoadContentObserver for Loader_ForceLoadContentObserver with fn as_loader_force_load_content_observer(
  self,
) {
  self
}

///|
pub extend Loader_ForceLoadContentObserver with IsLoader_ForceLoadContentObserver::{
  as_loader_force_load_content_observer,
}

///|
pub fn Loader_ForceLoadContentObserver::as_content_observer(
  self : Loader_ForceLoadContentObserver,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @JavaLang.IsObject for Loader_ForceLoadContentObserver with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Loader_ForceLoadContentObserver with @JavaLang.IsObject::{as_object}

///|
let m_loader_force_load_content_observer__deliver_self_notifications : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader$ForceLoadContentObserver", b"deliverSelfNotifications",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Loader.ForceLoadContentObserver#deliverSelfNotifications()>
pub fn Loader_ForceLoadContentObserver::deliver_self_notifications(
  self : Loader_ForceLoadContentObserver,
) -> Bool {
  let value = m_loader_force_load_content_observer__deliver_self_notifications.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_loader_force_load_content_observer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader$ForceLoadContentObserver", b"<init>", b"(Landroid/content/Loader;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Loader.ForceLoadContentObserver#ForceLoadContentObserver(android.content.Loader)>
pub fn[T : IsLoader] Loader_ForceLoadContentObserver::new(
  arg0 : T,
) -> Loader_ForceLoadContentObserver {
  let made = m_loader_force_load_content_observer__new.invoke_new_obj(
    arg0.as_loader().as_jobject(),
  )
  match made {
    Some(obj) => Loader_ForceLoadContentObserver::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Loader_ForceLoadContentObserver::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_loader_force_load_content_observer__on_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader$ForceLoadContentObserver", b"onChange", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Loader.ForceLoadContentObserver#onChange(boolean)>
pub fn Loader_ForceLoadContentObserver::on_change(
  self : Loader_ForceLoadContentObserver,
  self_change : Bool,
) -> Unit {
  m_loader_force_load_content_observer__on_change.invoke_void_bool(
    self.0,
    self_change,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Loader_ForceLoadContentObserver::cast(
  obj : T,
) -> Loader_ForceLoadContentObserver? {
  @JniRuntime.cast(obj.as_jobject())
}
