///|
/// Extra runtime information for Workers.
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParameters.RuntimeExtras>
/// java: androidx.work.WorkerParameters$RuntimeExtras
pub struct WorkerParameters_RuntimeExtras(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkerParameters_RuntimeExtras with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkerParameters_RuntimeExtras with fn from_jobject(
  obj,
) {
  WorkerParameters_RuntimeExtras(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkerParameters_RuntimeExtras with fn static_class_name() {
  Some(b"androidx/work/WorkerParameters$RuntimeExtras")
}

///|
pub impl Eq for WorkerParameters_RuntimeExtras with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkerParameters_RuntimeExtras with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkerParameters_RuntimeExtras with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkerParameters_RuntimeExtras with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkerParameters_RuntimeExtras with Eq::{equal, not_equal}

///|
pub extend WorkerParameters_RuntimeExtras with Hash::{hash_combine, hash}

///|
pub extend WorkerParameters_RuntimeExtras with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkerParameters_RuntimeExtras with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WorkerParameters_RuntimeExtras",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WorkerParameters_RuntimeExtras with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkerParameters_RuntimeExtras {
  fn as_worker_parameters_runtime_extras(Self) -> WorkerParameters_RuntimeExtras
}

///|
pub impl IsWorkerParameters_RuntimeExtras for WorkerParameters_RuntimeExtras with fn as_worker_parameters_runtime_extras(
  self,
) {
  self
}

///|
pub extend WorkerParameters_RuntimeExtras with IsWorkerParameters_RuntimeExtras::{
  as_worker_parameters_runtime_extras,
}

///|
pub impl @JavaLang.IsObject for WorkerParameters_RuntimeExtras with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkerParameters_RuntimeExtras with @JavaLang.IsObject::{as_object}

///|
let f_worker_parameters_runtime_extras__network : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/WorkerParameters$RuntimeExtras", b"network", b"Landroid/net/Network;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParameters.RuntimeExtras#network>
pub fn WorkerParameters_RuntimeExtras::get_network(
  self : WorkerParameters_RuntimeExtras,
) -> @AndroidNet.Network? {
  match f_worker_parameters_runtime_extras__network.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidNet.Network::from_jobject(obj))
  }
}

///|
pub fn WorkerParameters_RuntimeExtras::set_network(
  self : WorkerParameters_RuntimeExtras,
  value : @AndroidNet.Network,
) -> Unit {
  f_worker_parameters_runtime_extras__network.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_worker_parameters_runtime_extras__triggered_content_authorities : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/WorkerParameters$RuntimeExtras", b"triggeredContentAuthorities",
  b"Ljava/util/List;", false,
)

///|
/// signature: Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParameters.RuntimeExtras#triggeredContentAuthorities>
pub fn WorkerParameters_RuntimeExtras::get_triggered_content_authorities(
  self : WorkerParameters_RuntimeExtras,
) -> @JavaUtil.List[@JniRuntime.JObject]? {
  match
    f_worker_parameters_runtime_extras__triggered_content_authorities.get_obj(
      self.0,
    ) {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn WorkerParameters_RuntimeExtras::set_triggered_content_authorities(
  self : WorkerParameters_RuntimeExtras,
  value : @JavaUtil.List[@JniRuntime.JObject],
) -> Unit {
  f_worker_parameters_runtime_extras__triggered_content_authorities.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_worker_parameters_runtime_extras__triggered_content_uris : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/WorkerParameters$RuntimeExtras", b"triggeredContentUris", b"Ljava/util/List;",
  false,
)

///|
/// signature: Ljava/util/List<Landroid/net/Uri;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParameters.RuntimeExtras#triggeredContentUris>
pub fn WorkerParameters_RuntimeExtras::get_triggered_content_uris(
  self : WorkerParameters_RuntimeExtras,
) -> @JavaUtil.List[@JniRuntime.JObject]? {
  match
    f_worker_parameters_runtime_extras__triggered_content_uris.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn WorkerParameters_RuntimeExtras::set_triggered_content_uris(
  self : WorkerParameters_RuntimeExtras,
  value : @JavaUtil.List[@JniRuntime.JObject],
) -> Unit {
  f_worker_parameters_runtime_extras__triggered_content_uris.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let m_worker_parameters_runtime_extras__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerParameters$RuntimeExtras", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParameters.RuntimeExtras#RuntimeExtras()>
pub fn WorkerParameters_RuntimeExtras::new() -> WorkerParameters_RuntimeExtras {
  let made = m_worker_parameters_runtime_extras__new.invoke_new_0()
  match made {
    Some(obj) => WorkerParameters_RuntimeExtras::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkerParameters_RuntimeExtras::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WorkerParameters_RuntimeExtras::cast(
  obj : T,
) -> WorkerParameters_RuntimeExtras? {
  @JniRuntime.cast(obj.as_jobject())
}
