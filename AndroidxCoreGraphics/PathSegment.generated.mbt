///|
/// A line segment that represents an approximate fraction of a `Path` after `PathUtils#flatten(Path) flattening`.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathSegment>
/// java: androidx.core.graphics.PathSegment
pub struct PathSegment(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PathSegment with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PathSegment with fn from_jobject(obj) {
  PathSegment(obj)
}

///|
pub impl @JniRuntime.JavaObject for PathSegment with fn static_class_name() {
  Some(b"androidx/core/graphics/PathSegment")
}

///|
pub impl Eq for PathSegment with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PathSegment with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PathSegment with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PathSegment with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PathSegment with Eq::{equal, not_equal}

///|
pub extend PathSegment with Hash::{hash_combine, hash}

///|
pub extend PathSegment with Show::{output, to_string}

///|
pub impl @debug.Debug for PathSegment with fn to_repr(self) {
  @debug.Repr::opaque_("PathSegment", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PathSegment with @debug.Debug::{to_repr}

///|
pub(open) trait IsPathSegment {
  fn as_path_segment(Self) -> PathSegment
}

///|
pub impl IsPathSegment for PathSegment with fn as_path_segment(self) {
  self
}

///|
pub extend PathSegment with IsPathSegment::{as_path_segment}

///|
pub impl @JavaLang.IsObject for PathSegment with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PathSegment with @JavaLang.IsObject::{as_object}

///|
let m_path_segment__end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathSegment", b"getEnd", b"()Landroid/graphics/PointF;",
  false,
)

///|
/// The end point of the line segment.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathSegment#getEnd()>
pub fn PathSegment::end(self : PathSegment) -> @AndroidGraphics.PointF {
  let value = m_path_segment__end.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.PointF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.PointF::from_jobject(obj)
  }
}

///|
let m_path_segment__end_fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathSegment", b"getEndFraction", b"()F", false,
)

///|
/// Fraction along the length of the path that the `#getEnd() end point` resides.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathSegment#getEndFraction()>
pub fn PathSegment::end_fraction(self : PathSegment) -> Float {
  let value = m_path_segment__end_fraction.invoke_f32_0(self.0)
  value
}

///|
let m_path_segment__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathSegment", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathSegment#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PathSegment::equals(
  self : PathSegment,
  o : T,
) -> Bool {
  let value = m_path_segment__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_path_segment__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathSegment", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathSegment#hashCode()>
pub fn PathSegment::hash_code(self : PathSegment) -> Int32 {
  let value = m_path_segment__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_path_segment__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathSegment", b"<init>", b"(Landroid/graphics/PointF;FLandroid/graphics/PointF;F)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathSegment#PathSegment(android.graphics.PointF,%20float,%20android.graphics.PointF,%20float)>
pub fn[T0 : @AndroidGraphics.IsPointF, T2 : @AndroidGraphics.IsPointF] PathSegment::new(
  start : T0,
  start_fraction : Float,
  end : T2,
  end_fraction : Float,
) -> PathSegment {
  let args = m_path_segment__new.borrow_args(4)
  let held0 = start.as_point_f().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, start_fraction)
  let held2 = end.as_point_f().as_jobject()
  args.set_obj(2, held2)
  args.set_f32(3, end_fraction)
  let made = m_path_segment__new.invoke_new(args)
  m_path_segment__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => PathSegment::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PathSegment::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_path_segment__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathSegment", b"getStart", b"()Landroid/graphics/PointF;",
  false,
)

///|
/// The start point of the line segment.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathSegment#getStart()>
pub fn PathSegment::start(self : PathSegment) -> @AndroidGraphics.PointF {
  let value = m_path_segment__start.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.PointF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.PointF::from_jobject(obj)
  }
}

///|
let m_path_segment__start_fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathSegment", b"getStartFraction", b"()F", false,
)

///|
/// Fraction along the length of the path that the `#getStart() start point` resides.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathSegment#getStartFraction()>
pub fn PathSegment::start_fraction(self : PathSegment) -> Float {
  let value = m_path_segment__start_fraction.invoke_f32_0(self.0)
  value
}

///|
let m_path_segment__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathSegment", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathSegment#toString()>
pub fn PathSegment::to_string_(self : PathSegment) -> String? {
  let value = m_path_segment__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PathSegment::cast(obj : T) -> PathSegment? {
  @JniRuntime.cast(obj.as_jobject())
}
