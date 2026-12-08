///|
/// A class that performs asynchronous loading of data.
/// signature: <D:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/android/content/Loader>
/// java: android.content.Loader
pub struct Loader[D](@JniRuntime.JObject)

///|
pub impl[D] @JniRuntime.JavaObject for Loader[D] with fn as_jobject(self) {
  self.0
}

///|
pub impl[D] @JniRuntime.JavaObject for Loader[D] with fn from_jobject(obj) {
  Loader(obj)
}

///|
pub impl[D] @JniRuntime.JavaObject for Loader[D] with fn static_class_name() {
  Some(b"android/content/Loader")
}

///|
pub impl[D] Eq for Loader[D] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[D] Hash for Loader[D] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[D] Show for Loader[D] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Loader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Loader with Eq::{equal, not_equal}

///|
pub extend Loader with Hash::{hash_combine, hash}

///|
pub extend Loader with Show::{output, to_string}

///|
pub impl[D] @debug.Debug for Loader[D] with fn to_repr(self) {
  @debug.Repr::opaque_("Loader", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Loader with @debug.Debug::{to_repr}

///|
pub(open) trait IsLoader {
  fn as_loader(Self) -> Loader[@JniRuntime.JObject]
}

///|
pub impl[D] IsLoader for Loader[D] with fn as_loader(self) {
  Loader::from_jobject(self.0)
}

///|
pub extend Loader with IsLoader::{as_loader}

///|
pub impl[D] @JavaLang.IsObject for Loader[D] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Loader with @JavaLang.IsObject::{as_object}

///|
let m_loader__abandon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"abandon", b"()V", false,
)

///|
/// This function will normally be called for you automatically by `android.app.LoaderManager` when restarting a Loader.
/// Docs: <https://developer.android.com/reference/android/content/Loader#abandon()>
pub fn[D] Loader::abandon(self : Loader[D]) -> Unit {
  m_loader__abandon.invoke_void_0(self.0)
}

///|
let m_loader__cancel_load : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"cancelLoad", b"()Z", false,
)

///|
/// Attempt to cancel the current load task.
/// Docs: <https://developer.android.com/reference/android/content/Loader#cancelLoad()>
pub fn[D] Loader::cancel_load(self : Loader[D]) -> Bool {
  let value = m_loader__cancel_load.invoke_bool_0(self.0)
  value
}

///|
let m_loader__commit_content_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"commitContentChanged", b"()V", false,
)

///|
/// Commit that you have actually fully processed a content change that was returned by `#takeContentChanged`.
/// Docs: <https://developer.android.com/reference/android/content/Loader#commitContentChanged()>
pub fn[D] Loader::commit_content_changed(self : Loader[D]) -> Unit {
  m_loader__commit_content_changed.invoke_void_0(self.0)
}

///|
let m_loader__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"getContext", b"()Landroid/content/Context;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Loader#getContext()>
pub fn[D] Loader::context(self : Loader[D]) -> Context? {
  let value = m_loader__context.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Context::from_jobject(obj))
  }
}

///|
let m_loader__data_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"dataToString", b"(Ljava/lang/Object;)Ljava/lang/String;",
  false,
)

///|
/// For debugging, converts an instance of the Loader's data class to a string that can be printed.
/// signature: (TD;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/android/content/Loader#dataToString(java.lang.Object)>
pub fn[D : @JniRuntime.JavaObject] Loader::data_to_string(
  self : Loader[D],
  data : D,
) -> String? {
  let value = m_loader__data_to_string.invoke_string_obj(
    self.0,
    data.as_jobject(),
  )
  value
}

///|
let m_loader__deliver_cancellation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"deliverCancellation", b"()V", false,
)

///|
/// Informs the registered `OnLoadCanceledListener` that the load has been canceled.
/// Docs: <https://developer.android.com/reference/android/content/Loader#deliverCancellation()>
pub fn[D] Loader::deliver_cancellation(self : Loader[D]) -> Unit {
  m_loader__deliver_cancellation.invoke_void_0(self.0)
}

///|
let m_loader__deliver_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"deliverResult", b"(Ljava/lang/Object;)V", false,
)

///|
/// Sends the result of the load to the registered listener.
/// signature: (TD;)V
/// Docs: <https://developer.android.com/reference/android/content/Loader#deliverResult(java.lang.Object)>
pub fn[D : @JniRuntime.JavaObject] Loader::deliver_result(
  self : Loader[D],
  data : D,
) -> Unit {
  m_loader__deliver_result.invoke_void_obj(self.0, data.as_jobject())
}

///|
let m_loader__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"dump", b"(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V",
  false,
)

///|
/// Print the Loader's state into the given stream.
/// Docs: <https://developer.android.com/reference/android/content/Loader#dump(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[D, T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] Loader::dump(
  self : Loader[D],
  prefix : String,
  fd : T1,
  writer : T2,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  let args = m_loader__dump.borrow_args(4)
  args.set_string(0, prefix)
  let held1 = fd.as_file_descriptor().as_jobject()
  args.set_obj(1, held1)
  let held2 = writer.as_print_writer().as_jobject()
  args.set_obj(2, held2)
  let held3 = args_.as_jobject()
  args.set_obj(3, held3)
  m_loader__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_loader__dump.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_loader__force_load : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"forceLoad", b"()V", false,
)

///|
/// Force an asynchronous load.
/// Docs: <https://developer.android.com/reference/android/content/Loader#forceLoad()>
pub fn[D] Loader::force_load(self : Loader[D]) -> Unit {
  m_loader__force_load.invoke_void_0(self.0)
}

///|
let m_loader__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"getId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Loader#getId()>
pub fn[D] Loader::id(self : Loader[D]) -> Int32 {
  let value = m_loader__id.invoke_i32_0(self.0)
  value
}

///|
let m_loader__is_abandoned : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"isAbandoned", b"()Z", false,
)

///|
/// Return whether this loader has been abandoned.
/// Docs: <https://developer.android.com/reference/android/content/Loader#isAbandoned()>
pub fn[D] Loader::is_abandoned(self : Loader[D]) -> Bool {
  let value = m_loader__is_abandoned.invoke_bool_0(self.0)
  value
}

///|
let m_loader__is_reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"isReset", b"()Z", false,
)

///|
/// Return whether this load has been reset.
/// Docs: <https://developer.android.com/reference/android/content/Loader#isReset()>
pub fn[D] Loader::is_reset(self : Loader[D]) -> Bool {
  let value = m_loader__is_reset.invoke_bool_0(self.0)
  value
}

///|
let m_loader__is_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"isStarted", b"()Z", false,
)

///|
/// Return whether this load has been started.
/// Docs: <https://developer.android.com/reference/android/content/Loader#isStarted()>
pub fn[D] Loader::is_started(self : Loader[D]) -> Bool {
  let value = m_loader__is_started.invoke_bool_0(self.0)
  value
}

///|
let m_loader__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Stores away the application context associated with context.
/// Docs: <https://developer.android.com/reference/android/content/Loader#Loader(android.content.Context)>
pub fn[D, T : IsContext] Loader::new(context : T) -> Loader[D] {
  let made = m_loader__new.invoke_new_obj(context.as_context().as_jobject())
  match made {
    Some(obj) => Loader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Loader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_loader__on_abandon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"onAbandon", b"()V", false,
)

///|
/// Subclasses implement this to take care of being abandoned.
/// Docs: <https://developer.android.com/reference/android/content/Loader#onAbandon()>
pub fn[D] Loader::on_abandon(self : Loader[D]) -> Unit {
  m_loader__on_abandon.invoke_void_0(self.0)
}

///|
let m_loader__on_cancel_load : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"onCancelLoad", b"()Z", false,
)

///|
/// Subclasses must implement this to take care of requests to `#cancelLoad()`.
/// Docs: <https://developer.android.com/reference/android/content/Loader#onCancelLoad()>
pub fn[D] Loader::on_cancel_load(self : Loader[D]) -> Bool {
  let value = m_loader__on_cancel_load.invoke_bool_0(self.0)
  value
}

///|
let m_loader__on_content_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"onContentChanged", b"()V", false,
)

///|
/// Called when `ForceLoadContentObserver` detects a change.
/// Docs: <https://developer.android.com/reference/android/content/Loader#onContentChanged()>
pub fn[D] Loader::on_content_changed(self : Loader[D]) -> Unit {
  m_loader__on_content_changed.invoke_void_0(self.0)
}

///|
let m_loader__on_force_load : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"onForceLoad", b"()V", false,
)

///|
/// Subclasses must implement this to take care of requests to `#forceLoad()`.
/// Docs: <https://developer.android.com/reference/android/content/Loader#onForceLoad()>
pub fn[D] Loader::on_force_load(self : Loader[D]) -> Unit {
  m_loader__on_force_load.invoke_void_0(self.0)
}

///|
let m_loader__on_reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"onReset", b"()V", false,
)

///|
/// Subclasses must implement this to take care of resetting their loader, as per `#reset()`.
/// Docs: <https://developer.android.com/reference/android/content/Loader#onReset()>
pub fn[D] Loader::on_reset(self : Loader[D]) -> Unit {
  m_loader__on_reset.invoke_void_0(self.0)
}

///|
let m_loader__on_start_loading : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"onStartLoading", b"()V", false,
)

///|
/// Subclasses must implement this to take care of loading their data, as per `#startLoading()`.
/// Docs: <https://developer.android.com/reference/android/content/Loader#onStartLoading()>
pub fn[D] Loader::on_start_loading(self : Loader[D]) -> Unit {
  m_loader__on_start_loading.invoke_void_0(self.0)
}

///|
let m_loader__on_stop_loading : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"onStopLoading", b"()V", false,
)

///|
/// Subclasses must implement this to take care of stopping their loader, as per `#stopLoading()`.
/// Docs: <https://developer.android.com/reference/android/content/Loader#onStopLoading()>
pub fn[D] Loader::on_stop_loading(self : Loader[D]) -> Unit {
  m_loader__on_stop_loading.invoke_void_0(self.0)
}

///|
let m_loader__register_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"registerListener", b"(ILandroid/content/Loader$OnLoadCompleteListener;)V",
  false,
)

///|
/// Registers a class that will receive callbacks when a load is complete.
/// signature: (ILandroid/content/Loader$OnLoadCompleteListener<TD;>;)V
/// Docs: <https://developer.android.com/reference/android/content/Loader#registerListener(int,%20android.content.Loader.OnLoadCompleteListener)>
pub fn[D, T : IsLoader_OnLoadCompleteListener] Loader::register_listener(
  self : Loader[D],
  id : Int32,
  listener : T,
) -> Unit {
  m_loader__register_listener.invoke_void_i32_obj(
    self.0,
    id,
    listener.as_loader_on_load_complete_listener().as_jobject(),
  )
}

///|
let m_loader__register_on_load_canceled_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"registerOnLoadCanceledListener", b"(Landroid/content/Loader$OnLoadCanceledListener;)V",
  false,
)

///|
/// Registers a listener that will receive callbacks when a load is canceled.
/// signature: (Landroid/content/Loader$OnLoadCanceledListener<TD;>;)V
/// Docs: <https://developer.android.com/reference/android/content/Loader#registerOnLoadCanceledListener(android.content.Loader.OnLoadCanceledListener)>
pub fn[D, T : IsLoader_OnLoadCanceledListener] Loader::register_on_load_canceled_listener(
  self : Loader[D],
  listener : T,
) -> Unit {
  m_loader__register_on_load_canceled_listener.invoke_void_obj(
    self.0,
    listener.as_loader_on_load_canceled_listener().as_jobject(),
  )
}

///|
let m_loader__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"reset", b"()V", false,
)

///|
/// This function will normally be called for you automatically by `android.app.LoaderManager` when destroying a Loader.
/// Docs: <https://developer.android.com/reference/android/content/Loader#reset()>
pub fn[D] Loader::reset(self : Loader[D]) -> Unit {
  m_loader__reset.invoke_void_0(self.0)
}

///|
let m_loader__rollback_content_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"rollbackContentChanged", b"()V", false,
)

///|
/// Report that you have abandoned the processing of a content change that was returned by `#takeContentChanged()` and would like to rollback to the state where there is again a pending
/// Docs: <https://developer.android.com/reference/android/content/Loader#rollbackContentChanged()>
pub fn[D] Loader::rollback_content_changed(self : Loader[D]) -> Unit {
  m_loader__rollback_content_changed.invoke_void_0(self.0)
}

///|
let m_loader__start_loading : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"startLoading", b"()V", false,
)

///|
/// This function will normally be called for you automatically by `android.app.LoaderManager` when the associated fragment/activity is being started.
/// Docs: <https://developer.android.com/reference/android/content/Loader#startLoading()>
pub fn[D] Loader::start_loading(self : Loader[D]) -> Unit {
  m_loader__start_loading.invoke_void_0(self.0)
}

///|
let m_loader__stop_loading : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"stopLoading", b"()V", false,
)

///|
/// This function will normally be called for you automatically by `android.app.LoaderManager` when the associated fragment/activity is being stopped.
/// Docs: <https://developer.android.com/reference/android/content/Loader#stopLoading()>
pub fn[D] Loader::stop_loading(self : Loader[D]) -> Unit {
  m_loader__stop_loading.invoke_void_0(self.0)
}

///|
let m_loader__take_content_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"takeContentChanged", b"()Z", false,
)

///|
/// Take the current flag indicating whether the loader's content had changed while it was stopped.
/// Docs: <https://developer.android.com/reference/android/content/Loader#takeContentChanged()>
pub fn[D] Loader::take_content_changed(self : Loader[D]) -> Bool {
  let value = m_loader__take_content_changed.invoke_bool_0(self.0)
  value
}

///|
let m_loader__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Loader#toString()>
pub fn[D] Loader::to_string_(self : Loader[D]) -> String? {
  let value = m_loader__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_loader__unregister_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"unregisterListener", b"(Landroid/content/Loader$OnLoadCompleteListener;)V",
  false,
)

///|
/// Remove a listener that was previously added with `#registerListener`.
/// signature: (Landroid/content/Loader$OnLoadCompleteListener<TD;>;)V
/// Docs: <https://developer.android.com/reference/android/content/Loader#unregisterListener(android.content.Loader.OnLoadCompleteListener)>
pub fn[D, T : IsLoader_OnLoadCompleteListener] Loader::unregister_listener(
  self : Loader[D],
  listener : T,
) -> Unit {
  m_loader__unregister_listener.invoke_void_obj(
    self.0,
    listener.as_loader_on_load_complete_listener().as_jobject(),
  )
}

///|
let m_loader__unregister_on_load_canceled_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Loader", b"unregisterOnLoadCanceledListener", b"(Landroid/content/Loader$OnLoadCanceledListener;)V",
  false,
)

///|
/// Unregisters a listener that was previously added with `#registerOnLoadCanceledListener`.
/// signature: (Landroid/content/Loader$OnLoadCanceledListener<TD;>;)V
/// Docs: <https://developer.android.com/reference/android/content/Loader#unregisterOnLoadCanceledListener(android.content.Loader.OnLoadCanceledListener)>
pub fn[D, T : IsLoader_OnLoadCanceledListener] Loader::unregister_on_load_canceled_listener(
  self : Loader[D],
  listener : T,
) -> Unit {
  m_loader__unregister_on_load_canceled_listener.invoke_void_obj(
    self.0,
    listener.as_loader_on_load_canceled_listener().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject, D] Loader::cast(obj : T) -> Loader[D]? {
  @JniRuntime.cast(obj.as_jobject())
}
