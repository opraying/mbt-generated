///|
/// Use to build MediaMetadata objects.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata.Builder>
/// java: android.media.MediaMetadata$Builder
pub struct MediaMetadata_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaMetadata_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaMetadata_Builder with fn from_jobject(
  obj,
) {
  MediaMetadata_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaMetadata_Builder with fn static_class_name() {
  Some(b"android/media/MediaMetadata$Builder")
}

///|
pub impl Eq for MediaMetadata_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaMetadata_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaMetadata_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaMetadata_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaMetadata_Builder with Eq::{equal, not_equal}

///|
pub extend MediaMetadata_Builder with Hash::{hash_combine, hash}

///|
pub extend MediaMetadata_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaMetadata_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaMetadata_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaMetadata_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaMetadata_Builder {
  fn as_media_metadata_builder(Self) -> MediaMetadata_Builder
}

///|
pub impl IsMediaMetadata_Builder for MediaMetadata_Builder with fn as_media_metadata_builder(
  self,
) {
  self
}

///|
pub extend MediaMetadata_Builder with IsMediaMetadata_Builder::{
  as_media_metadata_builder,
}

///|
pub impl @JavaLang.IsObject for MediaMetadata_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaMetadata_Builder with @JavaLang.IsObject::{as_object}

///|
let m_media_metadata_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadata$Builder", b"build", b"()Landroid/media/MediaMetadata;",
  false,
)

///|
/// Creates a `MediaMetadata` instance with the specified fields.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata.Builder#build()>
pub fn MediaMetadata_Builder::build(
  self : MediaMetadata_Builder,
) -> MediaMetadata? {
  let value = m_media_metadata_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MediaMetadata::from_jobject(obj))
  }
}

///|
let m_media_metadata_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadata$Builder", b"<init>", b"()V", false,
)

///|
/// Create an empty Builder.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata.Builder#Builder()>
pub fn MediaMetadata_Builder::new() -> MediaMetadata_Builder {
  let made = m_media_metadata_builder__new.invoke_new_0()
  match made {
    Some(obj) => MediaMetadata_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaMetadata_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_metadata_builder__new_media_metadata : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadata$Builder", b"<init>", b"(Landroid/media/MediaMetadata;)V",
  false,
)

///|
/// Create a Builder using a `MediaMetadata` instance to set the initial values.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata.Builder#Builder(android.media.MediaMetadata)>
pub fn[T : IsMediaMetadata] MediaMetadata_Builder::new_media_metadata(
  source : T,
) -> MediaMetadata_Builder {
  let made = m_media_metadata_builder__new_media_metadata.invoke_new_obj(
    source.as_media_metadata().as_jobject(),
  )
  match made {
    Some(obj) => MediaMetadata_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaMetadata_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_metadata_builder__put_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadata$Builder", b"putBitmap", b"(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/media/MediaMetadata$Builder;",
  false,
)

///|
/// Put a `Bitmap` into the metadata.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata.Builder#putBitmap(java.lang.String,%20android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] MediaMetadata_Builder::put_bitmap(
  self : MediaMetadata_Builder,
  key : String,
  value : T,
) -> MediaMetadata_Builder {
  let args = m_media_metadata_builder__put_bitmap.borrow_args(2)
  args.set_string(0, key)
  let held1 = value.as_bitmap().as_jobject()
  args.set_obj(1, held1)
  let value = m_media_metadata_builder__put_bitmap.invoke_obj(self.0, args)
  args.drop_locals()
  m_media_metadata_builder__put_bitmap.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaMetadata_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaMetadata_Builder::from_jobject(obj)
  }
}

///|
let m_media_metadata_builder__put_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadata$Builder", b"putLong", b"(Ljava/lang/String;J)Landroid/media/MediaMetadata$Builder;",
  false,
)

///|
/// Put a long value into the metadata.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata.Builder#putLong(java.lang.String,%20long)>
pub fn MediaMetadata_Builder::put_long(
  self : MediaMetadata_Builder,
  key : String,
  value : Int64,
) -> MediaMetadata_Builder {
  let args = m_media_metadata_builder__put_long.borrow_args(2)
  args.set_string(0, key)
  args.set_i64(1, value)
  let value = m_media_metadata_builder__put_long.invoke_obj(self.0, args)
  args.drop_locals()
  m_media_metadata_builder__put_long.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaMetadata_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaMetadata_Builder::from_jobject(obj)
  }
}

///|
let m_media_metadata_builder__put_rating : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadata$Builder", b"putRating", b"(Ljava/lang/String;Landroid/media/Rating;)Landroid/media/MediaMetadata$Builder;",
  false,
)

///|
/// Put a `Rating` into the metadata.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata.Builder#putRating(java.lang.String,%20android.media.Rating)>
pub fn[T : IsRating] MediaMetadata_Builder::put_rating(
  self : MediaMetadata_Builder,
  key : String,
  value : T,
) -> MediaMetadata_Builder {
  let args = m_media_metadata_builder__put_rating.borrow_args(2)
  args.set_string(0, key)
  let held1 = value.as_rating().as_jobject()
  args.set_obj(1, held1)
  let value = m_media_metadata_builder__put_rating.invoke_obj(self.0, args)
  args.drop_locals()
  m_media_metadata_builder__put_rating.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaMetadata_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaMetadata_Builder::from_jobject(obj)
  }
}

///|
let m_media_metadata_builder__put_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadata$Builder", b"putString", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;",
  false,
)

///|
/// Put a String value into the metadata.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata.Builder#putString(java.lang.String,%20java.lang.String)>
pub fn MediaMetadata_Builder::put_string(
  self : MediaMetadata_Builder,
  key : String,
  value : String,
) -> MediaMetadata_Builder {
  let args = m_media_metadata_builder__put_string.borrow_args(2)
  args.set_string(0, key)
  args.set_string(1, value)
  let value = m_media_metadata_builder__put_string.invoke_obj(self.0, args)
  args.drop_locals()
  m_media_metadata_builder__put_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaMetadata_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaMetadata_Builder::from_jobject(obj)
  }
}

///|
let m_media_metadata_builder__put_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadata$Builder", b"putText", b"(Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/media/MediaMetadata$Builder;",
  false,
)

///|
/// Put a CharSequence value into the metadata.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata.Builder#putText(java.lang.String,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] MediaMetadata_Builder::put_text(
  self : MediaMetadata_Builder,
  key : String,
  value : T,
) -> MediaMetadata_Builder {
  let args = m_media_metadata_builder__put_text.borrow_args(2)
  args.set_string(0, key)
  let held1 = value.to_char_sequence()
  args.set_obj(1, held1)
  let value = m_media_metadata_builder__put_text.invoke_obj(self.0, args)
  args.drop_locals()
  m_media_metadata_builder__put_text.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaMetadata_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaMetadata_Builder::from_jobject(obj)
  }
}

///|
let m_media_metadata_builder__set_bitmap_dimension_limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadata$Builder", b"setBitmapDimensionLimit", b"(I)Landroid/media/MediaMetadata$Builder;",
  false,
)

///|
/// Sets the maximum width/height (in pixels) for the bitmaps in the metadata.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata.Builder#setBitmapDimensionLimit(int)>
pub fn MediaMetadata_Builder::set_bitmap_dimension_limit(
  self : MediaMetadata_Builder,
  bitmap_dimension_limit : Int32,
) -> MediaMetadata_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_metadata_builder__set_bitmap_dimension_limit.invoke_obj_i32(
    self.0,
    bitmap_dimension_limit,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaMetadata_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaMetadata_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaMetadata_Builder::set_bitmap_dimension_limit_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaMetadata_Builder::cast(
  obj : T,
) -> MediaMetadata_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
