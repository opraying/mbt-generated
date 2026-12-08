///|
/// Extended `ComponentCallbacks` interface with a new callback for finer-grained memory management.
/// Docs: <https://developer.android.com/reference/android/content/ComponentCallbacks2>
/// java: android.content.ComponentCallbacks2
pub struct ComponentCallbacks2(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComponentCallbacks2 with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComponentCallbacks2 with fn from_jobject(
  obj,
) {
  ComponentCallbacks2(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComponentCallbacks2 with fn static_class_name() {
  Some(b"android/content/ComponentCallbacks2")
}

///|
pub impl Eq for ComponentCallbacks2 with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComponentCallbacks2 with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComponentCallbacks2 with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComponentCallbacks2 with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComponentCallbacks2 with Eq::{equal, not_equal}

///|
pub extend ComponentCallbacks2 with Hash::{hash_combine, hash}

///|
pub extend ComponentCallbacks2 with Show::{output, to_string}

///|
pub impl @debug.Debug for ComponentCallbacks2 with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComponentCallbacks2",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComponentCallbacks2 with @debug.Debug::{to_repr}

///|
pub(open) trait IsComponentCallbacks2 {
  fn as_component_callbacks2(Self) -> ComponentCallbacks2
}

///|
pub impl IsComponentCallbacks2 for ComponentCallbacks2 with fn as_component_callbacks2(
  self,
) {
  self
}

///|
pub extend ComponentCallbacks2 with IsComponentCallbacks2::{
  as_component_callbacks2,
}

///|
pub impl IsComponentCallbacks for ComponentCallbacks2 with fn as_component_callbacks(
  self,
) {
  ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend ComponentCallbacks2 with IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @JavaLang.IsObject for ComponentCallbacks2 with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComponentCallbacks2 with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/content/ComponentCallbacks2#TRIM_MEMORY_BACKGROUND>
pub const ComponentCallbacks2_TRIM_MEMORY_BACKGROUND : Int32 = 40

///|
/// Docs: <https://developer.android.com/reference/android/content/ComponentCallbacks2#TRIM_MEMORY_COMPLETE>
pub const ComponentCallbacks2_TRIM_MEMORY_COMPLETE : Int32 = 80

///|
/// Docs: <https://developer.android.com/reference/android/content/ComponentCallbacks2#TRIM_MEMORY_MODERATE>
pub const ComponentCallbacks2_TRIM_MEMORY_MODERATE : Int32 = 60

///|
/// Docs: <https://developer.android.com/reference/android/content/ComponentCallbacks2#TRIM_MEMORY_RUNNING_CRITICAL>
pub const ComponentCallbacks2_TRIM_MEMORY_RUNNING_CRITICAL : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/content/ComponentCallbacks2#TRIM_MEMORY_RUNNING_LOW>
pub const ComponentCallbacks2_TRIM_MEMORY_RUNNING_LOW : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/content/ComponentCallbacks2#TRIM_MEMORY_RUNNING_MODERATE>
pub const ComponentCallbacks2_TRIM_MEMORY_RUNNING_MODERATE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/content/ComponentCallbacks2#TRIM_MEMORY_UI_HIDDEN>
pub const ComponentCallbacks2_TRIM_MEMORY_UI_HIDDEN : Int32 = 20

///|
let m_component_callbacks2__on_trim_memory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ComponentCallbacks2", b"onTrimMemory", b"(I)V", false,
)

///|
/// Called when the operating system has determined that it is a good time for a process to trim unneeded memory from its process.
/// Docs: <https://developer.android.com/reference/android/content/ComponentCallbacks2#onTrimMemory(int)>
pub fn ComponentCallbacks2::on_trim_memory(
  self : ComponentCallbacks2,
  level : Int32,
) -> Unit {
  m_component_callbacks2__on_trim_memory.invoke_void_i32(self.0, level)
}

///|
pub fn[T : @JniRuntime.JavaObject] ComponentCallbacks2::cast(
  obj : T,
) -> ComponentCallbacks2? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Called by the system when the device configuration changes while your component is running.
/// Docs: <https://developer.android.com/reference/android/content/ComponentCallbacks#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ComponentCallbacks2::on_configuration_changed(
  self : ComponentCallbacks2,
  new_config : T,
) -> Unit {
  self.as_component_callbacks().on_configuration_changed(new_config)
}

///|
/// This is called when the overall system is running low on memory, and actively running processes should trim their memory usage.
/// Docs: <https://developer.android.com/reference/android/content/ComponentCallbacks#onLowMemory()>
pub fn ComponentCallbacks2::on_low_memory(self : ComponentCallbacks2) -> Unit {
  self.as_component_callbacks().on_low_memory()
}

///|
/// Proxy implementing `android.content.ComponentCallbacks2`.
pub fn ComponentCallbacks2::implement(
  on_trim_memory? : (Int32) -> Unit raise?,
  on_configuration_changed? : (@AndroidContentRes.Configuration) -> Unit raise?,
  on_low_memory? : () -> Unit raise?,
) -> ComponentCallbacks2 raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/content/ComponentCallbacks2"],
    (__sig, __args) => {
      if __sig == "onTrimMemory(I)V" && __args.length() >= 1 {
        match on_trim_memory {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "onConfigurationChanged(Landroid/content/res/Configuration;)V" &&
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
  ComponentCallbacks2::from_jobject(__proxy)
}
