///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PictureKt>
/// java: androidx.core.graphics.PictureKt
pub struct PictureKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PictureKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PictureKt with fn from_jobject(obj) {
  PictureKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for PictureKt with fn static_class_name() {
  Some(b"androidx/core/graphics/PictureKt")
}

///|
pub impl Eq for PictureKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PictureKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PictureKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PictureKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PictureKt with Eq::{equal, not_equal}

///|
pub extend PictureKt with Hash::{hash_combine, hash}

///|
pub extend PictureKt with Show::{output, to_string}

///|
pub impl @debug.Debug for PictureKt with fn to_repr(self) {
  @debug.Repr::opaque_("PictureKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PictureKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsPictureKt {
  fn as_picture_kt(Self) -> PictureKt
}

///|
pub impl IsPictureKt for PictureKt with fn as_picture_kt(self) {
  self
}

///|
pub extend PictureKt with IsPictureKt::{as_picture_kt}

///|
pub impl @JavaLang.IsObject for PictureKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PictureKt with @JavaLang.IsObject::{as_object}

///|
let m_picture_kt__record : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PictureKt", b"record", b"(Landroid/graphics/Picture;IILkotlin/jvm/functions/Function1;)Landroid/graphics/Picture;",
  true,
)

///|
/// signature: (Landroid/graphics/Picture;IILkotlin/jvm/functions/Function1<-Landroid/graphics/Canvas;Lkotlin/Unit;>;)Landroid/graphics/Picture;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PictureKt#record(android.graphics.Picture,%20int,%20int,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : @AndroidGraphics.IsPicture, T3 : @KotlinJvmFunctions.IsFunction1] PictureKt::record(
  receiver : T0,
  width : Int32,
  height : Int32,
  block : T3,
) -> @AndroidGraphics.Picture {
  let args = m_picture_kt__record.borrow_args(4)
  let held0 = receiver.as_picture().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, width)
  args.set_i32(2, height)
  let held3 = block.as_function1().as_jobject()
  args.set_obj(3, held3)
  let value = m_picture_kt__record.invoke_static_obj(args)
  m_picture_kt__record.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Picture::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Picture::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PictureKt::cast(obj : T) -> PictureKt? {
  @JniRuntime.cast(obj.as_jobject())
}
