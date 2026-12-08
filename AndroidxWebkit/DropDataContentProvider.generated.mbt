///|
/// WebView provides partial support for Android Drag and Drop allowing images, text and links to be dragged out of a WebView.
/// Docs: <https://developer.android.com/reference/androidx/webkit/DropDataContentProvider>
/// java: androidx.webkit.DropDataContentProvider
pub struct DropDataContentProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DropDataContentProvider with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DropDataContentProvider with fn from_jobject(
  obj,
) {
  DropDataContentProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for DropDataContentProvider with fn static_class_name() {
  Some(b"androidx/webkit/DropDataContentProvider")
}

///|
pub impl Eq for DropDataContentProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DropDataContentProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DropDataContentProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DropDataContentProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DropDataContentProvider with Eq::{equal, not_equal}

///|
pub extend DropDataContentProvider with Hash::{hash_combine, hash}

///|
pub extend DropDataContentProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for DropDataContentProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DropDataContentProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DropDataContentProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsDropDataContentProvider {
  fn as_drop_data_content_provider(Self) -> DropDataContentProvider
}

///|
pub impl IsDropDataContentProvider for DropDataContentProvider with fn as_drop_data_content_provider(
  self,
) {
  self
}

///|
pub extend DropDataContentProvider with IsDropDataContentProvider::{
  as_drop_data_content_provider,
}

///|
pub impl @AndroidContent.IsComponentCallbacks for DropDataContentProvider with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend DropDataContentProvider with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsComponentCallbacks2 for DropDataContentProvider with fn as_component_callbacks2(
  self,
) {
  @AndroidContent.ComponentCallbacks2::from_jobject(self.0)
}

///|
pub extend DropDataContentProvider with @AndroidContent.IsComponentCallbacks2::{
  as_component_callbacks2,
}

///|
pub impl @AndroidContent.IsContentProvider for DropDataContentProvider with fn as_content_provider(
  self,
) {
  @AndroidContent.ContentProvider::from_jobject(self.0)
}

///|
pub extend DropDataContentProvider with @AndroidContent.IsContentProvider::{
  as_content_provider,
}

///|
pub impl @JavaLang.IsObject for DropDataContentProvider with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DropDataContentProvider with @JavaLang.IsObject::{as_object}

///|
let m_drop_data_content_provider__call_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/DropDataContentProvider", b"call", b"(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/DropDataContentProvider#call(java.lang.String,%20java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] DropDataContentProvider::call_bundle(
  self : DropDataContentProvider,
  method_ : String,
  arg : String?,
  extras : T?,
) -> @AndroidOs.Bundle? {
  let args = m_drop_data_content_provider__call_bundle.borrow_args(3)
  args.set_string(0, method_)
  args.set_string_opt(1, arg)
  let held2 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_drop_data_content_provider__call_bundle.invoke_obj(self.0, args)
  args.drop_locals()
  m_drop_data_content_provider__call_bundle.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_drop_data_content_provider__delete_string_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/DropDataContentProvider", b"delete", b"(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/DropDataContentProvider#delete(android.net.Uri,%20java.lang.String,%20java.lang.String[])>
pub fn[T : @AndroidNet.IsUri] DropDataContentProvider::delete_string_array_string(
  self : DropDataContentProvider,
  uri : T,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Int32 {
  let args = m_drop_data_content_provider__delete_string_array_string.borrow_args(
    3,
  )
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, selection)
  let held2 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_drop_data_content_provider__delete_string_array_string.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_drop_data_content_provider__delete_string_array_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_drop_data_content_provider__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/DropDataContentProvider", b"getType", b"(Landroid/net/Uri;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/DropDataContentProvider#getType(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] DropDataContentProvider::get_type(
  self : DropDataContentProvider,
  uri : T,
) -> String? {
  let value = m_drop_data_content_provider__get_type.invoke_string_obj(
    self.0,
    uri.as_uri().as_jobject(),
  )
  value
}

///|
let m_drop_data_content_provider__insert_ret_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/DropDataContentProvider", b"insert", b"(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/DropDataContentProvider#insert(android.net.Uri,%20android.content.ContentValues)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidContent.IsContentValues] DropDataContentProvider::insert_ret_uri(
  self : DropDataContentProvider,
  uri : T0,
  content_values : T1?,
) -> @AndroidNet.Uri? {
  let held1 = match content_values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_content_values().as_jobject()
  }
  let value = m_drop_data_content_provider__insert_ret_uri.invoke_obj_obj_obj(
    self.0,
    uri.as_uri().as_jobject(),
    held1,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_drop_data_content_provider__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/DropDataContentProvider", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/DropDataContentProvider#DropDataContentProvider()>
pub fn DropDataContentProvider::new() -> DropDataContentProvider {
  let made = m_drop_data_content_provider__new.invoke_new_0()
  match made {
    Some(obj) => DropDataContentProvider::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DropDataContentProvider::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_drop_data_content_provider__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/DropDataContentProvider", b"onCreate", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/DropDataContentProvider#onCreate()>
pub fn DropDataContentProvider::on_create(
  self : DropDataContentProvider,
) -> Bool {
  let value = m_drop_data_content_provider__on_create.invoke_bool_0(self.0)
  value
}

///|
let m_drop_data_content_provider__open_file_ret_parcel_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/DropDataContentProvider", b"openFile", b"(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/DropDataContentProvider#openFile(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] DropDataContentProvider::open_file_ret_parcel_file_descriptor(
  self : DropDataContentProvider,
  uri : T,
  mode : String,
) -> @AndroidOs.ParcelFileDescriptor? raise @JniRuntime.JniError {
  let args = m_drop_data_content_provider__open_file_ret_parcel_file_descriptor.borrow_args(
    2,
  )
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let value = m_drop_data_content_provider__open_file_ret_parcel_file_descriptor.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_drop_data_content_provider__open_file_ret_parcel_file_descriptor.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_drop_data_content_provider__query_ret_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/DropDataContentProvider", b"query", b"(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/DropDataContentProvider#query(android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] DropDataContentProvider::query_ret_cursor(
  self : DropDataContentProvider,
  uri : T,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  sort_order : String?,
) -> @AndroidDatabase.Cursor? {
  let args = m_drop_data_content_provider__query_ret_cursor.borrow_args(5)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = match projection {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  args.set_string_opt(2, selection)
  let held3 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  args.set_string_opt(4, sort_order)
  let value = m_drop_data_content_provider__query_ret_cursor.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_drop_data_content_provider__query_ret_cursor.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_drop_data_content_provider__update_string_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/DropDataContentProvider", b"update", b"(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/DropDataContentProvider#update(android.net.Uri,%20android.content.ContentValues,%20java.lang.String,%20java.lang.String[])>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidContent.IsContentValues] DropDataContentProvider::update_string_array_string(
  self : DropDataContentProvider,
  uri : T0,
  content_values : T1?,
  s : String?,
  strings : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Int32 {
  let args = m_drop_data_content_provider__update_string_array_string.borrow_args(
    4,
  )
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = match content_values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_content_values().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_string_opt(2, s)
  let held3 = match strings {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_drop_data_content_provider__update_string_array_string.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_drop_data_content_provider__update_string_array_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DropDataContentProvider::cast(
  obj : T,
) -> DropDataContentProvider? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Retrieves the Context this provider is running in.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getContext()>
pub fn DropDataContentProvider::context(
  self : DropDataContentProvider,
) -> @AndroidContent.Context? {
  self.as_content_provider().context()
}

///|
/// Retrieves a Non-Nullable Context this provider is running in, this is intended to be called after `#onCreate`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#requireContext()>
pub fn DropDataContentProvider::require_context(
  self : DropDataContentProvider,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_content_provider().require_context()
}

///|
/// Return the package name of the caller that initiated the request being processed on the current thread.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingPackage()>
pub fn DropDataContentProvider::calling_package(
  self : DropDataContentProvider,
) -> String? {
  self.as_content_provider().calling_package()
}

///|
/// Gets the attribution source of the calling app.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingAttributionSource()>
pub fn DropDataContentProvider::calling_attribution_source(
  self : DropDataContentProvider,
) -> @AndroidContent.AttributionSource? raise @JniRuntime.JniError {
  self.as_content_provider().calling_attribution_source()
}

///|
/// Return the attribution tag of the caller that initiated the request being processed on the current thread.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingAttributionTag()>
pub fn DropDataContentProvider::calling_attribution_tag(
  self : DropDataContentProvider,
) -> String? raise @JniRuntime.JniError {
  self.as_content_provider().calling_attribution_tag()
}

///|
/// Return the package name of the caller that initiated the request being processed on the current thread.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingPackageUnchecked()>
pub fn DropDataContentProvider::calling_package_unchecked(
  self : DropDataContentProvider,
) -> String? raise @JniRuntime.JniError {
  self.as_content_provider().calling_package_unchecked()
}

///|
/// Called whenever the value of `#getCallingPackage()` changes, giving the provider an opportunity to invalidate any security related caching it may be performing.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onCallingPackageChanged()>
pub fn DropDataContentProvider::on_calling_package_changed(
  self : DropDataContentProvider,
) -> Unit raise @JniRuntime.JniError {
  self.as_content_provider().on_calling_package_changed()
}

///|
/// Reset the identity of the incoming IPC on the current thread.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#clearCallingIdentity()>
pub fn DropDataContentProvider::clear_calling_identity(
  self : DropDataContentProvider,
) -> @AndroidContent.ContentProvider_CallingIdentity raise @JniRuntime.JniError {
  self.as_content_provider().clear_calling_identity()
}

///|
/// Restore the identity of the incoming IPC on the current thread back to a previously identity that was returned by `#clearCallingIdentity`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#restoreCallingIdentity(android.content.ContentProvider.CallingIdentity)>
pub fn[T : @AndroidContent.IsContentProvider_CallingIdentity] DropDataContentProvider::restore_calling_identity(
  self : DropDataContentProvider,
  identity : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_content_provider().restore_calling_identity(identity)
}

///|
/// Change the permission required to read data from the content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#setReadPermission(java.lang.String)>
pub fn DropDataContentProvider::set_read_permission(
  self : DropDataContentProvider,
  permission : String?,
) -> Unit {
  self.as_content_provider().set_read_permission(permission)
}

///|
/// Return the name of the permission required for read-only access to this content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getReadPermission()>
pub fn DropDataContentProvider::read_permission(
  self : DropDataContentProvider,
) -> String? {
  self.as_content_provider().read_permission()
}

///|
/// Change the permission required to read and write data in the content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#setWritePermission(java.lang.String)>
pub fn DropDataContentProvider::set_write_permission(
  self : DropDataContentProvider,
  permission : String?,
) -> Unit {
  self.as_content_provider().set_write_permission(permission)
}

///|
/// Return the name of the permission required for read/write access to this content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getWritePermission()>
pub fn DropDataContentProvider::write_permission(
  self : DropDataContentProvider,
) -> String? {
  self.as_content_provider().write_permission()
}

///|
/// This method is always called on the application main thread, and must not perform lengthy operations.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] DropDataContentProvider::on_configuration_changed(
  self : DropDataContentProvider,
  new_config : T,
) -> Unit {
  self.as_content_provider().on_configuration_changed(new_config)
}

///|
/// This method is always called on the application main thread, and must not perform lengthy operations.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onLowMemory()>
pub fn DropDataContentProvider::on_low_memory(
  self : DropDataContentProvider,
) -> Unit {
  self.as_content_provider().on_low_memory()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onTrimMemory(int)>
pub fn DropDataContentProvider::on_trim_memory(
  self : DropDataContentProvider,
  level : Int32,
) -> Unit {
  self.as_content_provider().on_trim_memory(level)
}

///|
/// Implement this to handle requests for MIME type of URIs, that does not need to reveal any internal information which should be protected by any permission.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getTypeAnonymous(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] DropDataContentProvider::get_type_anonymous(
  self : DropDataContentProvider,
  uri : T,
) -> String? raise @JniRuntime.JniError {
  self.as_content_provider().get_type_anonymous(uri)
}

///|
/// Implement this to support canonicalization of URIs that refer to your content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#canonicalize(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] DropDataContentProvider::canonicalize(
  self : DropDataContentProvider,
  url : T,
) -> @AndroidNet.Uri? {
  self.as_content_provider().canonicalize(url)
}

///|
/// Remove canonicalization from canonical URIs previously returned by `#canonicalize`.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#uncanonicalize(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] DropDataContentProvider::uncanonicalize(
  self : DropDataContentProvider,
  url : T,
) -> @AndroidNet.Uri? {
  self.as_content_provider().uncanonicalize(url)
}

///|
/// Implement this to support refresh of content identified by `uri`.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#refresh(android.net.Uri,%20android.os.Bundle,%20android.os.CancellationSignal)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T1 : @AndroidOs.IsBundle,
  T2 : @AndroidOs.IsCancellationSignal,
] DropDataContentProvider::refresh(
  self : DropDataContentProvider,
  uri : T0,
  extras : T1?,
  cancellation_signal : T2?,
) -> Bool {
  self.as_content_provider().refresh(uri, extras, cancellation_signal)
}

///|
/// Implement this to handle requests to insert a new row.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#insert(android.net.Uri,%20android.content.ContentValues,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T1 : @AndroidContent.IsContentValues,
  T2 : @AndroidOs.IsBundle,
] DropDataContentProvider::insert_bundle(
  self : DropDataContentProvider,
  uri : T0,
  values : T1?,
  extras : T2?,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  self.as_content_provider().insert_bundle(uri, values, extras)
}

///|
/// Override this to handle requests to insert a set of new rows, or the default implementation will iterate over the values and call `#insert` on each of them.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#bulkInsert(android.net.Uri,%20android.content.ContentValues[])>
pub fn[T : @AndroidNet.IsUri] DropDataContentProvider::bulk_insert(
  self : DropDataContentProvider,
  uri : T,
  values : @JniRuntime.JObjectArray[@AndroidContent.ContentValues],
) -> Int32 {
  self.as_content_provider().bulk_insert(uri, values)
}

///|
/// Implement this to handle requests to delete one or more rows.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#delete(android.net.Uri,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidOs.IsBundle] DropDataContentProvider::delete_bundle(
  self : DropDataContentProvider,
  uri : T0,
  extras : T1?,
) -> Int32 raise @JniRuntime.JniError {
  self.as_content_provider().delete_bundle(uri, extras)
}

///|
/// Implement this to handle requests to update one or more rows.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#update(android.net.Uri,%20android.content.ContentValues,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T1 : @AndroidContent.IsContentValues,
  T2 : @AndroidOs.IsBundle,
] DropDataContentProvider::update_bundle(
  self : DropDataContentProvider,
  uri : T0,
  values : T1?,
  extras : T2?,
) -> Int32 raise @JniRuntime.JniError {
  self.as_content_provider().update_bundle(uri, values, extras)
}

///|
/// Override this to handle requests to open a file blob.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openFile(android.net.Uri,%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsCancellationSignal] DropDataContentProvider::open_file_cancellation_signal(
  self : DropDataContentProvider,
  uri : T0,
  mode : String,
  signal : T2?,
) -> @AndroidOs.ParcelFileDescriptor? raise @JniRuntime.JniError {
  self.as_content_provider().open_file_cancellation_signal(uri, mode, signal)
}

///|
/// This is like `#openFile`, but can be implemented by providers that need to be able to return sub-sections of files, often assets inside of their .apk.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openAssetFile(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] DropDataContentProvider::open_asset_file(
  self : DropDataContentProvider,
  uri : T,
  mode : String,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  self.as_content_provider().open_asset_file(uri, mode)
}

///|
/// This is like `#openFile`, but can be implemented by providers that need to be able to return sub-sections of files, often assets inside of their .apk.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openAssetFile(android.net.Uri,%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsCancellationSignal] DropDataContentProvider::open_asset_file_cancellation_signal(
  self : DropDataContentProvider,
  uri : T0,
  mode : String,
  signal : T2?,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  self
  .as_content_provider()
  .open_asset_file_cancellation_signal(uri, mode, signal)
}

///|
/// Convenience for subclasses that wish to implement `#openFile` by looking up a column named "_data" at the given URI.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openFileHelper(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] DropDataContentProvider::open_file_helper(
  self : DropDataContentProvider,
  uri : T,
  mode : String,
) -> @AndroidOs.ParcelFileDescriptor raise @JniRuntime.JniError {
  self.as_content_provider().open_file_helper(uri, mode)
}

///|
/// Called by a client to determine the types of data streams that this content provider supports for the given URI.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getStreamTypes(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] DropDataContentProvider::get_stream_types(
  self : DropDataContentProvider,
  uri : T,
  mime_type_filter : String,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_content_provider().get_stream_types(uri, mime_type_filter)
}

///|
/// Called by a client to open a read-only stream containing data of a particular MIME type.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openTypedAssetFile(android.net.Uri,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsBundle] DropDataContentProvider::open_typed_asset_file(
  self : DropDataContentProvider,
  uri : T0,
  mime_type_filter : String,
  opts : T2?,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  self.as_content_provider().open_typed_asset_file(uri, mime_type_filter, opts)
}

///|
/// Called by a client to open a read-only stream containing data of a particular MIME type.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openTypedAssetFile(android.net.Uri,%20java.lang.String,%20android.os.Bundle,%20android.os.CancellationSignal)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T2 : @AndroidOs.IsBundle,
  T3 : @AndroidOs.IsCancellationSignal,
] DropDataContentProvider::open_typed_asset_file_cancellation_signal(
  self : DropDataContentProvider,
  uri : T0,
  mime_type_filter : String,
  opts : T2?,
  signal : T3?,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  self
  .as_content_provider()
  .open_typed_asset_file_cancellation_signal(
    uri, mime_type_filter, opts, signal,
  )
}

///|
/// A helper function for implementing `#openTypedAssetFile`, for creating a data pipe and background thread allowing you to stream generated data back to the client.
/// signature: <T:Ljava/lang/Object;>(Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;TT;Landroid/content/ContentProvider$PipeDataWriter<TT;>;)Landroid/os/ParcelFileDescriptor;
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openPipeHelper(android.net.Uri,%20java.lang.String,%20android.os.Bundle,%20java.lang.Object,%20android.content.ContentProvider.PipeDataWriter)>
pub fn[
  T : @JniRuntime.JavaObject,
  T0 : @AndroidNet.IsUri,
  T2 : @AndroidOs.IsBundle,
  T4 : @AndroidContent.IsContentProvider_PipeDataWriter,
] DropDataContentProvider::open_pipe_helper(
  self : DropDataContentProvider,
  uri : T0,
  mime_type : String,
  opts : T2?,
  args_ : T?,
  func : T4,
) -> @AndroidOs.ParcelFileDescriptor raise @JniRuntime.JniError {
  self.as_content_provider().open_pipe_helper(uri, mime_type, opts, args_, func)
}

///|
/// Returns true if this instance is a temporary content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#isTemporary()>
pub fn DropDataContentProvider::is_temporary(
  self : DropDataContentProvider,
) -> Bool {
  self.as_content_provider().is_temporary()
}

///|
/// Override this to handle requests to perform a batch of operations, or the default implementation will iterate over the operations and call `ContentProviderOperation#apply` on each of
/// signature: (Ljava/lang/String;Ljava/util/ArrayList<Landroid/content/ContentProviderOperation;>;)[Landroid/content/ContentProviderResult;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#applyBatch(java.lang.String,%20java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] DropDataContentProvider::apply_batch_string_array_list(
  self : DropDataContentProvider,
  authority : String,
  operations : T,
) -> @JniRuntime.JObjectArray[@AndroidContent.ContentProviderResult] raise @JniRuntime.JniError {
  self
  .as_content_provider()
  .apply_batch_string_array_list(authority, operations)
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/content/ContentProviderOperation;>;)[Landroid/content/ContentProviderResult;
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#applyBatch(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] DropDataContentProvider::apply_batch(
  self : DropDataContentProvider,
  operations : T,
) -> @JniRuntime.JObjectArray[@AndroidContent.ContentProviderResult] raise @JniRuntime.JniError {
  self.as_content_provider().apply_batch(operations)
}

///|
/// Call a provider-defined method.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#call(java.lang.String,%20java.lang.String,%20java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] DropDataContentProvider::call_string_bundle(
  self : DropDataContentProvider,
  authority : String,
  method_ : String,
  arg : String?,
  extras : T?,
) -> @AndroidOs.Bundle? raise @JniRuntime.JniError {
  self.as_content_provider().call_string_bundle(authority, method_, arg, extras)
}

///|
/// Implement this to shut down the ContentProvider instance.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#shutdown()>
pub fn DropDataContentProvider::shutdown(
  self : DropDataContentProvider,
) -> Unit {
  self.as_content_provider().shutdown()
}

///|
/// Print the Provider's state into the given stream.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#dump(java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T0 : @JavaIo.IsFileDescriptor, T1 : @JavaIo.IsPrintWriter] DropDataContentProvider::dump(
  self : DropDataContentProvider,
  fd : T0,
  writer : T1,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  self.as_content_provider().dump(fd, writer, args_)
}
