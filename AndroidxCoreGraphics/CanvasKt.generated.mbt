///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/CanvasKt>
/// java: androidx.core.graphics.CanvasKt
pub struct CanvasKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CanvasKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CanvasKt with fn from_jobject(obj) {
  CanvasKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for CanvasKt with fn static_class_name() {
  Some(b"androidx/core/graphics/CanvasKt")
}

///|
pub impl Eq for CanvasKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CanvasKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CanvasKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CanvasKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CanvasKt with Eq::{equal, not_equal}

///|
pub extend CanvasKt with Hash::{hash_combine, hash}

///|
pub extend CanvasKt with Show::{output, to_string}

///|
pub impl @debug.Debug for CanvasKt with fn to_repr(self) {
  @debug.Repr::opaque_("CanvasKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CanvasKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsCanvasKt {
  fn as_canvas_kt(Self) -> CanvasKt
}

///|
pub impl IsCanvasKt for CanvasKt with fn as_canvas_kt(self) {
  self
}

///|
pub extend CanvasKt with IsCanvasKt::{as_canvas_kt}

///|
pub impl @JavaLang.IsObject for CanvasKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CanvasKt with @JavaLang.IsObject::{as_object}

///|
let m_canvas_kt__with_clip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/CanvasKt", b"withClip", b"(Landroid/graphics/Canvas;Landroid/graphics/Path;Lkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroid/graphics/Canvas;Landroid/graphics/Path;Lkotlin/jvm/functions/Function1<-Landroid/graphics/Canvas;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/CanvasKt#withClip(android.graphics.Canvas,%20android.graphics.Path,%20kotlin.jvm.functions.Function1)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @AndroidGraphics.IsPath,
  T2 : @KotlinJvmFunctions.IsFunction1,
] CanvasKt::with_clip(
  receiver : T0,
  clip_path : T1,
  block : T2,
) -> Unit {
  let args = m_canvas_kt__with_clip.borrow_args(3)
  let held0 = receiver.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = clip_path.as_path().as_jobject()
  args.set_obj(1, held1)
  let held2 = block.as_function1().as_jobject()
  args.set_obj(2, held2)
  m_canvas_kt__with_clip.invoke_static_void(args)
  m_canvas_kt__with_clip.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_canvas_kt__with_clip_float_float_float_float_function1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/CanvasKt", b"withClip", b"(Landroid/graphics/Canvas;FFFFLkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroid/graphics/Canvas;FFFFLkotlin/jvm/functions/Function1<-Landroid/graphics/Canvas;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/CanvasKt#withClip(android.graphics.Canvas,%20float,%20float,%20float,%20float,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T5 : @KotlinJvmFunctions.IsFunction1] CanvasKt::with_clip_float_float_float_float_function1(
  receiver : T0,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
  block : T5,
) -> Unit {
  let args = m_canvas_kt__with_clip_float_float_float_float_function1.borrow_args(
    6,
  )
  let held0 = receiver.as_canvas().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, left)
  args.set_f32(2, top)
  args.set_f32(3, right)
  args.set_f32(4, bottom)
  let held5 = block.as_function1().as_jobject()
  args.set_obj(5, held5)
  m_canvas_kt__with_clip_float_float_float_float_function1.invoke_static_void(
    args,
  )
  m_canvas_kt__with_clip_float_float_float_float_function1.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held5)
}

///|
let m_canvas_kt__with_clip_int_int_int_int_function1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/CanvasKt", b"withClip", b"(Landroid/graphics/Canvas;IIIILkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroid/graphics/Canvas;IIIILkotlin/jvm/functions/Function1<-Landroid/graphics/Canvas;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/CanvasKt#withClip(android.graphics.Canvas,%20int,%20int,%20int,%20int,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T5 : @KotlinJvmFunctions.IsFunction1] CanvasKt::with_clip_int_int_int_int_function1(
  receiver : T0,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
  block : T5,
) -> Unit {
  let args = m_canvas_kt__with_clip_int_int_int_int_function1.borrow_args(6)
  let held0 = receiver.as_canvas().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, left)
  args.set_i32(2, top)
  args.set_i32(3, right)
  args.set_i32(4, bottom)
  let held5 = block.as_function1().as_jobject()
  args.set_obj(5, held5)
  m_canvas_kt__with_clip_int_int_int_int_function1.invoke_static_void(args)
  m_canvas_kt__with_clip_int_int_int_int_function1.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held5)
}

///|
let m_canvas_kt__with_clip_rect_f_function1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/CanvasKt", b"withClip", b"(Landroid/graphics/Canvas;Landroid/graphics/RectF;Lkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroid/graphics/Canvas;Landroid/graphics/RectF;Lkotlin/jvm/functions/Function1<-Landroid/graphics/Canvas;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/CanvasKt#withClip(android.graphics.Canvas,%20android.graphics.RectF,%20kotlin.jvm.functions.Function1)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @AndroidGraphics.IsRectF,
  T2 : @KotlinJvmFunctions.IsFunction1,
] CanvasKt::with_clip_rect_f_function1(
  receiver : T0,
  clip_rect : T1,
  block : T2,
) -> Unit {
  let args = m_canvas_kt__with_clip_rect_f_function1.borrow_args(3)
  let held0 = receiver.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = clip_rect.as_rect_f().as_jobject()
  args.set_obj(1, held1)
  let held2 = block.as_function1().as_jobject()
  args.set_obj(2, held2)
  m_canvas_kt__with_clip_rect_f_function1.invoke_static_void(args)
  m_canvas_kt__with_clip_rect_f_function1.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_canvas_kt__with_clip_rect_function1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/CanvasKt", b"withClip", b"(Landroid/graphics/Canvas;Landroid/graphics/Rect;Lkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroid/graphics/Canvas;Landroid/graphics/Rect;Lkotlin/jvm/functions/Function1<-Landroid/graphics/Canvas;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/CanvasKt#withClip(android.graphics.Canvas,%20android.graphics.Rect,%20kotlin.jvm.functions.Function1)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @AndroidGraphics.IsRect,
  T2 : @KotlinJvmFunctions.IsFunction1,
] CanvasKt::with_clip_rect_function1(
  receiver : T0,
  clip_rect : T1,
  block : T2,
) -> Unit {
  let args = m_canvas_kt__with_clip_rect_function1.borrow_args(3)
  let held0 = receiver.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = clip_rect.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = block.as_function1().as_jobject()
  args.set_obj(2, held2)
  m_canvas_kt__with_clip_rect_function1.invoke_static_void(args)
  m_canvas_kt__with_clip_rect_function1.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_canvas_kt__with_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/CanvasKt", b"withMatrix", b"(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Lkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroid/graphics/Canvas;Landroid/graphics/Matrix;Lkotlin/jvm/functions/Function1<-Landroid/graphics/Canvas;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/CanvasKt#withMatrix(android.graphics.Canvas,%20android.graphics.Matrix,%20kotlin.jvm.functions.Function1)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @AndroidGraphics.IsMatrix,
  T2 : @KotlinJvmFunctions.IsFunction1,
] CanvasKt::with_matrix(
  receiver : T0,
  matrix : T1,
  block : T2,
) -> Unit {
  let args = m_canvas_kt__with_matrix.borrow_args(3)
  let held0 = receiver.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = matrix.as_matrix().as_jobject()
  args.set_obj(1, held1)
  let held2 = block.as_function1().as_jobject()
  args.set_obj(2, held2)
  m_canvas_kt__with_matrix.invoke_static_void(args)
  m_canvas_kt__with_matrix.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_canvas_kt__with_rotation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/CanvasKt", b"withRotation", b"(Landroid/graphics/Canvas;FFFLkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroid/graphics/Canvas;FFFLkotlin/jvm/functions/Function1<-Landroid/graphics/Canvas;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/CanvasKt#withRotation(android.graphics.Canvas,%20float,%20float,%20float,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T4 : @KotlinJvmFunctions.IsFunction1] CanvasKt::with_rotation(
  receiver : T0,
  degrees : Float,
  pivot_x : Float,
  pivot_y : Float,
  block : T4,
) -> Unit {
  let args = m_canvas_kt__with_rotation.borrow_args(5)
  let held0 = receiver.as_canvas().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, degrees)
  args.set_f32(2, pivot_x)
  args.set_f32(3, pivot_y)
  let held4 = block.as_function1().as_jobject()
  args.set_obj(4, held4)
  m_canvas_kt__with_rotation.invoke_static_void(args)
  m_canvas_kt__with_rotation.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held4)
}

///|
let m_canvas_kt__with_save : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/CanvasKt", b"withSave", b"(Landroid/graphics/Canvas;Lkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroid/graphics/Canvas;Lkotlin/jvm/functions/Function1<-Landroid/graphics/Canvas;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/CanvasKt#withSave(android.graphics.Canvas,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T1 : @KotlinJvmFunctions.IsFunction1] CanvasKt::with_save(
  receiver : T0,
  block : T1,
) -> Unit {
  let args = m_canvas_kt__with_save.borrow_args(2)
  let held0 = receiver.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = block.as_function1().as_jobject()
  args.set_obj(1, held1)
  m_canvas_kt__with_save.invoke_static_void(args)
  m_canvas_kt__with_save.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_canvas_kt__with_scale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/CanvasKt", b"withScale", b"(Landroid/graphics/Canvas;FFFFLkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroid/graphics/Canvas;FFFFLkotlin/jvm/functions/Function1<-Landroid/graphics/Canvas;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/CanvasKt#withScale(android.graphics.Canvas,%20float,%20float,%20float,%20float,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T5 : @KotlinJvmFunctions.IsFunction1] CanvasKt::with_scale(
  receiver : T0,
  x : Float,
  y : Float,
  pivot_x : Float,
  pivot_y : Float,
  block : T5,
) -> Unit {
  let args = m_canvas_kt__with_scale.borrow_args(6)
  let held0 = receiver.as_canvas().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, x)
  args.set_f32(2, y)
  args.set_f32(3, pivot_x)
  args.set_f32(4, pivot_y)
  let held5 = block.as_function1().as_jobject()
  args.set_obj(5, held5)
  m_canvas_kt__with_scale.invoke_static_void(args)
  m_canvas_kt__with_scale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held5)
}

///|
let m_canvas_kt__with_skew : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/CanvasKt", b"withSkew", b"(Landroid/graphics/Canvas;FFLkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroid/graphics/Canvas;FFLkotlin/jvm/functions/Function1<-Landroid/graphics/Canvas;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/CanvasKt#withSkew(android.graphics.Canvas,%20float,%20float,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T3 : @KotlinJvmFunctions.IsFunction1] CanvasKt::with_skew(
  receiver : T0,
  x : Float,
  y : Float,
  block : T3,
) -> Unit {
  let args = m_canvas_kt__with_skew.borrow_args(4)
  let held0 = receiver.as_canvas().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, x)
  args.set_f32(2, y)
  let held3 = block.as_function1().as_jobject()
  args.set_obj(3, held3)
  m_canvas_kt__with_skew.invoke_static_void(args)
  m_canvas_kt__with_skew.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_canvas_kt__with_translation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/CanvasKt", b"withTranslation", b"(Landroid/graphics/Canvas;FFLkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroid/graphics/Canvas;FFLkotlin/jvm/functions/Function1<-Landroid/graphics/Canvas;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/CanvasKt#withTranslation(android.graphics.Canvas,%20float,%20float,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T3 : @KotlinJvmFunctions.IsFunction1] CanvasKt::with_translation(
  receiver : T0,
  x : Float,
  y : Float,
  block : T3,
) -> Unit {
  let args = m_canvas_kt__with_translation.borrow_args(4)
  let held0 = receiver.as_canvas().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, x)
  args.set_f32(2, y)
  let held3 = block.as_function1().as_jobject()
  args.set_obj(3, held3)
  m_canvas_kt__with_translation.invoke_static_void(args)
  m_canvas_kt__with_translation.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
pub fn[T : @JniRuntime.JavaObject] CanvasKt::cast(obj : T) -> CanvasKt? {
  @JniRuntime.cast(obj.as_jobject())
}
