///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImage>
/// java: androidx.wear.watchface.complications.data.MonochromaticImage
pub struct MonochromaticImage(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MonochromaticImage with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MonochromaticImage with fn from_jobject(obj) {
  MonochromaticImage(obj)
}

///|
pub impl @JniRuntime.JavaObject for MonochromaticImage with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/MonochromaticImage")
}

///|
pub impl Eq for MonochromaticImage with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MonochromaticImage with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MonochromaticImage with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MonochromaticImage with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MonochromaticImage with Eq::{equal, not_equal}

///|
pub extend MonochromaticImage with Hash::{hash_combine, hash}

///|
pub extend MonochromaticImage with Show::{output, to_string}

///|
pub impl @debug.Debug for MonochromaticImage with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MonochromaticImage",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MonochromaticImage with @debug.Debug::{to_repr}

///|
pub(open) trait IsMonochromaticImage {
  fn as_monochromatic_image(Self) -> MonochromaticImage
}

///|
pub impl IsMonochromaticImage for MonochromaticImage with fn as_monochromatic_image(
  self,
) {
  self
}

///|
pub extend MonochromaticImage with IsMonochromaticImage::{
  as_monochromatic_image,
}

///|
pub impl @JavaLang.IsObject for MonochromaticImage with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MonochromaticImage with @JavaLang.IsObject::{as_object}

///|
let f_monochromatic_image__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImage", b"Companion",
  b"Landroidx/wear/watchface/complications/data/MonochromaticImage$Companion;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImage#Companion>
pub fn MonochromaticImage::get_companion() -> MonochromaticImage_Companion {
  match f_monochromatic_image__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MonochromaticImage_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MonochromaticImage_Companion::from_jobject(obj)
  }
}

///|
let f_monochromatic_image__placeholder : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImage", b"PLACEHOLDER",
  b"Landroidx/wear/watchface/complications/data/MonochromaticImage;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImage#PLACEHOLDER>
pub fn MonochromaticImage::get_placeholder() -> MonochromaticImage {
  match f_monochromatic_image__placeholder.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MonochromaticImage::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MonochromaticImage::from_jobject(obj)
  }
}

///|
let m_monochromatic_image__ambient_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImage", b"getAmbientImage",
  b"()Landroid/graphics/drawable/Icon;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImage#getAmbientImage()>
pub fn MonochromaticImage::ambient_image(
  self : MonochromaticImage,
) -> @AndroidGraphicsDrawable.Icon? {
  let value = m_monochromatic_image__ambient_image.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Icon::from_jobject(obj))
  }
}

///|
let m_monochromatic_image__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImage", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImage#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MonochromaticImage::equals(
  self : MonochromaticImage,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_monochromatic_image__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_monochromatic_image__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImage", b"hashCode",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImage#hashCode()>
pub fn MonochromaticImage::hash_code(self : MonochromaticImage) -> Int32 {
  let value = m_monochromatic_image__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_monochromatic_image__image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImage", b"getImage",
  b"()Landroid/graphics/drawable/Icon;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImage#getImage()>
pub fn MonochromaticImage::image(
  self : MonochromaticImage,
) -> @AndroidGraphicsDrawable.Icon {
  let value = m_monochromatic_image__image.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphicsDrawable.Icon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphicsDrawable.Icon::from_jobject(obj)
  }
}

///|
let m_monochromatic_image__is_placeholder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImage", b"isPlaceholder",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImage#isPlaceholder()>
pub fn MonochromaticImage::is_placeholder(self : MonochromaticImage) -> Bool {
  let value = m_monochromatic_image__is_placeholder.invoke_bool_0(self.0)
  value
}

///|
let m_monochromatic_image__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImage", b"<init>", b"(Landroid/graphics/drawable/Icon;Landroid/graphics/drawable/Icon;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImage#MonochromaticImage(android.graphics.drawable.Icon,%20android.graphics.drawable.Icon)>
pub fn[
  T0 : @AndroidGraphicsDrawable.IsIcon,
  T1 : @AndroidGraphicsDrawable.IsIcon,
] MonochromaticImage::new(
  image : T0,
  ambient_image : T1?,
) -> MonochromaticImage {
  let args = m_monochromatic_image__new.borrow_args(2)
  let held0 = image.as_icon().as_jobject()
  args.set_obj(0, held0)
  let held1 = match ambient_image {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_monochromatic_image__new.invoke_new(args)
  m_monochromatic_image__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => MonochromaticImage::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MonochromaticImage::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_monochromatic_image__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImage", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImage#toString()>
pub fn MonochromaticImage::to_string_(self : MonochromaticImage) -> String {
  let value = m_monochromatic_image__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MonochromaticImage::cast(
  obj : T,
) -> MonochromaticImage? {
  @JniRuntime.cast(obj.as_jobject())
}
