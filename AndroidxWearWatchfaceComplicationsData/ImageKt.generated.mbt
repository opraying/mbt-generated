///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ImageKt>
/// java: androidx.wear.watchface.complications.data.ImageKt
pub struct ImageKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ImageKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ImageKt with fn from_jobject(obj) {
  ImageKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for ImageKt with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/ImageKt")
}

///|
pub impl Eq for ImageKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ImageKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ImageKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ImageKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ImageKt with Eq::{equal, not_equal}

///|
pub extend ImageKt with Hash::{hash_combine, hash}

///|
pub extend ImageKt with Show::{output, to_string}

///|
pub impl @debug.Debug for ImageKt with fn to_repr(self) {
  @debug.Repr::opaque_("ImageKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ImageKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsImageKt {
  fn as_image_kt(Self) -> ImageKt
}

///|
pub impl IsImageKt for ImageKt with fn as_image_kt(self) {
  self
}

///|
pub extend ImageKt with IsImageKt::{as_image_kt}

///|
pub impl @JavaLang.IsObject for ImageKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ImageKt with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ImageKt#PLACEHOLDER_IMAGE_RESOURCE_ID>
pub const ImageKt_PLACEHOLDER_IMAGE_RESOURCE_ID : Int32 = -1

///|
let m_image_kt__create_placeholder_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ImageKt", b"createPlaceholderIcon",
  b"()Landroid/graphics/drawable/Icon;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ImageKt#createPlaceholderIcon()>
pub fn ImageKt::create_placeholder_icon() -> @AndroidGraphicsDrawable.Icon {
  let value = m_image_kt__create_placeholder_icon.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphicsDrawable.Icon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphicsDrawable.Icon::from_jobject(obj)
  }
}

///|
let m_image_kt__is_placeholder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ImageKt", b"isPlaceholder", b"(Landroid/graphics/drawable/Icon;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ImageKt#isPlaceholder(android.graphics.drawable.Icon)>
pub fn[T : @AndroidGraphicsDrawable.IsIcon] ImageKt::is_placeholder(
  receiver : T,
) -> Bool {
  let value = m_image_kt__is_placeholder.invoke_static_bool_obj(
    receiver.as_icon().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ImageKt::cast(obj : T) -> ImageKt? {
  @JniRuntime.cast(obj.as_jobject())
}
