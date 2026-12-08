///|
/// Interface that is implemented to discover when a Loader has been canceled before it finished loading its data.
/// signature: <D:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/android/content/Loader.OnLoadCanceledListener>
/// java: android.content.Loader$OnLoadCanceledListener
pub struct Loader_OnLoadCanceledListener[D](@JniRuntime.JObject)

///|
pub impl[D] @JniRuntime.JavaObject for Loader_OnLoadCanceledListener[D] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[D] @JniRuntime.JavaObject for Loader_OnLoadCanceledListener[D] with fn from_jobject(
  obj,
) {
  Loader_OnLoadCanceledListener(obj)
}

///|
pub impl[D] @JniRuntime.JavaObject for Loader_OnLoadCanceledListener[D] with fn static_class_name() {
  Some(b"android/content/Loader$OnLoadCanceledListener")
}

///|
pub impl[D] Eq for Loader_OnLoadCanceledListener[D] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[D] Hash for Loader_OnLoadCanceledListener[D] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[D] Show for Loader_OnLoadCanceledListener[D] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Loader_OnLoadCanceledListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Loader_OnLoadCanceledListener with Eq::{equal, not_equal}

///|
pub extend Loader_OnLoadCanceledListener with Hash::{hash_combine, hash}

///|
pub extend Loader_OnLoadCanceledListener with Show::{output, to_string}

///|
pub impl[D] @debug.Debug for Loader_OnLoadCanceledListener[D] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Loader_OnLoadCanceledListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Loader_OnLoadCanceledListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsLoader_OnLoadCanceledListener {
  fn as_loader_on_load_canceled_listener(Self) -> Loader_OnLoadCanceledListener[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[D] IsLoader_OnLoadCanceledListener for Loader_OnLoadCanceledListener[D] with fn as_loader_on_load_canceled_listener(
  self,
) {
  Loader_OnLoadCanceledListener::from_jobject(self.0)
}

///|
pub extend Loader_OnLoadCanceledListener with IsLoader_OnLoadCanceledListener::{
  as_loader_on_load_canceled_listener,
}

///|
pub impl[D] @JavaLang.IsObject for Loader_OnLoadCanceledListener[D] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Loader_OnLoadCanceledListener with @JavaLang.IsObject::{as_object}

///|
let m_loader_on_load_canceled_listener__on_load_canceled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader$OnLoadCanceledListener", b"onLoadCanceled", b"(Landroid/content/Loader;)V",
  false,
)

///|
/// Called on the thread that created the Loader when the load is canceled.
/// signature: (Landroid/content/Loader<TD;>;)V
/// Docs: <https://developer.android.com/reference/android/content/Loader.OnLoadCanceledListener#onLoadCanceled(android.content.Loader)>
pub fn[D, T : IsLoader] Loader_OnLoadCanceledListener::on_load_canceled(
  self : Loader_OnLoadCanceledListener[D],
  loader : T,
) -> Unit {
  m_loader_on_load_canceled_listener__on_load_canceled.invoke_void_obj(
    self.0,
    loader.as_loader().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject, D] Loader_OnLoadCanceledListener::cast(
  obj : T,
) -> Loader_OnLoadCanceledListener[D]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.content.Loader$OnLoadCanceledListener.onLoadCanceled`.
pub fn[D] Loader_OnLoadCanceledListener::implement(
  on_load_canceled : (Loader[@JniRuntime.JObject]?) -> Unit raise?,
) -> Loader_OnLoadCanceledListener[D] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/content/Loader$OnLoadCanceledListener"],
    (__sig, __args) => {
      if __sig == "onLoadCanceled(Landroid/content/Loader;)V" &&
        __args.length() >= 1 {
        let __a0 : Loader[@JniRuntime.JObject]? = match __args[0] {
          None => None
          Some(obj) => Some(Loader::from_jobject(obj))
        }
        on_load_canceled(__a0)
        None
      } else {
        None
      }
    },
  )
  Loader_OnLoadCanceledListener::from_jobject(__proxy)
}
