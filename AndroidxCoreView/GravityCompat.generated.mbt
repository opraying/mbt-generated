///|
/// Compatibility shim for accessing newer functionality from `Gravity`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/GravityCompat>
/// java: androidx.core.view.GravityCompat
pub struct GravityCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GravityCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GravityCompat with fn from_jobject(obj) {
  GravityCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for GravityCompat with fn static_class_name() {
  Some(b"androidx/core/view/GravityCompat")
}

///|
pub impl Eq for GravityCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GravityCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GravityCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GravityCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GravityCompat with Eq::{equal, not_equal}

///|
pub extend GravityCompat with Hash::{hash_combine, hash}

///|
pub extend GravityCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for GravityCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GravityCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GravityCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsGravityCompat {
  fn as_gravity_compat(Self) -> GravityCompat
}

///|
pub impl IsGravityCompat for GravityCompat with fn as_gravity_compat(self) {
  self
}

///|
pub extend GravityCompat with IsGravityCompat::{as_gravity_compat}

///|
pub impl @JavaLang.IsObject for GravityCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GravityCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/GravityCompat#END>
pub const GravityCompat_END : Int32 = 8388613

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/GravityCompat#RELATIVE_HORIZONTAL_GRAVITY_MASK>
pub const GravityCompat_RELATIVE_HORIZONTAL_GRAVITY_MASK : Int32 = 8388615

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/GravityCompat#RELATIVE_LAYOUT_DIRECTION>
pub const GravityCompat_RELATIVE_LAYOUT_DIRECTION : Int32 = 8388608

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/GravityCompat#START>
pub const GravityCompat_START : Int32 = 8388611

///|
let m_gravity_compat__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/GravityCompat", b"apply", b"(IIILandroid/graphics/Rect;Landroid/graphics/Rect;I)V",
  true,
)

///|
/// Apply a gravity constant to an object and take care if layout direction is RTL or not.
/// Docs: <https://developer.android.com/reference/androidx/core/view/GravityCompat#apply(int,%20int,%20int,%20android.graphics.Rect,%20android.graphics.Rect,%20int)>
pub fn[T3 : @AndroidGraphics.IsRect, T4 : @AndroidGraphics.IsRect] GravityCompat::apply(
  gravity : Int32,
  w : Int32,
  h : Int32,
  container : T3,
  out_rect : T4,
  layout_direction : Int32,
) -> Unit {
  let args = m_gravity_compat__apply.borrow_args(6)
  args.set_i32(0, gravity)
  args.set_i32(1, w)
  args.set_i32(2, h)
  let held3 = container.as_rect().as_jobject()
  args.set_obj(3, held3)
  let held4 = out_rect.as_rect().as_jobject()
  args.set_obj(4, held4)
  args.set_i32(5, layout_direction)
  m_gravity_compat__apply.invoke_static_void(args)
  m_gravity_compat__apply.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
let m_gravity_compat__apply_display : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/GravityCompat", b"applyDisplay", b"(ILandroid/graphics/Rect;Landroid/graphics/Rect;I)V",
  true,
)

///|
/// Apply additional gravity behavior based on the overall "display" that an object exists in.
/// Docs: <https://developer.android.com/reference/androidx/core/view/GravityCompat#applyDisplay(int,%20android.graphics.Rect,%20android.graphics.Rect,%20int)>
pub fn[T1 : @AndroidGraphics.IsRect, T2 : @AndroidGraphics.IsRect] GravityCompat::apply_display(
  gravity : Int32,
  display : T1,
  inout_obj : T2,
  layout_direction : Int32,
) -> Unit {
  let args = m_gravity_compat__apply_display.borrow_args(4)
  args.set_i32(0, gravity)
  let held1 = display.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = inout_obj.as_rect().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, layout_direction)
  m_gravity_compat__apply_display.invoke_static_void(args)
  m_gravity_compat__apply_display.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_gravity_compat__apply_int_int_rect_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/GravityCompat", b"apply", b"(IIILandroid/graphics/Rect;IILandroid/graphics/Rect;I)V",
  true,
)

///|
/// Apply a gravity constant to an object.
/// Docs: <https://developer.android.com/reference/androidx/core/view/GravityCompat#apply(int,%20int,%20int,%20android.graphics.Rect,%20int,%20int,%20android.graphics.Rect,%20int)>
pub fn[T3 : @AndroidGraphics.IsRect, T6 : @AndroidGraphics.IsRect] GravityCompat::apply_int_int_rect_int(
  gravity : Int32,
  w : Int32,
  h : Int32,
  container : T3,
  x_adj : Int32,
  y_adj : Int32,
  out_rect : T6,
  layout_direction : Int32,
) -> Unit {
  let args = m_gravity_compat__apply_int_int_rect_int.borrow_args(8)
  args.set_i32(0, gravity)
  args.set_i32(1, w)
  args.set_i32(2, h)
  let held3 = container.as_rect().as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, x_adj)
  args.set_i32(5, y_adj)
  let held6 = out_rect.as_rect().as_jobject()
  args.set_obj(6, held6)
  args.set_i32(7, layout_direction)
  m_gravity_compat__apply_int_int_rect_int.invoke_static_void(args)
  m_gravity_compat__apply_int_int_rect_int.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
}

///|
let m_gravity_compat__get_absolute_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/GravityCompat", b"getAbsoluteGravity", b"(II)I", true,
)

///|
/// Convert script specific gravity to absolute horizontal value. if horizontal direction is LTR, then START will set LEFT and END will set RIGHT.
/// Docs: <https://developer.android.com/reference/androidx/core/view/GravityCompat#getAbsoluteGravity(int,%20int)>
pub fn GravityCompat::get_absolute_gravity(
  gravity : Int32,
  layout_direction : Int32,
) -> Int32 {
  let args = m_gravity_compat__get_absolute_gravity.borrow_args(2)
  args.set_i32(0, gravity)
  args.set_i32(1, layout_direction)
  let value = m_gravity_compat__get_absolute_gravity.invoke_static_i32(args)
  m_gravity_compat__get_absolute_gravity.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] GravityCompat::cast(
  obj : T,
) -> GravityCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
