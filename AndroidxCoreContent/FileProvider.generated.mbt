///|
/// FileProvider is a special subclass of `ContentProvider` that facilitates secure sharing of files associated with an app by creating a content:// `Uri` for a file instead of a file:///
/// Docs: <https://developer.android.com/reference/androidx/core/content/FileProvider>
/// java: androidx.core.content.FileProvider
pub struct FileProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FileProvider with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FileProvider with fn from_jobject(obj) {
  FileProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for FileProvider with fn static_class_name() {
  Some(b"androidx/core/content/FileProvider")
}

///|
pub impl Eq for FileProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FileProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FileProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileProvider with Eq::{equal, not_equal}

///|
pub extend FileProvider with Hash::{hash_combine, hash}

///|
pub extend FileProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for FileProvider with fn to_repr(self) {
  @debug.Repr::opaque_("FileProvider", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FileProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileProvider {
  fn as_file_provider(Self) -> FileProvider
}

///|
pub impl IsFileProvider for FileProvider with fn as_file_provider(self) {
  self
}

///|
pub extend FileProvider with IsFileProvider::{as_file_provider}

///|
pub impl @AndroidContent.IsComponentCallbacks for FileProvider with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend FileProvider with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsComponentCallbacks2 for FileProvider with fn as_component_callbacks2(
  self,
) {
  @AndroidContent.ComponentCallbacks2::from_jobject(self.0)
}

///|
pub extend FileProvider with @AndroidContent.IsComponentCallbacks2::{
  as_component_callbacks2,
}

///|
pub impl @AndroidContent.IsContentProvider for FileProvider with fn as_content_provider(
  self,
) {
  @AndroidContent.ContentProvider::from_jobject(self.0)
}

///|
pub extend FileProvider with @AndroidContent.IsContentProvider::{
  as_content_provider,
}

///|
pub impl @JavaLang.IsObject for FileProvider with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FileProvider with @JavaLang.IsObject::{as_object}

///|
let m_file_provider__attach_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/FileProvider", b"attachInfo", b"(Landroid/content/Context;Landroid/content/pm/ProviderInfo;)V",
  false,
)

///|
/// After the FileProvider is instantiated, this method is called to provide the system with information about the provider.
/// Docs: <https://developer.android.com/reference/androidx/core/content/FileProvider#attachInfo(android.content.Context,%20android.content.pm.ProviderInfo)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContentPm.IsProviderInfo] FileProvider::attach_info(
  self : FileProvider,
  context : T0,
  info : T1,
) -> Unit {
  m_file_provider__attach_info.invoke_void_obj_obj(
    self.0,
    context.as_context().as_jobject(),
    info.as_provider_info().as_jobject(),
  )
}

///|
let m_file_provider__delete_string_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/FileProvider", b"delete", b"(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I",
  false,
)

///|
/// Deletes the file associated with the specified content URI, as returned by `#getUriForFile(Context, String, File) getUriForFile()`.
/// Docs: <https://developer.android.com/reference/androidx/core/content/FileProvider#delete(android.net.Uri,%20java.lang.String,%20java.lang.String[])>
pub fn[T : @AndroidNet.IsUri] FileProvider::delete_string_array_string(
  self : FileProvider,
  uri : T,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Int32 {
  let args = m_file_provider__delete_string_array_string.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, selection)
  let held2 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_file_provider__delete_string_array_string.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_file_provider__delete_string_array_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_file_provider__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/FileProvider", b"getType", b"(Landroid/net/Uri;)Ljava/lang/String;",
  false,
)

///|
/// Returns the MIME type of a content URI returned by `#getUriForFile(Context, String, File) getUriForFile()`.
/// Docs: <https://developer.android.com/reference/androidx/core/content/FileProvider#getType(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] FileProvider::get_type(
  self : FileProvider,
  uri : T,
) -> String? {
  let value = m_file_provider__get_type.invoke_string_obj(
    self.0,
    uri.as_uri().as_jobject(),
  )
  value
}

///|
let m_file_provider__get_type_anonymous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/FileProvider", b"getTypeAnonymous", b"(Landroid/net/Uri;)Ljava/lang/String;",
  false,
)

///|
/// Unrestricted version of getType called, when caller does not have corresponding permissions
/// Docs: <https://developer.android.com/reference/androidx/core/content/FileProvider#getTypeAnonymous(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] FileProvider::get_type_anonymous(
  self : FileProvider,
  uri : T,
) -> String? {
  let value = m_file_provider__get_type_anonymous.invoke_string_obj(
    self.0,
    uri.as_uri().as_jobject(),
  )
  value
}

///|
let m_file_provider__get_uri_for_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/FileProvider", b"getUriForFile", b"(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;",
  true,
)

///|
/// Return a content URI for a given `File`.
/// Docs: <https://developer.android.com/reference/androidx/core/content/FileProvider#getUriForFile(android.content.Context,%20java.lang.String,%20java.io.File)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @JavaIo.IsFile] FileProvider::get_uri_for_file(
  context : T0,
  authority : String,
  file : T2,
) -> @AndroidNet.Uri? {
  let args = m_file_provider__get_uri_for_file.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, authority)
  let held2 = file.as_file().as_jobject()
  args.set_obj(2, held2)
  let value = m_file_provider__get_uri_for_file.invoke_static_obj(args)
  args.drop_locals()
  m_file_provider__get_uri_for_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_file_provider__get_uri_for_file_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/FileProvider", b"getUriForFile", b"(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Return a content URI for a given `File`.
/// Docs: <https://developer.android.com/reference/androidx/core/content/FileProvider#getUriForFile(android.content.Context,%20java.lang.String,%20java.io.File,%20java.lang.String)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @JavaIo.IsFile] FileProvider::get_uri_for_file_string(
  context : T0,
  authority : String,
  file : T2,
  display_name : String,
) -> @AndroidNet.Uri {
  let args = m_file_provider__get_uri_for_file_string.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, authority)
  let held2 = file.as_file().as_jobject()
  args.set_obj(2, held2)
  args.set_string(3, display_name)
  let value = m_file_provider__get_uri_for_file_string.invoke_static_obj(args)
  args.drop_locals()
  m_file_provider__get_uri_for_file_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
let m_file_provider__insert_ret_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/FileProvider", b"insert", b"(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;",
  false,
)

///|
/// By default, this method throws an `UnsupportedOperationException`.
/// Docs: <https://developer.android.com/reference/androidx/core/content/FileProvider#insert(android.net.Uri,%20android.content.ContentValues)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidContent.IsContentValues] FileProvider::insert_ret_uri(
  self : FileProvider,
  uri : T0,
  values : T1,
) -> @AndroidNet.Uri? {
  let value = m_file_provider__insert_ret_uri.invoke_obj_obj_obj(
    self.0,
    uri.as_uri().as_jobject(),
    values.as_content_values().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_file_provider__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/FileProvider", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/FileProvider#FileProvider()>
pub fn FileProvider::new() -> FileProvider {
  let made = m_file_provider__new.invoke_new_0()
  match made {
    Some(obj) => FileProvider::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FileProvider::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_file_provider__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/FileProvider", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/FileProvider#FileProvider(int)>
pub fn FileProvider::new_int(resource_id : Int32) -> FileProvider {
  let made = m_file_provider__new_int.invoke_new_i32(resource_id)
  match made {
    Some(obj) => FileProvider::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FileProvider::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_file_provider__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/FileProvider", b"onCreate", b"()Z", false,
)

///|
/// The default FileProvider implementation does not need to be initialized.
/// Docs: <https://developer.android.com/reference/androidx/core/content/FileProvider#onCreate()>
pub fn FileProvider::on_create(self : FileProvider) -> Bool {
  let value = m_file_provider__on_create.invoke_bool_0(self.0)
  value
}

///|
let m_file_provider__open_file_ret_parcel_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/FileProvider", b"openFile", b"(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// By default, FileProvider automatically returns the `ParcelFileDescriptor` for a file associated with a content:// `Uri`.
/// Docs: <https://developer.android.com/reference/androidx/core/content/FileProvider#openFile(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] FileProvider::open_file_ret_parcel_file_descriptor(
  self : FileProvider,
  uri : T,
  mode : String,
) -> @AndroidOs.ParcelFileDescriptor? raise @JniRuntime.JniError {
  let args = m_file_provider__open_file_ret_parcel_file_descriptor.borrow_args(
    2,
  )
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let value = m_file_provider__open_file_ret_parcel_file_descriptor.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_file_provider__open_file_ret_parcel_file_descriptor.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_file_provider__query_ret_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/FileProvider", b"query", b"(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;",
  false,
)

///|
/// Use a content URI returned by `#getUriForFile(Context, String, File) getUriForFile()` to get information about a file managed by the FileProvider.
/// Docs: <https://developer.android.com/reference/androidx/core/content/FileProvider#query(android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] FileProvider::query_ret_cursor(
  self : FileProvider,
  uri : T,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  sort_order : String?,
) -> @AndroidDatabase.Cursor {
  let args = m_file_provider__query_ret_cursor.borrow_args(5)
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
  let value = m_file_provider__query_ret_cursor.invoke_obj(self.0, args)
  args.drop_locals()
  m_file_provider__query_ret_cursor.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidDatabase.Cursor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidDatabase.Cursor::from_jobject(obj)
  }
}

///|
let m_file_provider__update_string_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/FileProvider", b"update", b"(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I",
  false,
)

///|
/// By default, this method throws an `UnsupportedOperationException`.
/// Docs: <https://developer.android.com/reference/androidx/core/content/FileProvider#update(android.net.Uri,%20android.content.ContentValues,%20java.lang.String,%20java.lang.String[])>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidContent.IsContentValues] FileProvider::update_string_array_string(
  self : FileProvider,
  uri : T0,
  values : T1,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Int32 {
  let args = m_file_provider__update_string_array_string.borrow_args(4)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = values.as_content_values().as_jobject()
  args.set_obj(1, held1)
  args.set_string_opt(2, selection)
  let held3 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_file_provider__update_string_array_string.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_file_provider__update_string_array_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] FileProvider::cast(obj : T) -> FileProvider? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Retrieves the Context this provider is running in.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getContext()>
pub fn FileProvider::context(self : FileProvider) -> @AndroidContent.Context? {
  self.as_content_provider().context()
}

///|
/// Retrieves a Non-Nullable Context this provider is running in, this is intended to be called after `#onCreate`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#requireContext()>
pub fn FileProvider::require_context(
  self : FileProvider,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_content_provider().require_context()
}

///|
/// Return the package name of the caller that initiated the request being processed on the current thread.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingPackage()>
pub fn FileProvider::calling_package(self : FileProvider) -> String? {
  self.as_content_provider().calling_package()
}

///|
/// Gets the attribution source of the calling app.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingAttributionSource()>
pub fn FileProvider::calling_attribution_source(
  self : FileProvider,
) -> @AndroidContent.AttributionSource? raise @JniRuntime.JniError {
  self.as_content_provider().calling_attribution_source()
}

///|
/// Return the attribution tag of the caller that initiated the request being processed on the current thread.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingAttributionTag()>
pub fn FileProvider::calling_attribution_tag(
  self : FileProvider,
) -> String? raise @JniRuntime.JniError {
  self.as_content_provider().calling_attribution_tag()
}

///|
/// Return the package name of the caller that initiated the request being processed on the current thread.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingPackageUnchecked()>
pub fn FileProvider::calling_package_unchecked(
  self : FileProvider,
) -> String? raise @JniRuntime.JniError {
  self.as_content_provider().calling_package_unchecked()
}

///|
/// Called whenever the value of `#getCallingPackage()` changes, giving the provider an opportunity to invalidate any security related caching it may be performing.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onCallingPackageChanged()>
pub fn FileProvider::on_calling_package_changed(
  self : FileProvider,
) -> Unit raise @JniRuntime.JniError {
  self.as_content_provider().on_calling_package_changed()
}

///|
/// Reset the identity of the incoming IPC on the current thread.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#clearCallingIdentity()>
pub fn FileProvider::clear_calling_identity(
  self : FileProvider,
) -> @AndroidContent.ContentProvider_CallingIdentity raise @JniRuntime.JniError {
  self.as_content_provider().clear_calling_identity()
}

///|
/// Restore the identity of the incoming IPC on the current thread back to a previously identity that was returned by `#clearCallingIdentity`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#restoreCallingIdentity(android.content.ContentProvider.CallingIdentity)>
pub fn[T : @AndroidContent.IsContentProvider_CallingIdentity] FileProvider::restore_calling_identity(
  self : FileProvider,
  identity : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_content_provider().restore_calling_identity(identity)
}

///|
/// Change the permission required to read data from the content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#setReadPermission(java.lang.String)>
pub fn FileProvider::set_read_permission(
  self : FileProvider,
  permission : String?,
) -> Unit {
  self.as_content_provider().set_read_permission(permission)
}

///|
/// Return the name of the permission required for read-only access to this content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getReadPermission()>
pub fn FileProvider::read_permission(self : FileProvider) -> String? {
  self.as_content_provider().read_permission()
}

///|
/// Change the permission required to read and write data in the content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#setWritePermission(java.lang.String)>
pub fn FileProvider::set_write_permission(
  self : FileProvider,
  permission : String?,
) -> Unit {
  self.as_content_provider().set_write_permission(permission)
}

///|
/// Return the name of the permission required for read/write access to this content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getWritePermission()>
pub fn FileProvider::write_permission(self : FileProvider) -> String? {
  self.as_content_provider().write_permission()
}

///|
/// This method is always called on the application main thread, and must not perform lengthy operations.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] FileProvider::on_configuration_changed(
  self : FileProvider,
  new_config : T,
) -> Unit {
  self.as_content_provider().on_configuration_changed(new_config)
}

///|
/// This method is always called on the application main thread, and must not perform lengthy operations.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onLowMemory()>
pub fn FileProvider::on_low_memory(self : FileProvider) -> Unit {
  self.as_content_provider().on_low_memory()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onTrimMemory(int)>
pub fn FileProvider::on_trim_memory(self : FileProvider, level : Int32) -> Unit {
  self.as_content_provider().on_trim_memory(level)
}

///|
/// Implement this to support canonicalization of URIs that refer to your content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#canonicalize(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] FileProvider::canonicalize(
  self : FileProvider,
  url : T,
) -> @AndroidNet.Uri? {
  self.as_content_provider().canonicalize(url)
}

///|
/// Remove canonicalization from canonical URIs previously returned by `#canonicalize`.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#uncanonicalize(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] FileProvider::uncanonicalize(
  self : FileProvider,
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
] FileProvider::refresh(
  self : FileProvider,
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
] FileProvider::insert_bundle(
  self : FileProvider,
  uri : T0,
  values : T1?,
  extras : T2?,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  self.as_content_provider().insert_bundle(uri, values, extras)
}

///|
/// Override this to handle requests to insert a set of new rows, or the default implementation will iterate over the values and call `#insert` on each of them.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#bulkInsert(android.net.Uri,%20android.content.ContentValues[])>
pub fn[T : @AndroidNet.IsUri] FileProvider::bulk_insert(
  self : FileProvider,
  uri : T,
  values : @JniRuntime.JObjectArray[@AndroidContent.ContentValues],
) -> Int32 {
  self.as_content_provider().bulk_insert(uri, values)
}

///|
/// Implement this to handle requests to delete one or more rows.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#delete(android.net.Uri,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidOs.IsBundle] FileProvider::delete_bundle(
  self : FileProvider,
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
] FileProvider::update_bundle(
  self : FileProvider,
  uri : T0,
  values : T1?,
  extras : T2?,
) -> Int32 raise @JniRuntime.JniError {
  self.as_content_provider().update_bundle(uri, values, extras)
}

///|
/// Override this to handle requests to open a file blob.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openFile(android.net.Uri,%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsCancellationSignal] FileProvider::open_file_cancellation_signal(
  self : FileProvider,
  uri : T0,
  mode : String,
  signal : T2?,
) -> @AndroidOs.ParcelFileDescriptor? raise @JniRuntime.JniError {
  self.as_content_provider().open_file_cancellation_signal(uri, mode, signal)
}

///|
/// This is like `#openFile`, but can be implemented by providers that need to be able to return sub-sections of files, often assets inside of their .apk.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openAssetFile(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] FileProvider::open_asset_file(
  self : FileProvider,
  uri : T,
  mode : String,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  self.as_content_provider().open_asset_file(uri, mode)
}

///|
/// This is like `#openFile`, but can be implemented by providers that need to be able to return sub-sections of files, often assets inside of their .apk.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openAssetFile(android.net.Uri,%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsCancellationSignal] FileProvider::open_asset_file_cancellation_signal(
  self : FileProvider,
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
pub fn[T : @AndroidNet.IsUri] FileProvider::open_file_helper(
  self : FileProvider,
  uri : T,
  mode : String,
) -> @AndroidOs.ParcelFileDescriptor raise @JniRuntime.JniError {
  self.as_content_provider().open_file_helper(uri, mode)
}

///|
/// Called by a client to determine the types of data streams that this content provider supports for the given URI.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getStreamTypes(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] FileProvider::get_stream_types(
  self : FileProvider,
  uri : T,
  mime_type_filter : String,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_content_provider().get_stream_types(uri, mime_type_filter)
}

///|
/// Called by a client to open a read-only stream containing data of a particular MIME type.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openTypedAssetFile(android.net.Uri,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsBundle] FileProvider::open_typed_asset_file(
  self : FileProvider,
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
] FileProvider::open_typed_asset_file_cancellation_signal(
  self : FileProvider,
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
] FileProvider::open_pipe_helper(
  self : FileProvider,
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
pub fn FileProvider::is_temporary(self : FileProvider) -> Bool {
  self.as_content_provider().is_temporary()
}

///|
/// Override this to handle requests to perform a batch of operations, or the default implementation will iterate over the operations and call `ContentProviderOperation#apply` on each of
/// signature: (Ljava/lang/String;Ljava/util/ArrayList<Landroid/content/ContentProviderOperation;>;)[Landroid/content/ContentProviderResult;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#applyBatch(java.lang.String,%20java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] FileProvider::apply_batch_string_array_list(
  self : FileProvider,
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
pub fn[T : @JavaUtil.IsArrayList] FileProvider::apply_batch(
  self : FileProvider,
  operations : T,
) -> @JniRuntime.JObjectArray[@AndroidContent.ContentProviderResult] raise @JniRuntime.JniError {
  self.as_content_provider().apply_batch(operations)
}

///|
/// Call a provider-defined method.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#call(java.lang.String,%20java.lang.String,%20java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] FileProvider::call_string_bundle(
  self : FileProvider,
  authority : String,
  method_ : String,
  arg : String?,
  extras : T?,
) -> @AndroidOs.Bundle? raise @JniRuntime.JniError {
  self.as_content_provider().call_string_bundle(authority, method_, arg, extras)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#call(java.lang.String,%20java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] FileProvider::call(
  self : FileProvider,
  method_ : String,
  arg : String?,
  extras : T?,
) -> @AndroidOs.Bundle? {
  self.as_content_provider().call(method_, arg, extras)
}

///|
/// Implement this to shut down the ContentProvider instance.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#shutdown()>
pub fn FileProvider::shutdown(self : FileProvider) -> Unit {
  self.as_content_provider().shutdown()
}

///|
/// Print the Provider's state into the given stream.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#dump(java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T0 : @JavaIo.IsFileDescriptor, T1 : @JavaIo.IsPrintWriter] FileProvider::dump(
  self : FileProvider,
  fd : T0,
  writer : T1,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  self.as_content_provider().dump(fd, writer, args_)
}
