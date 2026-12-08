///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImage>
/// java: androidx.wear.watchface.complications.data.SmallImage
pub struct SmallImage(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SmallImage with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SmallImage with fn from_jobject(obj) {
  SmallImage(obj)
}

///|
pub impl @JniRuntime.JavaObject for SmallImage with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/SmallImage")
}

///|
pub impl Eq for SmallImage with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SmallImage with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SmallImage with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SmallImage with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SmallImage with Eq::{equal, not_equal}

///|
pub extend SmallImage with Hash::{hash_combine, hash}

///|
pub extend SmallImage with Show::{output, to_string}

///|
pub impl @debug.Debug for SmallImage with fn to_repr(self) {
  @debug.Repr::opaque_("SmallImage", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SmallImage with @debug.Debug::{to_repr}

///|
pub(open) trait IsSmallImage {
  fn as_small_image(Self) -> SmallImage
}

///|
pub impl IsSmallImage for SmallImage with fn as_small_image(self) {
  self
}

///|
pub extend SmallImage with IsSmallImage::{as_small_image}

///|
pub impl @JavaLang.IsObject for SmallImage with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SmallImage with @JavaLang.IsObject::{as_object}

///|
let f_small_image__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/SmallImage", b"Companion", b"Landroidx/wear/watchface/complications/data/SmallImage$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImage#Companion>
pub fn SmallImage::get_companion() -> SmallImage_Companion {
  match f_small_image__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SmallImage_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SmallImage_Companion::from_jobject(obj)
  }
}

///|
let f_small_image__placeholder : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/SmallImage", b"PLACEHOLDER", b"Landroidx/wear/watchface/complications/data/SmallImage;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImage#PLACEHOLDER>
pub fn SmallImage::get_placeholder() -> SmallImage {
  match f_small_image__placeholder.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SmallImage::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SmallImage::from_jobject(obj)
  }
}

///|
let m_small_image__ambient_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/SmallImage", b"getAmbientImage", b"()Landroid/graphics/drawable/Icon;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImage#getAmbientImage()>
pub fn SmallImage::ambient_image(
  self : SmallImage,
) -> @AndroidGraphicsDrawable.Icon? {
  let value = m_small_image__ambient_image.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Icon::from_jobject(obj))
  }
}

///|
let m_small_image__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/SmallImage", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImage#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SmallImage::equals(
  self : SmallImage,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_small_image__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_small_image__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/SmallImage", b"getType", b"()Landroidx/wear/watchface/complications/data/SmallImageType;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImage#getType()>
pub fn SmallImage::get_type(self : SmallImage) -> SmallImageType {
  let value = m_small_image__get_type.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SmallImageType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SmallImageType::from_jobject(obj)
  }
}

///|
let m_small_image__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/SmallImage", b"hashCode", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImage#hashCode()>
pub fn SmallImage::hash_code(self : SmallImage) -> Int32 {
  let value = m_small_image__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_small_image__image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/SmallImage", b"getImage", b"()Landroid/graphics/drawable/Icon;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImage#getImage()>
pub fn SmallImage::image(self : SmallImage) -> @AndroidGraphicsDrawable.Icon {
  let value = m_small_image__image.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphicsDrawable.Icon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphicsDrawable.Icon::from_jobject(obj)
  }
}

///|
let m_small_image__is_placeholder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/SmallImage", b"isPlaceholder", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImage#isPlaceholder()>
pub fn SmallImage::is_placeholder(self : SmallImage) -> Bool {
  let value = m_small_image__is_placeholder.invoke_bool_0(self.0)
  value
}

///|
let m_small_image__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/SmallImage", b"<init>", b"(Landroid/graphics/drawable/Icon;Landroidx/wear/watchface/complications/data/SmallImageType;Landroid/graphics/drawable/Icon;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImage#SmallImage(android.graphics.drawable.Icon,%20androidx.wear.watchface.complications.data.SmallImageType,%20android.graphics.drawable.Icon)>
pub fn[
  T0 : @AndroidGraphicsDrawable.IsIcon,
  T1 : IsSmallImageType,
  T2 : @AndroidGraphicsDrawable.IsIcon,
] SmallImage::new(
  image : T0,
  type_ : T1,
  ambient_image : T2?,
) -> SmallImage {
  let args = m_small_image__new.borrow_args(3)
  let held0 = image.as_icon().as_jobject()
  args.set_obj(0, held0)
  let held1 = type_.as_small_image_type().as_jobject()
  args.set_obj(1, held1)
  let held2 = match ambient_image {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_small_image__new.invoke_new(args)
  m_small_image__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => SmallImage::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SmallImage::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_small_image__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/SmallImage", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImage#toString()>
pub fn SmallImage::to_string_(self : SmallImage) -> String {
  let value = m_small_image__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SmallImage::cast(obj : T) -> SmallImage? {
  @JniRuntime.cast(obj.as_jobject())
}
