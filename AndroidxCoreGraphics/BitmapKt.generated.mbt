///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BitmapKt>
/// java: androidx.core.graphics.BitmapKt
pub struct BitmapKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BitmapKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BitmapKt with fn from_jobject(obj) {
  BitmapKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for BitmapKt with fn static_class_name() {
  Some(b"androidx/core/graphics/BitmapKt")
}

///|
pub impl Eq for BitmapKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BitmapKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BitmapKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BitmapKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BitmapKt with Eq::{equal, not_equal}

///|
pub extend BitmapKt with Hash::{hash_combine, hash}

///|
pub extend BitmapKt with Show::{output, to_string}

///|
pub impl @debug.Debug for BitmapKt with fn to_repr(self) {
  @debug.Repr::opaque_("BitmapKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend BitmapKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsBitmapKt {
  fn as_bitmap_kt(Self) -> BitmapKt
}

///|
pub impl IsBitmapKt for BitmapKt with fn as_bitmap_kt(self) {
  self
}

///|
pub extend BitmapKt with IsBitmapKt::{as_bitmap_kt}

///|
pub impl @JavaLang.IsObject for BitmapKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BitmapKt with @JavaLang.IsObject::{as_object}

///|
let m_bitmap_kt__apply_canvas : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/BitmapKt", b"applyCanvas", b"(Landroid/graphics/Bitmap;Lkotlin/jvm/functions/Function1;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// signature: (Landroid/graphics/Bitmap;Lkotlin/jvm/functions/Function1<-Landroid/graphics/Canvas;Lkotlin/Unit;>;)Landroid/graphics/Bitmap;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BitmapKt#applyCanvas(android.graphics.Bitmap,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : @AndroidGraphics.IsBitmap, T1 : @KotlinJvmFunctions.IsFunction1] BitmapKt::apply_canvas(
  receiver : T0,
  block : T1,
) -> @AndroidGraphics.Bitmap {
  let args = m_bitmap_kt__apply_canvas.borrow_args(2)
  let held0 = receiver.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  let held1 = block.as_function1().as_jobject()
  args.set_obj(1, held1)
  let value = m_bitmap_kt__apply_canvas.invoke_static_obj(args)
  m_bitmap_kt__apply_canvas.release_args()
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
let m_bitmap_kt__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/BitmapKt", b"contains", b"(Landroid/graphics/Bitmap;Landroid/graphics/Point;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BitmapKt#contains(android.graphics.Bitmap,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsBitmap, T1 : @AndroidGraphics.IsPoint] BitmapKt::contains(
  receiver : T0,
  p : T1,
) -> Bool {
  let args = m_bitmap_kt__contains.borrow_args(2)
  let held0 = receiver.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  let held1 = p.as_point().as_jobject()
  args.set_obj(1, held1)
  let value = m_bitmap_kt__contains.invoke_static_bool(args)
  m_bitmap_kt__contains.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_bitmap_kt__contains_point_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/BitmapKt", b"contains", b"(Landroid/graphics/Bitmap;Landroid/graphics/PointF;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BitmapKt#contains(android.graphics.Bitmap,%20android.graphics.PointF)>
pub fn[T0 : @AndroidGraphics.IsBitmap, T1 : @AndroidGraphics.IsPointF] BitmapKt::contains_point_f(
  receiver : T0,
  p : T1,
) -> Bool {
  let args = m_bitmap_kt__contains_point_f.borrow_args(2)
  let held0 = receiver.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  let held1 = p.as_point_f().as_jobject()
  args.set_obj(1, held1)
  let value = m_bitmap_kt__contains_point_f.invoke_static_bool(args)
  m_bitmap_kt__contains_point_f.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_bitmap_kt__create_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/BitmapKt", b"createBitmap", b"(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BitmapKt#createBitmap(int,%20int,%20android.graphics.Bitmap.Config)>
pub fn[T : @AndroidGraphics.IsBitmap_Config] BitmapKt::create_bitmap(
  width : Int32,
  height : Int32,
  config : T,
) -> @AndroidGraphics.Bitmap {
  let args = m_bitmap_kt__create_bitmap.borrow_args(3)
  args.set_i32(0, width)
  args.set_i32(1, height)
  let held2 = config.as_bitmap_config().as_jobject()
  args.set_obj(2, held2)
  let value = m_bitmap_kt__create_bitmap.invoke_static_obj(args)
  m_bitmap_kt__create_bitmap.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Bitmap::from_jobject(obj)
  }
}

///|
let m_bitmap_kt__create_bitmap_bool_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/BitmapKt", b"createBitmap", b"(IILandroid/graphics/Bitmap$Config;ZLandroid/graphics/ColorSpace;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BitmapKt#createBitmap(int,%20int,%20android.graphics.Bitmap.Config,%20boolean,%20android.graphics.ColorSpace)>
pub fn[
  T2 : @AndroidGraphics.IsBitmap_Config,
  T4 : @AndroidGraphics.IsColorSpace,
] BitmapKt::create_bitmap_bool_color_space(
  width : Int32,
  height : Int32,
  config : T2,
  has_alpha : Bool,
  color_space : T4,
) -> @AndroidGraphics.Bitmap {
  let args = m_bitmap_kt__create_bitmap_bool_color_space.borrow_args(5)
  args.set_i32(0, width)
  args.set_i32(1, height)
  let held2 = config.as_bitmap_config().as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, has_alpha)
  let held4 = color_space.as_color_space().as_jobject()
  args.set_obj(4, held4)
  let value = m_bitmap_kt__create_bitmap_bool_color_space.invoke_static_obj(
    args,
  )
  m_bitmap_kt__create_bitmap_bool_color_space.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Bitmap::from_jobject(obj)
  }
}

///|
let m_bitmap_kt__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/BitmapKt", b"get", b"(Landroid/graphics/Bitmap;II)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BitmapKt#get(android.graphics.Bitmap,%20int,%20int)>
pub fn[T : @AndroidGraphics.IsBitmap] BitmapKt::get(
  receiver : T,
  x : Int32,
  y : Int32,
) -> Int32 {
  let args = m_bitmap_kt__get.borrow_args(3)
  let held0 = receiver.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, x)
  args.set_i32(2, y)
  let value = m_bitmap_kt__get.invoke_static_i32(args)
  m_bitmap_kt__get.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_bitmap_kt__scale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/BitmapKt", b"scale", b"(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BitmapKt#scale(android.graphics.Bitmap,%20int,%20int,%20boolean)>
pub fn[T : @AndroidGraphics.IsBitmap] BitmapKt::scale(
  receiver : T,
  width : Int32,
  height : Int32,
  filter : Bool,
) -> @AndroidGraphics.Bitmap {
  let args = m_bitmap_kt__scale.borrow_args(4)
  let held0 = receiver.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, width)
  args.set_i32(2, height)
  args.set_bool(3, filter)
  let value = m_bitmap_kt__scale.invoke_static_obj(args)
  m_bitmap_kt__scale.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Bitmap::from_jobject(obj)
  }
}

///|
let m_bitmap_kt__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/BitmapKt", b"set", b"(Landroid/graphics/Bitmap;III)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BitmapKt#set(android.graphics.Bitmap,%20int,%20int,%20int)>
pub fn[T : @AndroidGraphics.IsBitmap] BitmapKt::set(
  receiver : T,
  x : Int32,
  y : Int32,
  color : Int32,
) -> Unit {
  let args = m_bitmap_kt__set.borrow_args(4)
  let held0 = receiver.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, x)
  args.set_i32(2, y)
  args.set_i32(3, color)
  m_bitmap_kt__set.invoke_static_void(args)
  m_bitmap_kt__set.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] BitmapKt::cast(obj : T) -> BitmapKt? {
  @JniRuntime.cast(obj.as_jobject())
}
