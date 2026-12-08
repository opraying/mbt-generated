///|
/// A loader that queries the `ContentResolver` and returns a `Cursor`.
/// signature: Landroid/content/AsyncTaskLoader<Landroid/database/Cursor;>;
/// Docs: <https://developer.android.com/reference/android/content/CursorLoader>
/// java: android.content.CursorLoader
pub struct CursorLoader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CursorLoader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CursorLoader with fn from_jobject(obj) {
  CursorLoader(obj)
}

///|
pub impl @JniRuntime.JavaObject for CursorLoader with fn static_class_name() {
  Some(b"android/content/CursorLoader")
}

///|
pub impl Eq for CursorLoader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CursorLoader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CursorLoader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CursorLoader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CursorLoader with Eq::{equal, not_equal}

///|
pub extend CursorLoader with Hash::{hash_combine, hash}

///|
pub extend CursorLoader with Show::{output, to_string}

///|
pub impl @debug.Debug for CursorLoader with fn to_repr(self) {
  @debug.Repr::opaque_("CursorLoader", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CursorLoader with @debug.Debug::{to_repr}

///|
pub(open) trait IsCursorLoader {
  fn as_cursor_loader(Self) -> CursorLoader
}

///|
pub impl IsCursorLoader for CursorLoader with fn as_cursor_loader(self) {
  self
}

///|
pub extend CursorLoader with IsCursorLoader::{as_cursor_loader}

///|
pub impl IsAsyncTaskLoader for CursorLoader with fn as_async_task_loader(self) {
  AsyncTaskLoader::from_jobject(self.0)
}

///|
pub extend CursorLoader with IsAsyncTaskLoader::{as_async_task_loader}

///|
pub impl IsLoader for CursorLoader with fn as_loader(self) {
  Loader::from_jobject(self.0)
}

///|
pub extend CursorLoader with IsLoader::{as_loader}

///|
pub impl @JavaLang.IsObject for CursorLoader with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CursorLoader with @JavaLang.IsObject::{as_object}

///|
let m_cursor_loader__cancel_load_in_background : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/CursorLoader", b"cancelLoadInBackground", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/CursorLoader#cancelLoadInBackground()>
pub fn CursorLoader::cancel_load_in_background(self : CursorLoader) -> Unit {
  m_cursor_loader__cancel_load_in_background.invoke_void_0(self.0)
}

///|
let m_cursor_loader__deliver_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/CursorLoader", b"deliverResult", b"(Landroid/database/Cursor;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/CursorLoader#deliverResult(android.database.Cursor)>
pub fn CursorLoader::deliver_result(
  self : CursorLoader,
  cursor : @JniRuntime.JObject,
) -> Unit {
  m_cursor_loader__deliver_result.invoke_void_obj(self.0, cursor.as_jobject())
}

///|
let m_cursor_loader__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/CursorLoader", b"dump", b"(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/CursorLoader#dump(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] CursorLoader::dump(
  self : CursorLoader,
  prefix : String,
  fd : T1,
  writer : T2,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  let args = m_cursor_loader__dump.borrow_args(4)
  args.set_string(0, prefix)
  let held1 = fd.as_file_descriptor().as_jobject()
  args.set_obj(1, held1)
  let held2 = writer.as_print_writer().as_jobject()
  args.set_obj(2, held2)
  let held3 = args_.as_jobject()
  args.set_obj(3, held3)
  m_cursor_loader__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_cursor_loader__dump.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_cursor_loader__load_in_background : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/CursorLoader", b"loadInBackground", b"()Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/CursorLoader#loadInBackground()>
pub fn CursorLoader::load_in_background(
  self : CursorLoader,
) -> @JniRuntime.JObject? {
  let value = m_cursor_loader__load_in_background.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_cursor_loader__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/CursorLoader", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Creates an empty unspecified CursorLoader.
/// Docs: <https://developer.android.com/reference/android/content/CursorLoader#CursorLoader(android.content.Context)>
pub fn[T : IsContext] CursorLoader::new(context : T) -> CursorLoader {
  let made = m_cursor_loader__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => CursorLoader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CursorLoader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cursor_loader__new_uri_array_string_string_array_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/CursorLoader", b"<init>", b"(Landroid/content/Context;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Creates a fully-specified CursorLoader.
/// Docs: <https://developer.android.com/reference/android/content/CursorLoader#CursorLoader(android.content.Context,%20android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String)>
pub fn[T0 : IsContext, T1 : @AndroidNet.IsUri] CursorLoader::new_uri_array_string_string_array_string_string(
  context : T0,
  uri : T1,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
  selection : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
  sort_order : String,
) -> CursorLoader {
  let args = m_cursor_loader__new_uri_array_string_string_array_string_string.borrow_args(
    6,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = projection.as_jobject()
  args.set_obj(2, held2)
  args.set_string(3, selection)
  let held4 = selection_args.as_jobject()
  args.set_obj(4, held4)
  args.set_string(5, sort_order)
  let made = m_cursor_loader__new_uri_array_string_string_array_string_string.invoke_new(
    args,
  )
  args.drop_locals()
  m_cursor_loader__new_uri_array_string_string_array_string_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => CursorLoader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CursorLoader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cursor_loader__on_canceled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/CursorLoader", b"onCanceled", b"(Landroid/database/Cursor;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/CursorLoader#onCanceled(android.database.Cursor)>
pub fn CursorLoader::on_canceled(
  self : CursorLoader,
  cursor : @JniRuntime.JObject,
) -> Unit {
  m_cursor_loader__on_canceled.invoke_void_obj(self.0, cursor.as_jobject())
}

///|
let m_cursor_loader__on_reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/CursorLoader", b"onReset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/CursorLoader#onReset()>
pub fn CursorLoader::on_reset(self : CursorLoader) -> Unit {
  m_cursor_loader__on_reset.invoke_void_0(self.0)
}

///|
let m_cursor_loader__on_start_loading : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/CursorLoader", b"onStartLoading", b"()V", false,
)

///|
/// Starts an asynchronous load of the data.
/// Docs: <https://developer.android.com/reference/android/content/CursorLoader#onStartLoading()>
pub fn CursorLoader::on_start_loading(self : CursorLoader) -> Unit {
  m_cursor_loader__on_start_loading.invoke_void_0(self.0)
}

///|
let m_cursor_loader__on_stop_loading : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/CursorLoader", b"onStopLoading", b"()V", false,
)

///|
/// Must be called from the UI thread
/// Docs: <https://developer.android.com/reference/android/content/CursorLoader#onStopLoading()>
pub fn CursorLoader::on_stop_loading(self : CursorLoader) -> Unit {
  m_cursor_loader__on_stop_loading.invoke_void_0(self.0)
}

///|
let m_cursor_loader__projection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/CursorLoader", b"getProjection", b"()[Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/CursorLoader#getProjection()>
pub fn CursorLoader::projection(
  self : CursorLoader,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_cursor_loader__projection.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_cursor_loader__selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/CursorLoader", b"getSelection", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/CursorLoader#getSelection()>
pub fn CursorLoader::selection(self : CursorLoader) -> String? {
  let value = m_cursor_loader__selection.invoke_string_0(self.0)
  value
}

///|
let m_cursor_loader__selection_args : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/CursorLoader", b"getSelectionArgs", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/CursorLoader#getSelectionArgs()>
pub fn CursorLoader::selection_args(
  self : CursorLoader,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_cursor_loader__selection_args.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_cursor_loader__set_projection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/CursorLoader", b"setProjection", b"([Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/CursorLoader#setProjection(java.lang.String[])>
pub fn CursorLoader::set_projection(
  self : CursorLoader,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  m_cursor_loader__set_projection.invoke_void_obj(
    self.0,
    projection.as_jobject(),
  )
}

///|
let m_cursor_loader__set_selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/CursorLoader", b"setSelection", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/CursorLoader#setSelection(java.lang.String)>
pub fn CursorLoader::set_selection(
  self : CursorLoader,
  selection : String,
) -> Unit {
  let args = m_cursor_loader__set_selection.borrow_args(1)
  args.set_string(0, selection)
  m_cursor_loader__set_selection.invoke_void(self.0, args)
  args.drop_locals()
  m_cursor_loader__set_selection.release_args()
}

///|
let m_cursor_loader__set_selection_args : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/CursorLoader", b"setSelectionArgs", b"([Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/CursorLoader#setSelectionArgs(java.lang.String[])>
pub fn CursorLoader::set_selection_args(
  self : CursorLoader,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  m_cursor_loader__set_selection_args.invoke_void_obj(
    self.0,
    selection_args.as_jobject(),
  )
}

///|
let m_cursor_loader__set_sort_order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/CursorLoader", b"setSortOrder", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/CursorLoader#setSortOrder(java.lang.String)>
pub fn CursorLoader::set_sort_order(
  self : CursorLoader,
  sort_order : String,
) -> Unit {
  let args = m_cursor_loader__set_sort_order.borrow_args(1)
  args.set_string(0, sort_order)
  m_cursor_loader__set_sort_order.invoke_void(self.0, args)
  args.drop_locals()
  m_cursor_loader__set_sort_order.release_args()
}

///|
let m_cursor_loader__set_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/CursorLoader", b"setUri", b"(Landroid/net/Uri;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/CursorLoader#setUri(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] CursorLoader::set_uri(
  self : CursorLoader,
  uri : T,
) -> Unit {
  m_cursor_loader__set_uri.invoke_void_obj(self.0, uri.as_uri().as_jobject())
}

///|
let m_cursor_loader__sort_order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/CursorLoader", b"getSortOrder", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/CursorLoader#getSortOrder()>
pub fn CursorLoader::sort_order(self : CursorLoader) -> String? {
  let value = m_cursor_loader__sort_order.invoke_string_0(self.0)
  value
}

///|
let m_cursor_loader__uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/CursorLoader", b"getUri", b"()Landroid/net/Uri;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/CursorLoader#getUri()>
pub fn CursorLoader::uri(self : CursorLoader) -> @AndroidNet.Uri? {
  let value = m_cursor_loader__uri.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CursorLoader::cast(obj : T) -> CursorLoader? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Set amount to throttle updates by.
/// Docs: <https://developer.android.com/reference/android/content/AsyncTaskLoader#setUpdateThrottle(long)>
pub fn CursorLoader::set_update_throttle(
  self : CursorLoader,
  delay_ms : Int64,
) -> Unit {
  let super_ : AsyncTaskLoader[@JniRuntime.JObject] = AsyncTaskLoader::from_jobject(
    self.0,
  )
  super_.set_update_throttle(delay_ms)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/AsyncTaskLoader#onForceLoad()>
pub fn CursorLoader::on_force_load(self : CursorLoader) -> Unit {
  let super_ : AsyncTaskLoader[@JniRuntime.JObject] = AsyncTaskLoader::from_jobject(
    self.0,
  )
  super_.on_force_load()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/AsyncTaskLoader#onCancelLoad()>
pub fn CursorLoader::on_cancel_load(self : CursorLoader) -> Bool {
  let super_ : AsyncTaskLoader[@JniRuntime.JObject] = AsyncTaskLoader::from_jobject(
    self.0,
  )
  super_.on_cancel_load()
}

///|
/// Calls `#loadInBackground()`.
/// signature: ()TD;
/// Docs: <https://developer.android.com/reference/android/content/AsyncTaskLoader#onLoadInBackground()>
pub fn CursorLoader::on_load_in_background(
  self : CursorLoader,
) -> @JniRuntime.JObject? {
  let super_ : AsyncTaskLoader[@JniRuntime.JObject] = AsyncTaskLoader::from_jobject(
    self.0,
  )
  super_.on_load_in_background()
}

///|
/// Returns true if the current invocation of `#loadInBackground` is being canceled.
/// Docs: <https://developer.android.com/reference/android/content/AsyncTaskLoader#isLoadInBackgroundCanceled()>
pub fn CursorLoader::is_load_in_background_canceled(
  self : CursorLoader,
) -> Bool {
  let super_ : AsyncTaskLoader[@JniRuntime.JObject] = AsyncTaskLoader::from_jobject(
    self.0,
  )
  super_.is_load_in_background_canceled()
}

///|
/// Informs the registered `OnLoadCanceledListener` that the load has been canceled.
/// Docs: <https://developer.android.com/reference/android/content/Loader#deliverCancellation()>
pub fn CursorLoader::deliver_cancellation(self : CursorLoader) -> Unit {
  let super_ : Loader[@JniRuntime.JObject] = Loader::from_jobject(self.0)
  super_.deliver_cancellation()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/Loader#getContext()>
pub fn CursorLoader::context(self : CursorLoader) -> Context? {
  let super_ : Loader[@JniRuntime.JObject] = Loader::from_jobject(self.0)
  super_.context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/Loader#getId()>
pub fn CursorLoader::id(self : CursorLoader) -> Int32 {
  let super_ : Loader[@JniRuntime.JObject] = Loader::from_jobject(self.0)
  super_.id()
}

///|
/// Registers a class that will receive callbacks when a load is complete.
/// signature: (ILandroid/content/Loader$OnLoadCompleteListener<TD;>;)V
/// Docs: <https://developer.android.com/reference/android/content/Loader#registerListener(int,%20android.content.Loader.OnLoadCompleteListener)>
pub fn[T : IsLoader_OnLoadCompleteListener] CursorLoader::register_listener(
  self : CursorLoader,
  id : Int32,
  listener : T,
) -> Unit {
  let super_ : Loader[@JniRuntime.JObject] = Loader::from_jobject(self.0)
  super_.register_listener(id, listener)
}

///|
/// Remove a listener that was previously added with `#registerListener`.
/// signature: (Landroid/content/Loader$OnLoadCompleteListener<TD;>;)V
/// Docs: <https://developer.android.com/reference/android/content/Loader#unregisterListener(android.content.Loader.OnLoadCompleteListener)>
pub fn[T : IsLoader_OnLoadCompleteListener] CursorLoader::unregister_listener(
  self : CursorLoader,
  listener : T,
) -> Unit {
  let super_ : Loader[@JniRuntime.JObject] = Loader::from_jobject(self.0)
  super_.unregister_listener(listener)
}

///|
/// Registers a listener that will receive callbacks when a load is canceled.
/// signature: (Landroid/content/Loader$OnLoadCanceledListener<TD;>;)V
/// Docs: <https://developer.android.com/reference/android/content/Loader#registerOnLoadCanceledListener(android.content.Loader.OnLoadCanceledListener)>
pub fn[T : IsLoader_OnLoadCanceledListener] CursorLoader::register_on_load_canceled_listener(
  self : CursorLoader,
  listener : T,
) -> Unit {
  let super_ : Loader[@JniRuntime.JObject] = Loader::from_jobject(self.0)
  super_.register_on_load_canceled_listener(listener)
}

///|
/// Unregisters a listener that was previously added with `#registerOnLoadCanceledListener`.
/// signature: (Landroid/content/Loader$OnLoadCanceledListener<TD;>;)V
/// Docs: <https://developer.android.com/reference/android/content/Loader#unregisterOnLoadCanceledListener(android.content.Loader.OnLoadCanceledListener)>
pub fn[T : IsLoader_OnLoadCanceledListener] CursorLoader::unregister_on_load_canceled_listener(
  self : CursorLoader,
  listener : T,
) -> Unit {
  let super_ : Loader[@JniRuntime.JObject] = Loader::from_jobject(self.0)
  super_.unregister_on_load_canceled_listener(listener)
}

///|
/// Return whether this load has been started.
/// Docs: <https://developer.android.com/reference/android/content/Loader#isStarted()>
pub fn CursorLoader::is_started(self : CursorLoader) -> Bool {
  let super_ : Loader[@JniRuntime.JObject] = Loader::from_jobject(self.0)
  super_.is_started()
}

///|
/// Return whether this loader has been abandoned.
/// Docs: <https://developer.android.com/reference/android/content/Loader#isAbandoned()>
pub fn CursorLoader::is_abandoned(self : CursorLoader) -> Bool {
  let super_ : Loader[@JniRuntime.JObject] = Loader::from_jobject(self.0)
  super_.is_abandoned()
}

///|
/// Return whether this load has been reset.
/// Docs: <https://developer.android.com/reference/android/content/Loader#isReset()>
pub fn CursorLoader::is_reset(self : CursorLoader) -> Bool {
  let super_ : Loader[@JniRuntime.JObject] = Loader::from_jobject(self.0)
  super_.is_reset()
}

///|
/// This function will normally be called for you automatically by `android.app.LoaderManager` when the associated fragment/activity is being started.
/// Docs: <https://developer.android.com/reference/android/content/Loader#startLoading()>
pub fn CursorLoader::start_loading(self : CursorLoader) -> Unit {
  let super_ : Loader[@JniRuntime.JObject] = Loader::from_jobject(self.0)
  super_.start_loading()
}

///|
/// Attempt to cancel the current load task.
/// Docs: <https://developer.android.com/reference/android/content/Loader#cancelLoad()>
pub fn CursorLoader::cancel_load(self : CursorLoader) -> Bool {
  let super_ : Loader[@JniRuntime.JObject] = Loader::from_jobject(self.0)
  super_.cancel_load()
}

///|
/// Force an asynchronous load.
/// Docs: <https://developer.android.com/reference/android/content/Loader#forceLoad()>
pub fn CursorLoader::force_load(self : CursorLoader) -> Unit {
  let super_ : Loader[@JniRuntime.JObject] = Loader::from_jobject(self.0)
  super_.force_load()
}

///|
/// This function will normally be called for you automatically by `android.app.LoaderManager` when the associated fragment/activity is being stopped.
/// Docs: <https://developer.android.com/reference/android/content/Loader#stopLoading()>
pub fn CursorLoader::stop_loading(self : CursorLoader) -> Unit {
  let super_ : Loader[@JniRuntime.JObject] = Loader::from_jobject(self.0)
  super_.stop_loading()
}

///|
/// This function will normally be called for you automatically by `android.app.LoaderManager` when restarting a Loader.
/// Docs: <https://developer.android.com/reference/android/content/Loader#abandon()>
pub fn CursorLoader::abandon(self : CursorLoader) -> Unit {
  let super_ : Loader[@JniRuntime.JObject] = Loader::from_jobject(self.0)
  super_.abandon()
}

///|
/// Subclasses implement this to take care of being abandoned.
/// Docs: <https://developer.android.com/reference/android/content/Loader#onAbandon()>
pub fn CursorLoader::on_abandon(self : CursorLoader) -> Unit {
  let super_ : Loader[@JniRuntime.JObject] = Loader::from_jobject(self.0)
  super_.on_abandon()
}

///|
/// This function will normally be called for you automatically by `android.app.LoaderManager` when destroying a Loader.
/// Docs: <https://developer.android.com/reference/android/content/Loader#reset()>
pub fn CursorLoader::reset(self : CursorLoader) -> Unit {
  let super_ : Loader[@JniRuntime.JObject] = Loader::from_jobject(self.0)
  super_.reset()
}

///|
/// Take the current flag indicating whether the loader's content had changed while it was stopped.
/// Docs: <https://developer.android.com/reference/android/content/Loader#takeContentChanged()>
pub fn CursorLoader::take_content_changed(self : CursorLoader) -> Bool {
  let super_ : Loader[@JniRuntime.JObject] = Loader::from_jobject(self.0)
  super_.take_content_changed()
}

///|
/// Commit that you have actually fully processed a content change that was returned by `#takeContentChanged`.
/// Docs: <https://developer.android.com/reference/android/content/Loader#commitContentChanged()>
pub fn CursorLoader::commit_content_changed(self : CursorLoader) -> Unit {
  let super_ : Loader[@JniRuntime.JObject] = Loader::from_jobject(self.0)
  super_.commit_content_changed()
}

///|
/// Report that you have abandoned the processing of a content change that was returned by `#takeContentChanged()` and would like to rollback to the state where there is again a pending
/// Docs: <https://developer.android.com/reference/android/content/Loader#rollbackContentChanged()>
pub fn CursorLoader::rollback_content_changed(self : CursorLoader) -> Unit {
  let super_ : Loader[@JniRuntime.JObject] = Loader::from_jobject(self.0)
  super_.rollback_content_changed()
}

///|
/// Called when `ForceLoadContentObserver` detects a change.
/// Docs: <https://developer.android.com/reference/android/content/Loader#onContentChanged()>
pub fn CursorLoader::on_content_changed(self : CursorLoader) -> Unit {
  let super_ : Loader[@JniRuntime.JObject] = Loader::from_jobject(self.0)
  super_.on_content_changed()
}

///|
/// For debugging, converts an instance of the Loader's data class to a string that can be printed.
/// signature: (TD;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/android/content/Loader#dataToString(java.lang.Object)>
pub fn CursorLoader::data_to_string(
  self : CursorLoader,
  data : @JniRuntime.JObject,
) -> String? {
  let super_ : Loader[@JniRuntime.JObject] = Loader::from_jobject(self.0)
  super_.data_to_string(data)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/Loader#toString()>
pub fn CursorLoader::to_string_(self : CursorLoader) -> String? {
  let super_ : Loader[@JniRuntime.JObject] = Loader::from_jobject(self.0)
  super_.to_string_()
}
