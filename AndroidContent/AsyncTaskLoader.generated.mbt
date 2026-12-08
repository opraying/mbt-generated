///|
/// Abstract Loader that provides an `AsyncTask` to do the work.
/// signature: <D:Ljava/lang/Object;>Landroid/content/Loader<TD;>;
/// Docs: <https://developer.android.com/reference/android/content/AsyncTaskLoader>
/// java: android.content.AsyncTaskLoader
pub struct AsyncTaskLoader[D](@JniRuntime.JObject)

///|
pub impl[D] @JniRuntime.JavaObject for AsyncTaskLoader[D] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[D] @JniRuntime.JavaObject for AsyncTaskLoader[D] with fn from_jobject(
  obj,
) {
  AsyncTaskLoader(obj)
}

///|
pub impl[D] @JniRuntime.JavaObject for AsyncTaskLoader[D] with fn static_class_name() {
  Some(b"android/content/AsyncTaskLoader")
}

///|
pub impl[D] Eq for AsyncTaskLoader[D] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[D] Hash for AsyncTaskLoader[D] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[D] Show for AsyncTaskLoader[D] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AsyncTaskLoader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AsyncTaskLoader with Eq::{equal, not_equal}

///|
pub extend AsyncTaskLoader with Hash::{hash_combine, hash}

///|
pub extend AsyncTaskLoader with Show::{output, to_string}

///|
pub impl[D] @debug.Debug for AsyncTaskLoader[D] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AsyncTaskLoader",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AsyncTaskLoader with @debug.Debug::{to_repr}

///|
pub(open) trait IsAsyncTaskLoader {
  fn as_async_task_loader(Self) -> AsyncTaskLoader[@JniRuntime.JObject]
}

///|
pub impl[D] IsAsyncTaskLoader for AsyncTaskLoader[D] with fn as_async_task_loader(
  self,
) {
  AsyncTaskLoader::from_jobject(self.0)
}

///|
pub extend AsyncTaskLoader with IsAsyncTaskLoader::{as_async_task_loader}

///|
pub impl[D] IsLoader for AsyncTaskLoader[D] with fn as_loader(self) {
  Loader::from_jobject(self.0)
}

///|
pub extend AsyncTaskLoader with IsLoader::{as_loader}

///|
pub impl[D] @JavaLang.IsObject for AsyncTaskLoader[D] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AsyncTaskLoader with @JavaLang.IsObject::{as_object}

///|
let m_async_task_loader__cancel_load_in_background : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncTaskLoader", b"cancelLoadInBackground", b"()V", false,
)

///|
/// Called on the main thread to abort a load in progress.
/// Docs: <https://developer.android.com/reference/android/content/AsyncTaskLoader#cancelLoadInBackground()>
pub fn[D] AsyncTaskLoader::cancel_load_in_background(
  self : AsyncTaskLoader[D],
) -> Unit {
  m_async_task_loader__cancel_load_in_background.invoke_void_0(self.0)
}

///|
let m_async_task_loader__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncTaskLoader", b"dump", b"(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/AsyncTaskLoader#dump(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[D, T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] AsyncTaskLoader::dump(
  self : AsyncTaskLoader[D],
  prefix : String,
  fd : T1,
  writer : T2,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  let args = m_async_task_loader__dump.borrow_args(4)
  args.set_string(0, prefix)
  let held1 = fd.as_file_descriptor().as_jobject()
  args.set_obj(1, held1)
  let held2 = writer.as_print_writer().as_jobject()
  args.set_obj(2, held2)
  let held3 = args_.as_jobject()
  args.set_obj(3, held3)
  m_async_task_loader__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_async_task_loader__dump.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_async_task_loader__is_load_in_background_canceled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncTaskLoader", b"isLoadInBackgroundCanceled", b"()Z", false,
)

///|
/// Returns true if the current invocation of `#loadInBackground` is being canceled.
/// Docs: <https://developer.android.com/reference/android/content/AsyncTaskLoader#isLoadInBackgroundCanceled()>
pub fn[D] AsyncTaskLoader::is_load_in_background_canceled(
  self : AsyncTaskLoader[D],
) -> Bool {
  let value = m_async_task_loader__is_load_in_background_canceled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_async_task_loader__load_in_background : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncTaskLoader", b"loadInBackground", b"()Ljava/lang/Object;",
  false,
)

///|
/// Called on a worker thread to perform the actual load and to return the result of the load operation.
/// signature: ()TD;
/// Docs: <https://developer.android.com/reference/android/content/AsyncTaskLoader#loadInBackground()>
pub fn[D : @JniRuntime.JavaObject] AsyncTaskLoader::load_in_background(
  self : AsyncTaskLoader[D],
) -> D? {
  let value = m_async_task_loader__load_in_background.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(D::from_jobject(obj))
  }
}

///|
let m_async_task_loader__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncTaskLoader", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/AsyncTaskLoader#AsyncTaskLoader(android.content.Context)>
pub fn[D, T : IsContext] AsyncTaskLoader::new(
  context : T,
) -> AsyncTaskLoader[D] {
  let made = m_async_task_loader__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => AsyncTaskLoader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AsyncTaskLoader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_async_task_loader__on_cancel_load : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncTaskLoader", b"onCancelLoad", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/AsyncTaskLoader#onCancelLoad()>
pub fn[D] AsyncTaskLoader::on_cancel_load(self : AsyncTaskLoader[D]) -> Bool {
  let value = m_async_task_loader__on_cancel_load.invoke_bool_0(self.0)
  value
}

///|
let m_async_task_loader__on_canceled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncTaskLoader", b"onCanceled", b"(Ljava/lang/Object;)V", false,
)

///|
/// Called if the task was canceled before it was completed.
/// signature: (TD;)V
/// Docs: <https://developer.android.com/reference/android/content/AsyncTaskLoader#onCanceled(java.lang.Object)>
pub fn[D : @JniRuntime.JavaObject] AsyncTaskLoader::on_canceled(
  self : AsyncTaskLoader[D],
  data : D,
) -> Unit {
  m_async_task_loader__on_canceled.invoke_void_obj(self.0, data.as_jobject())
}

///|
let m_async_task_loader__on_force_load : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncTaskLoader", b"onForceLoad", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/AsyncTaskLoader#onForceLoad()>
pub fn[D] AsyncTaskLoader::on_force_load(self : AsyncTaskLoader[D]) -> Unit {
  m_async_task_loader__on_force_load.invoke_void_0(self.0)
}

///|
let m_async_task_loader__on_load_in_background : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncTaskLoader", b"onLoadInBackground", b"()Ljava/lang/Object;",
  false,
)

///|
/// Calls `#loadInBackground()`.
/// signature: ()TD;
/// Docs: <https://developer.android.com/reference/android/content/AsyncTaskLoader#onLoadInBackground()>
pub fn[D : @JniRuntime.JavaObject] AsyncTaskLoader::on_load_in_background(
  self : AsyncTaskLoader[D],
) -> D? {
  let value = m_async_task_loader__on_load_in_background.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(D::from_jobject(obj))
  }
}

///|
let m_async_task_loader__set_update_throttle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncTaskLoader", b"setUpdateThrottle", b"(J)V", false,
)

///|
/// Set amount to throttle updates by.
/// Docs: <https://developer.android.com/reference/android/content/AsyncTaskLoader#setUpdateThrottle(long)>
pub fn[D] AsyncTaskLoader::set_update_throttle(
  self : AsyncTaskLoader[D],
  delay_ms : Int64,
) -> Unit {
  m_async_task_loader__set_update_throttle.invoke_void_i64(self.0, delay_ms)
}

///|
pub fn[T : @JniRuntime.JavaObject, D] AsyncTaskLoader::cast(
  obj : T,
) -> AsyncTaskLoader[D]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Sends the result of the load to the registered listener.
/// signature: (TD;)V
/// Docs: <https://developer.android.com/reference/android/content/Loader#deliverResult(java.lang.Object)>
pub fn[D : @JniRuntime.JavaObject] AsyncTaskLoader::deliver_result(
  self : AsyncTaskLoader[D],
  data : D,
) -> Unit {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.deliver_result(data)
}

///|
/// Informs the registered `OnLoadCanceledListener` that the load has been canceled.
/// Docs: <https://developer.android.com/reference/android/content/Loader#deliverCancellation()>
pub fn[D] AsyncTaskLoader::deliver_cancellation(
  self : AsyncTaskLoader[D],
) -> Unit {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.deliver_cancellation()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/Loader#getContext()>
pub fn[D] AsyncTaskLoader::context(self : AsyncTaskLoader[D]) -> Context? {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/Loader#getId()>
pub fn[D] AsyncTaskLoader::id(self : AsyncTaskLoader[D]) -> Int32 {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.id()
}

///|
/// Registers a class that will receive callbacks when a load is complete.
/// signature: (ILandroid/content/Loader$OnLoadCompleteListener<TD;>;)V
/// Docs: <https://developer.android.com/reference/android/content/Loader#registerListener(int,%20android.content.Loader.OnLoadCompleteListener)>
pub fn[D, T : IsLoader_OnLoadCompleteListener] AsyncTaskLoader::register_listener(
  self : AsyncTaskLoader[D],
  id : Int32,
  listener : T,
) -> Unit {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.register_listener(id, listener)
}

///|
/// Remove a listener that was previously added with `#registerListener`.
/// signature: (Landroid/content/Loader$OnLoadCompleteListener<TD;>;)V
/// Docs: <https://developer.android.com/reference/android/content/Loader#unregisterListener(android.content.Loader.OnLoadCompleteListener)>
pub fn[D, T : IsLoader_OnLoadCompleteListener] AsyncTaskLoader::unregister_listener(
  self : AsyncTaskLoader[D],
  listener : T,
) -> Unit {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.unregister_listener(listener)
}

///|
/// Registers a listener that will receive callbacks when a load is canceled.
/// signature: (Landroid/content/Loader$OnLoadCanceledListener<TD;>;)V
/// Docs: <https://developer.android.com/reference/android/content/Loader#registerOnLoadCanceledListener(android.content.Loader.OnLoadCanceledListener)>
pub fn[D, T : IsLoader_OnLoadCanceledListener] AsyncTaskLoader::register_on_load_canceled_listener(
  self : AsyncTaskLoader[D],
  listener : T,
) -> Unit {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.register_on_load_canceled_listener(listener)
}

///|
/// Unregisters a listener that was previously added with `#registerOnLoadCanceledListener`.
/// signature: (Landroid/content/Loader$OnLoadCanceledListener<TD;>;)V
/// Docs: <https://developer.android.com/reference/android/content/Loader#unregisterOnLoadCanceledListener(android.content.Loader.OnLoadCanceledListener)>
pub fn[D, T : IsLoader_OnLoadCanceledListener] AsyncTaskLoader::unregister_on_load_canceled_listener(
  self : AsyncTaskLoader[D],
  listener : T,
) -> Unit {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.unregister_on_load_canceled_listener(listener)
}

///|
/// Return whether this load has been started.
/// Docs: <https://developer.android.com/reference/android/content/Loader#isStarted()>
pub fn[D] AsyncTaskLoader::is_started(self : AsyncTaskLoader[D]) -> Bool {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.is_started()
}

///|
/// Return whether this loader has been abandoned.
/// Docs: <https://developer.android.com/reference/android/content/Loader#isAbandoned()>
pub fn[D] AsyncTaskLoader::is_abandoned(self : AsyncTaskLoader[D]) -> Bool {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.is_abandoned()
}

///|
/// Return whether this load has been reset.
/// Docs: <https://developer.android.com/reference/android/content/Loader#isReset()>
pub fn[D] AsyncTaskLoader::is_reset(self : AsyncTaskLoader[D]) -> Bool {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.is_reset()
}

///|
/// This function will normally be called for you automatically by `android.app.LoaderManager` when the associated fragment/activity is being started.
/// Docs: <https://developer.android.com/reference/android/content/Loader#startLoading()>
pub fn[D] AsyncTaskLoader::start_loading(self : AsyncTaskLoader[D]) -> Unit {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.start_loading()
}

///|
/// Subclasses must implement this to take care of loading their data, as per `#startLoading()`.
/// Docs: <https://developer.android.com/reference/android/content/Loader#onStartLoading()>
pub fn[D] AsyncTaskLoader::on_start_loading(self : AsyncTaskLoader[D]) -> Unit {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.on_start_loading()
}

///|
/// Attempt to cancel the current load task.
/// Docs: <https://developer.android.com/reference/android/content/Loader#cancelLoad()>
pub fn[D] AsyncTaskLoader::cancel_load(self : AsyncTaskLoader[D]) -> Bool {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.cancel_load()
}

///|
/// Force an asynchronous load.
/// Docs: <https://developer.android.com/reference/android/content/Loader#forceLoad()>
pub fn[D] AsyncTaskLoader::force_load(self : AsyncTaskLoader[D]) -> Unit {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.force_load()
}

///|
/// This function will normally be called for you automatically by `android.app.LoaderManager` when the associated fragment/activity is being stopped.
/// Docs: <https://developer.android.com/reference/android/content/Loader#stopLoading()>
pub fn[D] AsyncTaskLoader::stop_loading(self : AsyncTaskLoader[D]) -> Unit {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.stop_loading()
}

///|
/// Subclasses must implement this to take care of stopping their loader, as per `#stopLoading()`.
/// Docs: <https://developer.android.com/reference/android/content/Loader#onStopLoading()>
pub fn[D] AsyncTaskLoader::on_stop_loading(self : AsyncTaskLoader[D]) -> Unit {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.on_stop_loading()
}

///|
/// This function will normally be called for you automatically by `android.app.LoaderManager` when restarting a Loader.
/// Docs: <https://developer.android.com/reference/android/content/Loader#abandon()>
pub fn[D] AsyncTaskLoader::abandon(self : AsyncTaskLoader[D]) -> Unit {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.abandon()
}

///|
/// Subclasses implement this to take care of being abandoned.
/// Docs: <https://developer.android.com/reference/android/content/Loader#onAbandon()>
pub fn[D] AsyncTaskLoader::on_abandon(self : AsyncTaskLoader[D]) -> Unit {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.on_abandon()
}

///|
/// This function will normally be called for you automatically by `android.app.LoaderManager` when destroying a Loader.
/// Docs: <https://developer.android.com/reference/android/content/Loader#reset()>
pub fn[D] AsyncTaskLoader::reset(self : AsyncTaskLoader[D]) -> Unit {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.reset()
}

///|
/// Subclasses must implement this to take care of resetting their loader, as per `#reset()`.
/// Docs: <https://developer.android.com/reference/android/content/Loader#onReset()>
pub fn[D] AsyncTaskLoader::on_reset(self : AsyncTaskLoader[D]) -> Unit {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.on_reset()
}

///|
/// Take the current flag indicating whether the loader's content had changed while it was stopped.
/// Docs: <https://developer.android.com/reference/android/content/Loader#takeContentChanged()>
pub fn[D] AsyncTaskLoader::take_content_changed(
  self : AsyncTaskLoader[D],
) -> Bool {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.take_content_changed()
}

///|
/// Commit that you have actually fully processed a content change that was returned by `#takeContentChanged`.
/// Docs: <https://developer.android.com/reference/android/content/Loader#commitContentChanged()>
pub fn[D] AsyncTaskLoader::commit_content_changed(
  self : AsyncTaskLoader[D],
) -> Unit {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.commit_content_changed()
}

///|
/// Report that you have abandoned the processing of a content change that was returned by `#takeContentChanged()` and would like to rollback to the state where there is again a pending
/// Docs: <https://developer.android.com/reference/android/content/Loader#rollbackContentChanged()>
pub fn[D] AsyncTaskLoader::rollback_content_changed(
  self : AsyncTaskLoader[D],
) -> Unit {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.rollback_content_changed()
}

///|
/// Called when `ForceLoadContentObserver` detects a change.
/// Docs: <https://developer.android.com/reference/android/content/Loader#onContentChanged()>
pub fn[D] AsyncTaskLoader::on_content_changed(
  self : AsyncTaskLoader[D],
) -> Unit {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.on_content_changed()
}

///|
/// For debugging, converts an instance of the Loader's data class to a string that can be printed.
/// signature: (TD;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/android/content/Loader#dataToString(java.lang.Object)>
pub fn[D : @JniRuntime.JavaObject] AsyncTaskLoader::data_to_string(
  self : AsyncTaskLoader[D],
  data : D,
) -> String? {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.data_to_string(data)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/Loader#toString()>
pub fn[D] AsyncTaskLoader::to_string_(self : AsyncTaskLoader[D]) -> String? {
  let super_ : Loader[D] = Loader::from_jobject(self.0)
  super_.to_string_()
}
