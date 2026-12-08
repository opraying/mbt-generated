///|
/// Interface associated with an `Activity` or `Fragment` for managing one or more `android.content.Loader` instances associated with it.
/// Docs: <https://developer.android.com/reference/android/app/LoaderManager>
/// java: android.app.LoaderManager
pub struct LoaderManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LoaderManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LoaderManager with fn from_jobject(obj) {
  LoaderManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for LoaderManager with fn static_class_name() {
  Some(b"android/app/LoaderManager")
}

///|
pub impl Eq for LoaderManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LoaderManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LoaderManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LoaderManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LoaderManager with Eq::{equal, not_equal}

///|
pub extend LoaderManager with Hash::{hash_combine, hash}

///|
pub extend LoaderManager with Show::{output, to_string}

///|
pub impl @debug.Debug for LoaderManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LoaderManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LoaderManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsLoaderManager {
  fn as_loader_manager(Self) -> LoaderManager
}

///|
pub impl IsLoaderManager for LoaderManager with fn as_loader_manager(self) {
  self
}

///|
pub extend LoaderManager with IsLoaderManager::{as_loader_manager}

///|
pub impl @JavaLang.IsObject for LoaderManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LoaderManager with @JavaLang.IsObject::{as_object}

///|
let m_loader_manager__destroy_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LoaderManager", b"destroyLoader", b"(I)V", false,
)

///|
/// Stops and removes the loader with the given ID.
/// Docs: <https://developer.android.com/reference/android/app/LoaderManager#destroyLoader(int)>
pub fn LoaderManager::destroy_loader(self : LoaderManager, id : Int32) -> Unit {
  m_loader_manager__destroy_loader.invoke_void_i32(self.0, id)
}

///|
let m_loader_manager__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LoaderManager", b"dump", b"(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V",
  false,
)

///|
/// Print the LoaderManager's state into the given stream.
/// Docs: <https://developer.android.com/reference/android/app/LoaderManager#dump(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] LoaderManager::dump(
  self : LoaderManager,
  prefix : String,
  fd : T1,
  writer : T2,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  let args = m_loader_manager__dump.borrow_args(4)
  args.set_string(0, prefix)
  let held1 = fd.as_file_descriptor().as_jobject()
  args.set_obj(1, held1)
  let held2 = writer.as_print_writer().as_jobject()
  args.set_obj(2, held2)
  let held3 = args_.as_jobject()
  args.set_obj(3, held3)
  m_loader_manager__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_loader_manager__dump.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_loader_manager__enable_debug_logging : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LoaderManager", b"enableDebugLogging", b"(Z)V", true,
)

///|
/// Control whether the framework's internal loader manager debugging logs are turned on.
/// Docs: <https://developer.android.com/reference/android/app/LoaderManager#enableDebugLogging(boolean)>
pub fn LoaderManager::enable_debug_logging(enabled : Bool) -> Unit {
  let args = m_loader_manager__enable_debug_logging.borrow_args(1)
  args.set_bool(0, enabled)
  m_loader_manager__enable_debug_logging.invoke_static_void(args)
  m_loader_manager__enable_debug_logging.release_args()
}

///|
let m_loader_manager__get_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LoaderManager", b"getLoader", b"(I)Landroid/content/Loader;", false,
)

///|
/// Return the Loader with the given id or null if no matching Loader is found.
/// signature: <D:Ljava/lang/Object;>(I)Landroid/content/Loader<TD;>;
/// Docs: <https://developer.android.com/reference/android/app/LoaderManager#getLoader(int)>
pub fn LoaderManager::get_loader(
  self : LoaderManager,
  id : Int32,
) -> @AndroidContent.Loader[@JniRuntime.JObject]? {
  let value = m_loader_manager__get_loader.invoke_obj_i32(self.0, id)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Loader::from_jobject(obj))
  }
}

///|
let m_loader_manager__init_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LoaderManager", b"initLoader", b"(ILandroid/os/Bundle;Landroid/app/LoaderManager$LoaderCallbacks;)Landroid/content/Loader;",
  false,
)

///|
/// Ensures a loader is initialized and active.
/// signature: <D:Ljava/lang/Object;>(ILandroid/os/Bundle;Landroid/app/LoaderManager$LoaderCallbacks<TD;>;)Landroid/content/Loader<TD;>;
/// Docs: <https://developer.android.com/reference/android/app/LoaderManager#initLoader(int,%20android.os.Bundle,%20android.app.LoaderManager.LoaderCallbacks)>
pub fn[D, T : @AndroidOs.IsBundle] LoaderManager::init_loader(
  self : LoaderManager,
  id : Int32,
  args_ : T,
  callback : LoaderManager_LoaderCallbacks[D],
) -> @AndroidContent.Loader[D]? {
  let args = m_loader_manager__init_loader.borrow_args(3)
  args.set_i32(0, id)
  let held1 = args_.as_bundle().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback.as_jobject()
  args.set_obj(2, held2)
  let value = m_loader_manager__init_loader.invoke_obj(self.0, args)
  m_loader_manager__init_loader.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Loader::from_jobject(obj))
  }
}

///|
let m_loader_manager__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LoaderManager", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/LoaderManager#LoaderManager()>
pub fn LoaderManager::new() -> LoaderManager {
  let made = m_loader_manager__new.invoke_new_0()
  match made {
    Some(obj) => LoaderManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LoaderManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_loader_manager__restart_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LoaderManager", b"restartLoader", b"(ILandroid/os/Bundle;Landroid/app/LoaderManager$LoaderCallbacks;)Landroid/content/Loader;",
  false,
)

///|
/// Starts a new or restarts an existing `android.content.Loader` in this manager, registers the callbacks to it, and (if the activity/fragment is currently started) starts loading it.
/// signature: <D:Ljava/lang/Object;>(ILandroid/os/Bundle;Landroid/app/LoaderManager$LoaderCallbacks<TD;>;)Landroid/content/Loader<TD;>;
/// Docs: <https://developer.android.com/reference/android/app/LoaderManager#restartLoader(int,%20android.os.Bundle,%20android.app.LoaderManager.LoaderCallbacks)>
pub fn[D, T : @AndroidOs.IsBundle] LoaderManager::restart_loader(
  self : LoaderManager,
  id : Int32,
  args_ : T,
  callback : LoaderManager_LoaderCallbacks[D],
) -> @AndroidContent.Loader[D]? {
  let args = m_loader_manager__restart_loader.borrow_args(3)
  args.set_i32(0, id)
  let held1 = args_.as_bundle().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback.as_jobject()
  args.set_obj(2, held2)
  let value = m_loader_manager__restart_loader.invoke_obj(self.0, args)
  m_loader_manager__restart_loader.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Loader::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LoaderManager::cast(
  obj : T,
) -> LoaderManager? {
  @JniRuntime.cast(obj.as_jobject())
}
