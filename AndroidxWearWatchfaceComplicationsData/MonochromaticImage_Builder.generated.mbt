///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImage.Builder>
/// java: androidx.wear.watchface.complications.data.MonochromaticImage$Builder
pub struct MonochromaticImage_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MonochromaticImage_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MonochromaticImage_Builder with fn from_jobject(
  obj,
) {
  MonochromaticImage_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for MonochromaticImage_Builder with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/MonochromaticImage$Builder")
}

///|
pub impl Eq for MonochromaticImage_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MonochromaticImage_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MonochromaticImage_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MonochromaticImage_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MonochromaticImage_Builder with Eq::{equal, not_equal}

///|
pub extend MonochromaticImage_Builder with Hash::{hash_combine, hash}

///|
pub extend MonochromaticImage_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for MonochromaticImage_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MonochromaticImage_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MonochromaticImage_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsMonochromaticImage_Builder {
  fn as_monochromatic_image_builder(Self) -> MonochromaticImage_Builder
}

///|
pub impl IsMonochromaticImage_Builder for MonochromaticImage_Builder with fn as_monochromatic_image_builder(
  self,
) {
  self
}

///|
pub extend MonochromaticImage_Builder with IsMonochromaticImage_Builder::{
  as_monochromatic_image_builder,
}

///|
pub impl @JavaLang.IsObject for MonochromaticImage_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MonochromaticImage_Builder with @JavaLang.IsObject::{as_object}

///|
let m_monochromatic_image_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImage$Builder", b"build",
  b"()Landroidx/wear/watchface/complications/data/MonochromaticImage;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImage.Builder#build()>
pub fn MonochromaticImage_Builder::build(
  self : MonochromaticImage_Builder,
) -> MonochromaticImage {
  let value = m_monochromatic_image_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MonochromaticImage::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MonochromaticImage::from_jobject(obj)
  }
}

///|
let m_monochromatic_image_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImage$Builder", b"<init>",
  b"(Landroid/graphics/drawable/Icon;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImage.Builder#Builder(android.graphics.drawable.Icon)>
pub fn[T : @AndroidGraphicsDrawable.IsIcon] MonochromaticImage_Builder::new(
  image : T,
) -> MonochromaticImage_Builder {
  let made = m_monochromatic_image_builder__new.invoke_new_obj(
    image.as_icon().as_jobject(),
  )
  match made {
    Some(obj) => MonochromaticImage_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MonochromaticImage_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_monochromatic_image_builder__set_ambient_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImage$Builder", b"setAmbientImage",
  b"(Landroid/graphics/drawable/Icon;)Landroidx/wear/watchface/complications/data/MonochromaticImage$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImage.Builder#setAmbientImage(android.graphics.drawable.Icon)>
pub fn[T : @AndroidGraphicsDrawable.IsIcon] MonochromaticImage_Builder::set_ambient_image(
  self : MonochromaticImage_Builder,
  ambient_image : T?,
) -> MonochromaticImage_Builder {
  let held0 = match ambient_image {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  let value = m_monochromatic_image_builder__set_ambient_image.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MonochromaticImage_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MonochromaticImage_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MonochromaticImage_Builder::cast(
  obj : T,
) -> MonochromaticImage_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
