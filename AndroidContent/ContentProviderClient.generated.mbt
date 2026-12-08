///|
/// The public interface object used to interact with a specific `ContentProvider`.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient>
/// java: android.content.ContentProviderClient
pub struct ContentProviderClient(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentProviderClient with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentProviderClient with fn from_jobject(
  obj,
) {
  ContentProviderClient(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentProviderClient with fn static_class_name() {
  Some(b"android/content/ContentProviderClient")
}

///|
pub impl Eq for ContentProviderClient with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentProviderClient with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentProviderClient with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentProviderClient with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentProviderClient with Eq::{equal, not_equal}

///|
pub extend ContentProviderClient with Hash::{hash_combine, hash}

///|
pub extend ContentProviderClient with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentProviderClient with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentProviderClient",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentProviderClient with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentProviderClient {
  fn as_content_provider_client(Self) -> ContentProviderClient
}

///|
pub impl IsContentProviderClient for ContentProviderClient with fn as_content_provider_client(
  self,
) {
  self
}

///|
pub extend ContentProviderClient with IsContentProviderClient::{
  as_content_provider_client,
}

///|
pub impl @JavaLang.IsAutoCloseable for ContentProviderClient with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend ContentProviderClient with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for ContentProviderClient with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentProviderClient with @JavaLang.IsObject::{as_object}

///|
let m_content_provider_client__apply_batch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"applyBatch", b"(Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;",
  false,
)

///|
/// See `ContentProvider#applyBatch ContentProvider.applyBatch`
/// signature: (Ljava/util/ArrayList<Landroid/content/ContentProviderOperation;>;)[Landroid/content/ContentProviderResult;
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#applyBatch(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] ContentProviderClient::apply_batch(
  self : ContentProviderClient,
  operations : T,
) -> @JniRuntime.JObjectArray[ContentProviderResult] raise @JniRuntime.JniError {
  let value = m_content_provider_client__apply_batch.invoke_obj_obj(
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
let m_content_provider_client__apply_batch_string_array_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"applyBatch", b"(Ljava/lang/String;Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;",
  false,
)

///|
/// See `ContentProvider#applyBatch ContentProvider.applyBatch`
/// signature: (Ljava/lang/String;Ljava/util/ArrayList<Landroid/content/ContentProviderOperation;>;)[Landroid/content/ContentProviderResult;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#applyBatch(java.lang.String,%20java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] ContentProviderClient::apply_batch_string_array_list(
  self : ContentProviderClient,
  authority : String,
  operations : T,
) -> @JniRuntime.JObjectArray[ContentProviderResult] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_content_provider_client__apply_batch_string_array_list.borrow_args(
    2,
  )
  args.set_string(0, authority)
  let held1 = operations.as_array_list().as_jobject()
  args.set_obj(1, held1)
  let value = m_content_provider_client__apply_batch_string_array_list.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider_client__apply_batch_string_array_list.release_args()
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
pub fn ContentProviderClient::apply_batch_string_array_list_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_content_provider_client__bulk_insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"bulkInsert", b"(Landroid/net/Uri;[Landroid/content/ContentValues;)I",
  false,
)

///|
/// See `ContentProvider#bulkInsert ContentProvider.bulkInsert`
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#bulkInsert(android.net.Uri,%20android.content.ContentValues[])>
pub fn[T : @AndroidNet.IsUri] ContentProviderClient::bulk_insert(
  self : ContentProviderClient,
  url : T,
  initial_values : @JniRuntime.JObjectArray[ContentValues],
) -> Int32 raise @JniRuntime.JniError {
  let args = m_content_provider_client__bulk_insert.borrow_args(2)
  let held0 = url.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = initial_values.as_jobject()
  args.set_obj(1, held1)
  let value = m_content_provider_client__bulk_insert.invoke_i32(self.0, args)
  m_content_provider_client__bulk_insert.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
let m_content_provider_client__call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"call", b"(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;",
  false,
)

///|
/// See `ContentProvider#call(String, String, Bundle)`
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#call(java.lang.String,%20java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ContentProviderClient::call(
  self : ContentProviderClient,
  method_ : String,
  arg : String?,
  extras : T?,
) -> @AndroidOs.Bundle? raise @JniRuntime.JniError {
  let args = m_content_provider_client__call.borrow_args(3)
  args.set_string(0, method_)
  args.set_string_opt(1, arg)
  let held2 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_provider_client__call.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_provider_client__call.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_content_provider_client__call_string_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"call", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;",
  false,
)

///|
/// See `ContentProvider#call(String, String, Bundle)`
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#call(java.lang.String,%20java.lang.String,%20java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ContentProviderClient::call_string_bundle(
  self : ContentProviderClient,
  authority : String,
  method_ : String,
  arg : String?,
  extras : T?,
) -> @AndroidOs.Bundle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_content_provider_client__call_string_bundle.borrow_args(4)
  args.set_string(0, authority)
  args.set_string(1, method_)
  args.set_string_opt(2, arg)
  let held3 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_content_provider_client__call_string_bundle.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider_client__call_string_bundle.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
pub fn ContentProviderClient::call_string_bundle_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_content_provider_client__canonicalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"canonicalize", b"(Landroid/net/Uri;)Landroid/net/Uri;",
  false,
)

///|
/// See `ContentProvider#canonicalize`
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#canonicalize(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentProviderClient::canonicalize(
  self : ContentProviderClient,
  url : T,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  let value = m_content_provider_client__canonicalize.invoke_obj_obj(
    self.0,
    url.as_uri().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_content_provider_client__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"close", b"()V", false,
)

///|
/// Closes this client connection, indicating to the system that the underlying `ContentProvider` is no longer needed.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#close()>
pub fn ContentProviderClient::close(self : ContentProviderClient) -> Unit {
  m_content_provider_client__close.invoke_void_0(self.0)
}

///|
let m_content_provider_client__delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"delete", b"(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I",
  false,
)

///|
/// See `ContentProvider#delete ContentProvider.delete`
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#delete(android.net.Uri,%20java.lang.String,%20java.lang.String[])>
pub fn[T : @AndroidNet.IsUri] ContentProviderClient::delete(
  self : ContentProviderClient,
  url : T,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_content_provider_client__delete.borrow_args(3)
  let held0 = url.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, selection)
  let held2 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_provider_client__delete.invoke_i32(self.0, args)
  args.drop_locals()
  m_content_provider_client__delete.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

///|
let m_content_provider_client__delete_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"delete", b"(Landroid/net/Uri;Landroid/os/Bundle;)I",
  false,
)

///|
/// See `ContentProvider#delete ContentProvider.delete`
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#delete(android.net.Uri,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidOs.IsBundle] ContentProviderClient::delete_bundle(
  self : ContentProviderClient,
  url : T0,
  extras : T1?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_content_provider_client__delete_bundle.borrow_args(2)
  let held0 = url.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_content_provider_client__delete_bundle.invoke_i32(self.0, args)
  m_content_provider_client__delete_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
pub fn ContentProviderClient::delete_bundle_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_provider_client__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#finalize()>
pub fn ContentProviderClient::finalize(
  self : ContentProviderClient,
) -> Unit raise @JniRuntime.JniError {
  m_content_provider_client__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_content_provider_client__get_stream_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"getStreamTypes", b"(Landroid/net/Uri;Ljava/lang/String;)[Ljava/lang/String;",
  false,
)

///|
/// See `ContentProvider#getStreamTypes ContentProvider.getStreamTypes`
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#getStreamTypes(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] ContentProviderClient::get_stream_types(
  self : ContentProviderClient,
  url : T,
  mime_type_filter : String,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  let args = m_content_provider_client__get_stream_types.borrow_args(2)
  let held0 = url.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mime_type_filter)
  let value = m_content_provider_client__get_stream_types.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider_client__get_stream_types.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_content_provider_client__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"getType", b"(Landroid/net/Uri;)Ljava/lang/String;",
  false,
)

///|
/// See `ContentProvider#getType ContentProvider.getType`
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#getType(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentProviderClient::get_type(
  self : ContentProviderClient,
  url : T,
) -> String? raise @JniRuntime.JniError {
  let value = m_content_provider_client__get_type.invoke_string_obj(
    self.0,
    url.as_uri().as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_content_provider_client__insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"insert", b"(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;",
  false,
)

///|
/// See `ContentProvider#insert ContentProvider.insert`
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#insert(android.net.Uri,%20android.content.ContentValues)>
pub fn[T0 : @AndroidNet.IsUri, T1 : IsContentValues] ContentProviderClient::insert(
  self : ContentProviderClient,
  url : T0,
  initial_values : T1?,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  let held1 = match initial_values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_content_values().as_jobject()
  }
  let value = m_content_provider_client__insert.invoke_obj_obj_obj(
    self.0,
    url.as_uri().as_jobject(),
    held1,
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_content_provider_client__insert_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"insert", b"(Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)Landroid/net/Uri;",
  false,
)

///|
/// See `ContentProvider#insert ContentProvider.insert`
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#insert(android.net.Uri,%20android.content.ContentValues,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T1 : IsContentValues, T2 : @AndroidOs.IsBundle] ContentProviderClient::insert_bundle(
  self : ContentProviderClient,
  url : T0,
  initial_values : T1?,
  extras : T2?,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_content_provider_client__insert_bundle.borrow_args(3)
  let held0 = url.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = match initial_values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_content_values().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_provider_client__insert_bundle.invoke_obj(self.0, args)
  m_content_provider_client__insert_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn ContentProviderClient::insert_bundle_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_provider_client__local_content_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"getLocalContentProvider", b"()Landroid/content/ContentProvider;",
  false,
)

///|
/// Get a reference to the `ContentProvider` that is associated with this client.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#getLocalContentProvider()>
pub fn ContentProviderClient::local_content_provider(
  self : ContentProviderClient,
) -> ContentProvider? {
  let value = m_content_provider_client__local_content_provider.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ContentProvider::from_jobject(obj))
  }
}

///|
let m_content_provider_client__open_asset_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"openAssetFile", b"(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// See `ContentProvider#openAssetFile ContentProvider.openAssetFile`.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#openAssetFile(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] ContentProviderClient::open_asset_file(
  self : ContentProviderClient,
  url : T,
  mode : String,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  let args = m_content_provider_client__open_asset_file.borrow_args(2)
  let held0 = url.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let value = m_content_provider_client__open_asset_file.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider_client__open_asset_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.AssetFileDescriptor::from_jobject(obj))
  }
}

///|
let m_content_provider_client__open_asset_file_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"openAssetFile", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// See `ContentProvider#openAssetFile ContentProvider.openAssetFile`.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#openAssetFile(android.net.Uri,%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsCancellationSignal] ContentProviderClient::open_asset_file_cancellation_signal(
  self : ContentProviderClient,
  url : T0,
  mode : String,
  signal : T2?,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  let args = m_content_provider_client__open_asset_file_cancellation_signal.borrow_args(
    3,
  )
  let held0 = url.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let held2 = match signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_provider_client__open_asset_file_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider_client__open_asset_file_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.AssetFileDescriptor::from_jobject(obj))
  }
}

///|
let m_content_provider_client__open_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"openFile", b"(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// See `ContentProvider#openFile ContentProvider.openFile`.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#openFile(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] ContentProviderClient::open_file(
  self : ContentProviderClient,
  url : T,
  mode : String,
) -> @AndroidOs.ParcelFileDescriptor? raise @JniRuntime.JniError {
  let args = m_content_provider_client__open_file.borrow_args(2)
  let held0 = url.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let value = m_content_provider_client__open_file.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_provider_client__open_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_content_provider_client__open_file_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"openFile", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// See `ContentProvider#openFile ContentProvider.openFile`.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#openFile(android.net.Uri,%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsCancellationSignal] ContentProviderClient::open_file_cancellation_signal(
  self : ContentProviderClient,
  url : T0,
  mode : String,
  signal : T2?,
) -> @AndroidOs.ParcelFileDescriptor? raise @JniRuntime.JniError {
  let args = m_content_provider_client__open_file_cancellation_signal.borrow_args(
    3,
  )
  let held0 = url.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let held2 = match signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_provider_client__open_file_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider_client__open_file_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_content_provider_client__open_typed_asset_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"openTypedAssetFile", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#openTypedAssetFile(android.net.Uri,%20java.lang.String,%20android.os.Bundle,%20android.os.CancellationSignal)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T2 : @AndroidOs.IsBundle,
  T3 : @AndroidOs.IsCancellationSignal,
] ContentProviderClient::open_typed_asset_file(
  self : ContentProviderClient,
  uri : T0,
  mime_type_filter : String,
  opts : T2?,
  signal : T3?,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_content_provider_client__open_typed_asset_file.borrow_args(4)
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
  let value = m_content_provider_client__open_typed_asset_file.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider_client__open_typed_asset_file.release_args()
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
pub fn ContentProviderClient::open_typed_asset_file_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_content_provider_client__open_typed_asset_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"openTypedAssetFileDescriptor", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// See `ContentProvider#openTypedAssetFile ContentProvider.openTypedAssetFile`
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#openTypedAssetFileDescriptor(android.net.Uri,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsBundle] ContentProviderClient::open_typed_asset_file_descriptor(
  self : ContentProviderClient,
  uri : T0,
  mime_type : String,
  opts : T2?,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  let args = m_content_provider_client__open_typed_asset_file_descriptor.borrow_args(
    3,
  )
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mime_type)
  let held2 = match opts {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_content_provider_client__open_typed_asset_file_descriptor.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider_client__open_typed_asset_file_descriptor.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.AssetFileDescriptor::from_jobject(obj))
  }
}

///|
let m_content_provider_client__open_typed_asset_file_descriptor_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"openTypedAssetFileDescriptor", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// See `ContentProvider#openTypedAssetFile ContentProvider.openTypedAssetFile`
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#openTypedAssetFileDescriptor(android.net.Uri,%20java.lang.String,%20android.os.Bundle,%20android.os.CancellationSignal)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T2 : @AndroidOs.IsBundle,
  T3 : @AndroidOs.IsCancellationSignal,
] ContentProviderClient::open_typed_asset_file_descriptor_cancellation_signal(
  self : ContentProviderClient,
  uri : T0,
  mime_type : String,
  opts : T2?,
  signal : T3?,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  let args = m_content_provider_client__open_typed_asset_file_descriptor_cancellation_signal.borrow_args(
    4,
  )
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mime_type)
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
  let value = m_content_provider_client__open_typed_asset_file_descriptor_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider_client__open_typed_asset_file_descriptor_cancellation_signal.release_args()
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
let m_content_provider_client__query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"query", b"(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;",
  false,
)

///|
/// See `ContentProvider#query ContentProvider.query`
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#query(android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] ContentProviderClient::query(
  self : ContentProviderClient,
  url : T,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  sort_order : String?,
) -> @JniRuntime.JObject? raise @JniRuntime.JniError {
  let args = m_content_provider_client__query.borrow_args(5)
  let held0 = url.as_uri().as_jobject()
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
  let value = m_content_provider_client__query.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_provider_client__query.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_content_provider_client__query_bundle_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"query", b"(Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/database/Cursor;",
  false,
)

///|
/// See `ContentProvider#query ContentProvider.query`
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#query(android.net.Uri,%20java.lang.String[],%20android.os.Bundle,%20android.os.CancellationSignal)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T2 : @AndroidOs.IsBundle,
  T3 : @AndroidOs.IsCancellationSignal,
] ContentProviderClient::query_bundle_cancellation_signal(
  self : ContentProviderClient,
  uri : T0,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  query_args : T2,
  cancellation_signal : T3?,
) -> @JniRuntime.JObject? raise @JniRuntime.JniError {
  let args = m_content_provider_client__query_bundle_cancellation_signal.borrow_args(
    4,
  )
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = match projection {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = query_args.as_bundle().as_jobject()
  args.set_obj(2, held2)
  let held3 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_content_provider_client__query_bundle_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  m_content_provider_client__query_bundle_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_content_provider_client__query_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"query", b"(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;",
  false,
)

///|
/// See `ContentProvider#query ContentProvider.query`
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#query(android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T5 : @AndroidOs.IsCancellationSignal] ContentProviderClient::query_cancellation_signal(
  self : ContentProviderClient,
  uri : T0,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  sort_order : String?,
  cancellation_signal : T5?,
) -> @JniRuntime.JObject? raise @JniRuntime.JniError {
  let args = m_content_provider_client__query_cancellation_signal.borrow_args(6)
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
  let value = m_content_provider_client__query_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider_client__query_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held5)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_content_provider_client__refresh : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"refresh", b"(Landroid/net/Uri;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Z",
  false,
)

///|
/// See `ContentProvider#refresh`
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#refresh(android.net.Uri,%20android.os.Bundle,%20android.os.CancellationSignal)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T1 : @AndroidOs.IsBundle,
  T2 : @AndroidOs.IsCancellationSignal,
] ContentProviderClient::refresh(
  self : ContentProviderClient,
  url : T0,
  extras : T1?,
  cancellation_signal : T2?,
) -> Bool raise @JniRuntime.JniError {
  let args = m_content_provider_client__refresh.borrow_args(3)
  let held0 = url.as_uri().as_jobject()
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
  let value = m_content_provider_client__refresh.invoke_bool(self.0, args)
  m_content_provider_client__refresh.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

///|
let m_content_provider_client__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"release", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#release()>
pub fn ContentProviderClient::release(self : ContentProviderClient) -> Bool {
  let value = m_content_provider_client__release.invoke_bool_0(self.0)
  value
}

///|
let m_content_provider_client__uncanonicalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"uncanonicalize", b"(Landroid/net/Uri;)Landroid/net/Uri;",
  false,
)

///|
/// See `ContentProvider#uncanonicalize`
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#uncanonicalize(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentProviderClient::uncanonicalize(
  self : ContentProviderClient,
  url : T,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  let value = m_content_provider_client__uncanonicalize.invoke_obj_obj(
    self.0,
    url.as_uri().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_content_provider_client__update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"update", b"(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I",
  false,
)

///|
/// See `ContentProvider#update ContentProvider.update`
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#update(android.net.Uri,%20android.content.ContentValues,%20java.lang.String,%20java.lang.String[])>
pub fn[T0 : @AndroidNet.IsUri, T1 : IsContentValues] ContentProviderClient::update(
  self : ContentProviderClient,
  url : T0,
  values : T1?,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_content_provider_client__update.borrow_args(4)
  let held0 = url.as_uri().as_jobject()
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
  let value = m_content_provider_client__update.invoke_i32(self.0, args)
  args.drop_locals()
  m_content_provider_client__update.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  value
}

///|
let m_content_provider_client__update_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderClient", b"update", b"(Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)I",
  false,
)

///|
/// See `ContentProvider#update ContentProvider.update`
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderClient#update(android.net.Uri,%20android.content.ContentValues,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T1 : IsContentValues, T2 : @AndroidOs.IsBundle] ContentProviderClient::update_bundle(
  self : ContentProviderClient,
  url : T0,
  values : T1?,
  extras : T2?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_content_provider_client__update_bundle.borrow_args(3)
  let held0 = url.as_uri().as_jobject()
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
  let value = m_content_provider_client__update_bundle.invoke_i32(self.0, args)
  m_content_provider_client__update_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

///|
pub fn ContentProviderClient::update_bundle_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentProviderClient::cast(
  obj : T,
) -> ContentProviderClient? {
  @JniRuntime.cast(obj.as_jobject())
}
