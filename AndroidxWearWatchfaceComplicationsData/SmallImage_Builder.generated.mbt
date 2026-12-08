///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImage.Builder>
/// java: androidx.wear.watchface.complications.data.SmallImage$Builder
pub struct SmallImage_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SmallImage_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SmallImage_Builder with fn from_jobject(obj) {
  SmallImage_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for SmallImage_Builder with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/SmallImage$Builder")
}

///|
pub impl Eq for SmallImage_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SmallImage_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SmallImage_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SmallImage_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SmallImage_Builder with Eq::{equal, not_equal}

///|
pub extend SmallImage_Builder with Hash::{hash_combine, hash}

///|
pub extend SmallImage_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for SmallImage_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SmallImage_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SmallImage_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsSmallImage_Builder {
  fn as_small_image_builder(Self) -> SmallImage_Builder
}

///|
pub impl IsSmallImage_Builder for SmallImage_Builder with fn as_small_image_builder(
  self,
) {
  self
}

///|
pub extend SmallImage_Builder with IsSmallImage_Builder::{
  as_small_image_builder,
}

///|
pub impl @JavaLang.IsObject for SmallImage_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SmallImage_Builder with @JavaLang.IsObject::{as_object}

///|
let m_small_image_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/SmallImage$Builder", b"build", b"()Landroidx/wear/watchface/complications/data/SmallImage;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImage.Builder#build()>
pub fn SmallImage_Builder::build(self : SmallImage_Builder) -> SmallImage {
  let value = m_small_image_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SmallImage::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SmallImage::from_jobject(obj)
  }
}

///|
let m_small_image_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/SmallImage$Builder", b"<init>", b"(Landroid/graphics/drawable/Icon;Landroidx/wear/watchface/complications/data/SmallImageType;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImage.Builder#Builder(android.graphics.drawable.Icon,%20androidx.wear.watchface.complications.data.SmallImageType)>
pub fn[T0 : @AndroidGraphicsDrawable.IsIcon, T1 : IsSmallImageType] SmallImage_Builder::new(
  image : T0,
  type_ : T1,
) -> SmallImage_Builder {
  let args = m_small_image_builder__new.borrow_args(2)
  let held0 = image.as_icon().as_jobject()
  args.set_obj(0, held0)
  let held1 = type_.as_small_image_type().as_jobject()
  args.set_obj(1, held1)
  let made = m_small_image_builder__new.invoke_new(args)
  m_small_image_builder__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SmallImage_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SmallImage_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_small_image_builder__set_ambient_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/SmallImage$Builder", b"setAmbientImage",
  b"(Landroid/graphics/drawable/Icon;)Landroidx/wear/watchface/complications/data/SmallImage$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImage.Builder#setAmbientImage(android.graphics.drawable.Icon)>
pub fn[T : @AndroidGraphicsDrawable.IsIcon] SmallImage_Builder::set_ambient_image(
  self : SmallImage_Builder,
  ambient_image : T?,
) -> SmallImage_Builder {
  let held0 = match ambient_image {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  let value = m_small_image_builder__set_ambient_image.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SmallImage_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SmallImage_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SmallImage_Builder::cast(
  obj : T,
) -> SmallImage_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
