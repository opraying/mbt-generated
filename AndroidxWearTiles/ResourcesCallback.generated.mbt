///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourcesCallback>
/// java: androidx.wear.tiles.ResourcesCallback
pub struct ResourcesCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourcesCallback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourcesCallback with fn from_jobject(obj) {
  ResourcesCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourcesCallback with fn static_class_name() {
  Some(b"androidx/wear/tiles/ResourcesCallback")
}

///|
pub impl Eq for ResourcesCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourcesCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourcesCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourcesCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourcesCallback with Eq::{equal, not_equal}

///|
pub extend ResourcesCallback with Hash::{hash_combine, hash}

///|
pub extend ResourcesCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourcesCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ResourcesCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourcesCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourcesCallback {
  fn as_resources_callback(Self) -> ResourcesCallback
}

///|
pub impl IsResourcesCallback for ResourcesCallback with fn as_resources_callback(
  self,
) {
  self
}

///|
pub extend ResourcesCallback with IsResourcesCallback::{as_resources_callback}

///|
pub impl @AndroidOs.IsIInterface for ResourcesCallback with fn as_i_interface(
  self,
) {
  @AndroidOs.IInterface::from_jobject(self.0)
}

///|
pub extend ResourcesCallback with @AndroidOs.IsIInterface::{as_i_interface}

///|
pub impl @JavaLang.IsObject for ResourcesCallback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourcesCallback with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourcesCallback#DESCRIPTOR>
pub const ResourcesCallback_DESCRIPTOR : String = "androidx.wear.tiles.ResourcesCallback"

///|
let m_resources_callback__update_resources : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourcesCallback", b"updateResources", b"(Landroidx/wear/tiles/ResourcesData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourcesCallback#updateResources(androidx.wear.tiles.ResourcesData)>
pub fn[T : IsResourcesData] ResourcesCallback::update_resources(
  self : ResourcesCallback,
  resourcesData : T,
) -> Unit raise @JniRuntime.JniError {
  m_resources_callback__update_resources.invoke_void_obj(
    self.0,
    resourcesData.as_resources_data().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourcesCallback::cast(
  obj : T,
) -> ResourcesCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Retrieve the Binder object associated with this interface.
/// Docs: <https://developer.android.com/reference/android/os/IInterface#asBinder()>
pub fn ResourcesCallback::as_binder(
  self : ResourcesCallback,
) -> @AndroidOs.IBinder? {
  self.as_i_interface().as_binder()
}

///|
/// Proxy implementing `androidx.wear.tiles.ResourcesCallback`.
pub fn ResourcesCallback::implement(
  update_resources? : (ResourcesData?) -> Unit raise?,
  as_binder? : () -> @AndroidOs.IBinder? raise?,
) -> ResourcesCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/tiles/ResourcesCallback"],
    (__sig, __args) => {
      if __sig == "updateResources(Landroidx/wear/tiles/ResourcesData;)V" &&
        __args.length() >= 1 {
        match update_resources {
          None => None
          Some(__cb) => {
            let __a0 : ResourcesData? = match __args[0] {
              None => None
              Some(obj) => Some(ResourcesData::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "asBinder()Landroid/os/IBinder;" {
        match as_binder {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else {
        None
      }
    },
  )
  ResourcesCallback::from_jobject(__proxy)
}
