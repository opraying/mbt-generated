///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Api28CreateBitmapHelper>
/// java: androidx.wear.watchface.Api28CreateBitmapHelper
pub struct Api28CreateBitmapHelper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Api28CreateBitmapHelper with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Api28CreateBitmapHelper with fn from_jobject(
  obj,
) {
  Api28CreateBitmapHelper(obj)
}

///|
pub impl @JniRuntime.JavaObject for Api28CreateBitmapHelper with fn static_class_name() {
  Some(b"androidx/wear/watchface/Api28CreateBitmapHelper")
}

///|
pub impl Eq for Api28CreateBitmapHelper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Api28CreateBitmapHelper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Api28CreateBitmapHelper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Api28CreateBitmapHelper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Api28CreateBitmapHelper with Eq::{equal, not_equal}

///|
pub extend Api28CreateBitmapHelper with Hash::{hash_combine, hash}

///|
pub extend Api28CreateBitmapHelper with Show::{output, to_string}

///|
pub impl @debug.Debug for Api28CreateBitmapHelper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Api28CreateBitmapHelper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Api28CreateBitmapHelper with @debug.Debug::{to_repr}

///|
pub(open) trait IsApi28CreateBitmapHelper {
  fn as_api28create_bitmap_helper(Self) -> Api28CreateBitmapHelper
}

///|
pub impl IsApi28CreateBitmapHelper for Api28CreateBitmapHelper with fn as_api28create_bitmap_helper(
  self,
) {
  self
}

///|
pub extend Api28CreateBitmapHelper with IsApi28CreateBitmapHelper::{
  as_api28create_bitmap_helper,
}

///|
pub impl @JavaLang.IsObject for Api28CreateBitmapHelper with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Api28CreateBitmapHelper with @JavaLang.IsObject::{as_object}

///|
let f_api28create_bitmap_helper__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/Api28CreateBitmapHelper", b"INSTANCE", b"Landroidx/wear/watchface/Api28CreateBitmapHelper;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Api28CreateBitmapHelper#INSTANCE>
pub fn Api28CreateBitmapHelper::get_instance() -> Api28CreateBitmapHelper {
  match f_api28create_bitmap_helper__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Api28CreateBitmapHelper::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Api28CreateBitmapHelper::from_jobject(obj)
  }
}

///|
let m_api28create_bitmap_helper__create_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Api28CreateBitmapHelper", b"createBitmap", b"(Landroid/graphics/Picture;IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Api28CreateBitmapHelper#createBitmap(android.graphics.Picture,%20int,%20int,%20android.graphics.Bitmap.Config)>
pub fn[T0 : @AndroidGraphics.IsPicture, T3 : @AndroidGraphics.IsBitmap_Config] Api28CreateBitmapHelper::create_bitmap(
  self : Api28CreateBitmapHelper,
  picture : T0,
  width : Int32,
  height : Int32,
  config : T3,
) -> @AndroidGraphics.Bitmap {
  let args = m_api28create_bitmap_helper__create_bitmap.borrow_args(4)
  let held0 = picture.as_picture().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, width)
  args.set_i32(2, height)
  let held3 = config.as_bitmap_config().as_jobject()
  args.set_obj(3, held3)
  let value = m_api28create_bitmap_helper__create_bitmap.invoke_obj(
    self.0,
    args,
  )
  m_api28create_bitmap_helper__create_bitmap.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Bitmap::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Api28CreateBitmapHelper::cast(
  obj : T,
) -> Api28CreateBitmapHelper? {
  @JniRuntime.cast(obj.as_jobject())
}
