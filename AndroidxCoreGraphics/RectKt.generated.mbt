///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt>
/// java: androidx.core.graphics.RectKt
pub struct RectKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RectKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RectKt with fn from_jobject(obj) {
  RectKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for RectKt with fn static_class_name() {
  Some(b"androidx/core/graphics/RectKt")
}

///|
pub impl Eq for RectKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RectKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RectKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RectKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RectKt with Eq::{equal, not_equal}

///|
pub extend RectKt with Hash::{hash_combine, hash}

///|
pub extend RectKt with Show::{output, to_string}

///|
pub impl @debug.Debug for RectKt with fn to_repr(self) {
  @debug.Repr::opaque_("RectKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend RectKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsRectKt {
  fn as_rect_kt(Self) -> RectKt
}

///|
pub impl IsRectKt for RectKt with fn as_rect_kt(self) {
  self
}

///|
pub extend RectKt with IsRectKt::{as_rect_kt}

///|
pub impl @JavaLang.IsObject for RectKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RectKt with @JavaLang.IsObject::{as_object}

///|
let m_rect_kt__and_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"and", b"(Landroid/graphics/Rect;Landroid/graphics/Rect;)Landroid/graphics/Rect;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#and(android.graphics.Rect,%20android.graphics.Rect)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsRect] RectKt::and_(
  receiver : T0,
  r : T1,
) -> @AndroidGraphics.Rect {
  let args = m_rect_kt__and_.borrow_args(2)
  let held0 = receiver.as_rect().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_rect().as_jobject()
  args.set_obj(1, held1)
  let value = m_rect_kt__and_.invoke_static_obj(args)
  m_rect_kt__and_.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
let m_rect_kt__and_rect_f_rect_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"and", b"(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#and(android.graphics.RectF,%20android.graphics.RectF)>
pub fn[T0 : @AndroidGraphics.IsRectF, T1 : @AndroidGraphics.IsRectF] RectKt::and_rect_f_rect_f(
  receiver : T0,
  r : T1,
) -> @AndroidGraphics.RectF {
  let args = m_rect_kt__and_rect_f_rect_f.borrow_args(2)
  let held0 = receiver.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_rect_f().as_jobject()
  args.set_obj(1, held1)
  let value = m_rect_kt__and_rect_f_rect_f.invoke_static_obj(args)
  m_rect_kt__and_rect_f_rect_f.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.RectF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.RectF::from_jobject(obj)
  }
}

///|
let m_rect_kt__component1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"component1", b"(Landroid/graphics/Rect;)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#component1(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RectKt::component1(receiver : T) -> Int32 {
  let value = m_rect_kt__component1.invoke_static_i32_obj(
    receiver.as_rect().as_jobject(),
  )
  value
}

///|
let m_rect_kt__component1_rect_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"component1", b"(Landroid/graphics/RectF;)F",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#component1(android.graphics.RectF)>
pub fn[T : @AndroidGraphics.IsRectF] RectKt::component1_rect_f(
  receiver : T,
) -> Float {
  let args = m_rect_kt__component1_rect_f.borrow_args(1)
  let held0 = receiver.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let value = m_rect_kt__component1_rect_f.invoke_static_f32(args)
  m_rect_kt__component1_rect_f.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_rect_kt__component2 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"component2", b"(Landroid/graphics/Rect;)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#component2(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RectKt::component2(receiver : T) -> Int32 {
  let value = m_rect_kt__component2.invoke_static_i32_obj(
    receiver.as_rect().as_jobject(),
  )
  value
}

///|
let m_rect_kt__component2_rect_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"component2", b"(Landroid/graphics/RectF;)F",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#component2(android.graphics.RectF)>
pub fn[T : @AndroidGraphics.IsRectF] RectKt::component2_rect_f(
  receiver : T,
) -> Float {
  let args = m_rect_kt__component2_rect_f.borrow_args(1)
  let held0 = receiver.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let value = m_rect_kt__component2_rect_f.invoke_static_f32(args)
  m_rect_kt__component2_rect_f.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_rect_kt__component3 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"component3", b"(Landroid/graphics/Rect;)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#component3(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RectKt::component3(receiver : T) -> Int32 {
  let value = m_rect_kt__component3.invoke_static_i32_obj(
    receiver.as_rect().as_jobject(),
  )
  value
}

///|
let m_rect_kt__component3_rect_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"component3", b"(Landroid/graphics/RectF;)F",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#component3(android.graphics.RectF)>
pub fn[T : @AndroidGraphics.IsRectF] RectKt::component3_rect_f(
  receiver : T,
) -> Float {
  let args = m_rect_kt__component3_rect_f.borrow_args(1)
  let held0 = receiver.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let value = m_rect_kt__component3_rect_f.invoke_static_f32(args)
  m_rect_kt__component3_rect_f.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_rect_kt__component4 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"component4", b"(Landroid/graphics/Rect;)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#component4(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RectKt::component4(receiver : T) -> Int32 {
  let value = m_rect_kt__component4.invoke_static_i32_obj(
    receiver.as_rect().as_jobject(),
  )
  value
}

///|
let m_rect_kt__component4_rect_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"component4", b"(Landroid/graphics/RectF;)F",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#component4(android.graphics.RectF)>
pub fn[T : @AndroidGraphics.IsRectF] RectKt::component4_rect_f(
  receiver : T,
) -> Float {
  let args = m_rect_kt__component4_rect_f.borrow_args(1)
  let held0 = receiver.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let value = m_rect_kt__component4_rect_f.invoke_static_f32(args)
  m_rect_kt__component4_rect_f.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_rect_kt__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"contains", b"(Landroid/graphics/Rect;Landroid/graphics/Point;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#contains(android.graphics.Rect,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsPoint] RectKt::contains(
  receiver : T0,
  p : T1,
) -> Bool {
  let args = m_rect_kt__contains.borrow_args(2)
  let held0 = receiver.as_rect().as_jobject()
  args.set_obj(0, held0)
  let held1 = p.as_point().as_jobject()
  args.set_obj(1, held1)
  let value = m_rect_kt__contains.invoke_static_bool(args)
  m_rect_kt__contains.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_rect_kt__contains_rect_f_point_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"contains", b"(Landroid/graphics/RectF;Landroid/graphics/PointF;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#contains(android.graphics.RectF,%20android.graphics.PointF)>
pub fn[T0 : @AndroidGraphics.IsRectF, T1 : @AndroidGraphics.IsPointF] RectKt::contains_rect_f_point_f(
  receiver : T0,
  p : T1,
) -> Bool {
  let args = m_rect_kt__contains_rect_f_point_f.borrow_args(2)
  let held0 = receiver.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = p.as_point_f().as_jobject()
  args.set_obj(1, held1)
  let value = m_rect_kt__contains_rect_f_point_f.invoke_static_bool(args)
  m_rect_kt__contains_rect_f_point_f.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_rect_kt__minus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"minus", b"(Landroid/graphics/Rect;Landroid/graphics/Point;)Landroid/graphics/Rect;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#minus(android.graphics.Rect,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsPoint] RectKt::minus(
  receiver : T0,
  xy : T1,
) -> @AndroidGraphics.Rect {
  let args = m_rect_kt__minus.borrow_args(2)
  let held0 = receiver.as_rect().as_jobject()
  args.set_obj(0, held0)
  let held1 = xy.as_point().as_jobject()
  args.set_obj(1, held1)
  let value = m_rect_kt__minus.invoke_static_obj(args)
  m_rect_kt__minus.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
let m_rect_kt__minus_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"minus", b"(Landroid/graphics/Rect;I)Landroid/graphics/Rect;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#minus(android.graphics.Rect,%20int)>
pub fn[T : @AndroidGraphics.IsRect] RectKt::minus_int(
  receiver : T,
  xy : Int32,
) -> @AndroidGraphics.Rect {
  let args = m_rect_kt__minus_int.borrow_args(2)
  let held0 = receiver.as_rect().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, xy)
  let value = m_rect_kt__minus_int.invoke_static_obj(args)
  m_rect_kt__minus_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
let m_rect_kt__minus_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"minus", b"(Landroid/graphics/Rect;Landroid/graphics/Rect;)Landroid/graphics/Region;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#minus(android.graphics.Rect,%20android.graphics.Rect)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsRect] RectKt::minus_rect(
  receiver : T0,
  r : T1,
) -> @AndroidGraphics.Region {
  let args = m_rect_kt__minus_rect.borrow_args(2)
  let held0 = receiver.as_rect().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_rect().as_jobject()
  args.set_obj(1, held1)
  let value = m_rect_kt__minus_rect.invoke_static_obj(args)
  m_rect_kt__minus_rect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Region::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Region::from_jobject(obj)
  }
}

///|
let m_rect_kt__minus_rect_f_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"minus", b"(Landroid/graphics/RectF;F)Landroid/graphics/RectF;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#minus(android.graphics.RectF,%20float)>
pub fn[T : @AndroidGraphics.IsRectF] RectKt::minus_rect_f_float(
  receiver : T,
  xy : Float,
) -> @AndroidGraphics.RectF {
  let args = m_rect_kt__minus_rect_f_float.borrow_args(2)
  let held0 = receiver.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, xy)
  let value = m_rect_kt__minus_rect_f_float.invoke_static_obj(args)
  m_rect_kt__minus_rect_f_float.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.RectF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.RectF::from_jobject(obj)
  }
}

///|
let m_rect_kt__minus_rect_f_point_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"minus", b"(Landroid/graphics/RectF;Landroid/graphics/PointF;)Landroid/graphics/RectF;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#minus(android.graphics.RectF,%20android.graphics.PointF)>
pub fn[T0 : @AndroidGraphics.IsRectF, T1 : @AndroidGraphics.IsPointF] RectKt::minus_rect_f_point_f(
  receiver : T0,
  xy : T1,
) -> @AndroidGraphics.RectF {
  let args = m_rect_kt__minus_rect_f_point_f.borrow_args(2)
  let held0 = receiver.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = xy.as_point_f().as_jobject()
  args.set_obj(1, held1)
  let value = m_rect_kt__minus_rect_f_point_f.invoke_static_obj(args)
  m_rect_kt__minus_rect_f_point_f.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.RectF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.RectF::from_jobject(obj)
  }
}

///|
let m_rect_kt__minus_rect_f_rect_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"minus", b"(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/Region;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#minus(android.graphics.RectF,%20android.graphics.RectF)>
pub fn[T0 : @AndroidGraphics.IsRectF, T1 : @AndroidGraphics.IsRectF] RectKt::minus_rect_f_rect_f(
  receiver : T0,
  r : T1,
) -> @AndroidGraphics.Region {
  let args = m_rect_kt__minus_rect_f_rect_f.borrow_args(2)
  let held0 = receiver.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_rect_f().as_jobject()
  args.set_obj(1, held1)
  let value = m_rect_kt__minus_rect_f_rect_f.invoke_static_obj(args)
  m_rect_kt__minus_rect_f_rect_f.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Region::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Region::from_jobject(obj)
  }
}

///|
let m_rect_kt__or_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"or", b"(Landroid/graphics/Rect;Landroid/graphics/Rect;)Landroid/graphics/Rect;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#or(android.graphics.Rect,%20android.graphics.Rect)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsRect] RectKt::or_(
  receiver : T0,
  r : T1,
) -> @AndroidGraphics.Rect {
  let args = m_rect_kt__or_.borrow_args(2)
  let held0 = receiver.as_rect().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_rect().as_jobject()
  args.set_obj(1, held1)
  let value = m_rect_kt__or_.invoke_static_obj(args)
  m_rect_kt__or_.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
let m_rect_kt__or_rect_f_rect_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"or", b"(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#or(android.graphics.RectF,%20android.graphics.RectF)>
pub fn[T0 : @AndroidGraphics.IsRectF, T1 : @AndroidGraphics.IsRectF] RectKt::or_rect_f_rect_f(
  receiver : T0,
  r : T1,
) -> @AndroidGraphics.RectF {
  let args = m_rect_kt__or_rect_f_rect_f.borrow_args(2)
  let held0 = receiver.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_rect_f().as_jobject()
  args.set_obj(1, held1)
  let value = m_rect_kt__or_rect_f_rect_f.invoke_static_obj(args)
  m_rect_kt__or_rect_f_rect_f.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.RectF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.RectF::from_jobject(obj)
  }
}

///|
let m_rect_kt__plus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"plus", b"(Landroid/graphics/Rect;Landroid/graphics/Point;)Landroid/graphics/Rect;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#plus(android.graphics.Rect,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsPoint] RectKt::plus(
  receiver : T0,
  xy : T1,
) -> @AndroidGraphics.Rect {
  let args = m_rect_kt__plus.borrow_args(2)
  let held0 = receiver.as_rect().as_jobject()
  args.set_obj(0, held0)
  let held1 = xy.as_point().as_jobject()
  args.set_obj(1, held1)
  let value = m_rect_kt__plus.invoke_static_obj(args)
  m_rect_kt__plus.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
let m_rect_kt__plus_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"plus", b"(Landroid/graphics/Rect;I)Landroid/graphics/Rect;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#plus(android.graphics.Rect,%20int)>
pub fn[T : @AndroidGraphics.IsRect] RectKt::plus_int(
  receiver : T,
  xy : Int32,
) -> @AndroidGraphics.Rect {
  let args = m_rect_kt__plus_int.borrow_args(2)
  let held0 = receiver.as_rect().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, xy)
  let value = m_rect_kt__plus_int.invoke_static_obj(args)
  m_rect_kt__plus_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
let m_rect_kt__plus_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"plus", b"(Landroid/graphics/Rect;Landroid/graphics/Rect;)Landroid/graphics/Rect;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#plus(android.graphics.Rect,%20android.graphics.Rect)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsRect] RectKt::plus_rect(
  receiver : T0,
  r : T1,
) -> @AndroidGraphics.Rect {
  let args = m_rect_kt__plus_rect.borrow_args(2)
  let held0 = receiver.as_rect().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_rect().as_jobject()
  args.set_obj(1, held1)
  let value = m_rect_kt__plus_rect.invoke_static_obj(args)
  m_rect_kt__plus_rect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
let m_rect_kt__plus_rect_f_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"plus", b"(Landroid/graphics/RectF;F)Landroid/graphics/RectF;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#plus(android.graphics.RectF,%20float)>
pub fn[T : @AndroidGraphics.IsRectF] RectKt::plus_rect_f_float(
  receiver : T,
  xy : Float,
) -> @AndroidGraphics.RectF {
  let args = m_rect_kt__plus_rect_f_float.borrow_args(2)
  let held0 = receiver.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, xy)
  let value = m_rect_kt__plus_rect_f_float.invoke_static_obj(args)
  m_rect_kt__plus_rect_f_float.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.RectF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.RectF::from_jobject(obj)
  }
}

///|
let m_rect_kt__plus_rect_f_point_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"plus", b"(Landroid/graphics/RectF;Landroid/graphics/PointF;)Landroid/graphics/RectF;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#plus(android.graphics.RectF,%20android.graphics.PointF)>
pub fn[T0 : @AndroidGraphics.IsRectF, T1 : @AndroidGraphics.IsPointF] RectKt::plus_rect_f_point_f(
  receiver : T0,
  xy : T1,
) -> @AndroidGraphics.RectF {
  let args = m_rect_kt__plus_rect_f_point_f.borrow_args(2)
  let held0 = receiver.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = xy.as_point_f().as_jobject()
  args.set_obj(1, held1)
  let value = m_rect_kt__plus_rect_f_point_f.invoke_static_obj(args)
  m_rect_kt__plus_rect_f_point_f.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.RectF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.RectF::from_jobject(obj)
  }
}

///|
let m_rect_kt__plus_rect_f_rect_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"plus", b"(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#plus(android.graphics.RectF,%20android.graphics.RectF)>
pub fn[T0 : @AndroidGraphics.IsRectF, T1 : @AndroidGraphics.IsRectF] RectKt::plus_rect_f_rect_f(
  receiver : T0,
  r : T1,
) -> @AndroidGraphics.RectF {
  let args = m_rect_kt__plus_rect_f_rect_f.borrow_args(2)
  let held0 = receiver.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_rect_f().as_jobject()
  args.set_obj(1, held1)
  let value = m_rect_kt__plus_rect_f_rect_f.invoke_static_obj(args)
  m_rect_kt__plus_rect_f_rect_f.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.RectF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.RectF::from_jobject(obj)
  }
}

///|
let m_rect_kt__times : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"times", b"(Landroid/graphics/Rect;I)Landroid/graphics/Rect;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#times(android.graphics.Rect,%20int)>
pub fn[T : @AndroidGraphics.IsRect] RectKt::times(
  receiver : T,
  factor : Int32,
) -> @AndroidGraphics.Rect {
  let args = m_rect_kt__times.borrow_args(2)
  let held0 = receiver.as_rect().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, factor)
  let value = m_rect_kt__times.invoke_static_obj(args)
  m_rect_kt__times.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
let m_rect_kt__times_rect_f_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"times", b"(Landroid/graphics/RectF;F)Landroid/graphics/RectF;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#times(android.graphics.RectF,%20float)>
pub fn[T : @AndroidGraphics.IsRectF] RectKt::times_rect_f_float(
  receiver : T,
  factor : Float,
) -> @AndroidGraphics.RectF {
  let args = m_rect_kt__times_rect_f_float.borrow_args(2)
  let held0 = receiver.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, factor)
  let value = m_rect_kt__times_rect_f_float.invoke_static_obj(args)
  m_rect_kt__times_rect_f_float.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.RectF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.RectF::from_jobject(obj)
  }
}

///|
let m_rect_kt__times_rect_f_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"times", b"(Landroid/graphics/RectF;I)Landroid/graphics/RectF;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#times(android.graphics.RectF,%20int)>
pub fn[T : @AndroidGraphics.IsRectF] RectKt::times_rect_f_int(
  receiver : T,
  factor : Int32,
) -> @AndroidGraphics.RectF {
  let args = m_rect_kt__times_rect_f_int.borrow_args(2)
  let held0 = receiver.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, factor)
  let value = m_rect_kt__times_rect_f_int.invoke_static_obj(args)
  m_rect_kt__times_rect_f_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.RectF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.RectF::from_jobject(obj)
  }
}

///|
let m_rect_kt__to_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"toRect", b"(Landroid/graphics/RectF;)Landroid/graphics/Rect;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#toRect(android.graphics.RectF)>
pub fn[T : @AndroidGraphics.IsRectF] RectKt::to_rect(
  receiver : T,
) -> @AndroidGraphics.Rect {
  let value = m_rect_kt__to_rect.invoke_static_obj_obj(
    receiver.as_rect_f().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
let m_rect_kt__to_rect_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"toRectF", b"(Landroid/graphics/Rect;)Landroid/graphics/RectF;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#toRectF(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RectKt::to_rect_f(
  receiver : T,
) -> @AndroidGraphics.RectF {
  let value = m_rect_kt__to_rect_f.invoke_static_obj_obj(
    receiver.as_rect().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.RectF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.RectF::from_jobject(obj)
  }
}

///|
let m_rect_kt__to_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"toRegion", b"(Landroid/graphics/Rect;)Landroid/graphics/Region;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#toRegion(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RectKt::to_region(
  receiver : T,
) -> @AndroidGraphics.Region {
  let value = m_rect_kt__to_region.invoke_static_obj_obj(
    receiver.as_rect().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Region::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Region::from_jobject(obj)
  }
}

///|
let m_rect_kt__to_region_rect_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"toRegion", b"(Landroid/graphics/RectF;)Landroid/graphics/Region;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#toRegion(android.graphics.RectF)>
pub fn[T : @AndroidGraphics.IsRectF] RectKt::to_region_rect_f(
  receiver : T,
) -> @AndroidGraphics.Region {
  let value = m_rect_kt__to_region_rect_f.invoke_static_obj_obj(
    receiver.as_rect_f().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Region::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Region::from_jobject(obj)
  }
}

///|
let m_rect_kt__transform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"transform", b"(Landroid/graphics/RectF;Landroid/graphics/Matrix;)Landroid/graphics/RectF;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#transform(android.graphics.RectF,%20android.graphics.Matrix)>
pub fn[T0 : @AndroidGraphics.IsRectF, T1 : @AndroidGraphics.IsMatrix] RectKt::transform(
  receiver : T0,
  m : T1,
) -> @AndroidGraphics.RectF {
  let args = m_rect_kt__transform.borrow_args(2)
  let held0 = receiver.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = m.as_matrix().as_jobject()
  args.set_obj(1, held1)
  let value = m_rect_kt__transform.invoke_static_obj(args)
  m_rect_kt__transform.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.RectF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.RectF::from_jobject(obj)
  }
}

///|
let m_rect_kt__xor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"xor", b"(Landroid/graphics/Rect;Landroid/graphics/Rect;)Landroid/graphics/Region;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#xor(android.graphics.Rect,%20android.graphics.Rect)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsRect] RectKt::xor(
  receiver : T0,
  r : T1,
) -> @AndroidGraphics.Region {
  let args = m_rect_kt__xor.borrow_args(2)
  let held0 = receiver.as_rect().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_rect().as_jobject()
  args.set_obj(1, held1)
  let value = m_rect_kt__xor.invoke_static_obj(args)
  m_rect_kt__xor.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Region::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Region::from_jobject(obj)
  }
}

///|
let m_rect_kt__xor_rect_f_rect_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RectKt", b"xor", b"(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/Region;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RectKt#xor(android.graphics.RectF,%20android.graphics.RectF)>
pub fn[T0 : @AndroidGraphics.IsRectF, T1 : @AndroidGraphics.IsRectF] RectKt::xor_rect_f_rect_f(
  receiver : T0,
  r : T1,
) -> @AndroidGraphics.Region {
  let args = m_rect_kt__xor_rect_f_rect_f.borrow_args(2)
  let held0 = receiver.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_rect_f().as_jobject()
  args.set_obj(1, held1)
  let value = m_rect_kt__xor_rect_f_rect_f.invoke_static_obj(args)
  m_rect_kt__xor_rect_f_rect_f.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Region::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Region::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RectKt::cast(obj : T) -> RectKt? {
  @JniRuntime.cast(obj.as_jobject())
}
