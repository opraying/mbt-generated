///|
/// This class provides utility methods to obtain thumbnails for various `Images` items.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Thumbnails>
/// java: android.provider.MediaStore$Images$Thumbnails
pub struct MediaStore_Images_Thumbnails(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_Images_Thumbnails with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Images_Thumbnails with fn from_jobject(
  obj,
) {
  MediaStore_Images_Thumbnails(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Images_Thumbnails with fn static_class_name() {
  Some(b"android/provider/MediaStore$Images$Thumbnails")
}

///|
pub impl Eq for MediaStore_Images_Thumbnails with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_Images_Thumbnails with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_Images_Thumbnails with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_Images_Thumbnails with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_Images_Thumbnails with Eq::{equal, not_equal}

///|
pub extend MediaStore_Images_Thumbnails with Hash::{hash_combine, hash}

///|
pub extend MediaStore_Images_Thumbnails with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_Images_Thumbnails with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_Images_Thumbnails",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_Images_Thumbnails with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_Images_Thumbnails {
  fn as_media_store_images_thumbnails(Self) -> MediaStore_Images_Thumbnails
}

///|
pub impl IsMediaStore_Images_Thumbnails for MediaStore_Images_Thumbnails with fn as_media_store_images_thumbnails(
  self,
) {
  self
}

///|
pub extend MediaStore_Images_Thumbnails with IsMediaStore_Images_Thumbnails::{
  as_media_store_images_thumbnails,
}

///|
pub impl IsBaseColumns for MediaStore_Images_Thumbnails with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Images_Thumbnails with IsBaseColumns::{as_base_columns}

///|
pub impl @JavaLang.IsObject for MediaStore_Images_Thumbnails with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_Images_Thumbnails with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Thumbnails#DATA>
pub const MediaStore_Images_Thumbnails_DATA : String = "_data"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Thumbnails#DEFAULT_SORT_ORDER>
pub const MediaStore_Images_Thumbnails_DEFAULT_SORT_ORDER : String = "image_id ASC"

///|
let f_media_store_images_thumbnails__external_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/MediaStore$Images$Thumbnails", b"EXTERNAL_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Thumbnails#EXTERNAL_CONTENT_URI>
pub fn MediaStore_Images_Thumbnails::get_external_content_uri() -> @AndroidNet.Uri? {
  match f_media_store_images_thumbnails__external_content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Thumbnails#FULL_SCREEN_KIND>
pub const MediaStore_Images_Thumbnails_FULL_SCREEN_KIND : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Thumbnails#HEIGHT>
pub const MediaStore_Images_Thumbnails_HEIGHT : String = "height"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Thumbnails#IMAGE_ID>
pub const MediaStore_Images_Thumbnails_IMAGE_ID : String = "image_id"

///|
let f_media_store_images_thumbnails__internal_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/MediaStore$Images$Thumbnails", b"INTERNAL_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Thumbnails#INTERNAL_CONTENT_URI>
pub fn MediaStore_Images_Thumbnails::get_internal_content_uri() -> @AndroidNet.Uri? {
  match f_media_store_images_thumbnails__internal_content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Thumbnails#KIND>
pub const MediaStore_Images_Thumbnails_KIND : String = "kind"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Thumbnails#MICRO_KIND>
pub const MediaStore_Images_Thumbnails_MICRO_KIND : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Thumbnails#MINI_KIND>
pub const MediaStore_Images_Thumbnails_MINI_KIND : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Thumbnails#THUMB_DATA>
pub const MediaStore_Images_Thumbnails_THUMB_DATA : String = "thumb_data"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Thumbnails#WIDTH>
pub const MediaStore_Images_Thumbnails_WIDTH : String = "width"

///|
let m_media_store_images_thumbnails__cancel_thumbnail_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Images$Thumbnails", b"cancelThumbnailRequest", b"(Landroid/content/ContentResolver;J)V",
  true,
)

///|
/// Cancel any outstanding `#getThumbnail` requests, causing them to return by throwing a `OperationCanceledException`.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Thumbnails#cancelThumbnailRequest(android.content.ContentResolver,%20long)>
pub fn[T : @AndroidContent.IsContentResolver] MediaStore_Images_Thumbnails::cancel_thumbnail_request(
  cr : T,
  orig_id : Int64,
) -> Unit {
  let args = m_media_store_images_thumbnails__cancel_thumbnail_request.borrow_args(
    2,
  )
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, orig_id)
  m_media_store_images_thumbnails__cancel_thumbnail_request.invoke_static_void(
    args,
  )
  m_media_store_images_thumbnails__cancel_thumbnail_request.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_media_store_images_thumbnails__cancel_thumbnail_request_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Images$Thumbnails", b"cancelThumbnailRequest", b"(Landroid/content/ContentResolver;JJ)V",
  true,
)

///|
/// Cancel any outstanding `#getThumbnail` requests, causing them to return by throwing a `OperationCanceledException`.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Thumbnails#cancelThumbnailRequest(android.content.ContentResolver,%20long,%20long)>
pub fn[T : @AndroidContent.IsContentResolver] MediaStore_Images_Thumbnails::cancel_thumbnail_request_long(
  cr : T,
  orig_id : Int64,
  group_id : Int64,
) -> Unit {
  let args = m_media_store_images_thumbnails__cancel_thumbnail_request_long.borrow_args(
    3,
  )
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, orig_id)
  args.set_i64(2, group_id)
  m_media_store_images_thumbnails__cancel_thumbnail_request_long.invoke_static_void(
    args,
  )
  m_media_store_images_thumbnails__cancel_thumbnail_request_long.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_media_store_images_thumbnails__get_content_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Images$Thumbnails", b"getContentUri", b"(Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Get the content:// style URI for the image media table on the given volume.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Thumbnails#getContentUri(java.lang.String)>
pub fn MediaStore_Images_Thumbnails::get_content_uri(
  volume_name : String,
) -> @AndroidNet.Uri? {
  let args = m_media_store_images_thumbnails__get_content_uri.borrow_args(1)
  args.set_string(0, volume_name)
  let value = m_media_store_images_thumbnails__get_content_uri.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_media_store_images_thumbnails__get_content_uri.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_media_store_images_thumbnails__get_kind_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Images$Thumbnails", b"getKindSize", b"(I)Landroid/util/Size;",
  true,
)

///|
/// Return the typical `Size` (in pixels) used internally when the given thumbnail kind is requested.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Thumbnails#getKindSize(int)>
pub fn MediaStore_Images_Thumbnails::get_kind_size(
  kind : Int32,
) -> @AndroidUtil.Size raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_store_images_thumbnails__get_kind_size.invoke_static_obj_i32(
    kind,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidUtil.Size::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidUtil.Size::from_jobject(obj)
  }
}

///|
pub fn MediaStore_Images_Thumbnails::get_kind_size_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_store_images_thumbnails__get_thumbnail : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Images$Thumbnails", b"getThumbnail", b"(Landroid/content/ContentResolver;JILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Return thumbnail representing a specific image item.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Thumbnails#getThumbnail(android.content.ContentResolver,%20long,%20int,%20android.graphics.BitmapFactory.Options)>
pub fn[
  T0 : @AndroidContent.IsContentResolver,
  T3 : @AndroidGraphics.IsBitmapFactory_Options,
] MediaStore_Images_Thumbnails::get_thumbnail(
  cr : T0,
  image_id : Int64,
  kind : Int32,
  options : T3,
) -> @AndroidGraphics.Bitmap? {
  let args = m_media_store_images_thumbnails__get_thumbnail.borrow_args(4)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, image_id)
  args.set_i32(2, kind)
  let held3 = options.as_bitmap_factory_options().as_jobject()
  args.set_obj(3, held3)
  let value = m_media_store_images_thumbnails__get_thumbnail.invoke_static_obj(
    args,
  )
  m_media_store_images_thumbnails__get_thumbnail.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_media_store_images_thumbnails__get_thumbnail_long_int_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Images$Thumbnails", b"getThumbnail", b"(Landroid/content/ContentResolver;JJILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Return thumbnail representing a specific image item.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Thumbnails#getThumbnail(android.content.ContentResolver,%20long,%20long,%20int,%20android.graphics.BitmapFactory.Options)>
pub fn[
  T0 : @AndroidContent.IsContentResolver,
  T4 : @AndroidGraphics.IsBitmapFactory_Options,
] MediaStore_Images_Thumbnails::get_thumbnail_long_int_options(
  cr : T0,
  image_id : Int64,
  group_id : Int64,
  kind : Int32,
  options : T4,
) -> @AndroidGraphics.Bitmap? {
  let args = m_media_store_images_thumbnails__get_thumbnail_long_int_options.borrow_args(
    5,
  )
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, image_id)
  args.set_i64(2, group_id)
  args.set_i32(3, kind)
  let held4 = options.as_bitmap_factory_options().as_jobject()
  args.set_obj(4, held4)
  let value = m_media_store_images_thumbnails__get_thumbnail_long_int_options.invoke_static_obj(
    args,
  )
  m_media_store_images_thumbnails__get_thumbnail_long_int_options.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held4)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_media_store_images_thumbnails__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Images$Thumbnails", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Thumbnails#Thumbnails()>
pub fn MediaStore_Images_Thumbnails::new() -> MediaStore_Images_Thumbnails {
  let made = m_media_store_images_thumbnails__new.invoke_new_0()
  match made {
    Some(obj) => MediaStore_Images_Thumbnails::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaStore_Images_Thumbnails::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_store_images_thumbnails__query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Images$Thumbnails", b"query", b"(Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;)Landroid/database/Cursor;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Thumbnails#query(android.content.ContentResolver,%20android.net.Uri,%20java.lang.String[])>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] MediaStore_Images_Thumbnails::query(
  cr : T0,
  uri : T1,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> @AndroidDatabase.Cursor? {
  let args = m_media_store_images_thumbnails__query.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = projection.as_jobject()
  args.set_obj(2, held2)
  let value = m_media_store_images_thumbnails__query.invoke_static_obj(args)
  m_media_store_images_thumbnails__query.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_media_store_images_thumbnails__query_mini_thumbnail : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Images$Thumbnails", b"queryMiniThumbnail", b"(Landroid/content/ContentResolver;JI[Ljava/lang/String;)Landroid/database/Cursor;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Thumbnails#queryMiniThumbnail(android.content.ContentResolver,%20long,%20int,%20java.lang.String[])>
pub fn[T : @AndroidContent.IsContentResolver] MediaStore_Images_Thumbnails::query_mini_thumbnail(
  cr : T,
  orig_id : Int64,
  kind : Int32,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> @AndroidDatabase.Cursor? {
  let args = m_media_store_images_thumbnails__query_mini_thumbnail.borrow_args(
    4,
  )
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, orig_id)
  args.set_i32(2, kind)
  let held3 = projection.as_jobject()
  args.set_obj(3, held3)
  let value = m_media_store_images_thumbnails__query_mini_thumbnail.invoke_static_obj(
    args,
  )
  m_media_store_images_thumbnails__query_mini_thumbnail.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_media_store_images_thumbnails__query_mini_thumbnails : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Images$Thumbnails", b"queryMiniThumbnails", b"(Landroid/content/ContentResolver;Landroid/net/Uri;I[Ljava/lang/String;)Landroid/database/Cursor;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Thumbnails#queryMiniThumbnails(android.content.ContentResolver,%20android.net.Uri,%20int,%20java.lang.String[])>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] MediaStore_Images_Thumbnails::query_mini_thumbnails(
  cr : T0,
  uri : T1,
  kind : Int32,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> @AndroidDatabase.Cursor? {
  let args = m_media_store_images_thumbnails__query_mini_thumbnails.borrow_args(
    4,
  )
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, kind)
  let held3 = projection.as_jobject()
  args.set_obj(3, held3)
  let value = m_media_store_images_thumbnails__query_mini_thumbnails.invoke_static_obj(
    args,
  )
  m_media_store_images_thumbnails__query_mini_thumbnails.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_Images_Thumbnails::cast(
  obj : T,
) -> MediaStore_Images_Thumbnails? {
  @JniRuntime.cast(obj.as_jobject())
}
