///|
/// This superclass can be used to create a simple search suggestions provider for your application.
/// Docs: <https://developer.android.com/reference/android/content/SearchRecentSuggestionsProvider>
/// java: android.content.SearchRecentSuggestionsProvider
pub struct SearchRecentSuggestionsProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SearchRecentSuggestionsProvider with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SearchRecentSuggestionsProvider with fn from_jobject(
  obj,
) {
  SearchRecentSuggestionsProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for SearchRecentSuggestionsProvider with fn static_class_name() {
  Some(b"android/content/SearchRecentSuggestionsProvider")
}

///|
pub impl Eq for SearchRecentSuggestionsProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SearchRecentSuggestionsProvider with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SearchRecentSuggestionsProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SearchRecentSuggestionsProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SearchRecentSuggestionsProvider with Eq::{equal, not_equal}

///|
pub extend SearchRecentSuggestionsProvider with Hash::{hash_combine, hash}

///|
pub extend SearchRecentSuggestionsProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for SearchRecentSuggestionsProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SearchRecentSuggestionsProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SearchRecentSuggestionsProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsSearchRecentSuggestionsProvider {
  fn as_search_recent_suggestions_provider(Self) -> SearchRecentSuggestionsProvider
}

///|
pub impl IsSearchRecentSuggestionsProvider for SearchRecentSuggestionsProvider with fn as_search_recent_suggestions_provider(
  self,
) {
  self
}

///|
pub extend SearchRecentSuggestionsProvider with IsSearchRecentSuggestionsProvider::{
  as_search_recent_suggestions_provider,
}

///|
pub impl IsComponentCallbacks for SearchRecentSuggestionsProvider with fn as_component_callbacks(
  self,
) {
  ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend SearchRecentSuggestionsProvider with IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl IsComponentCallbacks2 for SearchRecentSuggestionsProvider with fn as_component_callbacks2(
  self,
) {
  ComponentCallbacks2::from_jobject(self.0)
}

///|
pub extend SearchRecentSuggestionsProvider with IsComponentCallbacks2::{
  as_component_callbacks2,
}

///|
pub impl IsContentProvider for SearchRecentSuggestionsProvider with fn as_content_provider(
  self,
) {
  ContentProvider::from_jobject(self.0)
}

///|
pub extend SearchRecentSuggestionsProvider with IsContentProvider::{
  as_content_provider,
}

///|
pub impl @JavaLang.IsObject for SearchRecentSuggestionsProvider with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SearchRecentSuggestionsProvider with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/content/SearchRecentSuggestionsProvider#DATABASE_MODE_2LINES>
pub const SearchRecentSuggestionsProvider_DATABASE_MODE_2LINES : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/SearchRecentSuggestionsProvider#DATABASE_MODE_QUERIES>
pub const SearchRecentSuggestionsProvider_DATABASE_MODE_QUERIES : Int32 = 1

///|
let m_search_recent_suggestions_provider__delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SearchRecentSuggestionsProvider", b"delete", b"(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I",
  false,
)

///|
/// This method is provided for use by the ContentResolver.
/// Docs: <https://developer.android.com/reference/android/content/SearchRecentSuggestionsProvider#delete(android.net.Uri,%20java.lang.String,%20java.lang.String[])>
pub fn[T : @AndroidNet.IsUri] SearchRecentSuggestionsProvider::delete(
  self : SearchRecentSuggestionsProvider,
  uri : T,
  selection : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Int32 {
  let args = m_search_recent_suggestions_provider__delete.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, selection)
  let held2 = selection_args.as_jobject()
  args.set_obj(2, held2)
  let value = m_search_recent_suggestions_provider__delete.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_search_recent_suggestions_provider__delete.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_search_recent_suggestions_provider__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SearchRecentSuggestionsProvider", b"getType", b"(Landroid/net/Uri;)Ljava/lang/String;",
  false,
)

///|
/// This method is provided for use by the ContentResolver.
/// Docs: <https://developer.android.com/reference/android/content/SearchRecentSuggestionsProvider#getType(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] SearchRecentSuggestionsProvider::get_type(
  self : SearchRecentSuggestionsProvider,
  uri : T,
) -> String? {
  let value = m_search_recent_suggestions_provider__get_type.invoke_string_obj(
    self.0,
    uri.as_uri().as_jobject(),
  )
  value
}

///|
let m_search_recent_suggestions_provider__insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SearchRecentSuggestionsProvider", b"insert", b"(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;",
  false,
)

///|
/// This method is provided for use by the ContentResolver.
/// Docs: <https://developer.android.com/reference/android/content/SearchRecentSuggestionsProvider#insert(android.net.Uri,%20android.content.ContentValues)>
pub fn[T0 : @AndroidNet.IsUri, T1 : IsContentValues] SearchRecentSuggestionsProvider::insert(
  self : SearchRecentSuggestionsProvider,
  uri : T0,
  values : T1,
) -> @AndroidNet.Uri? {
  let value = m_search_recent_suggestions_provider__insert.invoke_obj_obj_obj(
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
let m_search_recent_suggestions_provider__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SearchRecentSuggestionsProvider", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SearchRecentSuggestionsProvider#SearchRecentSuggestionsProvider()>
pub fn SearchRecentSuggestionsProvider::new() -> SearchRecentSuggestionsProvider {
  let made = m_search_recent_suggestions_provider__new.invoke_new_0()
  match made {
    Some(obj) => SearchRecentSuggestionsProvider::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SearchRecentSuggestionsProvider::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_search_recent_suggestions_provider__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SearchRecentSuggestionsProvider", b"onCreate", b"()Z", false,
)

///|
/// This method is provided for use by the ContentResolver.
/// Docs: <https://developer.android.com/reference/android/content/SearchRecentSuggestionsProvider#onCreate()>
pub fn SearchRecentSuggestionsProvider::on_create(
  self : SearchRecentSuggestionsProvider,
) -> Bool {
  let value = m_search_recent_suggestions_provider__on_create.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_search_recent_suggestions_provider__query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SearchRecentSuggestionsProvider", b"query", b"(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;",
  false,
)

///|
/// This method is provided for use by the ContentResolver.
/// Docs: <https://developer.android.com/reference/android/content/SearchRecentSuggestionsProvider#query(android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] SearchRecentSuggestionsProvider::query(
  self : SearchRecentSuggestionsProvider,
  uri : T,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
  selection : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
  sort_order : String,
) -> @JniRuntime.JObject? {
  let args = m_search_recent_suggestions_provider__query.borrow_args(5)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = projection.as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, selection)
  let held3 = selection_args.as_jobject()
  args.set_obj(3, held3)
  args.set_string(4, sort_order)
  let value = m_search_recent_suggestions_provider__query.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_search_recent_suggestions_provider__query.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_search_recent_suggestions_provider__setup_suggestions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SearchRecentSuggestionsProvider", b"setupSuggestions", b"(Ljava/lang/String;I)V",
  false,
)

///|
/// In order to use this class, you must extend it, and call this setup function from your constructor.
/// Docs: <https://developer.android.com/reference/android/content/SearchRecentSuggestionsProvider#setupSuggestions(java.lang.String,%20int)>
pub fn SearchRecentSuggestionsProvider::setup_suggestions(
  self : SearchRecentSuggestionsProvider,
  authority : String,
  mode : Int32,
) -> Unit {
  let args = m_search_recent_suggestions_provider__setup_suggestions.borrow_args(
    2,
  )
  args.set_string(0, authority)
  args.set_i32(1, mode)
  m_search_recent_suggestions_provider__setup_suggestions.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_search_recent_suggestions_provider__setup_suggestions.release_args()
}

///|
let m_search_recent_suggestions_provider__update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SearchRecentSuggestionsProvider", b"update", b"(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I",
  false,
)

///|
/// This method is provided for use by the ContentResolver.
/// Docs: <https://developer.android.com/reference/android/content/SearchRecentSuggestionsProvider#update(android.net.Uri,%20android.content.ContentValues,%20java.lang.String,%20java.lang.String[])>
pub fn[T0 : @AndroidNet.IsUri, T1 : IsContentValues] SearchRecentSuggestionsProvider::update(
  self : SearchRecentSuggestionsProvider,
  uri : T0,
  values : T1,
  selection : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Int32 {
  let args = m_search_recent_suggestions_provider__update.borrow_args(4)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = values.as_content_values().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, selection)
  let held3 = selection_args.as_jobject()
  args.set_obj(3, held3)
  let value = m_search_recent_suggestions_provider__update.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_search_recent_suggestions_provider__update.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SearchRecentSuggestionsProvider::cast(
  obj : T,
) -> SearchRecentSuggestionsProvider? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Retrieves the Context this provider is running in.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getContext()>
pub fn SearchRecentSuggestionsProvider::context(
  self : SearchRecentSuggestionsProvider,
) -> Context? {
  self.as_content_provider().context()
}

///|
/// Retrieves a Non-Nullable Context this provider is running in, this is intended to be called after `#onCreate`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#requireContext()>
pub fn SearchRecentSuggestionsProvider::require_context(
  self : SearchRecentSuggestionsProvider,
) -> Context raise @JniRuntime.JniError {
  self.as_content_provider().require_context()
}

///|
/// Return the package name of the caller that initiated the request being processed on the current thread.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingPackage()>
pub fn SearchRecentSuggestionsProvider::calling_package(
  self : SearchRecentSuggestionsProvider,
) -> String? {
  self.as_content_provider().calling_package()
}

///|
/// Gets the attribution source of the calling app.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingAttributionSource()>
pub fn SearchRecentSuggestionsProvider::calling_attribution_source(
  self : SearchRecentSuggestionsProvider,
) -> AttributionSource? raise @JniRuntime.JniError {
  self.as_content_provider().calling_attribution_source()
}

///|
/// Return the attribution tag of the caller that initiated the request being processed on the current thread.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingAttributionTag()>
pub fn SearchRecentSuggestionsProvider::calling_attribution_tag(
  self : SearchRecentSuggestionsProvider,
) -> String? raise @JniRuntime.JniError {
  self.as_content_provider().calling_attribution_tag()
}

///|
/// Return the package name of the caller that initiated the request being processed on the current thread.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingPackageUnchecked()>
pub fn SearchRecentSuggestionsProvider::calling_package_unchecked(
  self : SearchRecentSuggestionsProvider,
) -> String? raise @JniRuntime.JniError {
  self.as_content_provider().calling_package_unchecked()
}

///|
/// Called whenever the value of `#getCallingPackage()` changes, giving the provider an opportunity to invalidate any security related caching it may be performing.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onCallingPackageChanged()>
pub fn SearchRecentSuggestionsProvider::on_calling_package_changed(
  self : SearchRecentSuggestionsProvider,
) -> Unit raise @JniRuntime.JniError {
  self.as_content_provider().on_calling_package_changed()
}

///|
/// Reset the identity of the incoming IPC on the current thread.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#clearCallingIdentity()>
pub fn SearchRecentSuggestionsProvider::clear_calling_identity(
  self : SearchRecentSuggestionsProvider,
) -> ContentProvider_CallingIdentity raise @JniRuntime.JniError {
  self.as_content_provider().clear_calling_identity()
}

///|
/// Restore the identity of the incoming IPC on the current thread back to a previously identity that was returned by `#clearCallingIdentity`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#restoreCallingIdentity(android.content.ContentProvider.CallingIdentity)>
pub fn[T : IsContentProvider_CallingIdentity] SearchRecentSuggestionsProvider::restore_calling_identity(
  self : SearchRecentSuggestionsProvider,
  identity : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_content_provider().restore_calling_identity(identity)
}

///|
/// Change the permission required to read data from the content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#setReadPermission(java.lang.String)>
pub fn SearchRecentSuggestionsProvider::set_read_permission(
  self : SearchRecentSuggestionsProvider,
  permission : String?,
) -> Unit {
  self.as_content_provider().set_read_permission(permission)
}

///|
/// Return the name of the permission required for read-only access to this content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getReadPermission()>
pub fn SearchRecentSuggestionsProvider::read_permission(
  self : SearchRecentSuggestionsProvider,
) -> String? {
  self.as_content_provider().read_permission()
}

///|
/// Change the permission required to read and write data in the content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#setWritePermission(java.lang.String)>
pub fn SearchRecentSuggestionsProvider::set_write_permission(
  self : SearchRecentSuggestionsProvider,
  permission : String?,
) -> Unit {
  self.as_content_provider().set_write_permission(permission)
}

///|
/// Return the name of the permission required for read/write access to this content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getWritePermission()>
pub fn SearchRecentSuggestionsProvider::write_permission(
  self : SearchRecentSuggestionsProvider,
) -> String? {
  self.as_content_provider().write_permission()
}

///|
/// Change the path-based permission required to read and/or write data in the content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#setPathPermissions(android.content.pm.PathPermission[])>
pub fn SearchRecentSuggestionsProvider::set_path_permissions(
  self : SearchRecentSuggestionsProvider,
  permissions : @JniRuntime.JObjectArray[@JniRuntime.JObject]?,
) -> Unit {
  self.as_content_provider().set_path_permissions(permissions)
}

///|
/// Return the path-based permissions required for read and/or write access to this content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getPathPermissions()>
pub fn SearchRecentSuggestionsProvider::path_permissions(
  self : SearchRecentSuggestionsProvider,
) -> @JniRuntime.JObjectArray[@JniRuntime.JObject]? {
  self.as_content_provider().path_permissions()
}

///|
/// This method is always called on the application main thread, and must not perform lengthy operations.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] SearchRecentSuggestionsProvider::on_configuration_changed(
  self : SearchRecentSuggestionsProvider,
  new_config : T,
) -> Unit {
  self.as_content_provider().on_configuration_changed(new_config)
}

///|
/// This method is always called on the application main thread, and must not perform lengthy operations.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onLowMemory()>
pub fn SearchRecentSuggestionsProvider::on_low_memory(
  self : SearchRecentSuggestionsProvider,
) -> Unit {
  self.as_content_provider().on_low_memory()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onTrimMemory(int)>
pub fn SearchRecentSuggestionsProvider::on_trim_memory(
  self : SearchRecentSuggestionsProvider,
  level : Int32,
) -> Unit {
  self.as_content_provider().on_trim_memory(level)
}

///|
/// Implement this to handle query requests from clients with support for cancellation.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#query(android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T5 : @AndroidOs.IsCancellationSignal] SearchRecentSuggestionsProvider::query_cancellation_signal(
  self : SearchRecentSuggestionsProvider,
  uri : T0,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  sort_order : String?,
  cancellation_signal : T5?,
) -> @JniRuntime.JObject? {
  self
  .as_content_provider()
  .query_cancellation_signal(
    uri, projection, selection, selection_args, sort_order, cancellation_signal,
  )
}

///|
/// Implement this to handle query requests where the arguments are packed into a `Bundle`.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#query(android.net.Uri,%20java.lang.String[],%20android.os.Bundle,%20android.os.CancellationSignal)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T2 : @AndroidOs.IsBundle,
  T3 : @AndroidOs.IsCancellationSignal,
] SearchRecentSuggestionsProvider::query_bundle_cancellation_signal(
  self : SearchRecentSuggestionsProvider,
  uri : T0,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  query_args : T2?,
  cancellation_signal : T3?,
) -> @JniRuntime.JObject? {
  self
  .as_content_provider()
  .query_bundle_cancellation_signal(
    uri, projection, query_args, cancellation_signal,
  )
}

///|
/// Implement this to handle requests for MIME type of URIs, that does not need to reveal any internal information which should be protected by any permission.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getTypeAnonymous(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] SearchRecentSuggestionsProvider::get_type_anonymous(
  self : SearchRecentSuggestionsProvider,
  uri : T,
) -> String? raise @JniRuntime.JniError {
  self.as_content_provider().get_type_anonymous(uri)
}

///|
/// Implement this to support canonicalization of URIs that refer to your content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#canonicalize(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] SearchRecentSuggestionsProvider::canonicalize(
  self : SearchRecentSuggestionsProvider,
  url : T,
) -> @AndroidNet.Uri? {
  self.as_content_provider().canonicalize(url)
}

///|
/// Remove canonicalization from canonical URIs previously returned by `#canonicalize`.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#uncanonicalize(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] SearchRecentSuggestionsProvider::uncanonicalize(
  self : SearchRecentSuggestionsProvider,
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
] SearchRecentSuggestionsProvider::refresh(
  self : SearchRecentSuggestionsProvider,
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
pub fn[T0 : @AndroidNet.IsUri, T1 : IsContentValues, T2 : @AndroidOs.IsBundle] SearchRecentSuggestionsProvider::insert_bundle(
  self : SearchRecentSuggestionsProvider,
  uri : T0,
  values : T1?,
  extras : T2?,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  self.as_content_provider().insert_bundle(uri, values, extras)
}

///|
/// Override this to handle requests to insert a set of new rows, or the default implementation will iterate over the values and call `#insert` on each of them.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#bulkInsert(android.net.Uri,%20android.content.ContentValues[])>
pub fn[T : @AndroidNet.IsUri] SearchRecentSuggestionsProvider::bulk_insert(
  self : SearchRecentSuggestionsProvider,
  uri : T,
  values : @JniRuntime.JObjectArray[ContentValues],
) -> Int32 {
  self.as_content_provider().bulk_insert(uri, values)
}

///|
/// Implement this to handle requests to delete one or more rows.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#delete(android.net.Uri,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidOs.IsBundle] SearchRecentSuggestionsProvider::delete_bundle(
  self : SearchRecentSuggestionsProvider,
  uri : T0,
  extras : T1?,
) -> Int32 raise @JniRuntime.JniError {
  self.as_content_provider().delete_bundle(uri, extras)
}

///|
/// Implement this to handle requests to update one or more rows.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#update(android.net.Uri,%20android.content.ContentValues,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T1 : IsContentValues, T2 : @AndroidOs.IsBundle] SearchRecentSuggestionsProvider::update_bundle(
  self : SearchRecentSuggestionsProvider,
  uri : T0,
  values : T1?,
  extras : T2?,
) -> Int32 raise @JniRuntime.JniError {
  self.as_content_provider().update_bundle(uri, values, extras)
}

///|
/// Override this to handle requests to open a file blob.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openFile(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] SearchRecentSuggestionsProvider::open_file(
  self : SearchRecentSuggestionsProvider,
  uri : T,
  mode : String,
) -> @AndroidOs.ParcelFileDescriptor? raise @JniRuntime.JniError {
  self.as_content_provider().open_file(uri, mode)
}

///|
/// Override this to handle requests to open a file blob.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openFile(android.net.Uri,%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsCancellationSignal] SearchRecentSuggestionsProvider::open_file_cancellation_signal(
  self : SearchRecentSuggestionsProvider,
  uri : T0,
  mode : String,
  signal : T2?,
) -> @AndroidOs.ParcelFileDescriptor? raise @JniRuntime.JniError {
  self.as_content_provider().open_file_cancellation_signal(uri, mode, signal)
}

///|
/// This is like `#openFile`, but can be implemented by providers that need to be able to return sub-sections of files, often assets inside of their .apk.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openAssetFile(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] SearchRecentSuggestionsProvider::open_asset_file(
  self : SearchRecentSuggestionsProvider,
  uri : T,
  mode : String,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  self.as_content_provider().open_asset_file(uri, mode)
}

///|
/// This is like `#openFile`, but can be implemented by providers that need to be able to return sub-sections of files, often assets inside of their .apk.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openAssetFile(android.net.Uri,%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsCancellationSignal] SearchRecentSuggestionsProvider::open_asset_file_cancellation_signal(
  self : SearchRecentSuggestionsProvider,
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
pub fn[T : @AndroidNet.IsUri] SearchRecentSuggestionsProvider::open_file_helper(
  self : SearchRecentSuggestionsProvider,
  uri : T,
  mode : String,
) -> @AndroidOs.ParcelFileDescriptor raise @JniRuntime.JniError {
  self.as_content_provider().open_file_helper(uri, mode)
}

///|
/// Called by a client to determine the types of data streams that this content provider supports for the given URI.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getStreamTypes(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] SearchRecentSuggestionsProvider::get_stream_types(
  self : SearchRecentSuggestionsProvider,
  uri : T,
  mime_type_filter : String,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_content_provider().get_stream_types(uri, mime_type_filter)
}

///|
/// Called by a client to open a read-only stream containing data of a particular MIME type.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openTypedAssetFile(android.net.Uri,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsBundle] SearchRecentSuggestionsProvider::open_typed_asset_file(
  self : SearchRecentSuggestionsProvider,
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
] SearchRecentSuggestionsProvider::open_typed_asset_file_cancellation_signal(
  self : SearchRecentSuggestionsProvider,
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
  T4 : IsContentProvider_PipeDataWriter,
] SearchRecentSuggestionsProvider::open_pipe_helper(
  self : SearchRecentSuggestionsProvider,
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
pub fn SearchRecentSuggestionsProvider::is_temporary(
  self : SearchRecentSuggestionsProvider,
) -> Bool {
  self.as_content_provider().is_temporary()
}

///|
/// After being instantiated, this is called to tell the content provider about itself.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#attachInfo(android.content.Context,%20android.content.pm.ProviderInfo)>
pub fn[T : IsContext] SearchRecentSuggestionsProvider::attach_info(
  self : SearchRecentSuggestionsProvider,
  context : T,
  info : @JniRuntime.JObject,
) -> Unit {
  self.as_content_provider().attach_info(context, info)
}

///|
/// Override this to handle requests to perform a batch of operations, or the default implementation will iterate over the operations and call `ContentProviderOperation#apply` on each of
/// signature: (Ljava/lang/String;Ljava/util/ArrayList<Landroid/content/ContentProviderOperation;>;)[Landroid/content/ContentProviderResult;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#applyBatch(java.lang.String,%20java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] SearchRecentSuggestionsProvider::apply_batch_string_array_list(
  self : SearchRecentSuggestionsProvider,
  authority : String,
  operations : T,
) -> @JniRuntime.JObjectArray[ContentProviderResult] raise @JniRuntime.JniError {
  self
  .as_content_provider()
  .apply_batch_string_array_list(authority, operations)
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/content/ContentProviderOperation;>;)[Landroid/content/ContentProviderResult;
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#applyBatch(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] SearchRecentSuggestionsProvider::apply_batch(
  self : SearchRecentSuggestionsProvider,
  operations : T,
) -> @JniRuntime.JObjectArray[ContentProviderResult] raise @JniRuntime.JniError {
  self.as_content_provider().apply_batch(operations)
}

///|
/// Call a provider-defined method.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#call(java.lang.String,%20java.lang.String,%20java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] SearchRecentSuggestionsProvider::call_string_bundle(
  self : SearchRecentSuggestionsProvider,
  authority : String,
  method_ : String,
  arg : String?,
  extras : T?,
) -> @AndroidOs.Bundle? raise @JniRuntime.JniError {
  self.as_content_provider().call_string_bundle(authority, method_, arg, extras)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#call(java.lang.String,%20java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] SearchRecentSuggestionsProvider::call(
  self : SearchRecentSuggestionsProvider,
  method_ : String,
  arg : String?,
  extras : T?,
) -> @AndroidOs.Bundle? {
  self.as_content_provider().call(method_, arg, extras)
}

///|
/// Implement this to shut down the ContentProvider instance.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#shutdown()>
pub fn SearchRecentSuggestionsProvider::shutdown(
  self : SearchRecentSuggestionsProvider,
) -> Unit {
  self.as_content_provider().shutdown()
}

///|
/// Print the Provider's state into the given stream.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#dump(java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T0 : @JavaIo.IsFileDescriptor, T1 : @JavaIo.IsPrintWriter] SearchRecentSuggestionsProvider::dump(
  self : SearchRecentSuggestionsProvider,
  fd : T0,
  writer : T1,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  self.as_content_provider().dump(fd, writer, args_)
}
