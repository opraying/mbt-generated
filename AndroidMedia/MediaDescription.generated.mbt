///|
/// A simple set of metadata for a media item suitable for display.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription>
/// java: android.media.MediaDescription
pub struct MediaDescription(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaDescription with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaDescription with fn from_jobject(obj) {
  MediaDescription(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaDescription with fn static_class_name() {
  Some(b"android/media/MediaDescription")
}

///|
pub impl Eq for MediaDescription with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaDescription with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaDescription with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaDescription with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaDescription with Eq::{equal, not_equal}

///|
pub extend MediaDescription with Hash::{hash_combine, hash}

///|
pub extend MediaDescription with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaDescription with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaDescription",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaDescription with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaDescription {
  fn as_media_description(Self) -> MediaDescription
}

///|
pub impl IsMediaDescription for MediaDescription with fn as_media_description(
  self,
) {
  self
}

///|
pub extend MediaDescription with IsMediaDescription::{as_media_description}

///|
pub impl @AndroidOs.IsParcelable for MediaDescription with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend MediaDescription with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for MediaDescription with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaDescription with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription#BT_FOLDER_TYPE_ALBUMS>
pub const MediaDescription_BT_FOLDER_TYPE_ALBUMS : Int64 = 2L

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription#BT_FOLDER_TYPE_ARTISTS>
pub const MediaDescription_BT_FOLDER_TYPE_ARTISTS : Int64 = 3L

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription#BT_FOLDER_TYPE_GENRES>
pub const MediaDescription_BT_FOLDER_TYPE_GENRES : Int64 = 4L

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription#BT_FOLDER_TYPE_MIXED>
pub const MediaDescription_BT_FOLDER_TYPE_MIXED : Int64 = 0L

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription#BT_FOLDER_TYPE_PLAYLISTS>
pub const MediaDescription_BT_FOLDER_TYPE_PLAYLISTS : Int64 = 5L

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription#BT_FOLDER_TYPE_TITLES>
pub const MediaDescription_BT_FOLDER_TYPE_TITLES : Int64 = 1L

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription#BT_FOLDER_TYPE_YEARS>
pub const MediaDescription_BT_FOLDER_TYPE_YEARS : Int64 = 6L

///|
let f_media_description__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaDescription", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/MediaDescription;>;
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription#CREATOR>
pub fn MediaDescription::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_media_description__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription#EXTRA_BT_FOLDER_TYPE>
pub const MediaDescription_EXTRA_BT_FOLDER_TYPE : String = "android.media.extra.BT_FOLDER_TYPE"

///|
let m_media_description__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescription", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription#describeContents()>
pub fn MediaDescription::describe_contents(self : MediaDescription) -> Int32 {
  let value = m_media_description__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_media_description__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescription", b"getDescription", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns a description suitable for display or null.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription#getDescription()>
pub fn MediaDescription::description(
  self : MediaDescription,
) -> @JavaLang.CharSequence? {
  let value = m_media_description__description.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_media_description__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescription", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MediaDescription::equals(
  self : MediaDescription,
  o : T,
) -> Bool {
  let value = m_media_description__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_media_description__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescription", b"getExtras", b"()Landroid/os/Bundle;", false,
)

///|
/// Returns any extras that were added to the description.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription#getExtras()>
pub fn MediaDescription::extras(self : MediaDescription) -> @AndroidOs.Bundle? {
  let value = m_media_description__extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_media_description__icon_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescription", b"getIconBitmap", b"()Landroid/graphics/Bitmap;",
  false,
)

///|
/// Returns a bitmap icon suitable for display or null.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription#getIconBitmap()>
pub fn MediaDescription::icon_bitmap(
  self : MediaDescription,
) -> @AndroidGraphics.Bitmap? {
  let value = m_media_description__icon_bitmap.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_media_description__icon_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescription", b"getIconUri", b"()Landroid/net/Uri;", false,
)

///|
/// Returns a Uri for an icon suitable for display or null.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription#getIconUri()>
pub fn MediaDescription::icon_uri(self : MediaDescription) -> @AndroidNet.Uri? {
  let value = m_media_description__icon_uri.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_media_description__media_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescription", b"getMediaId", b"()Ljava/lang/String;", false,
)

///|
/// Returns the media id or null.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription#getMediaId()>
pub fn MediaDescription::media_id(self : MediaDescription) -> String? {
  let value = m_media_description__media_id.invoke_string_0(self.0)
  value
}

///|
let m_media_description__media_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescription", b"getMediaUri", b"()Landroid/net/Uri;", false,
)

///|
/// Returns a Uri representing this content or null.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription#getMediaUri()>
pub fn MediaDescription::media_uri(self : MediaDescription) -> @AndroidNet.Uri? {
  let value = m_media_description__media_uri.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_media_description__subtitle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescription", b"getSubtitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns a subtitle suitable for display or null.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription#getSubtitle()>
pub fn MediaDescription::subtitle(
  self : MediaDescription,
) -> @JavaLang.CharSequence? {
  let value = m_media_description__subtitle.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_media_description__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescription", b"getTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns a title suitable for display or null.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription#getTitle()>
pub fn MediaDescription::title(
  self : MediaDescription,
) -> @JavaLang.CharSequence? {
  let value = m_media_description__title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_media_description__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescription", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription#toString()>
pub fn MediaDescription::to_string_(self : MediaDescription) -> String? {
  let value = m_media_description__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_media_description__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescription", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] MediaDescription::write_to_parcel(
  self : MediaDescription,
  dest : T,
  flags : Int32,
) -> Unit {
  m_media_description__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaDescription::cast(
  obj : T,
) -> MediaDescription? {
  @JniRuntime.cast(obj.as_jobject())
}
