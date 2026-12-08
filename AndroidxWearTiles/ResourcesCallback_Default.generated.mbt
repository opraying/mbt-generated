///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourcesCallback.Default>
/// java: androidx.wear.tiles.ResourcesCallback$Default
pub struct ResourcesCallback_Default(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourcesCallback_Default with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourcesCallback_Default with fn from_jobject(
  obj,
) {
  ResourcesCallback_Default(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourcesCallback_Default with fn static_class_name() {
  Some(b"androidx/wear/tiles/ResourcesCallback$Default")
}

///|
pub impl Eq for ResourcesCallback_Default with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourcesCallback_Default with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourcesCallback_Default with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourcesCallback_Default with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourcesCallback_Default with Eq::{equal, not_equal}

///|
pub extend ResourcesCallback_Default with Hash::{hash_combine, hash}

///|
pub extend ResourcesCallback_Default with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourcesCallback_Default with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ResourcesCallback_Default",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourcesCallback_Default with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourcesCallback_Default {
  fn as_resources_callback_default(Self) -> ResourcesCallback_Default
}

///|
pub impl IsResourcesCallback_Default for ResourcesCallback_Default with fn as_resources_callback_default(
  self,
) {
  self
}

///|
pub extend ResourcesCallback_Default with IsResourcesCallback_Default::{
  as_resources_callback_default,
}

///|
pub impl @AndroidOs.IsIInterface for ResourcesCallback_Default with fn as_i_interface(
  self,
) {
  @AndroidOs.IInterface::from_jobject(self.0)
}

///|
pub extend ResourcesCallback_Default with @AndroidOs.IsIInterface::{
  as_i_interface,
}

///|
pub impl IsResourcesCallback for ResourcesCallback_Default with fn as_resources_callback(
  self,
) {
  ResourcesCallback::from_jobject(self.0)
}

///|
pub extend ResourcesCallback_Default with IsResourcesCallback::{
  as_resources_callback,
}

///|
pub impl @JavaLang.IsObject for ResourcesCallback_Default with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourcesCallback_Default with @JavaLang.IsObject::{as_object}

///|
let m_resources_callback_default__as_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourcesCallback$Default", b"asBinder", b"()Landroid/os/IBinder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourcesCallback.Default#asBinder()>
pub fn ResourcesCallback_Default::as_binder(
  self : ResourcesCallback_Default,
) -> @AndroidOs.IBinder? {
  let value = m_resources_callback_default__as_binder.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.IBinder::from_jobject(obj))
  }
}

///|
let m_resources_callback_default__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourcesCallback$Default", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourcesCallback.Default#Default()>
pub fn ResourcesCallback_Default::new() -> ResourcesCallback_Default {
  let made = m_resources_callback_default__new.invoke_new_0()
  match made {
    Some(obj) => ResourcesCallback_Default::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResourcesCallback_Default::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_resources_callback_default__update_resources : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourcesCallback$Default", b"updateResources", b"(Landroidx/wear/tiles/ResourcesData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourcesCallback.Default#updateResources(androidx.wear.tiles.ResourcesData)>
pub fn[T : IsResourcesData] ResourcesCallback_Default::update_resources(
  self : ResourcesCallback_Default,
  resources_data : T,
) -> Unit raise @JniRuntime.JniError {
  m_resources_callback_default__update_resources.invoke_void_obj(
    self.0,
    resources_data.as_resources_data().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourcesCallback_Default::cast(
  obj : T,
) -> ResourcesCallback_Default? {
  @JniRuntime.cast(obj.as_jobject())
}
