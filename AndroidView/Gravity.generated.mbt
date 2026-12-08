///|
/// Standard constants and tools for placing an object within a potentially larger container.
/// Docs: <https://developer.android.com/reference/android/view/Gravity>
/// java: android.view.Gravity
pub struct Gravity(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Gravity with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Gravity with fn from_jobject(obj) {
  Gravity(obj)
}

///|
pub impl @JniRuntime.JavaObject for Gravity with fn static_class_name() {
  Some(b"android/view/Gravity")
}

///|
pub impl Eq for Gravity with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Gravity with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Gravity with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Gravity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Gravity with Eq::{equal, not_equal}

///|
pub extend Gravity with Hash::{hash_combine, hash}

///|
pub extend Gravity with Show::{output, to_string}

///|
pub impl @debug.Debug for Gravity with fn to_repr(self) {
  @debug.Repr::opaque_("Gravity", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Gravity with @debug.Debug::{to_repr}

///|
pub(open) trait IsGravity {
  fn as_gravity(Self) -> Gravity
}

///|
pub impl IsGravity for Gravity with fn as_gravity(self) {
  self
}

///|
pub extend Gravity with IsGravity::{as_gravity}

///|
pub impl @JavaLang.IsObject for Gravity with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Gravity with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#AXIS_CLIP>
pub const Gravity_AXIS_CLIP : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#AXIS_PULL_AFTER>
pub const Gravity_AXIS_PULL_AFTER : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#AXIS_PULL_BEFORE>
pub const Gravity_AXIS_PULL_BEFORE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#AXIS_SPECIFIED>
pub const Gravity_AXIS_SPECIFIED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#AXIS_X_SHIFT>
pub const Gravity_AXIS_X_SHIFT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#AXIS_Y_SHIFT>
pub const Gravity_AXIS_Y_SHIFT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#BOTTOM>
pub const Gravity_BOTTOM : Int32 = 80

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#CENTER>
pub const Gravity_CENTER : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#CENTER_HORIZONTAL>
pub const Gravity_CENTER_HORIZONTAL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#CENTER_VERTICAL>
pub const Gravity_CENTER_VERTICAL : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#CLIP_HORIZONTAL>
pub const Gravity_CLIP_HORIZONTAL : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#CLIP_VERTICAL>
pub const Gravity_CLIP_VERTICAL : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#DISPLAY_CLIP_HORIZONTAL>
pub const Gravity_DISPLAY_CLIP_HORIZONTAL : Int32 = 16777216

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#DISPLAY_CLIP_VERTICAL>
pub const Gravity_DISPLAY_CLIP_VERTICAL : Int32 = 268435456

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#END>
pub const Gravity_END : Int32 = 8388613

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#FILL>
pub const Gravity_FILL : Int32 = 119

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#FILL_HORIZONTAL>
pub const Gravity_FILL_HORIZONTAL : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#FILL_VERTICAL>
pub const Gravity_FILL_VERTICAL : Int32 = 112

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#HORIZONTAL_GRAVITY_MASK>
pub const Gravity_HORIZONTAL_GRAVITY_MASK : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#LEFT>
pub const Gravity_LEFT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#NO_GRAVITY>
pub const Gravity_NO_GRAVITY : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#RELATIVE_HORIZONTAL_GRAVITY_MASK>
pub const Gravity_RELATIVE_HORIZONTAL_GRAVITY_MASK : Int32 = 8388615

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#RELATIVE_LAYOUT_DIRECTION>
pub const Gravity_RELATIVE_LAYOUT_DIRECTION : Int32 = 8388608

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#RIGHT>
pub const Gravity_RIGHT : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#START>
pub const Gravity_START : Int32 = 8388611

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#TOP>
pub const Gravity_TOP : Int32 = 48

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#VERTICAL_GRAVITY_MASK>
pub const Gravity_VERTICAL_GRAVITY_MASK : Int32 = 112

///|
let m_gravity__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Gravity", b"apply", b"(IIILandroid/graphics/Rect;Landroid/graphics/Rect;)V",
  true,
)

///|
/// Apply a gravity constant to an object.
/// Docs: <https://developer.android.com/reference/android/view/Gravity#apply(int,%20int,%20int,%20android.graphics.Rect,%20android.graphics.Rect)>
pub fn[T3 : @AndroidGraphics.IsRect, T4 : @AndroidGraphics.IsRect] Gravity::apply(
  gravity : Int32,
  w : Int32,
  h : Int32,
  container : T3,
  out_rect : T4,
) -> Unit {
  let args = m_gravity__apply.borrow_args(5)
  args.set_i32(0, gravity)
  args.set_i32(1, w)
  args.set_i32(2, h)
  let held3 = container.as_rect().as_jobject()
  args.set_obj(3, held3)
  let held4 = out_rect.as_rect().as_jobject()
  args.set_obj(4, held4)
  m_gravity__apply.invoke_static_void(args)
  m_gravity__apply.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
let m_gravity__apply_display : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Gravity", b"applyDisplay", b"(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V",
  true,
)

///|
/// Apply additional gravity behavior based on the overall "display" that an object exists in.
/// Docs: <https://developer.android.com/reference/android/view/Gravity#applyDisplay(int,%20android.graphics.Rect,%20android.graphics.Rect)>
pub fn[T1 : @AndroidGraphics.IsRect, T2 : @AndroidGraphics.IsRect] Gravity::apply_display(
  gravity : Int32,
  display : T1,
  inout_obj : T2,
) -> Unit {
  let args = m_gravity__apply_display.borrow_args(3)
  args.set_i32(0, gravity)
  let held1 = display.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = inout_obj.as_rect().as_jobject()
  args.set_obj(2, held2)
  m_gravity__apply_display.invoke_static_void(args)
  m_gravity__apply_display.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_gravity__apply_display_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Gravity", b"applyDisplay", b"(ILandroid/graphics/Rect;Landroid/graphics/Rect;I)V",
  true,
)

///|
/// Apply additional gravity behavior based on the overall "display" that an object exists in.
/// Docs: <https://developer.android.com/reference/android/view/Gravity#applyDisplay(int,%20android.graphics.Rect,%20android.graphics.Rect,%20int)>
pub fn[T1 : @AndroidGraphics.IsRect, T2 : @AndroidGraphics.IsRect] Gravity::apply_display_int(
  gravity : Int32,
  display : T1,
  inout_obj : T2,
  layout_direction : Int32,
) -> Unit {
  let args = m_gravity__apply_display_int.borrow_args(4)
  args.set_i32(0, gravity)
  let held1 = display.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = inout_obj.as_rect().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, layout_direction)
  m_gravity__apply_display_int.invoke_static_void(args)
  m_gravity__apply_display_int.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_gravity__apply_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Gravity", b"apply", b"(IIILandroid/graphics/Rect;Landroid/graphics/Rect;I)V",
  true,
)

///|
/// Apply a gravity constant to an object and take care if layout direction is RTL or not.
/// Docs: <https://developer.android.com/reference/android/view/Gravity#apply(int,%20int,%20int,%20android.graphics.Rect,%20android.graphics.Rect,%20int)>
pub fn[T3 : @AndroidGraphics.IsRect, T4 : @AndroidGraphics.IsRect] Gravity::apply_int(
  gravity : Int32,
  w : Int32,
  h : Int32,
  container : T3,
  out_rect : T4,
  layout_direction : Int32,
) -> Unit {
  let args = m_gravity__apply_int.borrow_args(6)
  args.set_i32(0, gravity)
  args.set_i32(1, w)
  args.set_i32(2, h)
  let held3 = container.as_rect().as_jobject()
  args.set_obj(3, held3)
  let held4 = out_rect.as_rect().as_jobject()
  args.set_obj(4, held4)
  args.set_i32(5, layout_direction)
  m_gravity__apply_int.invoke_static_void(args)
  m_gravity__apply_int.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
let m_gravity__apply_int_int_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Gravity", b"apply", b"(IIILandroid/graphics/Rect;IILandroid/graphics/Rect;)V",
  true,
)

///|
/// Apply a gravity constant to an object.
/// Docs: <https://developer.android.com/reference/android/view/Gravity#apply(int,%20int,%20int,%20android.graphics.Rect,%20int,%20int,%20android.graphics.Rect)>
pub fn[T3 : @AndroidGraphics.IsRect, T6 : @AndroidGraphics.IsRect] Gravity::apply_int_int_rect(
  gravity : Int32,
  w : Int32,
  h : Int32,
  container : T3,
  x_adj : Int32,
  y_adj : Int32,
  out_rect : T6,
) -> Unit {
  let args = m_gravity__apply_int_int_rect.borrow_args(7)
  args.set_i32(0, gravity)
  args.set_i32(1, w)
  args.set_i32(2, h)
  let held3 = container.as_rect().as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, x_adj)
  args.set_i32(5, y_adj)
  let held6 = out_rect.as_rect().as_jobject()
  args.set_obj(6, held6)
  m_gravity__apply_int_int_rect.invoke_static_void(args)
  m_gravity__apply_int_int_rect.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
}

///|
let m_gravity__apply_int_int_rect_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Gravity", b"apply", b"(IIILandroid/graphics/Rect;IILandroid/graphics/Rect;I)V",
  true,
)

///|
/// Apply a gravity constant to an object.
/// Docs: <https://developer.android.com/reference/android/view/Gravity#apply(int,%20int,%20int,%20android.graphics.Rect,%20int,%20int,%20android.graphics.Rect,%20int)>
pub fn[T3 : @AndroidGraphics.IsRect, T6 : @AndroidGraphics.IsRect] Gravity::apply_int_int_rect_int(
  gravity : Int32,
  w : Int32,
  h : Int32,
  container : T3,
  x_adj : Int32,
  y_adj : Int32,
  out_rect : T6,
  layout_direction : Int32,
) -> Unit {
  let args = m_gravity__apply_int_int_rect_int.borrow_args(8)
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
  m_gravity__apply_int_int_rect_int.invoke_static_void(args)
  m_gravity__apply_int_int_rect_int.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
}

///|
let m_gravity__get_absolute_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Gravity", b"getAbsoluteGravity", b"(II)I", true,
)

///|
/// Convert script specific gravity to absolute horizontal value. if horizontal direction is LTR, then START will set LEFT and END will set RIGHT.
/// Docs: <https://developer.android.com/reference/android/view/Gravity#getAbsoluteGravity(int,%20int)>
pub fn Gravity::get_absolute_gravity(
  gravity : Int32,
  layout_direction : Int32,
) -> Int32 {
  let args = m_gravity__get_absolute_gravity.borrow_args(2)
  args.set_i32(0, gravity)
  args.set_i32(1, layout_direction)
  let value = m_gravity__get_absolute_gravity.invoke_static_i32(args)
  m_gravity__get_absolute_gravity.release_args()
  value
}

///|
let m_gravity__is_horizontal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Gravity", b"isHorizontal", b"(I)Z", true,
)

///|
/// Indicate whether the supplied gravity has an horizontal pull.
/// Docs: <https://developer.android.com/reference/android/view/Gravity#isHorizontal(int)>
pub fn Gravity::is_horizontal(gravity : Int32) -> Bool {
  let args = m_gravity__is_horizontal.borrow_args(1)
  args.set_i32(0, gravity)
  let value = m_gravity__is_horizontal.invoke_static_bool(args)
  m_gravity__is_horizontal.release_args()
  value
}

///|
let m_gravity__is_vertical : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Gravity", b"isVertical", b"(I)Z", true,
)

///|
/// Indicate whether the supplied gravity has a vertical pull.
/// Docs: <https://developer.android.com/reference/android/view/Gravity#isVertical(int)>
pub fn Gravity::is_vertical(gravity : Int32) -> Bool {
  let args = m_gravity__is_vertical.borrow_args(1)
  args.set_i32(0, gravity)
  let value = m_gravity__is_vertical.invoke_static_bool(args)
  m_gravity__is_vertical.release_args()
  value
}

///|
let m_gravity__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Gravity", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Gravity#Gravity()>
pub fn Gravity::new() -> Gravity {
  let made = m_gravity__new.invoke_new_0()
  match made {
    Some(obj) => Gravity::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Gravity::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Gravity::cast(obj : T) -> Gravity? {
  @JniRuntime.cast(obj.as_jobject())
}
