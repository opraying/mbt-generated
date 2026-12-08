///|
/// The contract between the media provider and applications.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore>
/// java: android.provider.MediaStore
pub struct MediaStore(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore with fn from_jobject(obj) {
  MediaStore(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore with fn static_class_name() {
  Some(b"android/provider/MediaStore")
}

///|
pub impl Eq for MediaStore with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore with Eq::{equal, not_equal}

///|
pub extend MediaStore with Hash::{hash_combine, hash}

///|
pub extend MediaStore with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore with fn to_repr(self) {
  @debug.Repr::opaque_("MediaStore", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MediaStore with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore {
  fn as_media_store(Self) -> MediaStore
}

///|
pub impl IsMediaStore for MediaStore with fn as_media_store(self) {
  self
}

///|
pub extend MediaStore with IsMediaStore::{as_media_store}

///|
pub impl @JavaLang.IsObject for MediaStore with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#ACCESS_MEDIA_OWNER_PACKAGE_NAME_PERMISSION>
pub const MediaStore_ACCESS_MEDIA_OWNER_PACKAGE_NAME_PERMISSION : String = "com.android.providers.media.permission.ACCESS_MEDIA_OWNER_PACKAGE_NAME"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#ACTION_IMAGE_CAPTURE>
pub const MediaStore_ACTION_IMAGE_CAPTURE : String = "android.media.action.IMAGE_CAPTURE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#ACTION_IMAGE_CAPTURE_SECURE>
pub const MediaStore_ACTION_IMAGE_CAPTURE_SECURE : String = "android.media.action.IMAGE_CAPTURE_SECURE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#ACTION_PICK_IMAGES>
pub const MediaStore_ACTION_PICK_IMAGES : String = "android.provider.action.PICK_IMAGES"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#ACTION_PICK_IMAGES_SETTINGS>
pub const MediaStore_ACTION_PICK_IMAGES_SETTINGS : String = "android.provider.action.PICK_IMAGES_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#ACTION_REVIEW>
pub const MediaStore_ACTION_REVIEW : String = "android.provider.action.REVIEW"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#ACTION_REVIEW_SECURE>
pub const MediaStore_ACTION_REVIEW_SECURE : String = "android.provider.action.REVIEW_SECURE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#ACTION_VIDEO_CAPTURE>
pub const MediaStore_ACTION_VIDEO_CAPTURE : String = "android.media.action.VIDEO_CAPTURE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#AUTHORITY>
pub const MediaStore_AUTHORITY : String = "media"

///|
let f_media_store__authority_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/MediaStore", b"AUTHORITY_URI", b"Landroid/net/Uri;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#AUTHORITY_URI>
pub fn MediaStore::get_authority_uri() -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_media_store__authority_uri.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn MediaStore::authority_uri_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#EXTRA_ACCEPT_ORIGINAL_MEDIA_FORMAT>
pub const MediaStore_EXTRA_ACCEPT_ORIGINAL_MEDIA_FORMAT : String = "android.provider.extra.ACCEPT_ORIGINAL_MEDIA_FORMAT"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#EXTRA_BRIGHTNESS>
pub const MediaStore_EXTRA_BRIGHTNESS : String = "android.provider.extra.BRIGHTNESS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#EXTRA_DURATION_LIMIT>
pub const MediaStore_EXTRA_DURATION_LIMIT : String = "android.intent.extra.durationLimit"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#EXTRA_FINISH_ON_COMPLETION>
pub const MediaStore_EXTRA_FINISH_ON_COMPLETION : String = "android.intent.extra.finishOnCompletion"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#EXTRA_FULL_SCREEN>
pub const MediaStore_EXTRA_FULL_SCREEN : String = "android.intent.extra.fullScreen"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#EXTRA_MEDIA_ALBUM>
pub const MediaStore_EXTRA_MEDIA_ALBUM : String = "android.intent.extra.album"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#EXTRA_MEDIA_ARTIST>
pub const MediaStore_EXTRA_MEDIA_ARTIST : String = "android.intent.extra.artist"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#EXTRA_MEDIA_CAPABILITIES>
pub const MediaStore_EXTRA_MEDIA_CAPABILITIES : String = "android.provider.extra.MEDIA_CAPABILITIES"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#EXTRA_MEDIA_CAPABILITIES_UID>
pub const MediaStore_EXTRA_MEDIA_CAPABILITIES_UID : String = "android.provider.extra.MEDIA_CAPABILITIES_UID"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#EXTRA_MEDIA_FOCUS>
pub const MediaStore_EXTRA_MEDIA_FOCUS : String = "android.intent.extra.focus"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#EXTRA_MEDIA_GENRE>
pub const MediaStore_EXTRA_MEDIA_GENRE : String = "android.intent.extra.genre"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#EXTRA_MEDIA_PLAYLIST>
pub const MediaStore_EXTRA_MEDIA_PLAYLIST : String = "android.intent.extra.playlist"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#EXTRA_MEDIA_RADIO_CHANNEL>
pub const MediaStore_EXTRA_MEDIA_RADIO_CHANNEL : String = "android.intent.extra.radio_channel"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#EXTRA_MEDIA_TITLE>
pub const MediaStore_EXTRA_MEDIA_TITLE : String = "android.intent.extra.title"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#EXTRA_OUTPUT>
pub const MediaStore_EXTRA_OUTPUT : String = "output"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#EXTRA_PICK_IMAGES_ACCENT_COLOR>
pub const MediaStore_EXTRA_PICK_IMAGES_ACCENT_COLOR : String = "android.provider.extra.PICK_IMAGES_ACCENT_COLOR"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#EXTRA_PICK_IMAGES_IN_ORDER>
pub const MediaStore_EXTRA_PICK_IMAGES_IN_ORDER : String = "android.provider.extra.PICK_IMAGES_IN_ORDER"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#EXTRA_PICK_IMAGES_LAUNCH_TAB>
pub const MediaStore_EXTRA_PICK_IMAGES_LAUNCH_TAB : String = "android.provider.extra.PICK_IMAGES_LAUNCH_TAB"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#EXTRA_PICK_IMAGES_MAX>
pub const MediaStore_EXTRA_PICK_IMAGES_MAX : String = "android.provider.extra.PICK_IMAGES_MAX"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#EXTRA_SCREEN_ORIENTATION>
pub const MediaStore_EXTRA_SCREEN_ORIENTATION : String = "android.intent.extra.screenOrientation"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#EXTRA_SHOW_ACTION_ICONS>
pub const MediaStore_EXTRA_SHOW_ACTION_ICONS : String = "android.intent.extra.showActionIcons"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#EXTRA_SIZE_LIMIT>
pub const MediaStore_EXTRA_SIZE_LIMIT : String = "android.intent.extra.sizeLimit"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#EXTRA_VIDEO_QUALITY>
pub const MediaStore_EXTRA_VIDEO_QUALITY : String = "android.intent.extra.videoQuality"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#INTENT_ACTION_MEDIA_PLAY_FROM_SEARCH>
pub const MediaStore_INTENT_ACTION_MEDIA_PLAY_FROM_SEARCH : String = "android.media.action.MEDIA_PLAY_FROM_SEARCH"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#INTENT_ACTION_MEDIA_SEARCH>
pub const MediaStore_INTENT_ACTION_MEDIA_SEARCH : String = "android.intent.action.MEDIA_SEARCH"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#INTENT_ACTION_MUSIC_PLAYER>
pub const MediaStore_INTENT_ACTION_MUSIC_PLAYER : String = "android.intent.action.MUSIC_PLAYER"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#INTENT_ACTION_STILL_IMAGE_CAMERA>
pub const MediaStore_INTENT_ACTION_STILL_IMAGE_CAMERA : String = "android.media.action.STILL_IMAGE_CAMERA"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#INTENT_ACTION_STILL_IMAGE_CAMERA_SECURE>
pub const MediaStore_INTENT_ACTION_STILL_IMAGE_CAMERA_SECURE : String = "android.media.action.STILL_IMAGE_CAMERA_SECURE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#INTENT_ACTION_TEXT_OPEN_FROM_SEARCH>
pub const MediaStore_INTENT_ACTION_TEXT_OPEN_FROM_SEARCH : String = "android.media.action.TEXT_OPEN_FROM_SEARCH"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#INTENT_ACTION_VIDEO_CAMERA>
pub const MediaStore_INTENT_ACTION_VIDEO_CAMERA : String = "android.media.action.VIDEO_CAMERA"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#INTENT_ACTION_VIDEO_PLAY_FROM_SEARCH>
pub const MediaStore_INTENT_ACTION_VIDEO_PLAY_FROM_SEARCH : String = "android.media.action.VIDEO_PLAY_FROM_SEARCH"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#MATCH_DEFAULT>
pub const MediaStore_MATCH_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#MATCH_EXCLUDE>
pub const MediaStore_MATCH_EXCLUDE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#MATCH_INCLUDE>
pub const MediaStore_MATCH_INCLUDE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#MATCH_ONLY>
pub const MediaStore_MATCH_ONLY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#MEDIA_IGNORE_FILENAME>
pub const MediaStore_MEDIA_IGNORE_FILENAME : String = ".nomedia"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#MEDIA_SCANNER_VOLUME>
pub const MediaStore_MEDIA_SCANNER_VOLUME : String = "volume"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#META_DATA_REVIEW_GALLERY_PREWARM_SERVICE>
pub const MediaStore_META_DATA_REVIEW_GALLERY_PREWARM_SERVICE : String = "android.media.review_gallery_prewarm_service"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#META_DATA_STILL_IMAGE_CAMERA_PREWARM_SERVICE>
pub const MediaStore_META_DATA_STILL_IMAGE_CAMERA_PREWARM_SERVICE : String = "android.media.still_image_camera_preview_service"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#PICK_IMAGES_TAB_ALBUMS>
pub const MediaStore_PICK_IMAGES_TAB_ALBUMS : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#PICK_IMAGES_TAB_IMAGES>
pub const MediaStore_PICK_IMAGES_TAB_IMAGES : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#QUERY_ARG_INCLUDE_RECENTLY_UNMOUNTED_VOLUMES>
pub const MediaStore_QUERY_ARG_INCLUDE_RECENTLY_UNMOUNTED_VOLUMES : String = "android:query-arg-recently-unmounted-volumes"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#QUERY_ARG_LATEST_SELECTION_ONLY>
pub const MediaStore_QUERY_ARG_LATEST_SELECTION_ONLY : String = "android:query-arg-latest-selection-only"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#QUERY_ARG_MATCH_FAVORITE>
pub const MediaStore_QUERY_ARG_MATCH_FAVORITE : String = "android:query-arg-match-favorite"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#QUERY_ARG_MATCH_PENDING>
pub const MediaStore_QUERY_ARG_MATCH_PENDING : String = "android:query-arg-match-pending"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#QUERY_ARG_MATCH_TRASHED>
pub const MediaStore_QUERY_ARG_MATCH_TRASHED : String = "android:query-arg-match-trashed"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#QUERY_ARG_RELATED_URI>
pub const MediaStore_QUERY_ARG_RELATED_URI : String = "android:query-arg-related-uri"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#UNKNOWN_STRING>
pub const MediaStore_UNKNOWN_STRING : String = "<unknown>"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#VOLUME_EXTERNAL>
pub const MediaStore_VOLUME_EXTERNAL : String = "external"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#VOLUME_EXTERNAL_PRIMARY>
pub const MediaStore_VOLUME_EXTERNAL_PRIMARY : String = "external_primary"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#VOLUME_INTERNAL>
pub const MediaStore_VOLUME_INTERNAL : String = "internal"

///|
let m_media_store__can_manage_media : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"canManageMedia", b"(Landroid/content/Context;)Z",
  true,
)

///|
/// Returns whether the calling app is granted `android.Manifest.permission#MANAGE_MEDIA` or not.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#canManageMedia(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] MediaStore::can_manage_media(
  context : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_store__can_manage_media.invoke_static_bool_obj(
    context.as_context().as_jobject(),
  )
  value
}

///|
pub fn MediaStore::can_manage_media_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_store__create_delete_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"createDeleteRequest", b"(Landroid/content/ContentResolver;Ljava/util/Collection;)Landroid/app/PendingIntent;",
  true,
)

///|
/// Create a `PendingIntent` that will prompt the user to permanently delete the requested media items.
/// signature: (Landroid/content/ContentResolver;Ljava/util/Collection<Landroid/net/Uri;>;)Landroid/app/PendingIntent;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#createDeleteRequest(android.content.ContentResolver,%20java.util.Collection)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @JavaUtil.IsCollection] MediaStore::create_delete_request(
  resolver : T0,
  uris : T1,
) -> @JniRuntime.JObject raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_store__create_delete_request.borrow_args(2)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = uris.as_collection().as_jobject()
  args.set_obj(1, held1)
  let value = m_media_store__create_delete_request.invoke_static_obj(args)
  m_media_store__create_delete_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

///|
pub fn MediaStore::create_delete_request_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_store__create_favorite_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"createFavoriteRequest", b"(Landroid/content/ContentResolver;Ljava/util/Collection;Z)Landroid/app/PendingIntent;",
  true,
)

///|
/// Create a `PendingIntent` that will prompt the user to favorite the requested media items.
/// signature: (Landroid/content/ContentResolver;Ljava/util/Collection<Landroid/net/Uri;>;Z)Landroid/app/PendingIntent;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#createFavoriteRequest(android.content.ContentResolver,%20java.util.Collection,%20boolean)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @JavaUtil.IsCollection] MediaStore::create_favorite_request(
  resolver : T0,
  uris : T1,
  value : Bool,
) -> @JniRuntime.JObject raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_store__create_favorite_request.borrow_args(3)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = uris.as_collection().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, value)
  let value = m_media_store__create_favorite_request.invoke_static_obj(args)
  m_media_store__create_favorite_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

///|
pub fn MediaStore::create_favorite_request_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_store__create_trash_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"createTrashRequest", b"(Landroid/content/ContentResolver;Ljava/util/Collection;Z)Landroid/app/PendingIntent;",
  true,
)

///|
/// Create a `PendingIntent` that will prompt the user to trash the requested media items.
/// signature: (Landroid/content/ContentResolver;Ljava/util/Collection<Landroid/net/Uri;>;Z)Landroid/app/PendingIntent;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#createTrashRequest(android.content.ContentResolver,%20java.util.Collection,%20boolean)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @JavaUtil.IsCollection] MediaStore::create_trash_request(
  resolver : T0,
  uris : T1,
  value : Bool,
) -> @JniRuntime.JObject raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_store__create_trash_request.borrow_args(3)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = uris.as_collection().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, value)
  let value = m_media_store__create_trash_request.invoke_static_obj(args)
  m_media_store__create_trash_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

///|
pub fn MediaStore::create_trash_request_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_store__create_write_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"createWriteRequest", b"(Landroid/content/ContentResolver;Ljava/util/Collection;)Landroid/app/PendingIntent;",
  true,
)

///|
/// Create a `PendingIntent` that will prompt the user to grant your app write access for the requested media items.
/// signature: (Landroid/content/ContentResolver;Ljava/util/Collection<Landroid/net/Uri;>;)Landroid/app/PendingIntent;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#createWriteRequest(android.content.ContentResolver,%20java.util.Collection)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @JavaUtil.IsCollection] MediaStore::create_write_request(
  resolver : T0,
  uris : T1,
) -> @JniRuntime.JObject raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_store__create_write_request.borrow_args(2)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = uris.as_collection().as_jobject()
  args.set_obj(1, held1)
  let value = m_media_store__create_write_request.invoke_static_obj(args)
  m_media_store__create_write_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

///|
pub fn MediaStore::create_write_request_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_store__get_document_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"getDocumentUri", b"(Landroid/content/Context;Landroid/net/Uri;)Landroid/net/Uri;",
  true,
)

///|
/// Return a `DocumentsProvider` Uri that is an equivalent to the given `MediaStore` Uri.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#getDocumentUri(android.content.Context,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] MediaStore::get_document_uri(
  context : T0,
  media_uri : T1,
) -> @AndroidNet.Uri? {
  let args = m_media_store__get_document_uri.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = media_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_media_store__get_document_uri.invoke_static_obj(args)
  m_media_store__get_document_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_media_store__get_external_volume_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"getExternalVolumeNames", b"(Landroid/content/Context;)Ljava/util/Set;",
  true,
)

///|
/// Return list of all specific volume names that make up `#VOLUME_EXTERNAL`.
/// signature: (Landroid/content/Context;)Ljava/util/Set<Ljava/lang/String;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#getExternalVolumeNames(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] MediaStore::get_external_volume_names(
  context : T,
) -> @JavaUtil.Set[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_store__get_external_volume_names.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn MediaStore::get_external_volume_names_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_store__get_generation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"getGeneration", b"(Landroid/content/Context;Ljava/lang/String;)J",
  true,
)

///|
/// Return the latest generation value for the given volume.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#getGeneration(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] MediaStore::get_generation(
  context : T,
  volume_name : String,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_store__get_generation.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, volume_name)
  let value = m_media_store__get_generation.invoke_static_i64(args)
  args.drop_locals()
  m_media_store__get_generation.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn MediaStore::get_generation_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_store__get_media_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"getMediaUri", b"(Landroid/content/Context;Landroid/net/Uri;)Landroid/net/Uri;",
  true,
)

///|
/// Return a `MediaStore` Uri that is an equivalent to the given `DocumentsProvider` Uri.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#getMediaUri(android.content.Context,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] MediaStore::get_media_uri(
  context : T0,
  document_uri : T1,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_store__get_media_uri.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = document_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_media_store__get_media_uri.invoke_static_obj(args)
  m_media_store__get_media_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn MediaStore::get_media_uri_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_store__get_original_media_format_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"getOriginalMediaFormatFileDescriptor", b"(Landroid/content/Context;Landroid/os/ParcelFileDescriptor;)Landroid/os/ParcelFileDescriptor;",
  true,
)

///|
/// Returns `ParcelFileDescriptor` representing the original media file format for `fileDescriptor`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#getOriginalMediaFormatFileDescriptor(android.content.Context,%20android.os.ParcelFileDescriptor)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidOs.IsParcelFileDescriptor] MediaStore::get_original_media_format_file_descriptor(
  context : T0,
  file_descriptor : T1,
) -> @AndroidOs.ParcelFileDescriptor raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_media_store__get_original_media_format_file_descriptor.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = file_descriptor.as_parcel_file_descriptor().as_jobject()
  args.set_obj(1, held1)
  let value = m_media_store__get_original_media_format_file_descriptor.invoke_static_obj(
    args,
  )
  m_media_store__get_original_media_format_file_descriptor.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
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
pub fn MediaStore::get_original_media_format_file_descriptor_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_store__get_recent_external_volume_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"getRecentExternalVolumeNames", b"(Landroid/content/Context;)Ljava/util/Set;",
  true,
)

///|
/// Return list of all recent volume names that have been part of `#VOLUME_EXTERNAL`.
/// signature: (Landroid/content/Context;)Ljava/util/Set<Ljava/lang/String;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#getRecentExternalVolumeNames(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] MediaStore::get_recent_external_volume_names(
  context : T,
) -> @JavaUtil.Set[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_store__get_recent_external_volume_names.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn MediaStore::get_recent_external_volume_names_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_store__get_redacted_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"getRedactedUri", b"(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/net/Uri;",
  true,
)

///|
/// Returns an EXIF redacted version of `uri` i.e.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#getRedactedUri(android.content.ContentResolver,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] MediaStore::get_redacted_uri(
  resolver : T0,
  uri : T1,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_media_store__get_redacted_uri.borrow_args(2)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_media_store__get_redacted_uri.invoke_static_obj(args)
  m_media_store__get_redacted_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn MediaStore::get_redacted_uri_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_store__get_redacted_uri_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"getRedactedUri", b"(Landroid/content/ContentResolver;Ljava/util/List;)Ljava/util/List;",
  true,
)

///|
/// Returns a list of EXIF redacted version of `uris` i.e.
/// signature: (Landroid/content/ContentResolver;Ljava/util/List<Landroid/net/Uri;>;)Ljava/util/List<Landroid/net/Uri;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#getRedactedUri(android.content.ContentResolver,%20java.util.List)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @JavaUtil.IsList] MediaStore::get_redacted_uri_list(
  resolver : T0,
  uris : T1,
) -> @JavaUtil.List[@AndroidNet.Uri] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_media_store__get_redacted_uri_list.borrow_args(2)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = uris.as_list().as_jobject()
  args.set_obj(1, held1)
  let value = m_media_store__get_redacted_uri_list.invoke_static_obj(args)
  m_media_store__get_redacted_uri_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn MediaStore::get_redacted_uri_list_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_store__get_require_original : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"getRequireOriginal", b"(Landroid/net/Uri;)Z",
  true,
)

///|
/// Return if the caller requires the original file contents when calling `ContentResolver#openFileDescriptor(Uri, String)`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#getRequireOriginal(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] MediaStore::get_require_original(
  uri : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_store__get_require_original.invoke_static_bool_obj(
    uri.as_uri().as_jobject(),
  )
  value
}

///|
pub fn MediaStore::get_require_original_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_store__get_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"getVersion", b"(Landroid/content/Context;)Ljava/lang/String;",
  true,
)

///|
/// Return an opaque version string describing the `MediaStore` state.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#getVersion(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] MediaStore::get_version(
  context : T,
) -> String {
  let value = m_media_store__get_version.invoke_static_string_obj(
    context.as_context().as_jobject(),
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
let m_media_store__get_version_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"getVersion", b"(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Return an opaque version string describing the `MediaStore` state.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#getVersion(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] MediaStore::get_version_string(
  context : T,
  volume_name : String,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_store__get_version_string.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, volume_name)
  let value = m_media_store__get_version_string.invoke_static_string(args)
  args.drop_locals()
  m_media_store__get_version_string.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn MediaStore::get_version_string_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_store__get_volume_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"getVolumeName", b"(Landroid/net/Uri;)Ljava/lang/String;",
  true,
)

///|
/// Return the volume name that the given `Uri` references.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#getVolumeName(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] MediaStore::get_volume_name(
  uri : T,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_store__get_volume_name.invoke_static_string_obj(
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
pub fn MediaStore::get_volume_name_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_store__is_current_cloud_media_provider_authority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"isCurrentCloudMediaProviderAuthority", b"(Landroid/content/ContentResolver;Ljava/lang/String;)Z",
  true,
)

///|
/// Returns `true` if and only if the caller with `authority` is the currently enabled `CloudMediaProvider`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#isCurrentCloudMediaProviderAuthority(android.content.ContentResolver,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] MediaStore::is_current_cloud_media_provider_authority(
  resolver : T,
  authority : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_media_store__is_current_cloud_media_provider_authority.borrow_args(
    2,
  )
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, authority)
  let value = m_media_store__is_current_cloud_media_provider_authority.invoke_static_bool(
    args,
  )
  args.drop_locals()
  m_media_store__is_current_cloud_media_provider_authority.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn MediaStore::is_current_cloud_media_provider_authority_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_media_store__is_current_system_gallery : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"isCurrentSystemGallery", b"(Landroid/content/ContentResolver;ILjava/lang/String;)Z",
  true,
)

///|
/// Returns true if the given application is the current system gallery of the device.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#isCurrentSystemGallery(android.content.ContentResolver,%20int,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] MediaStore::is_current_system_gallery(
  resolver : T,
  uid : Int32,
  package_name : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_media_store__is_current_system_gallery.borrow_args(3)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, uid)
  args.set_string(2, package_name)
  let value = m_media_store__is_current_system_gallery.invoke_static_bool(args)
  args.drop_locals()
  m_media_store__is_current_system_gallery.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn MediaStore::is_current_system_gallery_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_store__is_supported_cloud_media_provider_authority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"isSupportedCloudMediaProviderAuthority", b"(Landroid/content/ContentResolver;Ljava/lang/String;)Z",
  true,
)

///|
/// Returns `true` if and only if the caller with `authority` is a supported `CloudMediaProvider`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#isSupportedCloudMediaProviderAuthority(android.content.ContentResolver,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] MediaStore::is_supported_cloud_media_provider_authority(
  resolver : T,
  authority : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_media_store__is_supported_cloud_media_provider_authority.borrow_args(
    2,
  )
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, authority)
  let value = m_media_store__is_supported_cloud_media_provider_authority.invoke_static_bool(
    args,
  )
  args.drop_locals()
  m_media_store__is_supported_cloud_media_provider_authority.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn MediaStore::is_supported_cloud_media_provider_authority_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_media_store__media_scanner_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"getMediaScannerUri", b"()Landroid/net/Uri;",
  true,
)

///|
/// Uri for querying the state of the media scanner.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#getMediaScannerUri()>
pub fn MediaStore::media_scanner_uri() -> @AndroidNet.Uri? {
  let value = m_media_store__media_scanner_uri.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_media_store__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#MediaStore()>
pub fn MediaStore::new() -> MediaStore {
  let made = m_media_store__new.invoke_new_0()
  match made {
    Some(obj) => MediaStore::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaStore::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_store__notify_cloud_media_changed_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"notifyCloudMediaChangedEvent", b"(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)V",
  true,
)

///|
/// Notifies the OS about a cloud media event requiring a full or incremental media collection sync for the currently enabled cloud provider, `authority`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#notifyCloudMediaChangedEvent(android.content.ContentResolver,%20java.lang.String,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] MediaStore::notify_cloud_media_changed_event(
  resolver : T,
  authority : String,
  current_media_collection_id : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_media_store__notify_cloud_media_changed_event.borrow_args(3)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, authority)
  args.set_string(2, current_media_collection_id)
  m_media_store__notify_cloud_media_changed_event.invoke_static_void(args)
  args.drop_locals()
  m_media_store__notify_cloud_media_changed_event.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn MediaStore::notify_cloud_media_changed_event_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_media_store__pick_images_max_limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"getPickImagesMaxLimit", b"()I", true,
)

///|
/// The maximum limit for the number of items that can be selected using `MediaStore#ACTION_PICK_IMAGES` when launched in multiple selection mode.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#getPickImagesMaxLimit()>
pub fn MediaStore::pick_images_max_limit() -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_media_store__pick_images_max_limit.invoke_static_i32_0()
  value
}

///|
pub fn MediaStore::pick_images_max_limit_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_media_store__set_include_pending : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"setIncludePending", b"(Landroid/net/Uri;)Landroid/net/Uri;",
  true,
)

///|
/// Update the given `Uri` to also include any pending media items from calls such as `ContentResolver#query(Uri, String[], Bundle, CancellationSignal)`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#setIncludePending(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] MediaStore::set_include_pending(
  uri : T,
) -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_store__set_include_pending.invoke_static_obj_obj(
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
pub fn MediaStore::set_include_pending_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_store__set_require_original : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore", b"setRequireOriginal", b"(Landroid/net/Uri;)Landroid/net/Uri;",
  true,
)

///|
/// Update the given `Uri` to indicate that the caller requires the original file contents when calling `ContentResolver#openFileDescriptor(Uri, String)`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore#setRequireOriginal(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] MediaStore::set_require_original(
  uri : T,
) -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_store__set_require_original.invoke_static_obj_obj(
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
pub fn MediaStore::set_require_original_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore::cast(obj : T) -> MediaStore? {
  @JniRuntime.cast(obj.as_jobject())
}
