///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PointKt>
/// java: androidx.core.graphics.PointKt
pub struct PointKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PointKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PointKt with fn from_jobject(obj) {
  PointKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for PointKt with fn static_class_name() {
  Some(b"androidx/core/graphics/PointKt")
}

///|
pub impl Eq for PointKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PointKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PointKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PointKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PointKt with Eq::{equal, not_equal}

///|
pub extend PointKt with Hash::{hash_combine, hash}

///|
pub extend PointKt with Show::{output, to_string}

///|
pub impl @debug.Debug for PointKt with fn to_repr(self) {
  @debug.Repr::opaque_("PointKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PointKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsPointKt {
  fn as_point_kt(Self) -> PointKt
}

///|
pub impl IsPointKt for PointKt with fn as_point_kt(self) {
  self
}

///|
pub extend PointKt with IsPointKt::{as_point_kt}

///|
pub impl @JavaLang.IsObject for PointKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PointKt with @JavaLang.IsObject::{as_object}

///|
let m_point_kt__component1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PointKt", b"component1", b"(Landroid/graphics/Point;)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PointKt#component1(android.graphics.Point)>
pub fn[T : @AndroidGraphics.IsPoint] PointKt::component1(receiver : T) -> Int32 {
  let value = m_point_kt__component1.invoke_static_i32_obj(
    receiver.as_point().as_jobject(),
  )
  value
}

///|
let m_point_kt__component1_point_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PointKt", b"component1", b"(Landroid/graphics/PointF;)F",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PointKt#component1(android.graphics.PointF)>
pub fn[T : @AndroidGraphics.IsPointF] PointKt::component1_point_f(
  receiver : T,
) -> Float {
  let args = m_point_kt__component1_point_f.borrow_args(1)
  let held0 = receiver.as_point_f().as_jobject()
  args.set_obj(0, held0)
  let value = m_point_kt__component1_point_f.invoke_static_f32(args)
  m_point_kt__component1_point_f.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_point_kt__component2 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PointKt", b"component2", b"(Landroid/graphics/Point;)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PointKt#component2(android.graphics.Point)>
pub fn[T : @AndroidGraphics.IsPoint] PointKt::component2(receiver : T) -> Int32 {
  let value = m_point_kt__component2.invoke_static_i32_obj(
    receiver.as_point().as_jobject(),
  )
  value
}

///|
let m_point_kt__component2_point_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PointKt", b"component2", b"(Landroid/graphics/PointF;)F",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PointKt#component2(android.graphics.PointF)>
pub fn[T : @AndroidGraphics.IsPointF] PointKt::component2_point_f(
  receiver : T,
) -> Float {
  let args = m_point_kt__component2_point_f.borrow_args(1)
  let held0 = receiver.as_point_f().as_jobject()
  args.set_obj(0, held0)
  let value = m_point_kt__component2_point_f.invoke_static_f32(args)
  m_point_kt__component2_point_f.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_point_kt__div : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PointKt", b"div", b"(Landroid/graphics/Point;F)Landroid/graphics/Point;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PointKt#div(android.graphics.Point,%20float)>
pub fn[T : @AndroidGraphics.IsPoint] PointKt::div(
  receiver : T,
  scalar : Float,
) -> @AndroidGraphics.Point {
  let args = m_point_kt__div.borrow_args(2)
  let held0 = receiver.as_point().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, scalar)
  let value = m_point_kt__div.invoke_static_obj(args)
  m_point_kt__div.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Point::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Point::from_jobject(obj)
  }
}

///|
let m_point_kt__div_point_f_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PointKt", b"div", b"(Landroid/graphics/PointF;F)Landroid/graphics/PointF;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PointKt#div(android.graphics.PointF,%20float)>
pub fn[T : @AndroidGraphics.IsPointF] PointKt::div_point_f_float(
  receiver : T,
  scalar : Float,
) -> @AndroidGraphics.PointF {
  let args = m_point_kt__div_point_f_float.borrow_args(2)
  let held0 = receiver.as_point_f().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, scalar)
  let value = m_point_kt__div_point_f_float.invoke_static_obj(args)
  m_point_kt__div_point_f_float.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.PointF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.PointF::from_jobject(obj)
  }
}

///|
let m_point_kt__minus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PointKt", b"minus", b"(Landroid/graphics/Point;Landroid/graphics/Point;)Landroid/graphics/Point;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PointKt#minus(android.graphics.Point,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsPoint, T1 : @AndroidGraphics.IsPoint] PointKt::minus(
  receiver : T0,
  p : T1,
) -> @AndroidGraphics.Point {
  let args = m_point_kt__minus.borrow_args(2)
  let held0 = receiver.as_point().as_jobject()
  args.set_obj(0, held0)
  let held1 = p.as_point().as_jobject()
  args.set_obj(1, held1)
  let value = m_point_kt__minus.invoke_static_obj(args)
  m_point_kt__minus.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Point::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Point::from_jobject(obj)
  }
}

///|
let m_point_kt__minus_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PointKt", b"minus", b"(Landroid/graphics/Point;I)Landroid/graphics/Point;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PointKt#minus(android.graphics.Point,%20int)>
pub fn[T : @AndroidGraphics.IsPoint] PointKt::minus_int(
  receiver : T,
  xy : Int32,
) -> @AndroidGraphics.Point {
  let args = m_point_kt__minus_int.borrow_args(2)
  let held0 = receiver.as_point().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, xy)
  let value = m_point_kt__minus_int.invoke_static_obj(args)
  m_point_kt__minus_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Point::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Point::from_jobject(obj)
  }
}

///|
let m_point_kt__minus_point_f_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PointKt", b"minus", b"(Landroid/graphics/PointF;F)Landroid/graphics/PointF;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PointKt#minus(android.graphics.PointF,%20float)>
pub fn[T : @AndroidGraphics.IsPointF] PointKt::minus_point_f_float(
  receiver : T,
  xy : Float,
) -> @AndroidGraphics.PointF {
  let args = m_point_kt__minus_point_f_float.borrow_args(2)
  let held0 = receiver.as_point_f().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, xy)
  let value = m_point_kt__minus_point_f_float.invoke_static_obj(args)
  m_point_kt__minus_point_f_float.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.PointF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.PointF::from_jobject(obj)
  }
}

///|
let m_point_kt__minus_point_f_point_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PointKt", b"minus", b"(Landroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/graphics/PointF;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PointKt#minus(android.graphics.PointF,%20android.graphics.PointF)>
pub fn[T0 : @AndroidGraphics.IsPointF, T1 : @AndroidGraphics.IsPointF] PointKt::minus_point_f_point_f(
  receiver : T0,
  p : T1,
) -> @AndroidGraphics.PointF {
  let args = m_point_kt__minus_point_f_point_f.borrow_args(2)
  let held0 = receiver.as_point_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = p.as_point_f().as_jobject()
  args.set_obj(1, held1)
  let value = m_point_kt__minus_point_f_point_f.invoke_static_obj(args)
  m_point_kt__minus_point_f_point_f.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.PointF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.PointF::from_jobject(obj)
  }
}

///|
let m_point_kt__plus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PointKt", b"plus", b"(Landroid/graphics/Point;Landroid/graphics/Point;)Landroid/graphics/Point;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PointKt#plus(android.graphics.Point,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsPoint, T1 : @AndroidGraphics.IsPoint] PointKt::plus(
  receiver : T0,
  p : T1,
) -> @AndroidGraphics.Point {
  let args = m_point_kt__plus.borrow_args(2)
  let held0 = receiver.as_point().as_jobject()
  args.set_obj(0, held0)
  let held1 = p.as_point().as_jobject()
  args.set_obj(1, held1)
  let value = m_point_kt__plus.invoke_static_obj(args)
  m_point_kt__plus.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Point::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Point::from_jobject(obj)
  }
}

///|
let m_point_kt__plus_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PointKt", b"plus", b"(Landroid/graphics/Point;I)Landroid/graphics/Point;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PointKt#plus(android.graphics.Point,%20int)>
pub fn[T : @AndroidGraphics.IsPoint] PointKt::plus_int(
  receiver : T,
  xy : Int32,
) -> @AndroidGraphics.Point {
  let args = m_point_kt__plus_int.borrow_args(2)
  let held0 = receiver.as_point().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, xy)
  let value = m_point_kt__plus_int.invoke_static_obj(args)
  m_point_kt__plus_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Point::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Point::from_jobject(obj)
  }
}

///|
let m_point_kt__plus_point_f_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PointKt", b"plus", b"(Landroid/graphics/PointF;F)Landroid/graphics/PointF;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PointKt#plus(android.graphics.PointF,%20float)>
pub fn[T : @AndroidGraphics.IsPointF] PointKt::plus_point_f_float(
  receiver : T,
  xy : Float,
) -> @AndroidGraphics.PointF {
  let args = m_point_kt__plus_point_f_float.borrow_args(2)
  let held0 = receiver.as_point_f().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, xy)
  let value = m_point_kt__plus_point_f_float.invoke_static_obj(args)
  m_point_kt__plus_point_f_float.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.PointF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.PointF::from_jobject(obj)
  }
}

///|
let m_point_kt__plus_point_f_point_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PointKt", b"plus", b"(Landroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/graphics/PointF;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PointKt#plus(android.graphics.PointF,%20android.graphics.PointF)>
pub fn[T0 : @AndroidGraphics.IsPointF, T1 : @AndroidGraphics.IsPointF] PointKt::plus_point_f_point_f(
  receiver : T0,
  p : T1,
) -> @AndroidGraphics.PointF {
  let args = m_point_kt__plus_point_f_point_f.borrow_args(2)
  let held0 = receiver.as_point_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = p.as_point_f().as_jobject()
  args.set_obj(1, held1)
  let value = m_point_kt__plus_point_f_point_f.invoke_static_obj(args)
  m_point_kt__plus_point_f_point_f.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.PointF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.PointF::from_jobject(obj)
  }
}

///|
let m_point_kt__times : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PointKt", b"times", b"(Landroid/graphics/Point;F)Landroid/graphics/Point;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PointKt#times(android.graphics.Point,%20float)>
pub fn[T : @AndroidGraphics.IsPoint] PointKt::times(
  receiver : T,
  scalar : Float,
) -> @AndroidGraphics.Point {
  let args = m_point_kt__times.borrow_args(2)
  let held0 = receiver.as_point().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, scalar)
  let value = m_point_kt__times.invoke_static_obj(args)
  m_point_kt__times.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Point::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Point::from_jobject(obj)
  }
}

///|
let m_point_kt__times_point_f_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PointKt", b"times", b"(Landroid/graphics/PointF;F)Landroid/graphics/PointF;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PointKt#times(android.graphics.PointF,%20float)>
pub fn[T : @AndroidGraphics.IsPointF] PointKt::times_point_f_float(
  receiver : T,
  scalar : Float,
) -> @AndroidGraphics.PointF {
  let args = m_point_kt__times_point_f_float.borrow_args(2)
  let held0 = receiver.as_point_f().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, scalar)
  let value = m_point_kt__times_point_f_float.invoke_static_obj(args)
  m_point_kt__times_point_f_float.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.PointF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.PointF::from_jobject(obj)
  }
}

///|
let m_point_kt__to_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PointKt", b"toPoint", b"(Landroid/graphics/PointF;)Landroid/graphics/Point;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PointKt#toPoint(android.graphics.PointF)>
pub fn[T : @AndroidGraphics.IsPointF] PointKt::to_point(
  receiver : T,
) -> @AndroidGraphics.Point {
  let value = m_point_kt__to_point.invoke_static_obj_obj(
    receiver.as_point_f().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Point::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Point::from_jobject(obj)
  }
}

///|
let m_point_kt__to_point_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PointKt", b"toPointF", b"(Landroid/graphics/Point;)Landroid/graphics/PointF;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PointKt#toPointF(android.graphics.Point)>
pub fn[T : @AndroidGraphics.IsPoint] PointKt::to_point_f(
  receiver : T,
) -> @AndroidGraphics.PointF {
  let value = m_point_kt__to_point_f.invoke_static_obj_obj(
    receiver.as_point().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.PointF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.PointF::from_jobject(obj)
  }
}

///|
let m_point_kt__unary_minus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PointKt", b"unaryMinus", b"(Landroid/graphics/Point;)Landroid/graphics/Point;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PointKt#unaryMinus(android.graphics.Point)>
pub fn[T : @AndroidGraphics.IsPoint] PointKt::unary_minus(
  receiver : T,
) -> @AndroidGraphics.Point {
  let value = m_point_kt__unary_minus.invoke_static_obj_obj(
    receiver.as_point().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Point::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Point::from_jobject(obj)
  }
}

///|
let m_point_kt__unary_minus_point_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PointKt", b"unaryMinus", b"(Landroid/graphics/PointF;)Landroid/graphics/PointF;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PointKt#unaryMinus(android.graphics.PointF)>
pub fn[T : @AndroidGraphics.IsPointF] PointKt::unary_minus_point_f(
  receiver : T,
) -> @AndroidGraphics.PointF {
  let value = m_point_kt__unary_minus_point_f.invoke_static_obj_obj(
    receiver.as_point_f().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.PointF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.PointF::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PointKt::cast(obj : T) -> PointKt? {
  @JniRuntime.cast(obj.as_jobject())
}
