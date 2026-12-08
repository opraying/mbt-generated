///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Media>
/// java: android.provider.MediaStore$Images$Media
pub struct MediaStore_Images_Media(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_Images_Media with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Images_Media with fn from_jobject(
  obj,
) {
  MediaStore_Images_Media(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Images_Media with fn static_class_name() {
  Some(b"android/provider/MediaStore$Images$Media")
}

///|
pub impl Eq for MediaStore_Images_Media with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_Images_Media with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_Images_Media with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_Images_Media with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_Images_Media with Eq::{equal, not_equal}

///|
pub extend MediaStore_Images_Media with Hash::{hash_combine, hash}

///|
pub extend MediaStore_Images_Media with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_Images_Media with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_Images_Media",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_Images_Media with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_Images_Media {
  fn as_media_store_images_media(Self) -> MediaStore_Images_Media
}

///|
pub impl IsMediaStore_Images_Media for MediaStore_Images_Media with fn as_media_store_images_media(
  self,
) {
  self
}

///|
pub extend MediaStore_Images_Media with IsMediaStore_Images_Media::{
  as_media_store_images_media,
}

///|
pub impl IsBaseColumns for MediaStore_Images_Media with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Images_Media with IsBaseColumns::{as_base_columns}

///|
pub impl IsMediaStore_Images_ImageColumns for MediaStore_Images_Media with fn as_media_store_images_image_columns(
  self,
) {
  MediaStore_Images_ImageColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Images_Media with IsMediaStore_Images_ImageColumns::{
  as_media_store_images_image_columns,
}

///|
pub impl IsMediaStore_MediaColumns for MediaStore_Images_Media with fn as_media_store_media_columns(
  self,
) {
  MediaStore_MediaColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Images_Media with IsMediaStore_MediaColumns::{
  as_media_store_media_columns,
}

///|
pub impl @JavaLang.IsObject for MediaStore_Images_Media with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_Images_Media with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Media#CONTENT_TYPE>
pub const MediaStore_Images_Media_CONTENT_TYPE : String = "vnd.android.cursor.dir/image"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Media#DEFAULT_SORT_ORDER>
pub const MediaStore_Images_Media_DEFAULT_SORT_ORDER : String = "bucket_display_name"

///|
let f_media_store_images_media__external_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/MediaStore$Images$Media", b"EXTERNAL_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Media#EXTERNAL_CONTENT_URI>
pub fn MediaStore_Images_Media::get_external_content_uri() -> @AndroidNet.Uri? {
  match f_media_store_images_media__external_content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_media_store_images_media__internal_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/MediaStore$Images$Media", b"INTERNAL_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Media#INTERNAL_CONTENT_URI>
pub fn MediaStore_Images_Media::get_internal_content_uri() -> @AndroidNet.Uri? {
  match f_media_store_images_media__internal_content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_media_store_images_media__get_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Images$Media", b"getBitmap", b"(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Retrieves an image for the given url as a `Bitmap`.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Media#getBitmap(android.content.ContentResolver,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] MediaStore_Images_Media::get_bitmap(
  cr : T0,
  url : T1,
) -> @AndroidGraphics.Bitmap? raise @JniRuntime.JniError {
  let args = m_media_store_images_media__get_bitmap.borrow_args(2)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = url.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_media_store_images_media__get_bitmap.invoke_static_obj(args)
  m_media_store_images_media__get_bitmap.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_media_store_images_media__get_content_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Images$Media", b"getContentUri", b"(Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Get the content:// style URI for the image media table on the given volume.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Media#getContentUri(java.lang.String)>
pub fn MediaStore_Images_Media::get_content_uri(
  volume_name : String,
) -> @AndroidNet.Uri? {
  let args = m_media_store_images_media__get_content_uri.borrow_args(1)
  args.set_string(0, volume_name)
  let value = m_media_store_images_media__get_content_uri.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_media_store_images_media__get_content_uri.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_media_store_images_media__get_content_uri_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Images$Media", b"getContentUri", b"(Ljava/lang/String;J)Landroid/net/Uri;",
  true,
)

///|
/// Get the content:// style URI for a single row in the images table on the given volume.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Media#getContentUri(java.lang.String,%20long)>
pub fn MediaStore_Images_Media::get_content_uri_long(
  volume_name : String,
  id : Int64,
) -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_store_images_media__get_content_uri_long.borrow_args(2)
  args.set_string(0, volume_name)
  args.set_i64(1, id)
  let value = m_media_store_images_media__get_content_uri_long.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_media_store_images_media__get_content_uri_long.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn MediaStore_Images_Media::get_content_uri_long_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_store_images_media__insert_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Images$Media", b"insertImage", b"(Landroid/content/ContentResolver;Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Insert an image and create a thumbnail for it.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Media#insertImage(android.content.ContentResolver,%20android.graphics.Bitmap,%20java.lang.String,%20java.lang.String)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidGraphics.IsBitmap] MediaStore_Images_Media::insert_image(
  cr : T0,
  source : T1,
  title : String,
  description : String,
) -> String? {
  let args = m_media_store_images_media__insert_image.borrow_args(4)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = source.as_bitmap().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, title)
  args.set_string(3, description)
  let value = m_media_store_images_media__insert_image.invoke_static_string(
    args,
  )
  args.drop_locals()
  m_media_store_images_media__insert_image.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_media_store_images_media__insert_image_string_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Images$Media", b"insertImage", b"(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Insert an image and create a thumbnail for it.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Media#insertImage(android.content.ContentResolver,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] MediaStore_Images_Media::insert_image_string_string_string(
  cr : T,
  image_path : String,
  name : String,
  description : String,
) -> String? raise @JniRuntime.JniError {
  let args = m_media_store_images_media__insert_image_string_string_string.borrow_args(
    4,
  )
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, image_path)
  args.set_string(2, name)
  args.set_string(3, description)
  let value = m_media_store_images_media__insert_image_string_string_string.invoke_static_string(
    args,
  )
  args.drop_locals()
  m_media_store_images_media__insert_image_string_string_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_media_store_images_media__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Images$Media", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Media#Media()>
pub fn MediaStore_Images_Media::new() -> MediaStore_Images_Media {
  let made = m_media_store_images_media__new.invoke_new_0()
  match made {
    Some(obj) => MediaStore_Images_Media::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaStore_Images_Media::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_store_images_media__query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Images$Media", b"query", b"(Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;)Landroid/database/Cursor;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Media#query(android.content.ContentResolver,%20android.net.Uri,%20java.lang.String[])>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] MediaStore_Images_Media::query(
  cr : T0,
  uri : T1,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> @AndroidDatabase.Cursor? {
  let args = m_media_store_images_media__query.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = projection.as_jobject()
  args.set_obj(2, held2)
  let value = m_media_store_images_media__query.invoke_static_obj(args)
  m_media_store_images_media__query.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_media_store_images_media__query_string_array_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Images$Media", b"query", b"(Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Media#query(android.content.ContentResolver,%20android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] MediaStore_Images_Media::query_string_array_string_string(
  cr : T0,
  uri : T1,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
  selection : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
  order_by : String,
) -> @AndroidDatabase.Cursor? {
  let args = m_media_store_images_media__query_string_array_string_string.borrow_args(
    6,
  )
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = projection.as_jobject()
  args.set_obj(2, held2)
  args.set_string(3, selection)
  let held4 = selection_args.as_jobject()
  args.set_obj(4, held4)
  args.set_string(5, order_by)
  let value = m_media_store_images_media__query_string_array_string_string.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_media_store_images_media__query_string_array_string_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_media_store_images_media__query_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Images$Media", b"query", b"(Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.Media#query(android.content.ContentResolver,%20android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] MediaStore_Images_Media::query_string_string(
  cr : T0,
  uri : T1,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
  where_ : String,
  order_by : String,
) -> @AndroidDatabase.Cursor? {
  let args = m_media_store_images_media__query_string_string.borrow_args(5)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = projection.as_jobject()
  args.set_obj(2, held2)
  args.set_string(3, where_)
  args.set_string(4, order_by)
  let value = m_media_store_images_media__query_string_string.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_media_store_images_media__query_string_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_Images_Media::cast(
  obj : T,
) -> MediaStore_Images_Media? {
  @JniRuntime.cast(obj.as_jobject())
}
