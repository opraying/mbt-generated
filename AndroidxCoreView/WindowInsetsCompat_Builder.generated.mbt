/// Builder for `WindowInsetsCompat`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Builder>
/// java: androidx.core.view.WindowInsetsCompat$Builder
pub struct WindowInsetsCompat_Builder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for WindowInsetsCompat_Builder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for WindowInsetsCompat_Builder with from_jobject(obj) {
  WindowInsetsCompat_Builder(obj)
}

pub impl @JniRuntime.JavaObject for WindowInsetsCompat_Builder with static_class_name() {
  Some(b"androidx/core/view/WindowInsetsCompat$Builder")
}

pub impl Eq for WindowInsetsCompat_Builder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for WindowInsetsCompat_Builder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for WindowInsetsCompat_Builder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend WindowInsetsCompat_Builder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend WindowInsetsCompat_Builder with Eq::{equal, not_equal}

pub extend WindowInsetsCompat_Builder with Hash::{hash_combine, hash}

pub extend WindowInsetsCompat_Builder with Show::{output, to_string}

pub impl @debug.Debug for WindowInsetsCompat_Builder with to_repr(self) {
  @debug.Repr::opaque_("WindowInsetsCompat_Builder", @debug.Repr::literal(self.0.to_string()))
}

pub extend WindowInsetsCompat_Builder with @debug.Debug::{to_repr}

pub(open) trait IsWindowInsetsCompat_Builder {
  as_window_insets_compat_builder(Self) -> WindowInsetsCompat_Builder
}

pub impl IsWindowInsetsCompat_Builder for WindowInsetsCompat_Builder with as_window_insets_compat_builder(self) {
  self
}

pub extend WindowInsetsCompat_Builder with IsWindowInsetsCompat_Builder::{as_window_insets_compat_builder}

pub impl @JavaLang.IsObject for WindowInsetsCompat_Builder with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend WindowInsetsCompat_Builder with @JavaLang.IsObject::{as_object}

let m_window_insets_compat_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/WindowInsetsCompat$Builder", b"build", b"()Landroidx/core/view/WindowInsetsCompat;", false)
/// Builds a `WindowInsetsCompat` instance.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Builder#build()>
pub fn WindowInsetsCompat_Builder::build(self : WindowInsetsCompat_Builder) -> WindowInsetsCompat {
  let value = m_window_insets_compat_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat::from_jobject(obj)
  }
}

let m_window_insets_compat_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/WindowInsetsCompat$Builder", b"<init>", b"()V", false)
/// Creates a builder where all insets are initially consumed.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Builder#Builder()>
pub fn WindowInsetsCompat_Builder::new() -> WindowInsetsCompat_Builder {
  let made = m_window_insets_compat_builder__new.invoke_new_0()
  match made {
    Some(obj) => WindowInsetsCompat_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_window_insets_compat_builder__new_window_insets_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/WindowInsetsCompat$Builder", b"<init>", b"(Landroidx/core/view/WindowInsetsCompat;)V", false)
/// Creates a builder where all insets are initialized from `WindowInsetsCompat`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Builder#Builder(androidx.core.view.WindowInsetsCompat)>
pub fn[T : IsWindowInsetsCompat] WindowInsetsCompat_Builder::new_window_insets_compat(insets : T) -> WindowInsetsCompat_Builder {
  let made = m_window_insets_compat_builder__new_window_insets_compat.invoke_new_obj(insets.as_window_insets_compat().as_jobject())
  match made {
    Some(obj) => WindowInsetsCompat_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_window_insets_compat_builder__set_bounding_rects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/WindowInsetsCompat$Builder", b"setBoundingRects", b"(ILjava/util/List;)Landroidx/core/view/WindowInsetsCompat$Builder;", false)
/// Sets the bounding rects.
/// signature: (ILjava/util/List<Landroid/graphics/Rect;>;)Landroidx/core/view/WindowInsetsCompat$Builder;
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Builder#setBoundingRects(int,%20java.util.List)>
pub fn[T : @JavaUtil.IsList] WindowInsetsCompat_Builder::set_bounding_rects(self : WindowInsetsCompat_Builder, type_mask : Int, rects : T) -> WindowInsetsCompat_Builder {
  let args = m_window_insets_compat_builder__set_bounding_rects.borrow_args(2)
  args.set_i32(0, type_mask)
  let held1 = rects.as_list().as_jobject()
  args.set_obj(1, held1)
  let value = m_window_insets_compat_builder__set_bounding_rects.invoke_obj(self.0, args)
  m_window_insets_compat_builder__set_bounding_rects.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat_Builder::from_jobject(obj)
  }
}

let m_window_insets_compat_builder__set_bounding_rects_ignoring_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/WindowInsetsCompat$Builder", b"setBoundingRectsIgnoringVisibility", b"(ILjava/util/List;)Landroidx/core/view/WindowInsetsCompat$Builder;", false)
/// Sets the bounding rects ignoring visibility.
/// signature: (ILjava/util/List<Landroid/graphics/Rect;>;)Landroidx/core/view/WindowInsetsCompat$Builder;
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Builder#setBoundingRectsIgnoringVisibility(int,%20java.util.List)>
pub fn[T : @JavaUtil.IsList] WindowInsetsCompat_Builder::set_bounding_rects_ignoring_visibility(self : WindowInsetsCompat_Builder, type_mask : Int, rects : T) -> WindowInsetsCompat_Builder {
  let args = m_window_insets_compat_builder__set_bounding_rects_ignoring_visibility.borrow_args(2)
  args.set_i32(0, type_mask)
  let held1 = rects.as_list().as_jobject()
  args.set_obj(1, held1)
  let value = m_window_insets_compat_builder__set_bounding_rects_ignoring_visibility.invoke_obj(self.0, args)
  m_window_insets_compat_builder__set_bounding_rects_ignoring_visibility.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat_Builder::from_jobject(obj)
  }
}

let m_window_insets_compat_builder__set_display_cutout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/WindowInsetsCompat$Builder", b"setDisplayCutout", b"(Landroidx/core/view/DisplayCutoutCompat;)Landroidx/core/view/WindowInsetsCompat$Builder;", false)
/// Sets the display cutout.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Builder#setDisplayCutout(androidx.core.view.DisplayCutoutCompat)>
pub fn[T : IsDisplayCutoutCompat] WindowInsetsCompat_Builder::set_display_cutout(self : WindowInsetsCompat_Builder, display_cutout : T?) -> WindowInsetsCompat_Builder {
  let held0 = match display_cutout {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_display_cutout_compat().as_jobject()
  }
  let value = m_window_insets_compat_builder__set_display_cutout.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat_Builder::from_jobject(obj)
  }
}

let m_window_insets_compat_builder__set_display_shape : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/WindowInsetsCompat$Builder", b"setDisplayShape", b"(Landroidx/core/view/DisplayShapeCompat;)Landroidx/core/view/WindowInsetsCompat$Builder;", false)
/// Sets the display shape.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Builder#setDisplayShape(androidx.core.view.DisplayShapeCompat)>
pub fn[T : IsDisplayShapeCompat] WindowInsetsCompat_Builder::set_display_shape(self : WindowInsetsCompat_Builder, display_shape : T) -> WindowInsetsCompat_Builder {
  let value = m_window_insets_compat_builder__set_display_shape.invoke_obj_obj(self.0, display_shape.as_display_shape_compat().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat_Builder::from_jobject(obj)
  }
}

let m_window_insets_compat_builder__set_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/WindowInsetsCompat$Builder", b"setInsets", b"(ILandroidx/core/graphics/Insets;)Landroidx/core/view/WindowInsetsCompat$Builder;", false)
/// Sets the insets of a specific window type in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Builder#setInsets(int,%20androidx.core.graphics.Insets)>
pub fn[T : @AndroidxCoreGraphics.IsInsets] WindowInsetsCompat_Builder::set_insets(self : WindowInsetsCompat_Builder, type_mask : Int, insets : T) -> WindowInsetsCompat_Builder {
  let args = m_window_insets_compat_builder__set_insets.borrow_args(2)
  args.set_i32(0, type_mask)
  let held1 = insets.as_insets().as_jobject()
  args.set_obj(1, held1)
  let value = m_window_insets_compat_builder__set_insets.invoke_obj(self.0, args)
  m_window_insets_compat_builder__set_insets.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat_Builder::from_jobject(obj)
  }
}

let m_window_insets_compat_builder__set_insets_ignoring_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/WindowInsetsCompat$Builder", b"setInsetsIgnoringVisibility", b"(ILandroidx/core/graphics/Insets;)Landroidx/core/view/WindowInsetsCompat$Builder;", false)
/// Sets the insets a specific window type in pixels, while ignoring its visibility state.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Builder#setInsetsIgnoringVisibility(int,%20androidx.core.graphics.Insets)>
pub fn[T : @AndroidxCoreGraphics.IsInsets] WindowInsetsCompat_Builder::set_insets_ignoring_visibility(self : WindowInsetsCompat_Builder, type_mask : Int, insets : T) -> WindowInsetsCompat_Builder {
  let args = m_window_insets_compat_builder__set_insets_ignoring_visibility.borrow_args(2)
  args.set_i32(0, type_mask)
  let held1 = insets.as_insets().as_jobject()
  args.set_obj(1, held1)
  let value = m_window_insets_compat_builder__set_insets_ignoring_visibility.invoke_obj(self.0, args)
  m_window_insets_compat_builder__set_insets_ignoring_visibility.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat_Builder::from_jobject(obj)
  }
}

let m_window_insets_compat_builder__set_mandatory_system_gesture_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/WindowInsetsCompat$Builder", b"setMandatorySystemGestureInsets", b"(Landroidx/core/graphics/Insets;)Landroidx/core/view/WindowInsetsCompat$Builder;", false)
/// Sets mandatory system gesture insets in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Builder#setMandatorySystemGestureInsets(androidx.core.graphics.Insets)>
pub fn[T : @AndroidxCoreGraphics.IsInsets] WindowInsetsCompat_Builder::set_mandatory_system_gesture_insets(self : WindowInsetsCompat_Builder, insets : T) -> WindowInsetsCompat_Builder {
  let value = m_window_insets_compat_builder__set_mandatory_system_gesture_insets.invoke_obj_obj(self.0, insets.as_insets().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat_Builder::from_jobject(obj)
  }
}

let m_window_insets_compat_builder__set_privacy_indicator_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/WindowInsetsCompat$Builder", b"setPrivacyIndicatorBounds", b"(Landroid/graphics/Rect;)Landroidx/core/view/WindowInsetsCompat$Builder;", false)
/// Sets the bounds of the system privacy indicator.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Builder#setPrivacyIndicatorBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] WindowInsetsCompat_Builder::set_privacy_indicator_bounds(self : WindowInsetsCompat_Builder, bounds : T?) -> WindowInsetsCompat_Builder {
  let held0 = match bounds {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  let value = m_window_insets_compat_builder__set_privacy_indicator_bounds.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat_Builder::from_jobject(obj)
  }
}

let m_window_insets_compat_builder__set_rounded_corner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/WindowInsetsCompat$Builder", b"setRoundedCorner", b"(ILandroidx/core/view/RoundedCornerCompat;)Landroidx/core/view/WindowInsetsCompat$Builder;", false)
/// Sets the rounded corner of given position.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Builder#setRoundedCorner(int,%20androidx.core.view.RoundedCornerCompat)>
pub fn[T : IsRoundedCornerCompat] WindowInsetsCompat_Builder::set_rounded_corner(self : WindowInsetsCompat_Builder, position : Int, rounded_corner : T?) -> WindowInsetsCompat_Builder {
  let args = m_window_insets_compat_builder__set_rounded_corner.borrow_args(2)
  args.set_i32(0, position)
  let held1 = match rounded_corner {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rounded_corner_compat().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_window_insets_compat_builder__set_rounded_corner.invoke_obj(self.0, args)
  m_window_insets_compat_builder__set_rounded_corner.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat_Builder::from_jobject(obj)
  }
}

let m_window_insets_compat_builder__set_stable_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/WindowInsetsCompat$Builder", b"setStableInsets", b"(Landroidx/core/graphics/Insets;)Landroidx/core/view/WindowInsetsCompat$Builder;", false)
/// Sets the stable insets in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Builder#setStableInsets(androidx.core.graphics.Insets)>
pub fn[T : @AndroidxCoreGraphics.IsInsets] WindowInsetsCompat_Builder::set_stable_insets(self : WindowInsetsCompat_Builder, insets : T) -> WindowInsetsCompat_Builder {
  let value = m_window_insets_compat_builder__set_stable_insets.invoke_obj_obj(self.0, insets.as_insets().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat_Builder::from_jobject(obj)
  }
}

let m_window_insets_compat_builder__set_system_gesture_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/WindowInsetsCompat$Builder", b"setSystemGestureInsets", b"(Landroidx/core/graphics/Insets;)Landroidx/core/view/WindowInsetsCompat$Builder;", false)
/// Sets system gesture insets in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Builder#setSystemGestureInsets(androidx.core.graphics.Insets)>
pub fn[T : @AndroidxCoreGraphics.IsInsets] WindowInsetsCompat_Builder::set_system_gesture_insets(self : WindowInsetsCompat_Builder, insets : T) -> WindowInsetsCompat_Builder {
  let value = m_window_insets_compat_builder__set_system_gesture_insets.invoke_obj_obj(self.0, insets.as_insets().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat_Builder::from_jobject(obj)
  }
}

let m_window_insets_compat_builder__set_system_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/WindowInsetsCompat$Builder", b"setSystemWindowInsets", b"(Landroidx/core/graphics/Insets;)Landroidx/core/view/WindowInsetsCompat$Builder;", false)
/// Sets system window insets in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Builder#setSystemWindowInsets(androidx.core.graphics.Insets)>
pub fn[T : @AndroidxCoreGraphics.IsInsets] WindowInsetsCompat_Builder::set_system_window_insets(self : WindowInsetsCompat_Builder, insets : T) -> WindowInsetsCompat_Builder {
  let value = m_window_insets_compat_builder__set_system_window_insets.invoke_obj_obj(self.0, insets.as_insets().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat_Builder::from_jobject(obj)
  }
}

let m_window_insets_compat_builder__set_tappable_element_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/WindowInsetsCompat$Builder", b"setTappableElementInsets", b"(Landroidx/core/graphics/Insets;)Landroidx/core/view/WindowInsetsCompat$Builder;", false)
/// Sets tappable element insets in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Builder#setTappableElementInsets(androidx.core.graphics.Insets)>
pub fn[T : @AndroidxCoreGraphics.IsInsets] WindowInsetsCompat_Builder::set_tappable_element_insets(self : WindowInsetsCompat_Builder, insets : T) -> WindowInsetsCompat_Builder {
  let value = m_window_insets_compat_builder__set_tappable_element_insets.invoke_obj_obj(self.0, insets.as_insets().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat_Builder::from_jobject(obj)
  }
}

let m_window_insets_compat_builder__set_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/WindowInsetsCompat$Builder", b"setVisible", b"(IZ)Landroidx/core/view/WindowInsetsCompat$Builder;", false)
/// Sets whether windows that can cause insets are currently visible on screen.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Builder#setVisible(int,%20boolean)>
pub fn WindowInsetsCompat_Builder::set_visible(self : WindowInsetsCompat_Builder, type_mask : Int, visible : Bool) -> WindowInsetsCompat_Builder {
  let args = m_window_insets_compat_builder__set_visible.borrow_args(2)
  args.set_i32(0, type_mask)
  args.set_bool(1, visible)
  let value = m_window_insets_compat_builder__set_visible.invoke_obj(self.0, args)
  m_window_insets_compat_builder__set_visible.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat_Builder::from_jobject(obj)
  }
}

pub fn[T : @JniRuntime.JavaObject] WindowInsetsCompat_Builder::cast(obj : T) -> WindowInsetsCompat_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

