/// Builder for WindowInsets.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Builder>
/// java: android.view.WindowInsets$Builder
pub struct WindowInsets_Builder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for WindowInsets_Builder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for WindowInsets_Builder with from_jobject(obj) {
  WindowInsets_Builder(obj)
}

pub impl @JniRuntime.JavaObject for WindowInsets_Builder with static_class_name() {
  Some(b"android/view/WindowInsets$Builder")
}

pub impl Eq for WindowInsets_Builder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for WindowInsets_Builder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for WindowInsets_Builder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend WindowInsets_Builder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend WindowInsets_Builder with Eq::{equal, not_equal}

pub extend WindowInsets_Builder with Hash::{hash_combine, hash}

pub extend WindowInsets_Builder with Show::{output, to_string}

pub impl @debug.Debug for WindowInsets_Builder with to_repr(self) {
  @debug.Repr::opaque_("WindowInsets_Builder", @debug.Repr::literal(self.0.to_string()))
}

pub extend WindowInsets_Builder with @debug.Debug::{to_repr}

pub(open) trait IsWindowInsets_Builder {
  as_window_insets_builder(Self) -> WindowInsets_Builder
}

pub impl IsWindowInsets_Builder for WindowInsets_Builder with as_window_insets_builder(self) {
  self
}

pub extend WindowInsets_Builder with IsWindowInsets_Builder::{as_window_insets_builder}

pub impl @JavaLang.IsObject for WindowInsets_Builder with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend WindowInsets_Builder with @JavaLang.IsObject::{as_object}

let m_window_insets_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsets$Builder", b"build", b"()Landroid/view/WindowInsets;", false)
/// Builds a `WindowInsets` instance.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Builder#build()>
pub fn WindowInsets_Builder::build(self : WindowInsets_Builder) -> WindowInsets raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_window_insets_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets::from_jobject(obj)
  }
}
pub fn WindowInsets_Builder::build_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_window_insets_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsets$Builder", b"<init>", b"()V", false)
/// Creates a builder where all insets are initially consumed.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Builder#Builder()>
pub fn WindowInsets_Builder::new() -> WindowInsets_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_window_insets_builder__new.invoke_new_0()
  match made {
    Some(obj) => WindowInsets_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowInsets_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}
pub fn WindowInsets_Builder::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_window_insets_builder__new_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsets$Builder", b"<init>", b"(Landroid/view/WindowInsets;)V", false)
/// Creates a builder where all insets are initialized from `WindowInsets`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Builder#Builder(android.view.WindowInsets)>
pub fn[T : IsWindowInsets] WindowInsets_Builder::new_window_insets(insets : T) -> WindowInsets_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_window_insets_builder__new_window_insets.invoke_new_obj(insets.as_window_insets().as_jobject())
  match made {
    Some(obj) => WindowInsets_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowInsets_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}
pub fn WindowInsets_Builder::new_window_insets_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_window_insets_builder__set_bounding_rects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsets$Builder", b"setBoundingRects", b"(ILjava/util/List;)Landroid/view/WindowInsets$Builder;", false)
/// Sets the bounding rects.
/// signature: (ILjava/util/List<Landroid/graphics/Rect;>;)Landroid/view/WindowInsets$Builder;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Builder#setBoundingRects(int,%20java.util.List)>
pub fn[T : @JavaUtil.IsList] WindowInsets_Builder::set_bounding_rects(self : WindowInsets_Builder, type_mask : Int, rects : T) -> WindowInsets_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_window_insets_builder__set_bounding_rects.borrow_args(2)
  args.set_i32(0, type_mask)
  let held1 = rects.as_list().as_jobject()
  args.set_obj(1, held1)
  let value = m_window_insets_builder__set_bounding_rects.invoke_obj(self.0, args)
  m_window_insets_builder__set_bounding_rects.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets_Builder::from_jobject(obj)
  }
}
pub fn WindowInsets_Builder::set_bounding_rects_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_window_insets_builder__set_bounding_rects_ignoring_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsets$Builder", b"setBoundingRectsIgnoringVisibility", b"(ILjava/util/List;)Landroid/view/WindowInsets$Builder;", false)
/// Sets the bounding rects while ignoring their visibility state.
/// signature: (ILjava/util/List<Landroid/graphics/Rect;>;)Landroid/view/WindowInsets$Builder;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Builder#setBoundingRectsIgnoringVisibility(int,%20java.util.List)>
pub fn[T : @JavaUtil.IsList] WindowInsets_Builder::set_bounding_rects_ignoring_visibility(self : WindowInsets_Builder, type_mask : Int, rects : T) -> WindowInsets_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_window_insets_builder__set_bounding_rects_ignoring_visibility.borrow_args(2)
  args.set_i32(0, type_mask)
  let held1 = rects.as_list().as_jobject()
  args.set_obj(1, held1)
  let value = m_window_insets_builder__set_bounding_rects_ignoring_visibility.invoke_obj(self.0, args)
  m_window_insets_builder__set_bounding_rects_ignoring_visibility.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets_Builder::from_jobject(obj)
  }
}
pub fn WindowInsets_Builder::set_bounding_rects_ignoring_visibility_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_window_insets_builder__set_display_cutout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsets$Builder", b"setDisplayCutout", b"(Landroid/view/DisplayCutout;)Landroid/view/WindowInsets$Builder;", false)
/// Sets the display cutout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Builder#setDisplayCutout(android.view.DisplayCutout)>
pub fn[T : IsDisplayCutout] WindowInsets_Builder::set_display_cutout(self : WindowInsets_Builder, display_cutout : T?) -> WindowInsets_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match display_cutout {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_display_cutout().as_jobject()
  }
  let value = m_window_insets_builder__set_display_cutout.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets_Builder::from_jobject(obj)
  }
}
pub fn WindowInsets_Builder::set_display_cutout_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_window_insets_builder__set_display_shape : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsets$Builder", b"setDisplayShape", b"(Landroid/view/DisplayShape;)Landroid/view/WindowInsets$Builder;", false)
/// Sets the display shape.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Builder#setDisplayShape(android.view.DisplayShape)>
pub fn[T : IsDisplayShape] WindowInsets_Builder::set_display_shape(self : WindowInsets_Builder, display_shape : T) -> WindowInsets_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_window_insets_builder__set_display_shape.invoke_obj_obj(self.0, display_shape.as_display_shape().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets_Builder::from_jobject(obj)
  }
}
pub fn WindowInsets_Builder::set_display_shape_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_window_insets_builder__set_frame : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsets$Builder", b"setFrame", b"(II)Landroid/view/WindowInsets$Builder;", false)
/// Set the frame size.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Builder#setFrame(int,%20int)>
pub fn WindowInsets_Builder::set_frame(self : WindowInsets_Builder, width : Int, height : Int) -> WindowInsets_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_window_insets_builder__set_frame.borrow_args(2)
  args.set_i32(0, width)
  args.set_i32(1, height)
  let value = m_window_insets_builder__set_frame.invoke_obj(self.0, args)
  m_window_insets_builder__set_frame.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets_Builder::from_jobject(obj)
  }
}
pub fn WindowInsets_Builder::set_frame_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_window_insets_builder__set_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsets$Builder", b"setInsets", b"(ILandroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;", false)
/// Sets the insets of a specific window type in pixels.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Builder#setInsets(int,%20android.graphics.Insets)>
pub fn[T : @AndroidGraphics.IsInsets] WindowInsets_Builder::set_insets(self : WindowInsets_Builder, type_mask : Int, insets : T) -> WindowInsets_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_window_insets_builder__set_insets.borrow_args(2)
  args.set_i32(0, type_mask)
  let held1 = insets.as_insets().as_jobject()
  args.set_obj(1, held1)
  let value = m_window_insets_builder__set_insets.invoke_obj(self.0, args)
  m_window_insets_builder__set_insets.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets_Builder::from_jobject(obj)
  }
}
pub fn WindowInsets_Builder::set_insets_available() -> Bool {
  @JniRuntime.api_available(30)
}

let m_window_insets_builder__set_insets_ignoring_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsets$Builder", b"setInsetsIgnoringVisibility", b"(ILandroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;", false)
/// Sets the insets a specific window type in pixels, while ignoring its visibility state.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Builder#setInsetsIgnoringVisibility(int,%20android.graphics.Insets)>
pub fn[T : @AndroidGraphics.IsInsets] WindowInsets_Builder::set_insets_ignoring_visibility(self : WindowInsets_Builder, type_mask : Int, insets : T) -> WindowInsets_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_window_insets_builder__set_insets_ignoring_visibility.borrow_args(2)
  args.set_i32(0, type_mask)
  let held1 = insets.as_insets().as_jobject()
  args.set_obj(1, held1)
  let value = m_window_insets_builder__set_insets_ignoring_visibility.invoke_obj(self.0, args)
  m_window_insets_builder__set_insets_ignoring_visibility.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets_Builder::from_jobject(obj)
  }
}
pub fn WindowInsets_Builder::set_insets_ignoring_visibility_available() -> Bool {
  @JniRuntime.api_available(30)
}

let m_window_insets_builder__set_mandatory_system_gesture_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsets$Builder", b"setMandatorySystemGestureInsets", b"(Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;", false)
/// Sets mandatory system gesture insets in pixels.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Builder#setMandatorySystemGestureInsets(android.graphics.Insets)>
pub fn[T : @AndroidGraphics.IsInsets] WindowInsets_Builder::set_mandatory_system_gesture_insets(self : WindowInsets_Builder, insets : T) -> WindowInsets_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_window_insets_builder__set_mandatory_system_gesture_insets.invoke_obj_obj(self.0, insets.as_insets().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets_Builder::from_jobject(obj)
  }
}
pub fn WindowInsets_Builder::set_mandatory_system_gesture_insets_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_window_insets_builder__set_privacy_indicator_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsets$Builder", b"setPrivacyIndicatorBounds", b"(Landroid/graphics/Rect;)Landroid/view/WindowInsets$Builder;", false)
/// Sets the bounds of the system privacy indicator.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Builder#setPrivacyIndicatorBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] WindowInsets_Builder::set_privacy_indicator_bounds(self : WindowInsets_Builder, bounds : T?) -> WindowInsets_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held0 = match bounds {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  let value = m_window_insets_builder__set_privacy_indicator_bounds.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets_Builder::from_jobject(obj)
  }
}
pub fn WindowInsets_Builder::set_privacy_indicator_bounds_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_window_insets_builder__set_rounded_corner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsets$Builder", b"setRoundedCorner", b"(ILandroid/view/RoundedCorner;)Landroid/view/WindowInsets$Builder;", false)
/// Sets the rounded corner of given position.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Builder#setRoundedCorner(int,%20android.view.RoundedCorner)>
pub fn[T : IsRoundedCorner] WindowInsets_Builder::set_rounded_corner(self : WindowInsets_Builder, position : Int, rounded_corner : T?) -> WindowInsets_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_window_insets_builder__set_rounded_corner.borrow_args(2)
  args.set_i32(0, position)
  let held1 = match rounded_corner {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rounded_corner().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_window_insets_builder__set_rounded_corner.invoke_obj(self.0, args)
  m_window_insets_builder__set_rounded_corner.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets_Builder::from_jobject(obj)
  }
}
pub fn WindowInsets_Builder::set_rounded_corner_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_window_insets_builder__set_stable_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsets$Builder", b"setStableInsets", b"(Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;", false)
/// Sets the stable insets in pixels.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Builder#setStableInsets(android.graphics.Insets)>
pub fn[T : @AndroidGraphics.IsInsets] WindowInsets_Builder::set_stable_insets(self : WindowInsets_Builder, stable_insets : T) -> WindowInsets_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_window_insets_builder__set_stable_insets.invoke_obj_obj(self.0, stable_insets.as_insets().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets_Builder::from_jobject(obj)
  }
}
pub fn WindowInsets_Builder::set_stable_insets_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_window_insets_builder__set_system_gesture_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsets$Builder", b"setSystemGestureInsets", b"(Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;", false)
/// Sets system gesture insets in pixels.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Builder#setSystemGestureInsets(android.graphics.Insets)>
pub fn[T : @AndroidGraphics.IsInsets] WindowInsets_Builder::set_system_gesture_insets(self : WindowInsets_Builder, insets : T) -> WindowInsets_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_window_insets_builder__set_system_gesture_insets.invoke_obj_obj(self.0, insets.as_insets().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets_Builder::from_jobject(obj)
  }
}
pub fn WindowInsets_Builder::set_system_gesture_insets_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_window_insets_builder__set_system_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsets$Builder", b"setSystemWindowInsets", b"(Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;", false)
/// Sets system window insets in pixels.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Builder#setSystemWindowInsets(android.graphics.Insets)>
pub fn[T : @AndroidGraphics.IsInsets] WindowInsets_Builder::set_system_window_insets(self : WindowInsets_Builder, system_window_insets : T) -> WindowInsets_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_window_insets_builder__set_system_window_insets.invoke_obj_obj(self.0, system_window_insets.as_insets().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets_Builder::from_jobject(obj)
  }
}
pub fn WindowInsets_Builder::set_system_window_insets_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_window_insets_builder__set_tappable_element_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsets$Builder", b"setTappableElementInsets", b"(Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;", false)
/// Sets tappable element insets in pixels.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Builder#setTappableElementInsets(android.graphics.Insets)>
pub fn[T : @AndroidGraphics.IsInsets] WindowInsets_Builder::set_tappable_element_insets(self : WindowInsets_Builder, insets : T) -> WindowInsets_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_window_insets_builder__set_tappable_element_insets.invoke_obj_obj(self.0, insets.as_insets().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets_Builder::from_jobject(obj)
  }
}
pub fn WindowInsets_Builder::set_tappable_element_insets_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_window_insets_builder__set_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsets$Builder", b"setVisible", b"(IZ)Landroid/view/WindowInsets$Builder;", false)
/// Sets whether windows that can cause insets are currently visible on screen.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Builder#setVisible(int,%20boolean)>
pub fn WindowInsets_Builder::set_visible(self : WindowInsets_Builder, type_mask : Int, visible : Bool) -> WindowInsets_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_window_insets_builder__set_visible.borrow_args(2)
  args.set_i32(0, type_mask)
  args.set_bool(1, visible)
  let value = m_window_insets_builder__set_visible.invoke_obj(self.0, args)
  m_window_insets_builder__set_visible.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets_Builder::from_jobject(obj)
  }
}
pub fn WindowInsets_Builder::set_visible_available() -> Bool {
  @JniRuntime.api_available(30)
}

pub fn[T : @JniRuntime.JavaObject] WindowInsets_Builder::cast(obj : T) -> WindowInsets_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

