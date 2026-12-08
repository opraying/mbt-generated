///|
/// Builder for `MediaDescription` objects.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription.Builder>
/// java: android.media.MediaDescription$Builder
pub struct MediaDescription_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaDescription_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaDescription_Builder with fn from_jobject(
  obj,
) {
  MediaDescription_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaDescription_Builder with fn static_class_name() {
  Some(b"android/media/MediaDescription$Builder")
}

///|
pub impl Eq for MediaDescription_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaDescription_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaDescription_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaDescription_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaDescription_Builder with Eq::{equal, not_equal}

///|
pub extend MediaDescription_Builder with Hash::{hash_combine, hash}

///|
pub extend MediaDescription_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaDescription_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaDescription_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaDescription_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaDescription_Builder {
  fn as_media_description_builder(Self) -> MediaDescription_Builder
}

///|
pub impl IsMediaDescription_Builder for MediaDescription_Builder with fn as_media_description_builder(
  self,
) {
  self
}

///|
pub extend MediaDescription_Builder with IsMediaDescription_Builder::{
  as_media_description_builder,
}

///|
pub impl @JavaLang.IsObject for MediaDescription_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaDescription_Builder with @JavaLang.IsObject::{as_object}

///|
let m_media_description_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescription$Builder", b"build", b"()Landroid/media/MediaDescription;",
  false,
)

///|
/// Build `MediaDescription`.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription.Builder#build()>
pub fn MediaDescription_Builder::build(
  self : MediaDescription_Builder,
) -> MediaDescription? {
  let value = m_media_description_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MediaDescription::from_jobject(obj))
  }
}

///|
let m_media_description_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescription$Builder", b"<init>", b"()V", false,
)

///|
/// Creates an initially empty builder.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription.Builder#Builder()>
pub fn MediaDescription_Builder::new() -> MediaDescription_Builder {
  let made = m_media_description_builder__new.invoke_new_0()
  match made {
    Some(obj) => MediaDescription_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaDescription_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_description_builder__set_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescription$Builder", b"setDescription", b"(Ljava/lang/CharSequence;)Landroid/media/MediaDescription$Builder;",
  false,
)

///|
/// Sets the description.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription.Builder#setDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] MediaDescription_Builder::set_description(
  self : MediaDescription_Builder,
  description : T,
) -> MediaDescription_Builder {
  let value = m_media_description_builder__set_description.invoke_obj_obj(
    self.0,
    description.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaDescription_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaDescription_Builder::from_jobject(obj)
  }
}

///|
let m_media_description_builder__set_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescription$Builder", b"setExtras", b"(Landroid/os/Bundle;)Landroid/media/MediaDescription$Builder;",
  false,
)

///|
/// Sets a bundle of extras.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription.Builder#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MediaDescription_Builder::set_extras(
  self : MediaDescription_Builder,
  extras : T?,
) -> MediaDescription_Builder {
  let held0 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let value = m_media_description_builder__set_extras.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaDescription_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaDescription_Builder::from_jobject(obj)
  }
}

///|
let m_media_description_builder__set_icon_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescription$Builder", b"setIconBitmap", b"(Landroid/graphics/Bitmap;)Landroid/media/MediaDescription$Builder;",
  false,
)

///|
/// Sets the icon.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription.Builder#setIconBitmap(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] MediaDescription_Builder::set_icon_bitmap(
  self : MediaDescription_Builder,
  icon : T?,
) -> MediaDescription_Builder {
  let held0 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bitmap().as_jobject()
  }
  let value = m_media_description_builder__set_icon_bitmap.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaDescription_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaDescription_Builder::from_jobject(obj)
  }
}

///|
let m_media_description_builder__set_icon_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescription$Builder", b"setIconUri", b"(Landroid/net/Uri;)Landroid/media/MediaDescription$Builder;",
  false,
)

///|
/// Sets the icon uri.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription.Builder#setIconUri(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] MediaDescription_Builder::set_icon_uri(
  self : MediaDescription_Builder,
  icon_uri : T?,
) -> MediaDescription_Builder {
  let held0 = match icon_uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  let value = m_media_description_builder__set_icon_uri.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaDescription_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaDescription_Builder::from_jobject(obj)
  }
}

///|
let m_media_description_builder__set_media_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescription$Builder", b"setMediaId", b"(Ljava/lang/String;)Landroid/media/MediaDescription$Builder;",
  false,
)

///|
/// Sets the media id.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription.Builder#setMediaId(java.lang.String)>
pub fn MediaDescription_Builder::set_media_id(
  self : MediaDescription_Builder,
  media_id : String?,
) -> MediaDescription_Builder {
  let args = m_media_description_builder__set_media_id.borrow_args(1)
  args.set_string_opt(0, media_id)
  let value = m_media_description_builder__set_media_id.invoke_obj(self.0, args)
  args.drop_locals()
  m_media_description_builder__set_media_id.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaDescription_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaDescription_Builder::from_jobject(obj)
  }
}

///|
let m_media_description_builder__set_media_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescription$Builder", b"setMediaUri", b"(Landroid/net/Uri;)Landroid/media/MediaDescription$Builder;",
  false,
)

///|
/// Sets the media uri.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription.Builder#setMediaUri(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] MediaDescription_Builder::set_media_uri(
  self : MediaDescription_Builder,
  media_uri : T?,
) -> MediaDescription_Builder {
  let held0 = match media_uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  let value = m_media_description_builder__set_media_uri.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaDescription_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaDescription_Builder::from_jobject(obj)
  }
}

///|
let m_media_description_builder__set_subtitle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescription$Builder", b"setSubtitle", b"(Ljava/lang/CharSequence;)Landroid/media/MediaDescription$Builder;",
  false,
)

///|
/// Sets the subtitle.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription.Builder#setSubtitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] MediaDescription_Builder::set_subtitle(
  self : MediaDescription_Builder,
  subtitle : T,
) -> MediaDescription_Builder {
  let value = m_media_description_builder__set_subtitle.invoke_obj_obj(
    self.0,
    subtitle.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaDescription_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaDescription_Builder::from_jobject(obj)
  }
}

///|
let m_media_description_builder__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDescription$Builder", b"setTitle", b"(Ljava/lang/CharSequence;)Landroid/media/MediaDescription$Builder;",
  false,
)

///|
/// Sets the title.
/// Docs: <https://developer.android.com/reference/android/media/MediaDescription.Builder#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] MediaDescription_Builder::set_title(
  self : MediaDescription_Builder,
  title : T,
) -> MediaDescription_Builder {
  let value = m_media_description_builder__set_title.invoke_obj_obj(
    self.0,
    title.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaDescription_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaDescription_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaDescription_Builder::cast(
  obj : T,
) -> MediaDescription_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
