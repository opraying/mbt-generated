///|
/// Contains metadata about an item, such as the title, artist, etc.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata>
/// java: android.media.MediaMetadata
pub struct MediaMetadata(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaMetadata with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaMetadata with fn from_jobject(obj) {
  MediaMetadata(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaMetadata with fn static_class_name() {
  Some(b"android/media/MediaMetadata")
}

///|
pub impl Eq for MediaMetadata with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaMetadata with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaMetadata with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaMetadata with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaMetadata with Eq::{equal, not_equal}

///|
pub extend MediaMetadata with Hash::{hash_combine, hash}

///|
pub extend MediaMetadata with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaMetadata with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaMetadata",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaMetadata with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaMetadata {
  fn as_media_metadata(Self) -> MediaMetadata
}

///|
pub impl IsMediaMetadata for MediaMetadata with fn as_media_metadata(self) {
  self
}

///|
pub extend MediaMetadata with IsMediaMetadata::{as_media_metadata}

///|
pub impl @AndroidOs.IsParcelable for MediaMetadata with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend MediaMetadata with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for MediaMetadata with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaMetadata with @JavaLang.IsObject::{as_object}

///|
let f_media_metadata__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaMetadata", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/MediaMetadata;>;
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#CREATOR>
pub fn MediaMetadata::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_media_metadata__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_ALBUM>
pub const MediaMetadata_METADATA_KEY_ALBUM : String = "android.media.metadata.ALBUM"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_ALBUM_ART>
pub const MediaMetadata_METADATA_KEY_ALBUM_ART : String = "android.media.metadata.ALBUM_ART"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_ALBUM_ARTIST>
pub const MediaMetadata_METADATA_KEY_ALBUM_ARTIST : String = "android.media.metadata.ALBUM_ARTIST"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_ALBUM_ART_URI>
pub const MediaMetadata_METADATA_KEY_ALBUM_ART_URI : String = "android.media.metadata.ALBUM_ART_URI"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_ART>
pub const MediaMetadata_METADATA_KEY_ART : String = "android.media.metadata.ART"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_ARTIST>
pub const MediaMetadata_METADATA_KEY_ARTIST : String = "android.media.metadata.ARTIST"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_ART_URI>
pub const MediaMetadata_METADATA_KEY_ART_URI : String = "android.media.metadata.ART_URI"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_AUTHOR>
pub const MediaMetadata_METADATA_KEY_AUTHOR : String = "android.media.metadata.AUTHOR"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_BT_FOLDER_TYPE>
pub const MediaMetadata_METADATA_KEY_BT_FOLDER_TYPE : String = "android.media.metadata.BT_FOLDER_TYPE"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_COMPILATION>
pub const MediaMetadata_METADATA_KEY_COMPILATION : String = "android.media.metadata.COMPILATION"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_COMPOSER>
pub const MediaMetadata_METADATA_KEY_COMPOSER : String = "android.media.metadata.COMPOSER"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_DATE>
pub const MediaMetadata_METADATA_KEY_DATE : String = "android.media.metadata.DATE"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_DISC_NUMBER>
pub const MediaMetadata_METADATA_KEY_DISC_NUMBER : String = "android.media.metadata.DISC_NUMBER"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_DISPLAY_DESCRIPTION>
pub const MediaMetadata_METADATA_KEY_DISPLAY_DESCRIPTION : String = "android.media.metadata.DISPLAY_DESCRIPTION"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_DISPLAY_ICON>
pub const MediaMetadata_METADATA_KEY_DISPLAY_ICON : String = "android.media.metadata.DISPLAY_ICON"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_DISPLAY_ICON_URI>
pub const MediaMetadata_METADATA_KEY_DISPLAY_ICON_URI : String = "android.media.metadata.DISPLAY_ICON_URI"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_DISPLAY_SUBTITLE>
pub const MediaMetadata_METADATA_KEY_DISPLAY_SUBTITLE : String = "android.media.metadata.DISPLAY_SUBTITLE"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_DISPLAY_TITLE>
pub const MediaMetadata_METADATA_KEY_DISPLAY_TITLE : String = "android.media.metadata.DISPLAY_TITLE"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_DURATION>
pub const MediaMetadata_METADATA_KEY_DURATION : String = "android.media.metadata.DURATION"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_GENRE>
pub const MediaMetadata_METADATA_KEY_GENRE : String = "android.media.metadata.GENRE"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_MEDIA_ID>
pub const MediaMetadata_METADATA_KEY_MEDIA_ID : String = "android.media.metadata.MEDIA_ID"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_MEDIA_URI>
pub const MediaMetadata_METADATA_KEY_MEDIA_URI : String = "android.media.metadata.MEDIA_URI"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_NUM_TRACKS>
pub const MediaMetadata_METADATA_KEY_NUM_TRACKS : String = "android.media.metadata.NUM_TRACKS"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_RATING>
pub const MediaMetadata_METADATA_KEY_RATING : String = "android.media.metadata.RATING"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_TITLE>
pub const MediaMetadata_METADATA_KEY_TITLE : String = "android.media.metadata.TITLE"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_TRACK_NUMBER>
pub const MediaMetadata_METADATA_KEY_TRACK_NUMBER : String = "android.media.metadata.TRACK_NUMBER"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_USER_RATING>
pub const MediaMetadata_METADATA_KEY_USER_RATING : String = "android.media.metadata.USER_RATING"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_WRITER>
pub const MediaMetadata_METADATA_KEY_WRITER : String = "android.media.metadata.WRITER"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#METADATA_KEY_YEAR>
pub const MediaMetadata_METADATA_KEY_YEAR : String = "android.media.metadata.YEAR"

///|
let m_media_metadata__bitmap_dimension_limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadata", b"getBitmapDimensionLimit", b"()I", false,
)

///|
/// Gets the width/height limit (in pixels) for the bitmaps when this metadata was created.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#getBitmapDimensionLimit()>
pub fn MediaMetadata::bitmap_dimension_limit(
  self : MediaMetadata,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_metadata__bitmap_dimension_limit.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaMetadata::bitmap_dimension_limit_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_metadata__contains_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadata", b"containsKey", b"(Ljava/lang/String;)Z", false,
)

///|
/// Returns true if the given key is contained in the metadata
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#containsKey(java.lang.String)>
pub fn MediaMetadata::contains_key(self : MediaMetadata, key : String) -> Bool {
  let args = m_media_metadata__contains_key.borrow_args(1)
  args.set_string(0, key)
  let value = m_media_metadata__contains_key.invoke_bool(self.0, args)
  args.drop_locals()
  m_media_metadata__contains_key.release_args()
  value
}

///|
let m_media_metadata__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadata", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#describeContents()>
pub fn MediaMetadata::describe_contents(self : MediaMetadata) -> Int32 {
  let value = m_media_metadata__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_media_metadata__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadata", b"getDescription", b"()Landroid/media/MediaDescription;",
  false,
)

///|
/// Returns a simple description of this metadata for display purposes.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#getDescription()>
pub fn MediaMetadata::description(self : MediaMetadata) -> MediaDescription {
  let value = m_media_metadata__description.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaDescription::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaDescription::from_jobject(obj)
  }
}

///|
let m_media_metadata__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadata", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares the contents of this object to another MediaMetadata object.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MediaMetadata::equals(
  self : MediaMetadata,
  o : T,
) -> Bool {
  let value = m_media_metadata__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_media_metadata__get_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadata", b"getBitmap", b"(Ljava/lang/String;)Landroid/graphics/Bitmap;",
  false,
)

///|
/// Returns a `Bitmap` for the given key or null if no bitmap exists for the given key.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#getBitmap(java.lang.String)>
pub fn MediaMetadata::get_bitmap(
  self : MediaMetadata,
  key : String,
) -> @AndroidGraphics.Bitmap? {
  let args = m_media_metadata__get_bitmap.borrow_args(1)
  args.set_string(0, key)
  let value = m_media_metadata__get_bitmap.invoke_obj(self.0, args)
  args.drop_locals()
  m_media_metadata__get_bitmap.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_media_metadata__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadata", b"getLong", b"(Ljava/lang/String;)J", false,
)

///|
/// Returns the value associated with the given key, or 0L if no long exists for the given key.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#getLong(java.lang.String)>
pub fn MediaMetadata::get_long(self : MediaMetadata, key : String) -> Int64 {
  let args = m_media_metadata__get_long.borrow_args(1)
  args.set_string(0, key)
  let value = m_media_metadata__get_long.invoke_i64(self.0, args)
  args.drop_locals()
  m_media_metadata__get_long.release_args()
  value
}

///|
let m_media_metadata__get_rating : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadata", b"getRating", b"(Ljava/lang/String;)Landroid/media/Rating;",
  false,
)

///|
/// Returns a `Rating` for the given key or null if no rating exists for the given key.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#getRating(java.lang.String)>
pub fn MediaMetadata::get_rating(self : MediaMetadata, key : String) -> Rating? {
  let args = m_media_metadata__get_rating.borrow_args(1)
  args.set_string(0, key)
  let value = m_media_metadata__get_rating.invoke_obj(self.0, args)
  args.drop_locals()
  m_media_metadata__get_rating.release_args()
  match value {
    None => None
    Some(obj) => Some(Rating::from_jobject(obj))
  }
}

///|
let m_media_metadata__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadata", b"getString", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Returns the text value associated with the given key as a String, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#getString(java.lang.String)>
pub fn MediaMetadata::get_string(self : MediaMetadata, key : String) -> String? {
  let args = m_media_metadata__get_string.borrow_args(1)
  args.set_string(0, key)
  let value = m_media_metadata__get_string.invoke_string(self.0, args)
  args.drop_locals()
  m_media_metadata__get_string.release_args()
  value
}

///|
let m_media_metadata__get_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadata", b"getText", b"(Ljava/lang/String;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#getText(java.lang.String)>
pub fn MediaMetadata::get_text(
  self : MediaMetadata,
  key : String,
) -> @JavaLang.CharSequence? {
  let args = m_media_metadata__get_text.borrow_args(1)
  args.set_string(0, key)
  let value = m_media_metadata__get_text.invoke_obj(self.0, args)
  args.drop_locals()
  m_media_metadata__get_text.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_media_metadata__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadata", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#hashCode()>
pub fn MediaMetadata::hash_code(self : MediaMetadata) -> Int32 {
  let value = m_media_metadata__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_media_metadata__key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadata", b"keySet", b"()Ljava/util/Set;", false,
)

///|
/// Returns a Set containing the Strings used as keys in this metadata.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#keySet()>
pub fn MediaMetadata::key_set(
  self : MediaMetadata,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  let value = m_media_metadata__key_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_media_metadata__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadata", b"size", b"()I", false,
)

///|
/// Returns the number of fields in this metadata.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#size()>
pub fn MediaMetadata::size(self : MediaMetadata) -> Int32 {
  let value = m_media_metadata__size.invoke_i32_0(self.0)
  value
}

///|
let m_media_metadata__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMetadata", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadata#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] MediaMetadata::write_to_parcel(
  self : MediaMetadata,
  dest : T,
  flags : Int32,
) -> Unit {
  m_media_metadata__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaMetadata::cast(
  obj : T,
) -> MediaMetadata? {
  @JniRuntime.cast(obj.as_jobject())
}
