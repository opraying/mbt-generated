/// Interface that is implemented to discover when a Loader has finished loading its data.
/// signature: <D:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/android/content/Loader.OnLoadCompleteListener>
/// java: android.content.Loader$OnLoadCompleteListener
pub struct Loader_OnLoadCompleteListener[D](@JniRuntime.JObject)

pub impl[D] @JniRuntime.JavaObject for Loader_OnLoadCompleteListener[D] with as_jobject(self) {
  self.0
}

pub impl[D] @JniRuntime.JavaObject for Loader_OnLoadCompleteListener[D] with from_jobject(obj) {
  Loader_OnLoadCompleteListener(obj)
}

pub impl[D] @JniRuntime.JavaObject for Loader_OnLoadCompleteListener[D] with static_class_name() {
  Some(b"android/content/Loader$OnLoadCompleteListener")
}

pub impl[D] Eq for Loader_OnLoadCompleteListener[D] with equal(self, other) {
  self.0 == other.0
}

pub impl[D] Hash for Loader_OnLoadCompleteListener[D] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[D] Show for Loader_OnLoadCompleteListener[D] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Loader_OnLoadCompleteListener with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Loader_OnLoadCompleteListener with Eq::{equal, not_equal}

pub extend Loader_OnLoadCompleteListener with Hash::{hash_combine, hash}

pub extend Loader_OnLoadCompleteListener with Show::{output, to_string}

pub impl[D] @debug.Debug for Loader_OnLoadCompleteListener[D] with to_repr(self) {
  @debug.Repr::opaque_("Loader_OnLoadCompleteListener", @debug.Repr::literal(self.0.to_string()))
}

pub extend Loader_OnLoadCompleteListener with @debug.Debug::{to_repr}

pub(open) trait IsLoader_OnLoadCompleteListener {
  as_loader_on_load_complete_listener(Self) -> Loader_OnLoadCompleteListener[@JniRuntime.JObject]
}

pub impl[D] IsLoader_OnLoadCompleteListener for Loader_OnLoadCompleteListener[D] with as_loader_on_load_complete_listener(self) {
  Loader_OnLoadCompleteListener::from_jobject(self.0)
}

pub extend Loader_OnLoadCompleteListener with IsLoader_OnLoadCompleteListener::{as_loader_on_load_complete_listener}

pub impl[D] @JavaLang.IsObject for Loader_OnLoadCompleteListener[D] with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend Loader_OnLoadCompleteListener with @JavaLang.IsObject::{as_object}

let m_loader_on_load_complete_listener__on_load_complete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/Loader$OnLoadCompleteListener", b"onLoadComplete", b"(Landroid/content/Loader;Ljava/lang/Object;)V", false)
/// Called on the thread that created the Loader when the load is complete.
/// signature: (Landroid/content/Loader<TD;>;TD;)V
/// Docs: <https://developer.android.com/reference/android/content/Loader.OnLoadCompleteListener#onLoadComplete(android.content.Loader,%20java.lang.Object)>
pub fn[D : @JniRuntime.JavaObject, T : IsLoader] Loader_OnLoadCompleteListener::on_load_complete(self : Loader_OnLoadCompleteListener[D], loader : T, data : D) -> Unit {
  let args = m_loader_on_load_complete_listener__on_load_complete.borrow_args(2)
  let held0 = loader.as_loader().as_jobject()
  args.set_obj(0, held0)
  let held1 = data.as_jobject()
  args.set_obj(1, held1)
  m_loader_on_load_complete_listener__on_load_complete.invoke_void(self.0, args)
  m_loader_on_load_complete_listener__on_load_complete.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject, D] Loader_OnLoadCompleteListener::cast(obj : T) -> Loader_OnLoadCompleteListener[D]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.content.Loader$OnLoadCompleteListener.onLoadComplete`.
pub fn[D : @JniRuntime.JavaObject] Loader_OnLoadCompleteListener::implement(on_load_complete : (Loader[@JniRuntime.JObject]?, D?) -> Unit raise?) -> Loader_OnLoadCompleteListener[D] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/content/Loader$OnLoadCompleteListener"], (__sig, __args) => {
    if __sig == "onLoadComplete(Landroid/content/Loader;Ljava/lang/Object;)V" && __args.length() >= 2 {
      let __a0 : Loader[@JniRuntime.JObject]? = match __args[0] {
        None => None
        Some(obj) => Some(Loader::from_jobject(obj))
      }
      let __a1 : D? = match __args[1] {
        None => None
        Some(obj) => Some(D::from_jobject(obj))
      }
      on_load_complete(__a0, __a1)
      None
    } else {
      None
    }
  })
  Loader_OnLoadCompleteListener::from_jobject(__proxy)
}

