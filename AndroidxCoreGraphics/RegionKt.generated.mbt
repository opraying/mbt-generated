///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RegionKt>
/// java: androidx.core.graphics.RegionKt
pub struct RegionKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RegionKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RegionKt with fn from_jobject(obj) {
  RegionKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for RegionKt with fn static_class_name() {
  Some(b"androidx/core/graphics/RegionKt")
}

///|
pub impl Eq for RegionKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RegionKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RegionKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RegionKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RegionKt with Eq::{equal, not_equal}

///|
pub extend RegionKt with Hash::{hash_combine, hash}

///|
pub extend RegionKt with Show::{output, to_string}

///|
pub impl @debug.Debug for RegionKt with fn to_repr(self) {
  @debug.Repr::opaque_("RegionKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend RegionKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsRegionKt {
  fn as_region_kt(Self) -> RegionKt
}

///|
pub impl IsRegionKt for RegionKt with fn as_region_kt(self) {
  self
}

///|
pub extend RegionKt with IsRegionKt::{as_region_kt}

///|
pub impl @JavaLang.IsObject for RegionKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RegionKt with @JavaLang.IsObject::{as_object}

///|
let m_region_kt__and_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RegionKt", b"and", b"(Landroid/graphics/Region;Landroid/graphics/Rect;)Landroid/graphics/Region;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RegionKt#and(android.graphics.Region,%20android.graphics.Rect)>
pub fn[T0 : @AndroidGraphics.IsRegion, T1 : @AndroidGraphics.IsRect] RegionKt::and_(
  receiver : T0,
  r : T1,
) -> @AndroidGraphics.Region {
  let args = m_region_kt__and_.borrow_args(2)
  let held0 = receiver.as_region().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_rect().as_jobject()
  args.set_obj(1, held1)
  let value = m_region_kt__and_.invoke_static_obj(args)
  m_region_kt__and_.release_args()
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
let m_region_kt__and_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RegionKt", b"and", b"(Landroid/graphics/Region;Landroid/graphics/Region;)Landroid/graphics/Region;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RegionKt#and(android.graphics.Region,%20android.graphics.Region)>
pub fn[T0 : @AndroidGraphics.IsRegion, T1 : @AndroidGraphics.IsRegion] RegionKt::and_region(
  receiver : T0,
  r : T1,
) -> @AndroidGraphics.Region {
  let args = m_region_kt__and_region.borrow_args(2)
  let held0 = receiver.as_region().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_region().as_jobject()
  args.set_obj(1, held1)
  let value = m_region_kt__and_region.invoke_static_obj(args)
  m_region_kt__and_region.release_args()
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
let m_region_kt__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RegionKt", b"contains", b"(Landroid/graphics/Region;Landroid/graphics/Point;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RegionKt#contains(android.graphics.Region,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsRegion, T1 : @AndroidGraphics.IsPoint] RegionKt::contains(
  receiver : T0,
  p : T1,
) -> Bool {
  let args = m_region_kt__contains.borrow_args(2)
  let held0 = receiver.as_region().as_jobject()
  args.set_obj(0, held0)
  let held1 = p.as_point().as_jobject()
  args.set_obj(1, held1)
  let value = m_region_kt__contains.invoke_static_bool(args)
  m_region_kt__contains.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_region_kt__for_each : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RegionKt", b"forEach", b"(Landroid/graphics/Region;Lkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroid/graphics/Region;Lkotlin/jvm/functions/Function1<-Landroid/graphics/Rect;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RegionKt#forEach(android.graphics.Region,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : @AndroidGraphics.IsRegion, T1 : @KotlinJvmFunctions.IsFunction1] RegionKt::for_each(
  receiver : T0,
  action : T1,
) -> Unit {
  let args = m_region_kt__for_each.borrow_args(2)
  let held0 = receiver.as_region().as_jobject()
  args.set_obj(0, held0)
  let held1 = action.as_function1().as_jobject()
  args.set_obj(1, held1)
  m_region_kt__for_each.invoke_static_void(args)
  m_region_kt__for_each.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_region_kt__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RegionKt", b"iterator", b"(Landroid/graphics/Region;)Ljava/util/Iterator;",
  true,
)

///|
/// signature: (Landroid/graphics/Region;)Ljava/util/Iterator<Landroid/graphics/Rect;>;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RegionKt#iterator(android.graphics.Region)>
pub fn[T : @AndroidGraphics.IsRegion] RegionKt::iterator(
  receiver : T,
) -> @JavaUtil.Iterator[@AndroidGraphics.Rect] {
  let value = m_region_kt__iterator.invoke_static_obj_obj(
    receiver.as_region().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Iterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Iterator::from_jobject(obj)
  }
}

///|
let m_region_kt__minus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RegionKt", b"minus", b"(Landroid/graphics/Region;Landroid/graphics/Rect;)Landroid/graphics/Region;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RegionKt#minus(android.graphics.Region,%20android.graphics.Rect)>
pub fn[T0 : @AndroidGraphics.IsRegion, T1 : @AndroidGraphics.IsRect] RegionKt::minus(
  receiver : T0,
  r : T1,
) -> @AndroidGraphics.Region {
  let args = m_region_kt__minus.borrow_args(2)
  let held0 = receiver.as_region().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_rect().as_jobject()
  args.set_obj(1, held1)
  let value = m_region_kt__minus.invoke_static_obj(args)
  m_region_kt__minus.release_args()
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
let m_region_kt__minus_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RegionKt", b"minus", b"(Landroid/graphics/Region;Landroid/graphics/Region;)Landroid/graphics/Region;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RegionKt#minus(android.graphics.Region,%20android.graphics.Region)>
pub fn[T0 : @AndroidGraphics.IsRegion, T1 : @AndroidGraphics.IsRegion] RegionKt::minus_region(
  receiver : T0,
  r : T1,
) -> @AndroidGraphics.Region {
  let args = m_region_kt__minus_region.borrow_args(2)
  let held0 = receiver.as_region().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_region().as_jobject()
  args.set_obj(1, held1)
  let value = m_region_kt__minus_region.invoke_static_obj(args)
  m_region_kt__minus_region.release_args()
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
let m_region_kt__not_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RegionKt", b"not", b"(Landroid/graphics/Region;)Landroid/graphics/Region;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RegionKt#not(android.graphics.Region)>
pub fn[T : @AndroidGraphics.IsRegion] RegionKt::not_(
  receiver : T,
) -> @AndroidGraphics.Region {
  let value = m_region_kt__not_.invoke_static_obj_obj(
    receiver.as_region().as_jobject(),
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
let m_region_kt__or_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RegionKt", b"or", b"(Landroid/graphics/Region;Landroid/graphics/Rect;)Landroid/graphics/Region;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RegionKt#or(android.graphics.Region,%20android.graphics.Rect)>
pub fn[T0 : @AndroidGraphics.IsRegion, T1 : @AndroidGraphics.IsRect] RegionKt::or_(
  receiver : T0,
  r : T1,
) -> @AndroidGraphics.Region {
  let args = m_region_kt__or_.borrow_args(2)
  let held0 = receiver.as_region().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_rect().as_jobject()
  args.set_obj(1, held1)
  let value = m_region_kt__or_.invoke_static_obj(args)
  m_region_kt__or_.release_args()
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
let m_region_kt__or_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RegionKt", b"or", b"(Landroid/graphics/Region;Landroid/graphics/Region;)Landroid/graphics/Region;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RegionKt#or(android.graphics.Region,%20android.graphics.Region)>
pub fn[T0 : @AndroidGraphics.IsRegion, T1 : @AndroidGraphics.IsRegion] RegionKt::or_region(
  receiver : T0,
  r : T1,
) -> @AndroidGraphics.Region {
  let args = m_region_kt__or_region.borrow_args(2)
  let held0 = receiver.as_region().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_region().as_jobject()
  args.set_obj(1, held1)
  let value = m_region_kt__or_region.invoke_static_obj(args)
  m_region_kt__or_region.release_args()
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
let m_region_kt__plus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RegionKt", b"plus", b"(Landroid/graphics/Region;Landroid/graphics/Rect;)Landroid/graphics/Region;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RegionKt#plus(android.graphics.Region,%20android.graphics.Rect)>
pub fn[T0 : @AndroidGraphics.IsRegion, T1 : @AndroidGraphics.IsRect] RegionKt::plus(
  receiver : T0,
  r : T1,
) -> @AndroidGraphics.Region {
  let args = m_region_kt__plus.borrow_args(2)
  let held0 = receiver.as_region().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_rect().as_jobject()
  args.set_obj(1, held1)
  let value = m_region_kt__plus.invoke_static_obj(args)
  m_region_kt__plus.release_args()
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
let m_region_kt__plus_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RegionKt", b"plus", b"(Landroid/graphics/Region;Landroid/graphics/Region;)Landroid/graphics/Region;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RegionKt#plus(android.graphics.Region,%20android.graphics.Region)>
pub fn[T0 : @AndroidGraphics.IsRegion, T1 : @AndroidGraphics.IsRegion] RegionKt::plus_region(
  receiver : T0,
  r : T1,
) -> @AndroidGraphics.Region {
  let args = m_region_kt__plus_region.borrow_args(2)
  let held0 = receiver.as_region().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_region().as_jobject()
  args.set_obj(1, held1)
  let value = m_region_kt__plus_region.invoke_static_obj(args)
  m_region_kt__plus_region.release_args()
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
let m_region_kt__unary_minus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RegionKt", b"unaryMinus", b"(Landroid/graphics/Region;)Landroid/graphics/Region;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RegionKt#unaryMinus(android.graphics.Region)>
pub fn[T : @AndroidGraphics.IsRegion] RegionKt::unary_minus(
  receiver : T,
) -> @AndroidGraphics.Region {
  let value = m_region_kt__unary_minus.invoke_static_obj_obj(
    receiver.as_region().as_jobject(),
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
let m_region_kt__xor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RegionKt", b"xor", b"(Landroid/graphics/Region;Landroid/graphics/Rect;)Landroid/graphics/Region;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RegionKt#xor(android.graphics.Region,%20android.graphics.Rect)>
pub fn[T0 : @AndroidGraphics.IsRegion, T1 : @AndroidGraphics.IsRect] RegionKt::xor(
  receiver : T0,
  r : T1,
) -> @AndroidGraphics.Region {
  let args = m_region_kt__xor.borrow_args(2)
  let held0 = receiver.as_region().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_rect().as_jobject()
  args.set_obj(1, held1)
  let value = m_region_kt__xor.invoke_static_obj(args)
  m_region_kt__xor.release_args()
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
let m_region_kt__xor_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/RegionKt", b"xor", b"(Landroid/graphics/Region;Landroid/graphics/Region;)Landroid/graphics/Region;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/RegionKt#xor(android.graphics.Region,%20android.graphics.Region)>
pub fn[T0 : @AndroidGraphics.IsRegion, T1 : @AndroidGraphics.IsRegion] RegionKt::xor_region(
  receiver : T0,
  r : T1,
) -> @AndroidGraphics.Region {
  let args = m_region_kt__xor_region.borrow_args(2)
  let held0 = receiver.as_region().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_region().as_jobject()
  args.set_obj(1, held1)
  let value = m_region_kt__xor_region.invoke_static_obj(args)
  m_region_kt__xor_region.release_args()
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
pub fn[T : @JniRuntime.JavaObject] RegionKt::cast(obj : T) -> RegionKt? {
  @JniRuntime.cast(obj.as_jobject())
}
