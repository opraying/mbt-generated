///|
/// The set of callback APIs that are common to all application components (`android.app.Activity`, `android.app.Service`, `ContentProvider`, and `android.app.Application`).
/// Docs: <https://developer.android.com/reference/android/content/ComponentCallbacks>
/// java: android.content.ComponentCallbacks
pub struct ComponentCallbacks(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComponentCallbacks with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComponentCallbacks with fn from_jobject(obj) {
  ComponentCallbacks(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComponentCallbacks with fn static_class_name() {
  Some(b"android/content/ComponentCallbacks")
}

///|
pub impl Eq for ComponentCallbacks with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComponentCallbacks with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComponentCallbacks with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComponentCallbacks with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComponentCallbacks with Eq::{equal, not_equal}

///|
pub extend ComponentCallbacks with Hash::{hash_combine, hash}

///|
pub extend ComponentCallbacks with Show::{output, to_string}

///|
pub impl @debug.Debug for ComponentCallbacks with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComponentCallbacks",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComponentCallbacks with @debug.Debug::{to_repr}

///|
pub(open) trait IsComponentCallbacks {
  fn as_component_callbacks(Self) -> ComponentCallbacks
}

///|
pub impl IsComponentCallbacks for ComponentCallbacks with fn as_component_callbacks(
  self,
) {
  self
}

///|
pub extend ComponentCallbacks with IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @JavaLang.IsObject for ComponentCallbacks with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComponentCallbacks with @JavaLang.IsObject::{as_object}

///|
let m_component_callbacks__on_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentCallbacks", b"onConfigurationChanged", b"(Landroid/content/res/Configuration;)V",
  false,
)

///|
/// Called by the system when the device configuration changes while your component is running.
/// Docs: <https://developer.android.com/reference/android/content/ComponentCallbacks#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ComponentCallbacks::on_configuration_changed(
  self : ComponentCallbacks,
  new_config : T,
) -> Unit {
  m_component_callbacks__on_configuration_changed.invoke_void_obj(
    self.0,
    new_config.as_configuration().as_jobject(),
  )
}

///|
let m_component_callbacks__on_low_memory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentCallbacks", b"onLowMemory", b"()V", false,
)

///|
/// This is called when the overall system is running low on memory, and actively running processes should trim their memory usage.
/// Docs: <https://developer.android.com/reference/android/content/ComponentCallbacks#onLowMemory()>
pub fn ComponentCallbacks::on_low_memory(self : ComponentCallbacks) -> Unit {
  m_component_callbacks__on_low_memory.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ComponentCallbacks::cast(
  obj : T,
) -> ComponentCallbacks? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.content.ComponentCallbacks`.
pub fn ComponentCallbacks::implement(
  on_configuration_changed? : (@AndroidContentRes.Configuration) -> Unit raise?,
  on_low_memory? : () -> Unit raise?,
) -> ComponentCallbacks raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/content/ComponentCallbacks"],
    (__sig, __args) => {
      if __sig == "onConfigurationChanged(Landroid/content/res/Configuration;)V" &&
        __args.length() >= 1 {
        match on_configuration_changed {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidContentRes.Configuration = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidContentRes.Configuration::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) => @AndroidContentRes.Configuration::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onLowMemory()V" {
        match on_low_memory {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else {
        None
      }
    },
  )
  ComponentCallbacks::from_jobject(__proxy)
}
