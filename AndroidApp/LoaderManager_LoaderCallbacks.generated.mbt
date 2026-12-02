/// Callback interface for a client to interact with the manager.
/// signature: <D:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/android/app/LoaderManager.LoaderCallbacks>
/// java: android.app.LoaderManager$LoaderCallbacks
pub struct LoaderManager_LoaderCallbacks[D](@JniRuntime.JObject)

pub impl[D] @JniRuntime.JavaObject for LoaderManager_LoaderCallbacks[D] with as_jobject(self) {
  self.0
}

pub impl[D] @JniRuntime.JavaObject for LoaderManager_LoaderCallbacks[D] with from_jobject(obj) {
  LoaderManager_LoaderCallbacks(obj)
}

pub impl[D] @JniRuntime.JavaObject for LoaderManager_LoaderCallbacks[D] with static_class_name() {
  Some(b"android/app/LoaderManager$LoaderCallbacks")
}

pub impl[D] Eq for LoaderManager_LoaderCallbacks[D] with equal(self, other) {
  self.0 == other.0
}

pub impl[D] Hash for LoaderManager_LoaderCallbacks[D] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[D] Show for LoaderManager_LoaderCallbacks[D] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend LoaderManager_LoaderCallbacks with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend LoaderManager_LoaderCallbacks with Eq::{equal, not_equal}

pub extend LoaderManager_LoaderCallbacks with Hash::{hash_combine, hash}

pub extend LoaderManager_LoaderCallbacks with Show::{output, to_string}

pub impl[D] @debug.Debug for LoaderManager_LoaderCallbacks[D] with to_repr(self) {
  @debug.Repr::opaque_("LoaderManager_LoaderCallbacks", @debug.Repr::literal(self.0.to_string()))
}

pub extend LoaderManager_LoaderCallbacks with @debug.Debug::{to_repr}

pub(open) trait IsLoaderManager_LoaderCallbacks {
  as_loader_manager_loader_callbacks(Self) -> LoaderManager_LoaderCallbacks[@JniRuntime.JObject]
}

pub impl[D] IsLoaderManager_LoaderCallbacks for LoaderManager_LoaderCallbacks[D] with as_loader_manager_loader_callbacks(self) {
  LoaderManager_LoaderCallbacks::from_jobject(self.0)
}

pub extend LoaderManager_LoaderCallbacks with IsLoaderManager_LoaderCallbacks::{as_loader_manager_loader_callbacks}

pub impl[D] @JavaLang.IsObject for LoaderManager_LoaderCallbacks[D] with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend LoaderManager_LoaderCallbacks with @JavaLang.IsObject::{as_object}

let m_loader_manager_loader_callbacks__on_create_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/app/LoaderManager$LoaderCallbacks", b"onCreateLoader", b"(ILandroid/os/Bundle;)Landroid/content/Loader;", false)
/// Instantiate and return a new Loader for the given ID.
/// signature: (ILandroid/os/Bundle;)Landroid/content/Loader<TD;>;
/// Docs: <https://developer.android.com/reference/android/app/LoaderManager.LoaderCallbacks#onCreateLoader(int,%20android.os.Bundle)>
pub fn[D, T : @AndroidOs.IsBundle] LoaderManager_LoaderCallbacks::on_create_loader(self : LoaderManager_LoaderCallbacks[D], id : Int, args_ : T) -> @AndroidContent.Loader[D]? {
  let args = m_loader_manager_loader_callbacks__on_create_loader.borrow_args(2)
  args.set_i32(0, id)
  let held1 = args_.as_bundle().as_jobject()
  args.set_obj(1, held1)
  let value = m_loader_manager_loader_callbacks__on_create_loader.invoke_obj(self.0, args)
  m_loader_manager_loader_callbacks__on_create_loader.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Loader::from_jobject(obj))
  }
}

let m_loader_manager_loader_callbacks__on_load_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/app/LoaderManager$LoaderCallbacks", b"onLoadFinished", b"(Landroid/content/Loader;Ljava/lang/Object;)V", false)
/// Called when a previously created loader has finished its load.
/// signature: (Landroid/content/Loader<TD;>;TD;)V
/// Docs: <https://developer.android.com/reference/android/app/LoaderManager.LoaderCallbacks#onLoadFinished(android.content.Loader,%20java.lang.Object)>
pub fn[D : @JniRuntime.JavaObject, T : @AndroidContent.IsLoader] LoaderManager_LoaderCallbacks::on_load_finished(self : LoaderManager_LoaderCallbacks[D], loader : T, data : D) -> Unit {
  let args = m_loader_manager_loader_callbacks__on_load_finished.borrow_args(2)
  let held0 = loader.as_loader().as_jobject()
  args.set_obj(0, held0)
  let held1 = data.as_jobject()
  args.set_obj(1, held1)
  m_loader_manager_loader_callbacks__on_load_finished.invoke_void(self.0, args)
  m_loader_manager_loader_callbacks__on_load_finished.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_loader_manager_loader_callbacks__on_loader_reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/app/LoaderManager$LoaderCallbacks", b"onLoaderReset", b"(Landroid/content/Loader;)V", false)
/// Called when a previously created loader is being reset, and thus making its data unavailable.
/// signature: (Landroid/content/Loader<TD;>;)V
/// Docs: <https://developer.android.com/reference/android/app/LoaderManager.LoaderCallbacks#onLoaderReset(android.content.Loader)>
pub fn[D, T : @AndroidContent.IsLoader] LoaderManager_LoaderCallbacks::on_loader_reset(self : LoaderManager_LoaderCallbacks[D], loader : T) -> Unit {
  m_loader_manager_loader_callbacks__on_loader_reset.invoke_void_obj(self.0, loader.as_loader().as_jobject())
}

pub fn[T : @JniRuntime.JavaObject, D] LoaderManager_LoaderCallbacks::cast(obj : T) -> LoaderManager_LoaderCallbacks[D]? {
  @JniRuntime.cast(obj.as_jobject())
}

