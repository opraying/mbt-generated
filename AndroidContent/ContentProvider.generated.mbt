///|
/// Content providers are one of the primary building blocks of Android applications, providing content to applications.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider>
/// java: android.content.ContentProvider
pub struct ContentProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentProvider with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentProvider with fn from_jobject(obj) {
  ContentProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentProvider with fn static_class_name() {
  Some(b"android/content/ContentProvider")
}

///|
pub impl Eq for ContentProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentProvider with Eq::{equal, not_equal}

///|
pub extend ContentProvider with Hash::{hash_combine, hash}

///|
pub extend ContentProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentProvider {
  fn as_content_provider(Self) -> ContentProvider
}

///|
pub impl IsContentProvider for ContentProvider with fn as_content_provider(self) {
  self
}

///|
pub extend ContentProvider with IsContentProvider::{as_content_provider}

///|
pub impl IsComponentCallbacks for ContentProvider with fn as_component_callbacks(
  self,
) {
  ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend ContentProvider with IsComponentCallbacks::{as_component_callbacks}

///|
pub impl IsComponentCallbacks2 for ContentProvider with fn as_component_callbacks2(
  self,
) {
  ComponentCallbacks2::from_jobject(self.0)
}

///|
pub extend ContentProvider with IsComponentCallbacks2::{as_component_callbacks2}

///|
pub impl @JavaLang.IsObject for ContentProvider with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentProvider with @JavaLang.IsObject::{as_object}

///|
let m_content_provider__apply_batch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"applyBatch", b"(Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;",
  false,
)

///|
/// signature: (Ljava/util/ArrayList<Landroid/content/ContentProviderOperation;>;)[Landroid/content/ContentProviderResult;
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#applyBatch(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] ContentProvider::apply_batch(
  self : ContentProvider,
  operations : T,
) -> @JniRuntime.JObjectArray[ContentProviderResult] raise @JniRuntime.JniError {
  let value = m_content_provider__apply_batch.invoke_obj_obj(
    self.0,
    operations.as_array_list().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_content_provider__apply_batch_string_array_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"applyBatch", b"(Ljava/lang/String;Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;",
  false,
)

///|
/// Override this to handle requests to perform a batch of operations, or the default implementation will iterate over the operations and call `ContentProviderOperation#apply` on each of
/// signature: (Ljava/lang/String;Ljava/util/ArrayList<Landroid/content/ContentProviderOperation;>;)[Landroid/content/ContentProviderResult;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#applyBatch(java.lang.String,%20java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] ContentProvider::apply_batch_string_array_list(
  self : ContentProvider,
  authority : String,
  operations : T,
) -> @JniRuntime.JObjectArray[ContentProviderResult] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_content_provider__apply_batch_string_array_list.borrow_args(2)
  args.set_string(0, authority)
  let held1 = operations.as_array_list().as_jobject()
  args.set_obj(1, held1)
  let value = m_content_provider__apply_batch_string_array_list.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider__apply_batch_string_array_list.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
pub fn ContentProvider::apply_batch_string_array_list_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_content_provider__attach_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"attachInfo", b"(Landroid/content/Context;Landroid/content/pm/ProviderInfo;)V",
  false,
)

///|
/// After being instantiated, this is called to tell the content provider about itself.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#attachInfo(android.content.Context,%20android.content.pm.ProviderInfo)>
pub fn[T : IsContext] ContentProvider::attach_info(
  self : ContentProvider,
  context : T,
  info : @JniRuntime.JObject,
) -> Unit {
  m_content_provider__attach_info.invoke_void_obj_obj(
    self.0,
    context.as_context().as_jobject(),
    info.as_jobject(),
  )
}

///|
let m_content_provider__bulk_insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"bulkInsert", b"(Landroid/net/Uri;[Landroid/content/ContentValues;)I",
  false,
)

///|
/// Override this to handle requests to insert a set of new rows, or the default implementation will iterate over the values and call `#insert` on each of them.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#bulkInsert(android.net.Uri,%20android.content.ContentValues[])>
pub fn[T : @AndroidNet.IsUri] ContentProvider::bulk_insert(
  self : ContentProvider,
  uri : T,
  values : @JniRuntime.JObjectArray[ContentValues],
) -> Int32 {
  let args = m_content_provider__bulk_insert.borrow_args(2)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = values.as_jobject()
  args.set_obj(1, held1)
  let value = m_content_provider__bulk_insert.invoke_i32(self.0, args)
  m_content_provider__bulk_insert.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_content_provider__call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"call", b"(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#call(java.lang.String,%20java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ContentProvider::call(
  self : ContentProvider,
  method_ : String,
  arg : String?,
  extras : T?,
) -> @AndroidOs.Bundle? {
  let args = m_content_provider__call.borrow_args(3)
  args.set_string(0, method_)
  args.set_string_opt(1, arg)
  let held2 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_provider__call.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_provider__call.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_content_provider__call_string_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"call", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;",
  false,
)

///|
/// Call a provider-defined method.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#call(java.lang.String,%20java.lang.String,%20java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ContentProvider::call_string_bundle(
  self : ContentProvider,
  authority : String,
  method_ : String,
  arg : String?,
  extras : T?,
) -> @AndroidOs.Bundle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_content_provider__call_string_bundle.borrow_args(4)
  args.set_string(0, authority)
  args.set_string(1, method_)
  args.set_string_opt(2, arg)
  let held3 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_content_provider__call_string_bundle.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_provider__call_string_bundle.release_args()
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
pub fn ContentProvider::call_string_bundle_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_content_provider__calling_attribution_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"getCallingAttributionSource", b"()Landroid/content/AttributionSource;",
  false,
)

///|
/// Gets the attribution source of the calling app.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingAttributionSource()>
pub fn ContentProvider::calling_attribution_source(
  self : ContentProvider,
) -> AttributionSource? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_content_provider__calling_attribution_source.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(AttributionSource::from_jobject(obj))
  }
}

///|
pub fn ContentProvider::calling_attribution_source_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_content_provider__calling_attribution_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"getCallingAttributionTag", b"()Ljava/lang/String;",
  false,
)

///|
/// Return the attribution tag of the caller that initiated the request being processed on the current thread.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingAttributionTag()>
pub fn ContentProvider::calling_attribution_tag(
  self : ContentProvider,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_content_provider__calling_attribution_tag.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn ContentProvider::calling_attribution_tag_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_provider__calling_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"getCallingPackage", b"()Ljava/lang/String;",
  false,
)

///|
/// Return the package name of the caller that initiated the request being processed on the current thread.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingPackage()>
pub fn ContentProvider::calling_package(self : ContentProvider) -> String? {
  let value = m_content_provider__calling_package.invoke_string_0(self.0)
  value
}

///|
let m_content_provider__calling_package_unchecked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"getCallingPackageUnchecked", b"()Ljava/lang/String;",
  false,
)

///|
/// Return the package name of the caller that initiated the request being processed on the current thread.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingPackageUnchecked()>
pub fn ContentProvider::calling_package_unchecked(
  self : ContentProvider,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_content_provider__calling_package_unchecked.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn ContentProvider::calling_package_unchecked_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_provider__canonicalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"canonicalize", b"(Landroid/net/Uri;)Landroid/net/Uri;",
  false,
)

///|
/// Implement this to support canonicalization of URIs that refer to your content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#canonicalize(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentProvider::canonicalize(
  self : ContentProvider,
  url : T,
) -> @AndroidNet.Uri? {
  let value = m_content_provider__canonicalize.invoke_obj_obj(
    self.0,
    url.as_uri().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_content_provider__clear_calling_identity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"clearCallingIdentity", b"()Landroid/content/ContentProvider$CallingIdentity;",
  false,
)

///|
/// Reset the identity of the incoming IPC on the current thread.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#clearCallingIdentity()>
pub fn ContentProvider::clear_calling_identity(
  self : ContentProvider,
) -> ContentProvider_CallingIdentity raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_content_provider__clear_calling_identity.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentProvider_CallingIdentity::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentProvider_CallingIdentity::from_jobject(obj)
  }
}

///|
pub fn ContentProvider::clear_calling_identity_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_content_provider__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"getContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Retrieves the Context this provider is running in.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getContext()>
pub fn ContentProvider::context(self : ContentProvider) -> Context? {
  let value = m_content_provider__context.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Context::from_jobject(obj))
  }
}

///|
let m_content_provider__delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"delete", b"(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I",
  false,
)

///|
/// Implement this to handle requests to delete one or more rows.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#delete(android.net.Uri,%20java.lang.String,%20java.lang.String[])>
pub fn[T : @AndroidNet.IsUri] ContentProvider::delete(
  self : ContentProvider,
  uri : T,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Int32 {
  let args = m_content_provider__delete.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, selection)
  let held2 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_provider__delete.invoke_i32(self.0, args)
  args.drop_locals()
  m_content_provider__delete.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_content_provider__delete_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"delete", b"(Landroid/net/Uri;Landroid/os/Bundle;)I",
  false,
)

///|
/// Implement this to handle requests to delete one or more rows.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#delete(android.net.Uri,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidOs.IsBundle] ContentProvider::delete_bundle(
  self : ContentProvider,
  uri : T0,
  extras : T1?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_content_provider__delete_bundle.borrow_args(2)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_content_provider__delete_bundle.invoke_i32(self.0, args)
  m_content_provider__delete_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn ContentProvider::delete_bundle_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_provider__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"dump", b"(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V",
  false,
)

///|
/// Print the Provider's state into the given stream.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#dump(java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T0 : @JavaIo.IsFileDescriptor, T1 : @JavaIo.IsPrintWriter] ContentProvider::dump(
  self : ContentProvider,
  fd : T0,
  writer : T1,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  let args = m_content_provider__dump.borrow_args(3)
  let held0 = fd.as_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  let held1 = writer.as_print_writer().as_jobject()
  args.set_obj(1, held1)
  let held2 = args_.as_jobject()
  args.set_obj(2, held2)
  m_content_provider__dump.invoke_void(self.0, args)
  m_content_provider__dump.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_content_provider__get_stream_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"getStreamTypes", b"(Landroid/net/Uri;Ljava/lang/String;)[Ljava/lang/String;",
  false,
)

///|
/// Called by a client to determine the types of data streams that this content provider supports for the given URI.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getStreamTypes(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] ContentProvider::get_stream_types(
  self : ContentProvider,
  uri : T,
  mime_type_filter : String,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_content_provider__get_stream_types.borrow_args(2)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mime_type_filter)
  let value = m_content_provider__get_stream_types.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_provider__get_stream_types.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_content_provider__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"getType", b"(Landroid/net/Uri;)Ljava/lang/String;",
  false,
)

///|
/// Implement this to handle requests for the MIME type of the data at the given URI.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getType(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentProvider::get_type(
  self : ContentProvider,
  uri : T,
) -> String? {
  let value = m_content_provider__get_type.invoke_string_obj(
    self.0,
    uri.as_uri().as_jobject(),
  )
  value
}

///|
let m_content_provider__get_type_anonymous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"getTypeAnonymous", b"(Landroid/net/Uri;)Ljava/lang/String;",
  false,
)

///|
/// Implement this to handle requests for MIME type of URIs, that does not need to reveal any internal information which should be protected by any permission.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getTypeAnonymous(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentProvider::get_type_anonymous(
  self : ContentProvider,
  uri : T,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_content_provider__get_type_anonymous.invoke_string_obj(
    self.0,
    uri.as_uri().as_jobject(),
  )
  value
}

///|
pub fn ContentProvider::get_type_anonymous_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_content_provider__insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"insert", b"(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;",
  false,
)

///|
/// Implement this to handle requests to insert a new row.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#insert(android.net.Uri,%20android.content.ContentValues)>
pub fn[T0 : @AndroidNet.IsUri, T1 : IsContentValues] ContentProvider::insert(
  self : ContentProvider,
  uri : T0,
  values : T1?,
) -> @AndroidNet.Uri? {
  let held1 = match values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_content_values().as_jobject()
  }
  let value = m_content_provider__insert.invoke_obj_obj_obj(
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
let m_content_provider__insert_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"insert", b"(Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)Landroid/net/Uri;",
  false,
)

///|
/// Implement this to handle requests to insert a new row.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#insert(android.net.Uri,%20android.content.ContentValues,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T1 : IsContentValues, T2 : @AndroidOs.IsBundle] ContentProvider::insert_bundle(
  self : ContentProvider,
  uri : T0,
  values : T1?,
  extras : T2?,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_content_provider__insert_bundle.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = match values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_content_values().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_provider__insert_bundle.invoke_obj(self.0, args)
  m_content_provider__insert_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn ContentProvider::insert_bundle_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_provider__is_temporary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"isTemporary", b"()Z", false,
)

///|
/// Returns true if this instance is a temporary content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#isTemporary()>
pub fn ContentProvider::is_temporary(self : ContentProvider) -> Bool {
  let value = m_content_provider__is_temporary.invoke_bool_0(self.0)
  value
}

///|
let m_content_provider__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"<init>", b"()V", false,
)

///|
/// Construct a ContentProvider instance.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#ContentProvider()>
pub fn ContentProvider::new() -> ContentProvider {
  let made = m_content_provider__new.invoke_new_0()
  match made {
    Some(obj) => ContentProvider::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContentProvider::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_content_provider__on_calling_package_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"onCallingPackageChanged", b"()V", false,
)

///|
/// Called whenever the value of `#getCallingPackage()` changes, giving the provider an opportunity to invalidate any security related caching it may be performing.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onCallingPackageChanged()>
pub fn ContentProvider::on_calling_package_changed(
  self : ContentProvider,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_content_provider__on_calling_package_changed.invoke_void_0(self.0)
}

///|
pub fn ContentProvider::on_calling_package_changed_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_provider__on_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"onConfigurationChanged", b"(Landroid/content/res/Configuration;)V",
  false,
)

///|
/// This method is always called on the application main thread, and must not perform lengthy operations.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ContentProvider::on_configuration_changed(
  self : ContentProvider,
  new_config : T,
) -> Unit {
  m_content_provider__on_configuration_changed.invoke_void_obj(
    self.0,
    new_config.as_configuration().as_jobject(),
  )
}

///|
let m_content_provider__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"onCreate", b"()Z", false,
)

///|
/// Implement this to initialize your content provider on startup.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onCreate()>
pub fn ContentProvider::on_create(self : ContentProvider) -> Bool {
  let value = m_content_provider__on_create.invoke_bool_0(self.0)
  value
}

///|
let m_content_provider__on_low_memory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"onLowMemory", b"()V", false,
)

///|
/// This method is always called on the application main thread, and must not perform lengthy operations.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onLowMemory()>
pub fn ContentProvider::on_low_memory(self : ContentProvider) -> Unit {
  m_content_provider__on_low_memory.invoke_void_0(self.0)
}

///|
let m_content_provider__on_trim_memory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"onTrimMemory", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onTrimMemory(int)>
pub fn ContentProvider::on_trim_memory(
  self : ContentProvider,
  level : Int32,
) -> Unit {
  m_content_provider__on_trim_memory.invoke_void_i32(self.0, level)
}

///|
let m_content_provider__open_asset_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"openAssetFile", b"(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// This is like `#openFile`, but can be implemented by providers that need to be able to return sub-sections of files, often assets inside of their .apk.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openAssetFile(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] ContentProvider::open_asset_file(
  self : ContentProvider,
  uri : T,
  mode : String,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  let args = m_content_provider__open_asset_file.borrow_args(2)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let value = m_content_provider__open_asset_file.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_provider__open_asset_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.AssetFileDescriptor::from_jobject(obj))
  }
}

///|
let m_content_provider__open_asset_file_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"openAssetFile", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// This is like `#openFile`, but can be implemented by providers that need to be able to return sub-sections of files, often assets inside of their .apk.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openAssetFile(android.net.Uri,%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsCancellationSignal] ContentProvider::open_asset_file_cancellation_signal(
  self : ContentProvider,
  uri : T0,
  mode : String,
  signal : T2?,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  let args = m_content_provider__open_asset_file_cancellation_signal.borrow_args(
    3,
  )
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let held2 = match signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_provider__open_asset_file_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider__open_asset_file_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.AssetFileDescriptor::from_jobject(obj))
  }
}

///|
let m_content_provider__open_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"openFile", b"(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// Override this to handle requests to open a file blob.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openFile(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] ContentProvider::open_file(
  self : ContentProvider,
  uri : T,
  mode : String,
) -> @AndroidOs.ParcelFileDescriptor? raise @JniRuntime.JniError {
  let args = m_content_provider__open_file.borrow_args(2)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let value = m_content_provider__open_file.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_provider__open_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_content_provider__open_file_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"openFile", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// Override this to handle requests to open a file blob.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openFile(android.net.Uri,%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsCancellationSignal] ContentProvider::open_file_cancellation_signal(
  self : ContentProvider,
  uri : T0,
  mode : String,
  signal : T2?,
) -> @AndroidOs.ParcelFileDescriptor? raise @JniRuntime.JniError {
  let args = m_content_provider__open_file_cancellation_signal.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let held2 = match signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_provider__open_file_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider__open_file_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_content_provider__open_file_helper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"openFileHelper", b"(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// Convenience for subclasses that wish to implement `#openFile` by looking up a column named "_data" at the given URI.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openFileHelper(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] ContentProvider::open_file_helper(
  self : ContentProvider,
  uri : T,
  mode : String,
) -> @AndroidOs.ParcelFileDescriptor raise @JniRuntime.JniError {
  let args = m_content_provider__open_file_helper.borrow_args(2)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let value = m_content_provider__open_file_helper.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_provider__open_file_helper.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.ParcelFileDescriptor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.ParcelFileDescriptor::from_jobject(obj)
  }
}

///|
let m_content_provider__open_pipe_helper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"openPipeHelper", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/Object;Landroid/content/ContentProvider$PipeDataWriter;)Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// A helper function for implementing `#openTypedAssetFile`, for creating a data pipe and background thread allowing you to stream generated data back to the client.
/// signature: <T:Ljava/lang/Object;>(Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;TT;Landroid/content/ContentProvider$PipeDataWriter<TT;>;)Landroid/os/ParcelFileDescriptor;
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openPipeHelper(android.net.Uri,%20java.lang.String,%20android.os.Bundle,%20java.lang.Object,%20android.content.ContentProvider.PipeDataWriter)>
pub fn[
  T : @JniRuntime.JavaObject,
  T0 : @AndroidNet.IsUri,
  T2 : @AndroidOs.IsBundle,
  T4 : IsContentProvider_PipeDataWriter,
] ContentProvider::open_pipe_helper(
  self : ContentProvider,
  uri : T0,
  mime_type : String,
  opts : T2?,
  args_ : T?,
  func : T4,
) -> @AndroidOs.ParcelFileDescriptor raise @JniRuntime.JniError {
  let args = m_content_provider__open_pipe_helper.borrow_args(5)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mime_type)
  let held2 = match opts {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match args_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = func.as_content_provider_pipe_data_writer().as_jobject()
  args.set_obj(4, held4)
  let value = m_content_provider__open_pipe_helper.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_provider__open_pipe_helper.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.ParcelFileDescriptor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.ParcelFileDescriptor::from_jobject(obj)
  }
}

///|
let m_content_provider__open_typed_asset_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"openTypedAssetFile", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// Called by a client to open a read-only stream containing data of a particular MIME type.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openTypedAssetFile(android.net.Uri,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsBundle] ContentProvider::open_typed_asset_file(
  self : ContentProvider,
  uri : T0,
  mime_type_filter : String,
  opts : T2?,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  let args = m_content_provider__open_typed_asset_file.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mime_type_filter)
  let held2 = match opts {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_provider__open_typed_asset_file.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_provider__open_typed_asset_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.AssetFileDescriptor::from_jobject(obj))
  }
}

///|
let m_content_provider__open_typed_asset_file_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"openTypedAssetFile", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// Called by a client to open a read-only stream containing data of a particular MIME type.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openTypedAssetFile(android.net.Uri,%20java.lang.String,%20android.os.Bundle,%20android.os.CancellationSignal)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T2 : @AndroidOs.IsBundle,
  T3 : @AndroidOs.IsCancellationSignal,
] ContentProvider::open_typed_asset_file_cancellation_signal(
  self : ContentProvider,
  uri : T0,
  mime_type_filter : String,
  opts : T2?,
  signal : T3?,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  let args = m_content_provider__open_typed_asset_file_cancellation_signal.borrow_args(
    4,
  )
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mime_type_filter)
  let held2 = match opts {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_content_provider__open_typed_asset_file_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider__open_typed_asset_file_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.AssetFileDescriptor::from_jobject(obj))
  }
}

///|
let m_content_provider__path_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"getPathPermissions", b"()[Landroid/content/pm/PathPermission;",
  false,
)

///|
/// Return the path-based permissions required for read and/or write access to this content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getPathPermissions()>
pub fn ContentProvider::path_permissions(
  self : ContentProvider,
) -> @JniRuntime.JObjectArray[@JniRuntime.JObject]? {
  let value = m_content_provider__path_permissions.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_content_provider__query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"query", b"(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;",
  false,
)

///|
/// Implement this to handle query requests from clients.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#query(android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] ContentProvider::query(
  self : ContentProvider,
  uri : T,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  sort_order : String?,
) -> @JniRuntime.JObject? {
  let args = m_content_provider__query.borrow_args(5)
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
  let value = m_content_provider__query.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_provider__query.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_content_provider__query_bundle_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"query", b"(Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/database/Cursor;",
  false,
)

///|
/// Implement this to handle query requests where the arguments are packed into a `Bundle`.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#query(android.net.Uri,%20java.lang.String[],%20android.os.Bundle,%20android.os.CancellationSignal)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T2 : @AndroidOs.IsBundle,
  T3 : @AndroidOs.IsCancellationSignal,
] ContentProvider::query_bundle_cancellation_signal(
  self : ContentProvider,
  uri : T0,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  query_args : T2?,
  cancellation_signal : T3?,
) -> @JniRuntime.JObject? {
  let args = m_content_provider__query_bundle_cancellation_signal.borrow_args(4)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = match projection {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match query_args {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_content_provider__query_bundle_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  m_content_provider__query_bundle_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_content_provider__query_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"query", b"(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;",
  false,
)

///|
/// Implement this to handle query requests from clients with support for cancellation.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#query(android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T5 : @AndroidOs.IsCancellationSignal] ContentProvider::query_cancellation_signal(
  self : ContentProvider,
  uri : T0,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  sort_order : String?,
  cancellation_signal : T5?,
) -> @JniRuntime.JObject? {
  let args = m_content_provider__query_cancellation_signal.borrow_args(6)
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
  let held5 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(5, held5)
  let value = m_content_provider__query_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider__query_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held5)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_content_provider__read_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"getReadPermission", b"()Ljava/lang/String;",
  false,
)

///|
/// Return the name of the permission required for read-only access to this content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getReadPermission()>
pub fn ContentProvider::read_permission(self : ContentProvider) -> String? {
  let value = m_content_provider__read_permission.invoke_string_0(self.0)
  value
}

///|
let m_content_provider__refresh : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"refresh", b"(Landroid/net/Uri;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Z",
  false,
)

///|
/// Implement this to support refresh of content identified by `uri`.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#refresh(android.net.Uri,%20android.os.Bundle,%20android.os.CancellationSignal)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T1 : @AndroidOs.IsBundle,
  T2 : @AndroidOs.IsCancellationSignal,
] ContentProvider::refresh(
  self : ContentProvider,
  uri : T0,
  extras : T1?,
  cancellation_signal : T2?,
) -> Bool {
  let args = m_content_provider__refresh.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_provider__refresh.invoke_bool(self.0, args)
  m_content_provider__refresh.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_content_provider__require_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"requireContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Retrieves a Non-Nullable Context this provider is running in, this is intended to be called after `#onCreate`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#requireContext()>
pub fn ContentProvider::require_context(
  self : ContentProvider,
) -> Context raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_content_provider__require_context.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Context::from_jobject(obj)
  }
}

///|
pub fn ContentProvider::require_context_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_provider__restore_calling_identity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"restoreCallingIdentity", b"(Landroid/content/ContentProvider$CallingIdentity;)V",
  false,
)

///|
/// Restore the identity of the incoming IPC on the current thread back to a previously identity that was returned by `#clearCallingIdentity`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#restoreCallingIdentity(android.content.ContentProvider.CallingIdentity)>
pub fn[T : IsContentProvider_CallingIdentity] ContentProvider::restore_calling_identity(
  self : ContentProvider,
  identity : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_content_provider__restore_calling_identity.invoke_void_obj(
    self.0,
    identity.as_content_provider_calling_identity().as_jobject(),
  )
}

///|
pub fn ContentProvider::restore_calling_identity_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_content_provider__set_path_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"setPathPermissions", b"([Landroid/content/pm/PathPermission;)V",
  false,
)

///|
/// Change the path-based permission required to read and/or write data in the content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#setPathPermissions(android.content.pm.PathPermission[])>
pub fn ContentProvider::set_path_permissions(
  self : ContentProvider,
  permissions : @JniRuntime.JObjectArray[@JniRuntime.JObject]?,
) -> Unit {
  let held0 = match permissions {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_content_provider__set_path_permissions.invoke_void_obj(self.0, held0)
}

///|
let m_content_provider__set_read_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"setReadPermission", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Change the permission required to read data from the content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#setReadPermission(java.lang.String)>
pub fn ContentProvider::set_read_permission(
  self : ContentProvider,
  permission : String?,
) -> Unit {
  let args = m_content_provider__set_read_permission.borrow_args(1)
  args.set_string_opt(0, permission)
  m_content_provider__set_read_permission.invoke_void(self.0, args)
  args.drop_locals()
  m_content_provider__set_read_permission.release_args()
}

///|
let m_content_provider__set_write_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"setWritePermission", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Change the permission required to read and write data in the content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#setWritePermission(java.lang.String)>
pub fn ContentProvider::set_write_permission(
  self : ContentProvider,
  permission : String?,
) -> Unit {
  let args = m_content_provider__set_write_permission.borrow_args(1)
  args.set_string_opt(0, permission)
  m_content_provider__set_write_permission.invoke_void(self.0, args)
  args.drop_locals()
  m_content_provider__set_write_permission.release_args()
}

///|
let m_content_provider__shutdown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"shutdown", b"()V", false,
)

///|
/// Implement this to shut down the ContentProvider instance.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#shutdown()>
pub fn ContentProvider::shutdown(self : ContentProvider) -> Unit {
  m_content_provider__shutdown.invoke_void_0(self.0)
}

///|
let m_content_provider__uncanonicalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"uncanonicalize", b"(Landroid/net/Uri;)Landroid/net/Uri;",
  false,
)

///|
/// Remove canonicalization from canonical URIs previously returned by `#canonicalize`.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#uncanonicalize(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentProvider::uncanonicalize(
  self : ContentProvider,
  url : T,
) -> @AndroidNet.Uri? {
  let value = m_content_provider__uncanonicalize.invoke_obj_obj(
    self.0,
    url.as_uri().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_content_provider__update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"update", b"(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I",
  false,
)

///|
/// Implement this to handle requests to update one or more rows.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#update(android.net.Uri,%20android.content.ContentValues,%20java.lang.String,%20java.lang.String[])>
pub fn[T0 : @AndroidNet.IsUri, T1 : IsContentValues] ContentProvider::update(
  self : ContentProvider,
  uri : T0,
  values : T1?,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Int32 {
  let args = m_content_provider__update.borrow_args(4)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = match values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_content_values().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_string_opt(2, selection)
  let held3 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_content_provider__update.invoke_i32(self.0, args)
  args.drop_locals()
  m_content_provider__update.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_content_provider__update_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"update", b"(Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)I",
  false,
)

///|
/// Implement this to handle requests to update one or more rows.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#update(android.net.Uri,%20android.content.ContentValues,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T1 : IsContentValues, T2 : @AndroidOs.IsBundle] ContentProvider::update_bundle(
  self : ContentProvider,
  uri : T0,
  values : T1?,
  extras : T2?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_content_provider__update_bundle.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = match values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_content_values().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_provider__update_bundle.invoke_i32(self.0, args)
  m_content_provider__update_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn ContentProvider::update_bundle_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_provider__write_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider", b"getWritePermission", b"()Ljava/lang/String;",
  false,
)

///|
/// Return the name of the permission required for read/write access to this content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getWritePermission()>
pub fn ContentProvider::write_permission(self : ContentProvider) -> String? {
  let value = m_content_provider__write_permission.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentProvider::cast(
  obj : T,
) -> ContentProvider? {
  @JniRuntime.cast(obj.as_jobject())
}
