///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BoundingArc>
/// java: androidx.wear.watchface.BoundingArc
pub struct BoundingArc(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BoundingArc with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BoundingArc with fn from_jobject(obj) {
  BoundingArc(obj)
}

///|
pub impl @JniRuntime.JavaObject for BoundingArc with fn static_class_name() {
  Some(b"androidx/wear/watchface/BoundingArc")
}

///|
pub impl Eq for BoundingArc with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BoundingArc with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BoundingArc with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BoundingArc with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BoundingArc with Eq::{equal, not_equal}

///|
pub extend BoundingArc with Hash::{hash_combine, hash}

///|
pub extend BoundingArc with Show::{output, to_string}

///|
pub impl @debug.Debug for BoundingArc with fn to_repr(self) {
  @debug.Repr::opaque_("BoundingArc", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend BoundingArc with @debug.Debug::{to_repr}

///|
pub(open) trait IsBoundingArc {
  fn as_bounding_arc(Self) -> BoundingArc
}

///|
pub impl IsBoundingArc for BoundingArc with fn as_bounding_arc(self) {
  self
}

///|
pub extend BoundingArc with IsBoundingArc::{as_bounding_arc}

///|
pub impl @JavaLang.IsObject for BoundingArc with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BoundingArc with @JavaLang.IsObject::{as_object}

///|
let m_bounding_arc__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BoundingArc", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BoundingArc#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BoundingArc::equals(
  self : BoundingArc,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_bounding_arc__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_bounding_arc__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BoundingArc", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BoundingArc#hashCode()>
pub fn BoundingArc::hash_code(self : BoundingArc) -> Int32 {
  let value = m_bounding_arc__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_bounding_arc__hit_test : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BoundingArc", b"hitTest", b"(Landroid/graphics/Rect;FF)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BoundingArc#hitTest(android.graphics.Rect,%20float,%20float)>
pub fn[T : @AndroidGraphics.IsRect] BoundingArc::hit_test(
  self : BoundingArc,
  rect : T,
  x : Float,
  y : Float,
) -> Bool {
  let args = m_bounding_arc__hit_test.borrow_args(3)
  let held0 = rect.as_rect().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, x)
  args.set_f32(2, y)
  let value = m_bounding_arc__hit_test.invoke_bool(self.0, args)
  m_bounding_arc__hit_test.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_bounding_arc__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BoundingArc", b"<init>", b"(FFF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BoundingArc#BoundingArc(float,%20float,%20float)>
pub fn BoundingArc::new(
  start_angle : Float,
  total_angle : Float,
  thickness : Float,
) -> BoundingArc {
  let args = m_bounding_arc__new.borrow_args(3)
  args.set_f32(0, start_angle)
  args.set_f32(1, total_angle)
  args.set_f32(2, thickness)
  let made = m_bounding_arc__new.invoke_new(args)
  m_bounding_arc__new.release_args()
  match made {
    Some(obj) => BoundingArc::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BoundingArc::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bounding_arc__start_angle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BoundingArc", b"getStartAngle", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BoundingArc#getStartAngle()>
pub fn BoundingArc::start_angle(self : BoundingArc) -> Float {
  let value = m_bounding_arc__start_angle.invoke_f32_0(self.0)
  value
}

///|
let m_bounding_arc__thickness : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BoundingArc", b"getThickness", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BoundingArc#getThickness()>
pub fn BoundingArc::thickness(self : BoundingArc) -> Float {
  let value = m_bounding_arc__thickness.invoke_f32_0(self.0)
  value
}

///|
let m_bounding_arc__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BoundingArc", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BoundingArc#toString()>
pub fn BoundingArc::to_string_(self : BoundingArc) -> String {
  let value = m_bounding_arc__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_bounding_arc__to_wire_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BoundingArc", b"toWireFormat", b"()Landroidx/wear/watchface/data/BoundingArcWireFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BoundingArc#toWireFormat()>
pub fn BoundingArc::to_wire_format(
  self : BoundingArc,
) -> @AndroidxWearWatchfaceData.BoundingArcWireFormat {
  let value = m_bounding_arc__to_wire_format.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceData.BoundingArcWireFormat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceData.BoundingArcWireFormat::from_jobject(obj)
  }
}

///|
let m_bounding_arc__total_angle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BoundingArc", b"getTotalAngle", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BoundingArc#getTotalAngle()>
pub fn BoundingArc::total_angle(self : BoundingArc) -> Float {
  let value = m_bounding_arc__total_angle.invoke_f32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BoundingArc::cast(obj : T) -> BoundingArc? {
  @JniRuntime.cast(obj.as_jobject())
}
