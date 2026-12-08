///|
/// Describes a set of insets for window content.
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets>
/// java: android.view.WindowInsets
pub struct WindowInsets(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowInsets with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowInsets with fn from_jobject(obj) {
  WindowInsets(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowInsets with fn static_class_name() {
  Some(b"android/view/WindowInsets")
}

///|
pub impl Eq for WindowInsets with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowInsets with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowInsets with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowInsets with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowInsets with Eq::{equal, not_equal}

///|
pub extend WindowInsets with Hash::{hash_combine, hash}

///|
pub extend WindowInsets with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowInsets with fn to_repr(self) {
  @debug.Repr::opaque_("WindowInsets", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WindowInsets with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowInsets {
  fn as_window_insets(Self) -> WindowInsets
}

///|
pub impl IsWindowInsets for WindowInsets with fn as_window_insets(self) {
  self
}

///|
pub extend WindowInsets with IsWindowInsets::{as_window_insets}

///|
pub impl @JavaLang.IsObject for WindowInsets with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowInsets with @JavaLang.IsObject::{as_object}

///|
let f_window_insets__consumed : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowInsets", b"CONSUMED", b"Landroid/view/WindowInsets;", true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#CONSUMED>
pub fn WindowInsets::get_consumed() -> WindowInsets raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_window_insets__consumed.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WindowInsets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets::from_jobject(obj)
  }
}

///|
pub fn WindowInsets::consumed_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets__consume_display_cutout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"consumeDisplayCutout", b"()Landroid/view/WindowInsets;",
  false,
)

///|
/// Returns a copy of this WindowInsets with the cutout fully consumed.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#consumeDisplayCutout()>
pub fn WindowInsets::consume_display_cutout(
  self : WindowInsets,
) -> WindowInsets raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_window_insets__consume_display_cutout.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets::from_jobject(obj)
  }
}

///|
pub fn WindowInsets::consume_display_cutout_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_window_insets__consume_stable_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"consumeStableInsets", b"()Landroid/view/WindowInsets;",
  false,
)

///|
/// Returns a copy of this WindowInsets with the stable insets fully consumed.
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#consumeStableInsets()>
pub fn WindowInsets::consume_stable_insets(self : WindowInsets) -> WindowInsets {
  let value = m_window_insets__consume_stable_insets.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets::from_jobject(obj)
  }
}

///|
let m_window_insets__consume_system_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"consumeSystemWindowInsets", b"()Landroid/view/WindowInsets;",
  false,
)

///|
/// Returns a copy of this WindowInsets with the system window insets fully consumed.
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#consumeSystemWindowInsets()>
pub fn WindowInsets::consume_system_window_insets(
  self : WindowInsets,
) -> WindowInsets {
  let value = m_window_insets__consume_system_window_insets.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets::from_jobject(obj)
  }
}

///|
let m_window_insets__display_cutout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"getDisplayCutout", b"()Landroid/view/DisplayCutout;",
  false,
)

///|
/// Returns the display cutout if there is one.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#getDisplayCutout()>
pub fn WindowInsets::display_cutout(
  self : WindowInsets,
) -> DisplayCutout? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_window_insets__display_cutout.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DisplayCutout::from_jobject(obj))
  }
}

///|
pub fn WindowInsets::display_cutout_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_window_insets__display_shape : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"getDisplayShape", b"()Landroid/view/DisplayShape;",
  false,
)

///|
/// Returns the display shape in the coordinate space of the window.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#getDisplayShape()>
pub fn WindowInsets::display_shape(
  self : WindowInsets,
) -> DisplayShape? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_window_insets__display_shape.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DisplayShape::from_jobject(obj))
  }
}

///|
pub fn WindowInsets::display_shape_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_window_insets__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WindowInsets::equals(
  self : WindowInsets,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_window_insets__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_window_insets__frame : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"getFrame", b"()Landroid/util/Size;", false,
)

///|
/// Returns the assumed size of the window, relative to which the `#getInsets` and `#getBoundingRects` have been calculated.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#getFrame()>
pub fn WindowInsets::frame(
  self : WindowInsets,
) -> @AndroidUtil.Size raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_window_insets__frame.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidUtil.Size::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidUtil.Size::from_jobject(obj)
  }
}

///|
pub fn WindowInsets::frame_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_window_insets__get_bounding_rects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"getBoundingRects", b"(I)Ljava/util/List;", false,
)

///|
/// Returns a list of `Rect`s, each of which is the bounding rectangle for an area that is being partially or fully obscured inside the window.
/// signature: (I)Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#getBoundingRects(int)>
pub fn WindowInsets::get_bounding_rects(
  self : WindowInsets,
  type_mask : Int32,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_window_insets__get_bounding_rects.invoke_obj_i32(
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
pub fn WindowInsets::get_bounding_rects_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_window_insets__get_bounding_rects_ignoring_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"getBoundingRectsIgnoringVisibility", b"(I)Ljava/util/List;",
  false,
)

///|
/// Returns a list of `Rect`s, each of which is the bounding rectangle for an area that can be partially or fully obscured inside the window, regardless of whether that type is currently
/// signature: (I)Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#getBoundingRectsIgnoringVisibility(int)>
pub fn WindowInsets::get_bounding_rects_ignoring_visibility(
  self : WindowInsets,
  type_mask : Int32,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_window_insets__get_bounding_rects_ignoring_visibility.invoke_obj_i32(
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
pub fn WindowInsets::get_bounding_rects_ignoring_visibility_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_window_insets__get_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"getInsets", b"(I)Landroid/graphics/Insets;", false,
)

///|
/// Returns the insets of a specific set of windows causing insets, denoted by the `typeMask` bit mask of `Type`s.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#getInsets(int)>
pub fn WindowInsets::get_insets(
  self : WindowInsets,
  type_mask : Int32,
) -> @AndroidGraphics.Insets raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets__get_insets.invoke_obj_i32(self.0, type_mask)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Insets::from_jobject(obj)
  }
}

///|
pub fn WindowInsets::get_insets_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets__get_insets_ignoring_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"getInsetsIgnoringVisibility", b"(I)Landroid/graphics/Insets;",
  false,
)

///|
/// Returns the insets a specific set of windows can cause, denoted by the `typeMask` bit mask of `Type`s, regardless of whether that type is currently visible or not.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#getInsetsIgnoringVisibility(int)>
pub fn WindowInsets::get_insets_ignoring_visibility(
  self : WindowInsets,
  type_mask : Int32,
) -> @AndroidGraphics.Insets raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets__get_insets_ignoring_visibility.invoke_obj_i32(
    self.0,
    type_mask,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Insets::from_jobject(obj)
  }
}

///|
pub fn WindowInsets::get_insets_ignoring_visibility_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets__get_rounded_corner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"getRoundedCorner", b"(I)Landroid/view/RoundedCorner;",
  false,
)

///|
/// Returns the `RoundedCorner` of the given position if there is one.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#getRoundedCorner(int)>
pub fn WindowInsets::get_rounded_corner(
  self : WindowInsets,
  position : Int32,
) -> RoundedCorner? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_window_insets__get_rounded_corner.invoke_obj_i32(
    self.0,
    position,
  )
  match value {
    None => None
    Some(obj) => Some(RoundedCorner::from_jobject(obj))
  }
}

///|
pub fn WindowInsets::get_rounded_corner_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_window_insets__has_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"hasInsets", b"()Z", false,
)

///|
/// Returns true if this WindowInsets has any nonzero insets.
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#hasInsets()>
pub fn WindowInsets::has_insets(self : WindowInsets) -> Bool {
  let value = m_window_insets__has_insets.invoke_bool_0(self.0)
  value
}

///|
let m_window_insets__has_stable_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"hasStableInsets", b"()Z", false,
)

///|
/// Returns true if this WindowInsets has nonzero stable insets.
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#hasStableInsets()>
pub fn WindowInsets::has_stable_insets(self : WindowInsets) -> Bool {
  let value = m_window_insets__has_stable_insets.invoke_bool_0(self.0)
  value
}

///|
let m_window_insets__has_system_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"hasSystemWindowInsets", b"()Z", false,
)

///|
/// Returns true if this WindowInsets has nonzero system window insets.
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#hasSystemWindowInsets()>
pub fn WindowInsets::has_system_window_insets(self : WindowInsets) -> Bool {
  let value = m_window_insets__has_system_window_insets.invoke_bool_0(self.0)
  value
}

///|
let m_window_insets__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#hashCode()>
pub fn WindowInsets::hash_code(self : WindowInsets) -> Int32 {
  let value = m_window_insets__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_window_insets__inset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"inset", b"(IIII)Landroid/view/WindowInsets;", false,
)

///|
/// Returns a copy of this instance inset in the given directions.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#inset(int,%20int,%20int,%20int)>
pub fn WindowInsets::inset(
  self : WindowInsets,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> WindowInsets raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_window_insets__inset.borrow_args(4)
  args.set_i32(0, left)
  args.set_i32(1, top)
  args.set_i32(2, right)
  args.set_i32(3, bottom)
  let value = m_window_insets__inset.invoke_obj(self.0, args)
  m_window_insets__inset.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets::from_jobject(obj)
  }
}

///|
pub fn WindowInsets::inset_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_window_insets__inset_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"inset", b"(Landroid/graphics/Insets;)Landroid/view/WindowInsets;",
  false,
)

///|
/// Returns a copy of this instance inset in the given directions.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#inset(android.graphics.Insets)>
pub fn[T : @AndroidGraphics.IsInsets] WindowInsets::inset_insets(
  self : WindowInsets,
  insets : T,
) -> WindowInsets raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets__inset_insets.invoke_obj_obj(
    self.0,
    insets.as_insets().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets::from_jobject(obj)
  }
}

///|
pub fn WindowInsets::inset_insets_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets__is_consumed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"isConsumed", b"()Z", false,
)

///|
/// Check if these insets have been fully consumed.
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#isConsumed()>
pub fn WindowInsets::is_consumed(self : WindowInsets) -> Bool {
  let value = m_window_insets__is_consumed.invoke_bool_0(self.0)
  value
}

///|
let m_window_insets__is_round : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"isRound", b"()Z", false,
)

///|
/// Returns true if the associated window has a round shape.
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#isRound()>
pub fn WindowInsets::is_round(self : WindowInsets) -> Bool {
  let value = m_window_insets__is_round.invoke_bool_0(self.0)
  value
}

///|
let m_window_insets__is_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"isVisible", b"(I)Z", false,
)

///|
/// Returns whether a set of windows that may cause insets is currently visible on screen, regardless of whether it actually overlaps with this window.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#isVisible(int)>
pub fn WindowInsets::is_visible(
  self : WindowInsets,
  type_mask : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets__is_visible.invoke_bool_i32(self.0, type_mask)
  value
}

///|
pub fn WindowInsets::is_visible_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets__mandatory_system_gesture_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"getMandatorySystemGestureInsets", b"()Landroid/graphics/Insets;",
  false,
)

///|
/// Returns the mandatory system gesture insets.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#getMandatorySystemGestureInsets()>
pub fn WindowInsets::mandatory_system_gesture_insets(
  self : WindowInsets,
) -> @AndroidGraphics.Insets raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_window_insets__mandatory_system_gesture_insets.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Insets::from_jobject(obj)
  }
}

///|
pub fn WindowInsets::mandatory_system_gesture_insets_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_window_insets__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"<init>", b"(Landroid/view/WindowInsets;)V", false,
)

///|
/// Construct a new WindowInsets, copying all values from a source WindowInsets.
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#WindowInsets(android.view.WindowInsets)>
pub fn[T : IsWindowInsets] WindowInsets::new(src : T) -> WindowInsets {
  let made = m_window_insets__new.invoke_new_obj(
    src.as_window_insets().as_jobject(),
  )
  match made {
    Some(obj) => WindowInsets::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowInsets::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_window_insets__privacy_indicator_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"getPrivacyIndicatorBounds", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Returns the `Rect` of the maximum bounds of the system privacy indicator, for the current orientation, in relative coordinates, or null if the bounds have not been loaded yet.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#getPrivacyIndicatorBounds()>
pub fn WindowInsets::privacy_indicator_bounds(
  self : WindowInsets,
) -> @AndroidGraphics.Rect? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_window_insets__privacy_indicator_bounds.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
  }
}

///|
pub fn WindowInsets::privacy_indicator_bounds_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_window_insets__replace_system_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"replaceSystemWindowInsets", b"(IIII)Landroid/view/WindowInsets;",
  false,
)

///|
/// Returns a copy of this WindowInsets with selected system window insets replaced with new values.
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#replaceSystemWindowInsets(int,%20int,%20int,%20int)>
pub fn WindowInsets::replace_system_window_insets(
  self : WindowInsets,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> WindowInsets {
  let args = m_window_insets__replace_system_window_insets.borrow_args(4)
  args.set_i32(0, left)
  args.set_i32(1, top)
  args.set_i32(2, right)
  args.set_i32(3, bottom)
  let value = m_window_insets__replace_system_window_insets.invoke_obj(
    self.0,
    args,
  )
  m_window_insets__replace_system_window_insets.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets::from_jobject(obj)
  }
}

///|
let m_window_insets__replace_system_window_insets_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"replaceSystemWindowInsets", b"(Landroid/graphics/Rect;)Landroid/view/WindowInsets;",
  false,
)

///|
/// Returns a copy of this WindowInsets with selected system window insets replaced with new values.
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#replaceSystemWindowInsets(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] WindowInsets::replace_system_window_insets_rect(
  self : WindowInsets,
  system_window_insets : T,
) -> WindowInsets {
  let value = m_window_insets__replace_system_window_insets_rect.invoke_obj_obj(
    self.0,
    system_window_insets.as_rect().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets::from_jobject(obj)
  }
}

///|
let m_window_insets__stable_inset_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"getStableInsetBottom", b"()I", false,
)

///|
/// Returns the bottom stable inset in pixels.
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#getStableInsetBottom()>
pub fn WindowInsets::stable_inset_bottom(self : WindowInsets) -> Int32 {
  let value = m_window_insets__stable_inset_bottom.invoke_i32_0(self.0)
  value
}

///|
let m_window_insets__stable_inset_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"getStableInsetLeft", b"()I", false,
)

///|
/// Returns the left stable inset in pixels.
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#getStableInsetLeft()>
pub fn WindowInsets::stable_inset_left(self : WindowInsets) -> Int32 {
  let value = m_window_insets__stable_inset_left.invoke_i32_0(self.0)
  value
}

///|
let m_window_insets__stable_inset_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"getStableInsetRight", b"()I", false,
)

///|
/// Returns the right stable inset in pixels.
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#getStableInsetRight()>
pub fn WindowInsets::stable_inset_right(self : WindowInsets) -> Int32 {
  let value = m_window_insets__stable_inset_right.invoke_i32_0(self.0)
  value
}

///|
let m_window_insets__stable_inset_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"getStableInsetTop", b"()I", false,
)

///|
/// Returns the top stable inset in pixels.
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#getStableInsetTop()>
pub fn WindowInsets::stable_inset_top(self : WindowInsets) -> Int32 {
  let value = m_window_insets__stable_inset_top.invoke_i32_0(self.0)
  value
}

///|
let m_window_insets__stable_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"getStableInsets", b"()Landroid/graphics/Insets;",
  false,
)

///|
/// Returns the stable insets in pixels.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#getStableInsets()>
pub fn WindowInsets::stable_insets(
  self : WindowInsets,
) -> @AndroidGraphics.Insets raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_window_insets__stable_insets.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Insets::from_jobject(obj)
  }
}

///|
pub fn WindowInsets::stable_insets_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_window_insets__system_gesture_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"getSystemGestureInsets", b"()Landroid/graphics/Insets;",
  false,
)

///|
/// Returns the system gesture insets.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#getSystemGestureInsets()>
pub fn WindowInsets::system_gesture_insets(
  self : WindowInsets,
) -> @AndroidGraphics.Insets raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_window_insets__system_gesture_insets.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Insets::from_jobject(obj)
  }
}

///|
pub fn WindowInsets::system_gesture_insets_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_window_insets__system_window_inset_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"getSystemWindowInsetBottom", b"()I", false,
)

///|
/// Returns the bottom system window inset in pixels.
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#getSystemWindowInsetBottom()>
pub fn WindowInsets::system_window_inset_bottom(self : WindowInsets) -> Int32 {
  let value = m_window_insets__system_window_inset_bottom.invoke_i32_0(self.0)
  value
}

///|
let m_window_insets__system_window_inset_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"getSystemWindowInsetLeft", b"()I", false,
)

///|
/// Returns the left system window inset in pixels.
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#getSystemWindowInsetLeft()>
pub fn WindowInsets::system_window_inset_left(self : WindowInsets) -> Int32 {
  let value = m_window_insets__system_window_inset_left.invoke_i32_0(self.0)
  value
}

///|
let m_window_insets__system_window_inset_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"getSystemWindowInsetRight", b"()I", false,
)

///|
/// Returns the right system window inset in pixels.
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#getSystemWindowInsetRight()>
pub fn WindowInsets::system_window_inset_right(self : WindowInsets) -> Int32 {
  let value = m_window_insets__system_window_inset_right.invoke_i32_0(self.0)
  value
}

///|
let m_window_insets__system_window_inset_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"getSystemWindowInsetTop", b"()I", false,
)

///|
/// Returns the top system window inset in pixels.
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#getSystemWindowInsetTop()>
pub fn WindowInsets::system_window_inset_top(self : WindowInsets) -> Int32 {
  let value = m_window_insets__system_window_inset_top.invoke_i32_0(self.0)
  value
}

///|
let m_window_insets__system_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"getSystemWindowInsets", b"()Landroid/graphics/Insets;",
  false,
)

///|
/// Returns the system window insets in pixels.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#getSystemWindowInsets()>
pub fn WindowInsets::system_window_insets(
  self : WindowInsets,
) -> @AndroidGraphics.Insets raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_window_insets__system_window_insets.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Insets::from_jobject(obj)
  }
}

///|
pub fn WindowInsets::system_window_insets_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_window_insets__tappable_element_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"getTappableElementInsets", b"()Landroid/graphics/Insets;",
  false,
)

///|
/// Returns the tappable element insets.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#getTappableElementInsets()>
pub fn WindowInsets::tappable_element_insets(
  self : WindowInsets,
) -> @AndroidGraphics.Insets raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_window_insets__tappable_element_insets.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Insets::from_jobject(obj)
  }
}

///|
pub fn WindowInsets::tappable_element_insets_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_window_insets__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets#toString()>
pub fn WindowInsets::to_string_(self : WindowInsets) -> String? {
  let value = m_window_insets__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowInsets::cast(obj : T) -> WindowInsets? {
  @JniRuntime.cast(obj.as_jobject())
}
