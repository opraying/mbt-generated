///|
/// Describes a set of insets for window content.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat>
/// java: androidx.core.view.WindowInsetsCompat
pub struct WindowInsetsCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowInsetsCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsCompat with fn from_jobject(obj) {
  WindowInsetsCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsCompat with fn static_class_name() {
  Some(b"androidx/core/view/WindowInsetsCompat")
}

///|
pub impl Eq for WindowInsetsCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowInsetsCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowInsetsCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowInsetsCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowInsetsCompat with Eq::{equal, not_equal}

///|
pub extend WindowInsetsCompat with Hash::{hash_combine, hash}

///|
pub extend WindowInsetsCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowInsetsCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WindowInsetsCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowInsetsCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowInsetsCompat {
  fn as_window_insets_compat(Self) -> WindowInsetsCompat
}

///|
pub impl IsWindowInsetsCompat for WindowInsetsCompat with fn as_window_insets_compat(
  self,
) {
  self
}

///|
pub extend WindowInsetsCompat with IsWindowInsetsCompat::{
  as_window_insets_compat,
}

///|
pub impl @JavaLang.IsObject for WindowInsetsCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowInsetsCompat with @JavaLang.IsObject::{as_object}

///|
let f_window_insets_compat__consumed : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"CONSUMED", b"Landroidx/core/view/WindowInsetsCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#CONSUMED>
pub fn WindowInsetsCompat::get_consumed() -> WindowInsetsCompat? {
  match f_window_insets_compat__consumed.get_static_obj() {
    None => None
    Some(obj) => Some(WindowInsetsCompat::from_jobject(obj))
  }
}

///|
let m_window_insets_compat__consume_display_cutout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"consumeDisplayCutout", b"()Landroidx/core/view/WindowInsetsCompat;",
  false,
)

///|
/// Returns a copy of this WindowInsets with the cutout fully consumed.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#consumeDisplayCutout()>
pub fn WindowInsetsCompat::consume_display_cutout(
  self : WindowInsetsCompat,
) -> WindowInsetsCompat {
  let value = m_window_insets_compat__consume_display_cutout.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat::from_jobject(obj)
  }
}

///|
let m_window_insets_compat__consume_stable_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"consumeStableInsets", b"()Landroidx/core/view/WindowInsetsCompat;",
  false,
)

///|
/// Returns a copy of this WindowInsets with the stable insets fully consumed.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#consumeStableInsets()>
pub fn WindowInsetsCompat::consume_stable_insets(
  self : WindowInsetsCompat,
) -> WindowInsetsCompat {
  let value = m_window_insets_compat__consume_stable_insets.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat::from_jobject(obj)
  }
}

///|
let m_window_insets_compat__consume_system_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"consumeSystemWindowInsets", b"()Landroidx/core/view/WindowInsetsCompat;",
  false,
)

///|
/// Returns a copy of this WindowInsets with the system window insets fully consumed.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#consumeSystemWindowInsets()>
pub fn WindowInsetsCompat::consume_system_window_insets(
  self : WindowInsetsCompat,
) -> WindowInsetsCompat {
  let value = m_window_insets_compat__consume_system_window_insets.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat::from_jobject(obj)
  }
}

///|
let m_window_insets_compat__display_cutout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"getDisplayCutout", b"()Landroidx/core/view/DisplayCutoutCompat;",
  false,
)

///|
/// Returns the display cutout if there is one.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#getDisplayCutout()>
pub fn WindowInsetsCompat::display_cutout(
  self : WindowInsetsCompat,
) -> DisplayCutoutCompat? {
  let value = m_window_insets_compat__display_cutout.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DisplayCutoutCompat::from_jobject(obj))
  }
}

///|
let m_window_insets_compat__display_shape : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"getDisplayShape", b"()Landroidx/core/view/DisplayShapeCompat;",
  false,
)

///|
/// Returns the display shape in the coordinate space of the window.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#getDisplayShape()>
pub fn WindowInsetsCompat::display_shape(
  self : WindowInsetsCompat,
) -> DisplayShapeCompat? {
  let value = m_window_insets_compat__display_shape.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DisplayShapeCompat::from_jobject(obj))
  }
}

///|
let m_window_insets_compat__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WindowInsetsCompat::equals(
  self : WindowInsetsCompat,
  o : T,
) -> Bool {
  let value = m_window_insets_compat__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_window_insets_compat__get_bounding_rects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"getBoundingRects", b"(I)Ljava/util/List;",
  false,
)

///|
/// Returns a list of `Rect`s, each of which is the bounding rectangle for an area that is being partially or fully obscured inside the window.
/// signature: (I)Ljava/util/List<Landroid/graphics/Rect;>;
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#getBoundingRects(int)>
pub fn WindowInsetsCompat::get_bounding_rects(
  self : WindowInsetsCompat,
  type_mask : Int32,
) -> @JavaUtil.List[@AndroidGraphics.Rect] {
  let value = m_window_insets_compat__get_bounding_rects.invoke_obj_i32(
    self.0,
    type_mask,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_window_insets_compat__get_bounding_rects_ignoring_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"getBoundingRectsIgnoringVisibility",
  b"(I)Ljava/util/List;", false,
)

///|
/// Returns a list of `Rect`s, each of which is the bounding rectangle for an area that can be partially or fully obscured inside the window, regardless of whether that type is currently
/// signature: (I)Ljava/util/List<Landroid/graphics/Rect;>;
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#getBoundingRectsIgnoringVisibility(int)>
pub fn WindowInsetsCompat::get_bounding_rects_ignoring_visibility(
  self : WindowInsetsCompat,
  type_mask : Int32,
) -> @JavaUtil.List[@AndroidGraphics.Rect] {
  let value = m_window_insets_compat__get_bounding_rects_ignoring_visibility.invoke_obj_i32(
    self.0,
    type_mask,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_window_insets_compat__get_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"getInsets", b"(I)Landroidx/core/graphics/Insets;",
  false,
)

///|
/// Returns the insets of a specific set of windows causing insets, denoted by the `typeMask` bit mask of `Type`s.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#getInsets(int)>
pub fn WindowInsetsCompat::get_insets(
  self : WindowInsetsCompat,
  type_mask : Int32,
) -> @AndroidxCoreGraphics.Insets {
  let value = m_window_insets_compat__get_insets.invoke_obj_i32(
    self.0,
    type_mask,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxCoreGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxCoreGraphics.Insets::from_jobject(obj)
  }
}

///|
let m_window_insets_compat__get_insets_ignoring_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"getInsetsIgnoringVisibility", b"(I)Landroidx/core/graphics/Insets;",
  false,
)

///|
/// Returns the insets a specific set of windows can cause, denoted by the `typeMask` bit mask of `Type`s, regardless of whether that type is currently visible or not.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#getInsetsIgnoringVisibility(int)>
pub fn WindowInsetsCompat::get_insets_ignoring_visibility(
  self : WindowInsetsCompat,
  type_mask : Int32,
) -> @AndroidxCoreGraphics.Insets {
  let value = m_window_insets_compat__get_insets_ignoring_visibility.invoke_obj_i32(
    self.0,
    type_mask,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxCoreGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxCoreGraphics.Insets::from_jobject(obj)
  }
}

///|
let m_window_insets_compat__get_rounded_corner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"getRoundedCorner", b"(I)Landroidx/core/view/RoundedCornerCompat;",
  false,
)

///|
/// Returns the `RoundedCornerCompat` of the given position if there is one.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#getRoundedCorner(int)>
pub fn WindowInsetsCompat::get_rounded_corner(
  self : WindowInsetsCompat,
  position : Int32,
) -> RoundedCornerCompat? {
  let value = m_window_insets_compat__get_rounded_corner.invoke_obj_i32(
    self.0,
    position,
  )
  match value {
    None => None
    Some(obj) => Some(RoundedCornerCompat::from_jobject(obj))
  }
}

///|
let m_window_insets_compat__has_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"hasInsets", b"()Z", false,
)

///|
/// Returns true if this WindowInsets has any non-zero insets.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#hasInsets()>
pub fn WindowInsetsCompat::has_insets(self : WindowInsetsCompat) -> Bool {
  let value = m_window_insets_compat__has_insets.invoke_bool_0(self.0)
  value
}

///|
let m_window_insets_compat__has_stable_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"hasStableInsets", b"()Z", false,
)

///|
/// Returns true if this WindowInsets has nonzero stable insets.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#hasStableInsets()>
pub fn WindowInsetsCompat::has_stable_insets(self : WindowInsetsCompat) -> Bool {
  let value = m_window_insets_compat__has_stable_insets.invoke_bool_0(self.0)
  value
}

///|
let m_window_insets_compat__has_system_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"hasSystemWindowInsets", b"()Z", false,
)

///|
/// Returns true if this WindowInsets has nonzero system window insets.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#hasSystemWindowInsets()>
pub fn WindowInsetsCompat::has_system_window_insets(
  self : WindowInsetsCompat,
) -> Bool {
  let value = m_window_insets_compat__has_system_window_insets.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_window_insets_compat__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#hashCode()>
pub fn WindowInsetsCompat::hash_code(self : WindowInsetsCompat) -> Int32 {
  let value = m_window_insets_compat__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_window_insets_compat__inset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"inset", b"(Landroidx/core/graphics/Insets;)Landroidx/core/view/WindowInsetsCompat;",
  false,
)

///|
/// Returns a copy of this instance inset in the given directions.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#inset(androidx.core.graphics.Insets)>
pub fn[T : @AndroidxCoreGraphics.IsInsets] WindowInsetsCompat::inset(
  self : WindowInsetsCompat,
  insets : T,
) -> WindowInsetsCompat {
  let value = m_window_insets_compat__inset.invoke_obj_obj(
    self.0,
    insets.as_insets().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat::from_jobject(obj)
  }
}

///|
let m_window_insets_compat__inset_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"inset", b"(IIII)Landroidx/core/view/WindowInsetsCompat;",
  false,
)

///|
/// Returns a copy of this instance inset in the given directions.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#inset(int,%20int,%20int,%20int)>
pub fn WindowInsetsCompat::inset_int_int_int_int(
  self : WindowInsetsCompat,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> WindowInsetsCompat {
  let args = m_window_insets_compat__inset_int_int_int_int.borrow_args(4)
  args.set_i32(0, left)
  args.set_i32(1, top)
  args.set_i32(2, right)
  args.set_i32(3, bottom)
  let value = m_window_insets_compat__inset_int_int_int_int.invoke_obj(
    self.0,
    args,
  )
  m_window_insets_compat__inset_int_int_int_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat::from_jobject(obj)
  }
}

///|
let m_window_insets_compat__is_consumed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"isConsumed", b"()Z", false,
)

///|
/// Check if these insets have been fully consumed.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#isConsumed()>
pub fn WindowInsetsCompat::is_consumed(self : WindowInsetsCompat) -> Bool {
  let value = m_window_insets_compat__is_consumed.invoke_bool_0(self.0)
  value
}

///|
let m_window_insets_compat__is_round : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"isRound", b"()Z", false,
)

///|
/// Returns true if the associated window has a round shape.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#isRound()>
pub fn WindowInsetsCompat::is_round(self : WindowInsetsCompat) -> Bool {
  let value = m_window_insets_compat__is_round.invoke_bool_0(self.0)
  value
}

///|
let m_window_insets_compat__is_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"isVisible", b"(I)Z", false,
)

///|
/// Returns whether a set of windows that may cause insets is currently visible on screen, regardless of whether it actually overlaps with this window.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#isVisible(int)>
pub fn WindowInsetsCompat::is_visible(
  self : WindowInsetsCompat,
  type_mask : Int32,
) -> Bool {
  let value = m_window_insets_compat__is_visible.invoke_bool_i32(
    self.0,
    type_mask,
  )
  value
}

///|
let m_window_insets_compat__mandatory_system_gesture_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"getMandatorySystemGestureInsets", b"()Landroidx/core/graphics/Insets;",
  false,
)

///|
/// Returns the mandatory system gesture insets.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#getMandatorySystemGestureInsets()>
pub fn WindowInsetsCompat::mandatory_system_gesture_insets(
  self : WindowInsetsCompat,
) -> @AndroidxCoreGraphics.Insets {
  let value = m_window_insets_compat__mandatory_system_gesture_insets.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxCoreGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxCoreGraphics.Insets::from_jobject(obj)
  }
}

///|
let m_window_insets_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"<init>", b"(Landroidx/core/view/WindowInsetsCompat;)V",
  false,
)

///|
/// Constructs a new WindowInsetsCompat, copying all values from a source WindowInsetsCompat.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#WindowInsetsCompat(androidx.core.view.WindowInsetsCompat)>
pub fn[T : IsWindowInsetsCompat] WindowInsetsCompat::new(
  src : T?,
) -> WindowInsetsCompat {
  let held0 = match src {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_window_insets_compat().as_jobject()
  }
  let made = m_window_insets_compat__new.invoke_new_obj(held0)
  match made {
    Some(obj) => WindowInsetsCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_window_insets_compat__privacy_indicator_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"getPrivacyIndicatorBounds", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Returns a `Rect` representing the bounds of the system privacy indicator, for the current orientation, in the window space coordinates.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#getPrivacyIndicatorBounds()>
pub fn WindowInsetsCompat::privacy_indicator_bounds(
  self : WindowInsetsCompat,
) -> @AndroidGraphics.Rect? {
  let value = m_window_insets_compat__privacy_indicator_bounds.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
  }
}

///|
let m_window_insets_compat__replace_system_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"replaceSystemWindowInsets", b"(Landroid/graphics/Rect;)Landroidx/core/view/WindowInsetsCompat;",
  false,
)

///|
/// Returns a copy of this WindowInsets with selected system window insets replaced with new values.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#replaceSystemWindowInsets(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] WindowInsetsCompat::replace_system_window_insets(
  self : WindowInsetsCompat,
  system_window_insets : T,
) -> WindowInsetsCompat {
  let value = m_window_insets_compat__replace_system_window_insets.invoke_obj_obj(
    self.0,
    system_window_insets.as_rect().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat::from_jobject(obj)
  }
}

///|
let m_window_insets_compat__replace_system_window_insets_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"replaceSystemWindowInsets", b"(IIII)Landroidx/core/view/WindowInsetsCompat;",
  false,
)

///|
/// Returns a copy of this WindowInsets with selected system window insets replaced with new values.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#replaceSystemWindowInsets(int,%20int,%20int,%20int)>
pub fn WindowInsetsCompat::replace_system_window_insets_int_int_int_int(
  self : WindowInsetsCompat,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> WindowInsetsCompat {
  let args = m_window_insets_compat__replace_system_window_insets_int_int_int_int.borrow_args(
    4,
  )
  args.set_i32(0, left)
  args.set_i32(1, top)
  args.set_i32(2, right)
  args.set_i32(3, bottom)
  let value = m_window_insets_compat__replace_system_window_insets_int_int_int_int.invoke_obj(
    self.0,
    args,
  )
  m_window_insets_compat__replace_system_window_insets_int_int_int_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat::from_jobject(obj)
  }
}

///|
let m_window_insets_compat__stable_inset_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"getStableInsetBottom", b"()I", false,
)

///|
/// Returns the bottom stable inset in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#getStableInsetBottom()>
pub fn WindowInsetsCompat::stable_inset_bottom(
  self : WindowInsetsCompat,
) -> Int32 {
  let value = m_window_insets_compat__stable_inset_bottom.invoke_i32_0(self.0)
  value
}

///|
let m_window_insets_compat__stable_inset_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"getStableInsetLeft", b"()I", false,
)

///|
/// Returns the left stable inset in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#getStableInsetLeft()>
pub fn WindowInsetsCompat::stable_inset_left(
  self : WindowInsetsCompat,
) -> Int32 {
  let value = m_window_insets_compat__stable_inset_left.invoke_i32_0(self.0)
  value
}

///|
let m_window_insets_compat__stable_inset_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"getStableInsetRight", b"()I", false,
)

///|
/// Returns the right stable inset in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#getStableInsetRight()>
pub fn WindowInsetsCompat::stable_inset_right(
  self : WindowInsetsCompat,
) -> Int32 {
  let value = m_window_insets_compat__stable_inset_right.invoke_i32_0(self.0)
  value
}

///|
let m_window_insets_compat__stable_inset_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"getStableInsetTop", b"()I", false,
)

///|
/// Returns the top stable inset in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#getStableInsetTop()>
pub fn WindowInsetsCompat::stable_inset_top(self : WindowInsetsCompat) -> Int32 {
  let value = m_window_insets_compat__stable_inset_top.invoke_i32_0(self.0)
  value
}

///|
let m_window_insets_compat__stable_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"getStableInsets", b"()Landroidx/core/graphics/Insets;",
  false,
)

///|
/// Returns the stable insets in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#getStableInsets()>
pub fn WindowInsetsCompat::stable_insets(
  self : WindowInsetsCompat,
) -> @AndroidxCoreGraphics.Insets {
  let value = m_window_insets_compat__stable_insets.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxCoreGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxCoreGraphics.Insets::from_jobject(obj)
  }
}

///|
let m_window_insets_compat__system_gesture_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"getSystemGestureInsets", b"()Landroidx/core/graphics/Insets;",
  false,
)

///|
/// Returns the system gesture insets.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#getSystemGestureInsets()>
pub fn WindowInsetsCompat::system_gesture_insets(
  self : WindowInsetsCompat,
) -> @AndroidxCoreGraphics.Insets {
  let value = m_window_insets_compat__system_gesture_insets.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxCoreGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxCoreGraphics.Insets::from_jobject(obj)
  }
}

///|
let m_window_insets_compat__system_window_inset_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"getSystemWindowInsetBottom", b"()I",
  false,
)

///|
/// Returns the bottom system window inset in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#getSystemWindowInsetBottom()>
pub fn WindowInsetsCompat::system_window_inset_bottom(
  self : WindowInsetsCompat,
) -> Int32 {
  let value = m_window_insets_compat__system_window_inset_bottom.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_window_insets_compat__system_window_inset_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"getSystemWindowInsetLeft", b"()I",
  false,
)

///|
/// Returns the left system window inset in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#getSystemWindowInsetLeft()>
pub fn WindowInsetsCompat::system_window_inset_left(
  self : WindowInsetsCompat,
) -> Int32 {
  let value = m_window_insets_compat__system_window_inset_left.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_window_insets_compat__system_window_inset_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"getSystemWindowInsetRight", b"()I",
  false,
)

///|
/// Returns the right system window inset in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#getSystemWindowInsetRight()>
pub fn WindowInsetsCompat::system_window_inset_right(
  self : WindowInsetsCompat,
) -> Int32 {
  let value = m_window_insets_compat__system_window_inset_right.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_window_insets_compat__system_window_inset_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"getSystemWindowInsetTop", b"()I", false,
)

///|
/// Returns the top system window inset in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#getSystemWindowInsetTop()>
pub fn WindowInsetsCompat::system_window_inset_top(
  self : WindowInsetsCompat,
) -> Int32 {
  let value = m_window_insets_compat__system_window_inset_top.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_window_insets_compat__system_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"getSystemWindowInsets", b"()Landroidx/core/graphics/Insets;",
  false,
)

///|
/// Returns the system window insets in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#getSystemWindowInsets()>
pub fn WindowInsetsCompat::system_window_insets(
  self : WindowInsetsCompat,
) -> @AndroidxCoreGraphics.Insets {
  let value = m_window_insets_compat__system_window_insets.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxCoreGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxCoreGraphics.Insets::from_jobject(obj)
  }
}

///|
let m_window_insets_compat__tappable_element_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"getTappableElementInsets", b"()Landroidx/core/graphics/Insets;",
  false,
)

///|
/// Returns the tappable element insets.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#getTappableElementInsets()>
pub fn WindowInsetsCompat::tappable_element_insets(
  self : WindowInsetsCompat,
) -> @AndroidxCoreGraphics.Insets {
  let value = m_window_insets_compat__tappable_element_insets.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxCoreGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxCoreGraphics.Insets::from_jobject(obj)
  }
}

///|
let m_window_insets_compat__to_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"toWindowInsets", b"()Landroid/view/WindowInsets;",
  false,
)

///|
/// Return the source `WindowInsets` instance used in this `WindowInsetsCompat`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#toWindowInsets()>
pub fn WindowInsetsCompat::to_window_insets(
  self : WindowInsetsCompat,
) -> @AndroidView.WindowInsets? {
  let value = m_window_insets_compat__to_window_insets.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.WindowInsets::from_jobject(obj))
  }
}

///|
let m_window_insets_compat__to_window_insets_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"toWindowInsetsCompat", b"(Landroid/view/WindowInsets;)Landroidx/core/view/WindowInsetsCompat;",
  true,
)

///|
/// Wrap an instance of `WindowInsets` into a `WindowInsetsCompat`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#toWindowInsetsCompat(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] WindowInsetsCompat::to_window_insets_compat(
  insets : T,
) -> WindowInsetsCompat {
  let value = m_window_insets_compat__to_window_insets_compat.invoke_static_obj_obj(
    insets.as_window_insets().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat::from_jobject(obj)
  }
}

///|
let m_window_insets_compat__to_window_insets_compat_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat", b"toWindowInsetsCompat", b"(Landroid/view/WindowInsets;Landroid/view/View;)Landroidx/core/view/WindowInsetsCompat;",
  true,
)

///|
/// Wrap an instance of `WindowInsets` into a `WindowInsetsCompat`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat#toWindowInsetsCompat(android.view.WindowInsets,%20android.view.View)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @AndroidView.IsView] WindowInsetsCompat::to_window_insets_compat_view(
  insets : T0,
  view : T1?,
) -> WindowInsetsCompat {
  let args = m_window_insets_compat__to_window_insets_compat_view.borrow_args(2)
  let held0 = insets.as_window_insets().as_jobject()
  args.set_obj(0, held0)
  let held1 = match view {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_window_insets_compat__to_window_insets_compat_view.invoke_static_obj(
    args,
  )
  m_window_insets_compat__to_window_insets_compat_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowInsetsCompat::cast(
  obj : T,
) -> WindowInsetsCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
