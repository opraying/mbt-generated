///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ImageDecoderKt>
/// java: androidx.core.graphics.ImageDecoderKt
pub struct ImageDecoderKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ImageDecoderKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ImageDecoderKt with fn from_jobject(obj) {
  ImageDecoderKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for ImageDecoderKt with fn static_class_name() {
  Some(b"androidx/core/graphics/ImageDecoderKt")
}

///|
pub impl Eq for ImageDecoderKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ImageDecoderKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ImageDecoderKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ImageDecoderKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ImageDecoderKt with Eq::{equal, not_equal}

///|
pub extend ImageDecoderKt with Hash::{hash_combine, hash}

///|
pub extend ImageDecoderKt with Show::{output, to_string}

///|
pub impl @debug.Debug for ImageDecoderKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ImageDecoderKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ImageDecoderKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsImageDecoderKt {
  fn as_image_decoder_kt(Self) -> ImageDecoderKt
}

///|
pub impl IsImageDecoderKt for ImageDecoderKt with fn as_image_decoder_kt(self) {
  self
}

///|
pub extend ImageDecoderKt with IsImageDecoderKt::{as_image_decoder_kt}

///|
pub impl @JavaLang.IsObject for ImageDecoderKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ImageDecoderKt with @JavaLang.IsObject::{as_object}

///|
let m_image_decoder_kt__decode_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ImageDecoderKt", b"decodeBitmap", b"(Landroid/graphics/ImageDecoder$Source;Lkotlin/jvm/functions/Function3;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// signature: (Landroid/graphics/ImageDecoder$Source;Lkotlin/jvm/functions/Function3<-Landroid/graphics/ImageDecoder;-Landroid/graphics/ImageDecoder$ImageInfo;-Landroid/graphics/ImageDecoder$Source;Lkotlin/Unit;>;)Landroid/graphics/Bitmap;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ImageDecoderKt#decodeBitmap(android.graphics.ImageDecoder.Source,%20kotlin.jvm.functions.Function3)>
pub fn[
  T0 : @AndroidGraphics.IsImageDecoder_Source,
  T1 : @KotlinJvmFunctions.IsFunction3,
] ImageDecoderKt::decode_bitmap(
  receiver : T0,
  action : T1,
) -> @AndroidGraphics.Bitmap {
  let args = m_image_decoder_kt__decode_bitmap.borrow_args(2)
  let held0 = receiver.as_image_decoder_source().as_jobject()
  args.set_obj(0, held0)
  let held1 = action.as_function3().as_jobject()
  args.set_obj(1, held1)
  let value = m_image_decoder_kt__decode_bitmap.invoke_static_obj(args)
  m_image_decoder_kt__decode_bitmap.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Bitmap::from_jobject(obj)
  }
}

///|
let m_image_decoder_kt__decode_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ImageDecoderKt", b"decodeDrawable", b"(Landroid/graphics/ImageDecoder$Source;Lkotlin/jvm/functions/Function3;)Landroid/graphics/drawable/Drawable;",
  true,
)

///|
/// signature: (Landroid/graphics/ImageDecoder$Source;Lkotlin/jvm/functions/Function3<-Landroid/graphics/ImageDecoder;-Landroid/graphics/ImageDecoder$ImageInfo;-Landroid/graphics/ImageDecoder$Source;Lkotlin/Unit;>;)Landroid/graphics/drawable/Drawable;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ImageDecoderKt#decodeDrawable(android.graphics.ImageDecoder.Source,%20kotlin.jvm.functions.Function3)>
pub fn[
  T0 : @AndroidGraphics.IsImageDecoder_Source,
  T1 : @KotlinJvmFunctions.IsFunction3,
] ImageDecoderKt::decode_drawable(
  receiver : T0,
  action : T1,
) -> @AndroidGraphicsDrawable.Drawable {
  let args = m_image_decoder_kt__decode_drawable.borrow_args(2)
  let held0 = receiver.as_image_decoder_source().as_jobject()
  args.set_obj(0, held0)
  let held1 = action.as_function3().as_jobject()
  args.set_obj(1, held1)
  let value = m_image_decoder_kt__decode_drawable.invoke_static_obj(args)
  m_image_decoder_kt__decode_drawable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphicsDrawable.Drawable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphicsDrawable.Drawable::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ImageDecoderKt::cast(
  obj : T,
) -> ImageDecoderKt? {
  @JniRuntime.cast(obj.as_jobject())
}
