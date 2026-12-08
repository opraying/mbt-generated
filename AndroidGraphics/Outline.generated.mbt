///|
/// Defines a simple shape, used for bounding graphical regions.
/// Docs: <https://developer.android.com/reference/android/graphics/Outline>
/// java: android.graphics.Outline
pub struct Outline(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Outline with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Outline with fn from_jobject(obj) {
  Outline(obj)
}

///|
pub impl @JniRuntime.JavaObject for Outline with fn static_class_name() {
  Some(b"android/graphics/Outline")
}

///|
pub impl Eq for Outline with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Outline with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Outline with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Outline with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Outline with Eq::{equal, not_equal}

///|
pub extend Outline with Hash::{hash_combine, hash}

///|
pub extend Outline with Show::{output, to_string}

///|
pub impl @debug.Debug for Outline with fn to_repr(self) {
  @debug.Repr::opaque_("Outline", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Outline with @debug.Debug::{to_repr}

///|
pub(open) trait IsOutline {
  fn as_outline(Self) -> Outline
}

///|
pub impl IsOutline for Outline with fn as_outline(self) {
  self
}

///|
pub extend Outline with IsOutline::{as_outline}

///|
pub impl @JavaLang.IsObject for Outline with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Outline with @JavaLang.IsObject::{as_object}

///|
let m_outline__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Outline", b"getAlpha", b"()F", false,
)

///|
/// Returns the alpha represented by the Outline.
/// Docs: <https://developer.android.com/reference/android/graphics/Outline#getAlpha()>
pub fn Outline::alpha(self : Outline) -> Float {
  let value = m_outline__alpha.invoke_f32_0(self.0)
  value
}

///|
let m_outline__can_clip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Outline", b"canClip", b"()Z", false,
)

///|
/// Returns whether the outline can be used to clip a View.
/// Docs: <https://developer.android.com/reference/android/graphics/Outline#canClip()>
pub fn Outline::can_clip(self : Outline) -> Bool {
  let value = m_outline__can_clip.invoke_bool_0(self.0)
  value
}

///|
let m_outline__get_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Outline", b"getRect", b"(Landroid/graphics/Rect;)Z", false,
)

///|
/// Populates `outBounds` with the outline bounds, if set, and returns `true`.
/// Docs: <https://developer.android.com/reference/android/graphics/Outline#getRect(android.graphics.Rect)>
pub fn[T : IsRect] Outline::get_rect(self : Outline, out_rect : T) -> Bool {
  let value = m_outline__get_rect.invoke_bool_obj(
    self.0,
    out_rect.as_rect().as_jobject(),
  )
  value
}

///|
let m_outline__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Outline", b"isEmpty", b"()Z", false,
)

///|
/// Returns whether the Outline is empty.
/// Docs: <https://developer.android.com/reference/android/graphics/Outline#isEmpty()>
pub fn Outline::is_empty(self : Outline) -> Bool {
  let value = m_outline__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_outline__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Outline", b"<init>", b"()V", false,
)

///|
/// Constructs an empty Outline.
/// Docs: <https://developer.android.com/reference/android/graphics/Outline#Outline()>
pub fn Outline::new() -> Outline {
  let made = m_outline__new.invoke_new_0()
  match made {
    Some(obj) => Outline::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Outline::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_outline__new_outline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Outline", b"<init>", b"(Landroid/graphics/Outline;)V", false,
)

///|
/// Constructs an Outline with a copy of the data in src.
/// Docs: <https://developer.android.com/reference/android/graphics/Outline#Outline(android.graphics.Outline)>
pub fn[T : IsOutline] Outline::new_outline(src : T) -> Outline {
  let made = m_outline__new_outline.invoke_new_obj(
    src.as_outline().as_jobject(),
  )
  match made {
    Some(obj) => Outline::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Outline::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_outline__offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Outline", b"offset", b"(II)V", false,
)

///|
/// Offsets the Outline by (dx,dy).
/// Docs: <https://developer.android.com/reference/android/graphics/Outline#offset(int,%20int)>
pub fn Outline::offset(self : Outline, dx : Int32, dy : Int32) -> Unit {
  m_outline__offset.invoke_void_i32_i32(self.0, dx, dy)
}

///|
let m_outline__radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Outline", b"getRadius", b"()F", false,
)

///|
/// Returns the rounded rect radius, if set, or a value less than 0 if a path has been set via `#setPath(Path)`.
/// Docs: <https://developer.android.com/reference/android/graphics/Outline#getRadius()>
pub fn Outline::radius(self : Outline) -> Float {
  let value = m_outline__radius.invoke_f32_0(self.0)
  value
}

///|
let m_outline__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Outline", b"set", b"(Landroid/graphics/Outline;)V", false,
)

///|
/// Replace the contents of this Outline with the contents of src.
/// Docs: <https://developer.android.com/reference/android/graphics/Outline#set(android.graphics.Outline)>
pub fn[T : IsOutline] Outline::set(self : Outline, src : T) -> Unit {
  m_outline__set.invoke_void_obj(self.0, src.as_outline().as_jobject())
}

///|
let m_outline__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Outline", b"setAlpha", b"(F)V", false,
)

///|
/// Sets the alpha represented by the Outline - the degree to which the producer is guaranteed to be opaque over the Outline's shape.
/// Docs: <https://developer.android.com/reference/android/graphics/Outline#setAlpha(float)>
pub fn Outline::set_alpha(self : Outline, alpha : Float) -> Unit {
  m_outline__set_alpha.invoke_void_f32(self.0, alpha)
}

///|
let m_outline__set_convex_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Outline", b"setConvexPath", b"(Landroid/graphics/Path;)V", false,
)

///|
/// Sets the Outline to a `android.graphics.Path#isConvex() convex path`.
/// Docs: <https://developer.android.com/reference/android/graphics/Outline#setConvexPath(android.graphics.Path)>
pub fn[T : IsPath] Outline::set_convex_path(
  self : Outline,
  convex_path : T,
) -> Unit {
  m_outline__set_convex_path.invoke_void_obj(
    self.0,
    convex_path.as_path().as_jobject(),
  )
}

///|
let m_outline__set_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Outline", b"setEmpty", b"()V", false,
)

///|
/// Sets the outline to be empty.
/// Docs: <https://developer.android.com/reference/android/graphics/Outline#setEmpty()>
pub fn Outline::set_empty(self : Outline) -> Unit {
  m_outline__set_empty.invoke_void_0(self.0)
}

///|
let m_outline__set_oval : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Outline", b"setOval", b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Convenience for `#setOval(int, int, int, int)`
/// Docs: <https://developer.android.com/reference/android/graphics/Outline#setOval(android.graphics.Rect)>
pub fn[T : IsRect] Outline::set_oval(self : Outline, rect : T) -> Unit {
  m_outline__set_oval.invoke_void_obj(self.0, rect.as_rect().as_jobject())
}

///|
let m_outline__set_oval_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Outline", b"setOval", b"(IIII)V", false,
)

///|
/// Sets the outline to the oval defined by input rect.
/// Docs: <https://developer.android.com/reference/android/graphics/Outline#setOval(int,%20int,%20int,%20int)>
pub fn Outline::set_oval_int_int_int_int(
  self : Outline,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  m_outline__set_oval_int_int_int_int.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
let m_outline__set_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Outline", b"setPath", b"(Landroid/graphics/Path;)V", false,
)

///|
/// Sets the Outline to a `android.graphics.Path path`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Outline#setPath(android.graphics.Path)>
pub fn[T : IsPath] Outline::set_path(
  self : Outline,
  path : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_outline__set_path.invoke_void_obj(self.0, path.as_path().as_jobject())
}

///|
pub fn Outline::set_path_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_outline__set_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Outline", b"setRect", b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Convenience for `#setRect(int, int, int, int)`
/// Docs: <https://developer.android.com/reference/android/graphics/Outline#setRect(android.graphics.Rect)>
pub fn[T : IsRect] Outline::set_rect(self : Outline, rect : T) -> Unit {
  m_outline__set_rect.invoke_void_obj(self.0, rect.as_rect().as_jobject())
}

///|
let m_outline__set_rect_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Outline", b"setRect", b"(IIII)V", false,
)

///|
/// Sets the Outline to the rect defined by the input coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Outline#setRect(int,%20int,%20int,%20int)>
pub fn Outline::set_rect_int_int_int_int(
  self : Outline,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  m_outline__set_rect_int_int_int_int.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
let m_outline__set_round_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Outline", b"setRoundRect", b"(Landroid/graphics/Rect;F)V", false,
)

///|
/// Convenience for `#setRoundRect(int, int, int, int, float)`
/// Docs: <https://developer.android.com/reference/android/graphics/Outline#setRoundRect(android.graphics.Rect,%20float)>
pub fn[T : IsRect] Outline::set_round_rect(
  self : Outline,
  rect : T,
  radius : Float,
) -> Unit {
  let args = m_outline__set_round_rect.borrow_args(2)
  let held0 = rect.as_rect().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, radius)
  m_outline__set_round_rect.invoke_void(self.0, args)
  m_outline__set_round_rect.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_outline__set_round_rect_int_int_int_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Outline", b"setRoundRect", b"(IIIIF)V", false,
)

///|
/// Sets the Outline to the rounded rect defined by the input coordinates and corner radius.
/// Docs: <https://developer.android.com/reference/android/graphics/Outline#setRoundRect(int,%20int,%20int,%20int,%20float)>
pub fn Outline::set_round_rect_int_int_int_int_float(
  self : Outline,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
  radius : Float,
) -> Unit {
  let args = m_outline__set_round_rect_int_int_int_int_float.borrow_args(5)
  args.set_i32(0, left)
  args.set_i32(1, top)
  args.set_i32(2, right)
  args.set_i32(3, bottom)
  args.set_f32(4, radius)
  m_outline__set_round_rect_int_int_int_int_float.invoke_void(self.0, args)
  m_outline__set_round_rect_int_int_int_int_float.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] Outline::cast(obj : T) -> Outline? {
  @JniRuntime.cast(obj.as_jobject())
}
