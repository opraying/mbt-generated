///|
/// Base class for a cloud media provider.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider>
/// java: android.provider.CloudMediaProvider
pub struct CloudMediaProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CloudMediaProvider with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CloudMediaProvider with fn from_jobject(obj) {
  CloudMediaProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for CloudMediaProvider with fn static_class_name() {
  Some(b"android/provider/CloudMediaProvider")
}

///|
pub impl Eq for CloudMediaProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CloudMediaProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CloudMediaProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CloudMediaProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CloudMediaProvider with Eq::{equal, not_equal}

///|
pub extend CloudMediaProvider with Hash::{hash_combine, hash}

///|
pub extend CloudMediaProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for CloudMediaProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CloudMediaProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CloudMediaProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsCloudMediaProvider {
  fn as_cloud_media_provider(Self) -> CloudMediaProvider
}

///|
pub impl IsCloudMediaProvider for CloudMediaProvider with fn as_cloud_media_provider(
  self,
) {
  self
}

///|
pub extend CloudMediaProvider with IsCloudMediaProvider::{
  as_cloud_media_provider,
}

///|
pub impl @AndroidContent.IsComponentCallbacks for CloudMediaProvider with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend CloudMediaProvider with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsComponentCallbacks2 for CloudMediaProvider with fn as_component_callbacks2(
  self,
) {
  @AndroidContent.ComponentCallbacks2::from_jobject(self.0)
}

///|
pub extend CloudMediaProvider with @AndroidContent.IsComponentCallbacks2::{
  as_component_callbacks2,
}

///|
pub impl @AndroidContent.IsContentProvider for CloudMediaProvider with fn as_content_provider(
  self,
) {
  @AndroidContent.ContentProvider::from_jobject(self.0)
}

///|
pub extend CloudMediaProvider with @AndroidContent.IsContentProvider::{
  as_content_provider,
}

///|
pub impl @JavaLang.IsObject for CloudMediaProvider with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CloudMediaProvider with @JavaLang.IsObject::{as_object}

///|
let m_cloud_media_provider__attach_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider", b"attachInfo", b"(Landroid/content/Context;Landroid/content/pm/ProviderInfo;)V",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider#attachInfo(android.content.Context,%20android.content.pm.ProviderInfo)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContentPm.IsProviderInfo] CloudMediaProvider::attach_info(
  self : CloudMediaProvider,
  context : T0,
  info : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_cloud_media_provider__attach_info.invoke_void_obj_obj(
    self.0,
    context.as_context().as_jobject(),
    info.as_provider_info().as_jobject(),
  )
}

///|
pub fn CloudMediaProvider::attach_info_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider__call_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider", b"call", b"(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider#call(java.lang.String,%20java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CloudMediaProvider::call_bundle(
  self : CloudMediaProvider,
  method_ : String,
  arg : String?,
  extras : T?,
) -> @AndroidOs.Bundle raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_cloud_media_provider__call_bundle.borrow_args(3)
  args.set_string(0, method_)
  args.set_string_opt(1, arg)
  let held2 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_cloud_media_provider__call_bundle.invoke_obj(self.0, args)
  args.drop_locals()
  m_cloud_media_provider__call_bundle.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
pub fn CloudMediaProvider::call_bundle_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider__canonicalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider", b"canonicalize", b"(Landroid/net/Uri;)Landroid/net/Uri;",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider#canonicalize(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] CloudMediaProvider::canonicalize(
  self : CloudMediaProvider,
  uri : T,
) -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_cloud_media_provider__canonicalize.invoke_obj_obj(
    self.0,
    uri.as_uri().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn CloudMediaProvider::canonicalize_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider__delete_string_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider", b"delete", b"(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider#delete(android.net.Uri,%20java.lang.String,%20java.lang.String[])>
pub fn[T : @AndroidNet.IsUri] CloudMediaProvider::delete_string_array_string(
  self : CloudMediaProvider,
  uri : T,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_cloud_media_provider__delete_string_array_string.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, selection)
  let held2 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_cloud_media_provider__delete_string_array_string.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_cloud_media_provider__delete_string_array_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn CloudMediaProvider::delete_string_array_string_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider", b"getType", b"(Landroid/net/Uri;)Ljava/lang/String;",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider#getType(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] CloudMediaProvider::get_type(
  self : CloudMediaProvider,
  uri : T,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_cloud_media_provider__get_type.invoke_string_obj(
    self.0,
    uri.as_uri().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn CloudMediaProvider::get_type_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider__insert_ret_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider", b"insert", b"(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider#insert(android.net.Uri,%20android.content.ContentValues)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidContent.IsContentValues] CloudMediaProvider::insert_ret_uri(
  self : CloudMediaProvider,
  uri : T0,
  values : T1,
) -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_cloud_media_provider__insert_ret_uri.invoke_obj_obj_obj(
    self.0,
    uri.as_uri().as_jobject(),
    values.as_content_values().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn CloudMediaProvider::insert_ret_uri_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider", b"<init>", b"()V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider#CloudMediaProvider()>
pub fn CloudMediaProvider::new() -> CloudMediaProvider raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_cloud_media_provider__new.invoke_new_0()
  match made {
    Some(obj) => CloudMediaProvider::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CloudMediaProvider::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn CloudMediaProvider::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider__on_create_cloud_media_surface_controller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider", b"onCreateCloudMediaSurfaceController",
  b"(Landroid/os/Bundle;Landroid/provider/CloudMediaProvider$CloudMediaSurfaceStateChangedCallback;)Landroid/provider/CloudMediaProvider$CloudMediaSurfaceController;",
  false,
)

///|
/// Returns a `CloudMediaSurfaceController` used for rendering the preview of media items, or null if preview rendering is not supported.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider#onCreateCloudMediaSurfaceController(android.os.Bundle,%20android.provider.CloudMediaProvider.CloudMediaSurfaceStateChangedCallback)>
pub fn[
  T0 : @AndroidOs.IsBundle,
  T1 : IsCloudMediaProvider_CloudMediaSurfaceStateChangedCallback,
] CloudMediaProvider::on_create_cloud_media_surface_controller(
  self : CloudMediaProvider,
  config : T0,
  callback : T1,
) -> CloudMediaProvider_CloudMediaSurfaceController? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_cloud_media_provider__on_create_cloud_media_surface_controller.invoke_obj_obj_obj(
    self.0,
    config.as_bundle().as_jobject(),
    callback
    .as_cloud_media_provider_cloud_media_surface_state_changed_callback()
    .as_jobject(),
  )
  match value {
    None => None
    Some(obj) =>
      Some(CloudMediaProvider_CloudMediaSurfaceController::from_jobject(obj))
  }
}

///|
pub fn CloudMediaProvider::on_create_cloud_media_surface_controller_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider__on_get_media_collection_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider", b"onGetMediaCollectionInfo", b"(Landroid/os/Bundle;)Landroid/os/Bundle;",
  false,
)

///|
/// Returns metadata about the media collection itself.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider#onGetMediaCollectionInfo(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CloudMediaProvider::on_get_media_collection_info(
  self : CloudMediaProvider,
  extras : T,
) -> @AndroidOs.Bundle raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_cloud_media_provider__on_get_media_collection_info.invoke_obj_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
pub fn CloudMediaProvider::on_get_media_collection_info_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider__on_open_media : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider", b"onOpenMedia", b"(Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// Returns the full size media item identified by `mediaId`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider#onOpenMedia(java.lang.String,%20android.os.Bundle,%20android.os.CancellationSignal)>
pub fn[T1 : @AndroidOs.IsBundle, T2 : @AndroidOs.IsCancellationSignal] CloudMediaProvider::on_open_media(
  self : CloudMediaProvider,
  media_id : String,
  extras : T1?,
  signal : T2?,
) -> @AndroidOs.ParcelFileDescriptor raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_cloud_media_provider__on_open_media.borrow_args(3)
  args.set_string(0, media_id)
  let held1 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_cloud_media_provider__on_open_media.invoke_obj(self.0, args)
  args.drop_locals()
  m_cloud_media_provider__on_open_media.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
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
pub fn CloudMediaProvider::on_open_media_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider__on_open_preview : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider", b"onOpenPreview", b"(Ljava/lang/String;Landroid/graphics/Point;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// Returns a thumbnail of `size` for a media item identified by `mediaId`
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider#onOpenPreview(java.lang.String,%20android.graphics.Point,%20android.os.Bundle,%20android.os.CancellationSignal)>
pub fn[
  T1 : @AndroidGraphics.IsPoint,
  T2 : @AndroidOs.IsBundle,
  T3 : @AndroidOs.IsCancellationSignal,
] CloudMediaProvider::on_open_preview(
  self : CloudMediaProvider,
  media_id : String,
  size : T1,
  extras : T2?,
  signal : T3?,
) -> @AndroidContentRes.AssetFileDescriptor raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_cloud_media_provider__on_open_preview.borrow_args(4)
  args.set_string(0, media_id)
  let held1 = size.as_point().as_jobject()
  args.set_obj(1, held1)
  let held2 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_cloud_media_provider__on_open_preview.invoke_obj(self.0, args)
  args.drop_locals()
  m_cloud_media_provider__on_open_preview.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.AssetFileDescriptor::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidContentRes.AssetFileDescriptor::from_jobject(obj)
  }
}

///|
pub fn CloudMediaProvider::on_open_preview_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider__on_query_albums : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider", b"onQueryAlbums", b"(Landroid/os/Bundle;)Landroid/database/Cursor;",
  false,
)

///|
/// Returns a cursor representing all album items in the media collection optionally filtered by `extras` and sorted in reverse chronological order of `CloudMediaProviderContract.AlbumColumns#DATE_TAKEN_MILLIS`,
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider#onQueryAlbums(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CloudMediaProvider::on_query_albums(
  self : CloudMediaProvider,
  extras : T,
) -> @AndroidDatabase.Cursor raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_cloud_media_provider__on_query_albums.invoke_obj_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidDatabase.Cursor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidDatabase.Cursor::from_jobject(obj)
  }
}

///|
pub fn CloudMediaProvider::on_query_albums_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider__on_query_deleted_media : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider", b"onQueryDeletedMedia", b"(Landroid/os/Bundle;)Landroid/database/Cursor;",
  false,
)

///|
/// Returns a `Cursor` representing all deleted media items in the entire media collection within the current provider version as returned by `#onGetMediaCollectionInfo`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider#onQueryDeletedMedia(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CloudMediaProvider::on_query_deleted_media(
  self : CloudMediaProvider,
  extras : T,
) -> @AndroidDatabase.Cursor raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_cloud_media_provider__on_query_deleted_media.invoke_obj_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidDatabase.Cursor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidDatabase.Cursor::from_jobject(obj)
  }
}

///|
pub fn CloudMediaProvider::on_query_deleted_media_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider__on_query_media : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider", b"onQueryMedia", b"(Landroid/os/Bundle;)Landroid/database/Cursor;",
  false,
)

///|
/// Returns a cursor representing all media items in the media collection optionally filtered by `extras` and sorted in reverse chronological order of `CloudMediaProviderContract.MediaColumns#DATE_TAKEN_MILLIS`,
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider#onQueryMedia(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CloudMediaProvider::on_query_media(
  self : CloudMediaProvider,
  extras : T,
) -> @AndroidDatabase.Cursor raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_cloud_media_provider__on_query_media.invoke_obj_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidDatabase.Cursor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidDatabase.Cursor::from_jobject(obj)
  }
}

///|
pub fn CloudMediaProvider::on_query_media_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider__open_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider", b"openFile", b"(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider#openFile(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] CloudMediaProvider::open_file(
  self : CloudMediaProvider,
  uri : T,
  mode : String,
) -> @AndroidOs.ParcelFileDescriptor raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_cloud_media_provider__open_file.borrow_args(2)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let value = m_cloud_media_provider__open_file.invoke_obj(self.0, args)
  args.drop_locals()
  m_cloud_media_provider__open_file.release_args()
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
pub fn CloudMediaProvider::open_file_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider__open_file_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider", b"openFile", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider#openFile(android.net.Uri,%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsCancellationSignal] CloudMediaProvider::open_file_cancellation_signal(
  self : CloudMediaProvider,
  uri : T0,
  mode : String,
  signal : T2?,
) -> @AndroidOs.ParcelFileDescriptor raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_cloud_media_provider__open_file_cancellation_signal.borrow_args(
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
  let value = m_cloud_media_provider__open_file_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_cloud_media_provider__open_file_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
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
pub fn CloudMediaProvider::open_file_cancellation_signal_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider__open_typed_asset_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider", b"openTypedAssetFile", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider#openTypedAssetFile(android.net.Uri,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsBundle] CloudMediaProvider::open_typed_asset_file(
  self : CloudMediaProvider,
  uri : T0,
  mime_type_filter : String,
  opts : T2?,
) -> @AndroidContentRes.AssetFileDescriptor raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_cloud_media_provider__open_typed_asset_file.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mime_type_filter)
  let held2 = match opts {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_cloud_media_provider__open_typed_asset_file.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_cloud_media_provider__open_typed_asset_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.AssetFileDescriptor::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidContentRes.AssetFileDescriptor::from_jobject(obj)
  }
}

///|
pub fn CloudMediaProvider::open_typed_asset_file_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider__open_typed_asset_file_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider", b"openTypedAssetFile", b"(Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider#openTypedAssetFile(android.net.Uri,%20java.lang.String,%20android.os.Bundle,%20android.os.CancellationSignal)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T2 : @AndroidOs.IsBundle,
  T3 : @AndroidOs.IsCancellationSignal,
] CloudMediaProvider::open_typed_asset_file_cancellation_signal(
  self : CloudMediaProvider,
  uri : T0,
  mime_type_filter : String,
  opts : T2?,
  signal : T3?,
) -> @AndroidContentRes.AssetFileDescriptor raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_cloud_media_provider__open_typed_asset_file_cancellation_signal.borrow_args(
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
  let value = m_cloud_media_provider__open_typed_asset_file_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_cloud_media_provider__open_typed_asset_file_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.AssetFileDescriptor::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidContentRes.AssetFileDescriptor::from_jobject(obj)
  }
}

///|
pub fn CloudMediaProvider::open_typed_asset_file_cancellation_signal_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider__query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider", b"query", b"(Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/database/Cursor;",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider#query(android.net.Uri,%20java.lang.String[],%20android.os.Bundle,%20android.os.CancellationSignal)>
pub fn[
  T0 : @AndroidNet.IsUri,
  T2 : @AndroidOs.IsBundle,
  T3 : @AndroidOs.IsCancellationSignal,
] CloudMediaProvider::query(
  self : CloudMediaProvider,
  uri : T0,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  query_args : T2?,
  cancellation_signal : T3?,
) -> @AndroidDatabase.Cursor raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_cloud_media_provider__query.borrow_args(4)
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
  let value = m_cloud_media_provider__query.invoke_obj(self.0, args)
  m_cloud_media_provider__query.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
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
pub fn CloudMediaProvider::query_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider__query_string_array_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider", b"query", b"(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider#query(android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] CloudMediaProvider::query_string_array_string_string(
  self : CloudMediaProvider,
  uri : T,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  sort_order : String?,
) -> @AndroidDatabase.Cursor raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_cloud_media_provider__query_string_array_string_string.borrow_args(
    5,
  )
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
  let value = m_cloud_media_provider__query_string_array_string_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_cloud_media_provider__query_string_array_string_string.release_args()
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
pub fn CloudMediaProvider::query_string_array_string_string_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider__query_string_array_string_string_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider", b"query", b"(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider#query(android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T5 : @AndroidOs.IsCancellationSignal] CloudMediaProvider::query_string_array_string_string_cancellation_signal(
  self : CloudMediaProvider,
  uri : T0,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  sort_order : String?,
  cancellation_signal : T5?,
) -> @AndroidDatabase.Cursor raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_cloud_media_provider__query_string_array_string_string_cancellation_signal.borrow_args(
    6,
  )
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
  let value = m_cloud_media_provider__query_string_array_string_string_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_cloud_media_provider__query_string_array_string_string_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held5)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidDatabase.Cursor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidDatabase.Cursor::from_jobject(obj)
  }
}

///|
pub fn CloudMediaProvider::query_string_array_string_string_cancellation_signal_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider__update_string_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider", b"update", b"(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I",
  false,
)

///|
/// Implementation is provided by the parent class.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider#update(android.net.Uri,%20android.content.ContentValues,%20java.lang.String,%20java.lang.String[])>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidContent.IsContentValues] CloudMediaProvider::update_string_array_string(
  self : CloudMediaProvider,
  uri : T0,
  values : T1,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_cloud_media_provider__update_string_array_string.borrow_args(4)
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
  let value = m_cloud_media_provider__update_string_array_string.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_cloud_media_provider__update_string_array_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn CloudMediaProvider::update_string_array_string_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] CloudMediaProvider::cast(
  obj : T,
) -> CloudMediaProvider? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Retrieves the Context this provider is running in.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getContext()>
pub fn CloudMediaProvider::context(
  self : CloudMediaProvider,
) -> @AndroidContent.Context? {
  self.as_content_provider().context()
}

///|
/// Retrieves a Non-Nullable Context this provider is running in, this is intended to be called after `#onCreate`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#requireContext()>
pub fn CloudMediaProvider::require_context(
  self : CloudMediaProvider,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_content_provider().require_context()
}

///|
/// Return the package name of the caller that initiated the request being processed on the current thread.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingPackage()>
pub fn CloudMediaProvider::calling_package(
  self : CloudMediaProvider,
) -> String? {
  self.as_content_provider().calling_package()
}

///|
/// Gets the attribution source of the calling app.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingAttributionSource()>
pub fn CloudMediaProvider::calling_attribution_source(
  self : CloudMediaProvider,
) -> @AndroidContent.AttributionSource? raise @JniRuntime.JniError {
  self.as_content_provider().calling_attribution_source()
}

///|
/// Return the attribution tag of the caller that initiated the request being processed on the current thread.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingAttributionTag()>
pub fn CloudMediaProvider::calling_attribution_tag(
  self : CloudMediaProvider,
) -> String? raise @JniRuntime.JniError {
  self.as_content_provider().calling_attribution_tag()
}

///|
/// Return the package name of the caller that initiated the request being processed on the current thread.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getCallingPackageUnchecked()>
pub fn CloudMediaProvider::calling_package_unchecked(
  self : CloudMediaProvider,
) -> String? raise @JniRuntime.JniError {
  self.as_content_provider().calling_package_unchecked()
}

///|
/// Called whenever the value of `#getCallingPackage()` changes, giving the provider an opportunity to invalidate any security related caching it may be performing.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onCallingPackageChanged()>
pub fn CloudMediaProvider::on_calling_package_changed(
  self : CloudMediaProvider,
) -> Unit raise @JniRuntime.JniError {
  self.as_content_provider().on_calling_package_changed()
}

///|
/// Reset the identity of the incoming IPC on the current thread.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#clearCallingIdentity()>
pub fn CloudMediaProvider::clear_calling_identity(
  self : CloudMediaProvider,
) -> @AndroidContent.ContentProvider_CallingIdentity raise @JniRuntime.JniError {
  self.as_content_provider().clear_calling_identity()
}

///|
/// Restore the identity of the incoming IPC on the current thread back to a previously identity that was returned by `#clearCallingIdentity`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#restoreCallingIdentity(android.content.ContentProvider.CallingIdentity)>
pub fn[T : @AndroidContent.IsContentProvider_CallingIdentity] CloudMediaProvider::restore_calling_identity(
  self : CloudMediaProvider,
  identity : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_content_provider().restore_calling_identity(identity)
}

///|
/// Change the permission required to read data from the content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#setReadPermission(java.lang.String)>
pub fn CloudMediaProvider::set_read_permission(
  self : CloudMediaProvider,
  permission : String?,
) -> Unit {
  self.as_content_provider().set_read_permission(permission)
}

///|
/// Return the name of the permission required for read-only access to this content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getReadPermission()>
pub fn CloudMediaProvider::read_permission(
  self : CloudMediaProvider,
) -> String? {
  self.as_content_provider().read_permission()
}

///|
/// Change the permission required to read and write data in the content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#setWritePermission(java.lang.String)>
pub fn CloudMediaProvider::set_write_permission(
  self : CloudMediaProvider,
  permission : String?,
) -> Unit {
  self.as_content_provider().set_write_permission(permission)
}

///|
/// Return the name of the permission required for read/write access to this content provider.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getWritePermission()>
pub fn CloudMediaProvider::write_permission(
  self : CloudMediaProvider,
) -> String? {
  self.as_content_provider().write_permission()
}

///|
/// Implement this to initialize your content provider on startup.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onCreate()>
pub fn CloudMediaProvider::on_create(self : CloudMediaProvider) -> Bool {
  self.as_content_provider().on_create()
}

///|
/// This method is always called on the application main thread, and must not perform lengthy operations.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] CloudMediaProvider::on_configuration_changed(
  self : CloudMediaProvider,
  new_config : T,
) -> Unit {
  self.as_content_provider().on_configuration_changed(new_config)
}

///|
/// This method is always called on the application main thread, and must not perform lengthy operations.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onLowMemory()>
pub fn CloudMediaProvider::on_low_memory(self : CloudMediaProvider) -> Unit {
  self.as_content_provider().on_low_memory()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#onTrimMemory(int)>
pub fn CloudMediaProvider::on_trim_memory(
  self : CloudMediaProvider,
  level : Int32,
) -> Unit {
  self.as_content_provider().on_trim_memory(level)
}

///|
/// Implement this to handle requests for MIME type of URIs, that does not need to reveal any internal information which should be protected by any permission.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getTypeAnonymous(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] CloudMediaProvider::get_type_anonymous(
  self : CloudMediaProvider,
  uri : T,
) -> String? raise @JniRuntime.JniError {
  self.as_content_provider().get_type_anonymous(uri)
}

///|
/// Remove canonicalization from canonical URIs previously returned by `#canonicalize`.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#uncanonicalize(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] CloudMediaProvider::uncanonicalize(
  self : CloudMediaProvider,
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
] CloudMediaProvider::refresh(
  self : CloudMediaProvider,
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
] CloudMediaProvider::insert_bundle(
  self : CloudMediaProvider,
  uri : T0,
  values : T1?,
  extras : T2?,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  self.as_content_provider().insert_bundle(uri, values, extras)
}

///|
/// Override this to handle requests to insert a set of new rows, or the default implementation will iterate over the values and call `#insert` on each of them.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#bulkInsert(android.net.Uri,%20android.content.ContentValues[])>
pub fn[T : @AndroidNet.IsUri] CloudMediaProvider::bulk_insert(
  self : CloudMediaProvider,
  uri : T,
  values : @JniRuntime.JObjectArray[@AndroidContent.ContentValues],
) -> Int32 {
  self.as_content_provider().bulk_insert(uri, values)
}

///|
/// Implement this to handle requests to delete one or more rows.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#delete(android.net.Uri,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidOs.IsBundle] CloudMediaProvider::delete_bundle(
  self : CloudMediaProvider,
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
] CloudMediaProvider::update_bundle(
  self : CloudMediaProvider,
  uri : T0,
  values : T1?,
  extras : T2?,
) -> Int32 raise @JniRuntime.JniError {
  self.as_content_provider().update_bundle(uri, values, extras)
}

///|
/// This is like `#openFile`, but can be implemented by providers that need to be able to return sub-sections of files, often assets inside of their .apk.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openAssetFile(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] CloudMediaProvider::open_asset_file(
  self : CloudMediaProvider,
  uri : T,
  mode : String,
) -> @AndroidContentRes.AssetFileDescriptor? raise @JniRuntime.JniError {
  self.as_content_provider().open_asset_file(uri, mode)
}

///|
/// This is like `#openFile`, but can be implemented by providers that need to be able to return sub-sections of files, often assets inside of their .apk.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#openAssetFile(android.net.Uri,%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsCancellationSignal] CloudMediaProvider::open_asset_file_cancellation_signal(
  self : CloudMediaProvider,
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
pub fn[T : @AndroidNet.IsUri] CloudMediaProvider::open_file_helper(
  self : CloudMediaProvider,
  uri : T,
  mode : String,
) -> @AndroidOs.ParcelFileDescriptor raise @JniRuntime.JniError {
  self.as_content_provider().open_file_helper(uri, mode)
}

///|
/// Called by a client to determine the types of data streams that this content provider supports for the given URI.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#getStreamTypes(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] CloudMediaProvider::get_stream_types(
  self : CloudMediaProvider,
  uri : T,
  mime_type_filter : String,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_content_provider().get_stream_types(uri, mime_type_filter)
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
] CloudMediaProvider::open_pipe_helper(
  self : CloudMediaProvider,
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
pub fn CloudMediaProvider::is_temporary(self : CloudMediaProvider) -> Bool {
  self.as_content_provider().is_temporary()
}

///|
/// Override this to handle requests to perform a batch of operations, or the default implementation will iterate over the operations and call `ContentProviderOperation#apply` on each of
/// signature: (Ljava/lang/String;Ljava/util/ArrayList<Landroid/content/ContentProviderOperation;>;)[Landroid/content/ContentProviderResult;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#applyBatch(java.lang.String,%20java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] CloudMediaProvider::apply_batch_string_array_list(
  self : CloudMediaProvider,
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
pub fn[T : @JavaUtil.IsArrayList] CloudMediaProvider::apply_batch(
  self : CloudMediaProvider,
  operations : T,
) -> @JniRuntime.JObjectArray[@AndroidContent.ContentProviderResult] raise @JniRuntime.JniError {
  self.as_content_provider().apply_batch(operations)
}

///|
/// Call a provider-defined method.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#call(java.lang.String,%20java.lang.String,%20java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CloudMediaProvider::call_string_bundle(
  self : CloudMediaProvider,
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
pub fn CloudMediaProvider::shutdown(self : CloudMediaProvider) -> Unit {
  self.as_content_provider().shutdown()
}

///|
/// Print the Provider's state into the given stream.
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider#dump(java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T0 : @JavaIo.IsFileDescriptor, T1 : @JavaIo.IsPrintWriter] CloudMediaProvider::dump(
  self : CloudMediaProvider,
  fd : T0,
  writer : T1,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  self.as_content_provider().dump(fd, writer, args_)
}
