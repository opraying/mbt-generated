///|
/// A Builder class to construct a DisplayCutout instance.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout.Builder>
/// java: android.view.DisplayCutout$Builder
pub struct DisplayCutout_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayCutout_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayCutout_Builder with fn from_jobject(
  obj,
) {
  DisplayCutout_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayCutout_Builder with fn static_class_name() {
  Some(b"android/view/DisplayCutout$Builder")
}

///|
pub impl Eq for DisplayCutout_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayCutout_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayCutout_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayCutout_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayCutout_Builder with Eq::{equal, not_equal}

///|
pub extend DisplayCutout_Builder with Hash::{hash_combine, hash}

///|
pub extend DisplayCutout_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayCutout_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DisplayCutout_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DisplayCutout_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayCutout_Builder {
  fn as_display_cutout_builder(Self) -> DisplayCutout_Builder
}

///|
pub impl IsDisplayCutout_Builder for DisplayCutout_Builder with fn as_display_cutout_builder(
  self,
) {
  self
}

///|
pub extend DisplayCutout_Builder with IsDisplayCutout_Builder::{
  as_display_cutout_builder,
}

///|
pub impl @JavaLang.IsObject for DisplayCutout_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DisplayCutout_Builder with @JavaLang.IsObject::{as_object}

///|
let m_display_cutout_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout$Builder", b"build", b"()Landroid/view/DisplayCutout;",
  false,
)

///|
/// Construct a new `DisplayCutout` with the set parameters.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout.Builder#build()>
pub fn DisplayCutout_Builder::build(
  self : DisplayCutout_Builder,
) -> DisplayCutout raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_display_cutout_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DisplayCutout::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayCutout::from_jobject(obj)
  }
}

///|
pub fn DisplayCutout_Builder::build_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_display_cutout_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout$Builder", b"<init>", b"()V", false,
)

///|
/// Begin building a DisplayCutout.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout.Builder#Builder()>
pub fn DisplayCutout_Builder::new() -> DisplayCutout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_display_cutout_builder__new.invoke_new_0()
  match made {
    Some(obj) => DisplayCutout_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DisplayCutout_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn DisplayCutout_Builder::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_display_cutout_builder__set_bounding_rect_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout$Builder", b"setBoundingRectBottom", b"(Landroid/graphics/Rect;)Landroid/view/DisplayCutout$Builder;",
  false,
)

///|
/// Set a bounding rectangle for a non-functional area on the display which is located on the bottom of the screen.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout.Builder#setBoundingRectBottom(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] DisplayCutout_Builder::set_bounding_rect_bottom(
  self : DisplayCutout_Builder,
  bounding_rect_bottom : T,
) -> DisplayCutout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_display_cutout_builder__set_bounding_rect_bottom.invoke_obj_obj(
    self.0,
    bounding_rect_bottom.as_rect().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DisplayCutout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayCutout_Builder::from_jobject(obj)
  }
}

///|
pub fn DisplayCutout_Builder::set_bounding_rect_bottom_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_display_cutout_builder__set_bounding_rect_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout$Builder", b"setBoundingRectLeft", b"(Landroid/graphics/Rect;)Landroid/view/DisplayCutout$Builder;",
  false,
)

///|
/// Set a bounding rectangle for a non-functional area on the display which is located on the left of the screen.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout.Builder#setBoundingRectLeft(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] DisplayCutout_Builder::set_bounding_rect_left(
  self : DisplayCutout_Builder,
  bounding_rect_left : T,
) -> DisplayCutout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_display_cutout_builder__set_bounding_rect_left.invoke_obj_obj(
    self.0,
    bounding_rect_left.as_rect().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DisplayCutout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayCutout_Builder::from_jobject(obj)
  }
}

///|
pub fn DisplayCutout_Builder::set_bounding_rect_left_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_display_cutout_builder__set_bounding_rect_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout$Builder", b"setBoundingRectRight", b"(Landroid/graphics/Rect;)Landroid/view/DisplayCutout$Builder;",
  false,
)

///|
/// Set a bounding rectangle for a non-functional area on the display which is located on the right of the screen.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout.Builder#setBoundingRectRight(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] DisplayCutout_Builder::set_bounding_rect_right(
  self : DisplayCutout_Builder,
  bounding_rect_right : T,
) -> DisplayCutout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_display_cutout_builder__set_bounding_rect_right.invoke_obj_obj(
    self.0,
    bounding_rect_right.as_rect().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DisplayCutout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayCutout_Builder::from_jobject(obj)
  }
}

///|
pub fn DisplayCutout_Builder::set_bounding_rect_right_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_display_cutout_builder__set_bounding_rect_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout$Builder", b"setBoundingRectTop", b"(Landroid/graphics/Rect;)Landroid/view/DisplayCutout$Builder;",
  false,
)

///|
/// Set a bounding rectangle for a non-functional area on the display which is located on the top of the screen.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout.Builder#setBoundingRectTop(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] DisplayCutout_Builder::set_bounding_rect_top(
  self : DisplayCutout_Builder,
  bounding_rect_top : T,
) -> DisplayCutout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_display_cutout_builder__set_bounding_rect_top.invoke_obj_obj(
    self.0,
    bounding_rect_top.as_rect().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DisplayCutout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayCutout_Builder::from_jobject(obj)
  }
}

///|
pub fn DisplayCutout_Builder::set_bounding_rect_top_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_display_cutout_builder__set_cutout_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout$Builder", b"setCutoutPath", b"(Landroid/graphics/Path;)Landroid/view/DisplayCutout$Builder;",
  false,
)

///|
/// Set the cutout `Path`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout.Builder#setCutoutPath(android.graphics.Path)>
pub fn[T : @AndroidGraphics.IsPath] DisplayCutout_Builder::set_cutout_path(
  self : DisplayCutout_Builder,
  cutout_path : T,
) -> DisplayCutout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_display_cutout_builder__set_cutout_path.invoke_obj_obj(
    self.0,
    cutout_path.as_path().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DisplayCutout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayCutout_Builder::from_jobject(obj)
  }
}

///|
pub fn DisplayCutout_Builder::set_cutout_path_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_display_cutout_builder__set_safe_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout$Builder", b"setSafeInsets", b"(Landroid/graphics/Insets;)Landroid/view/DisplayCutout$Builder;",
  false,
)

///|
/// Set the safe insets.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout.Builder#setSafeInsets(android.graphics.Insets)>
pub fn[T : @AndroidGraphics.IsInsets] DisplayCutout_Builder::set_safe_insets(
  self : DisplayCutout_Builder,
  safe_insets : T,
) -> DisplayCutout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_display_cutout_builder__set_safe_insets.invoke_obj_obj(
    self.0,
    safe_insets.as_insets().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DisplayCutout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayCutout_Builder::from_jobject(obj)
  }
}

///|
pub fn DisplayCutout_Builder::set_safe_insets_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_display_cutout_builder__set_waterfall_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout$Builder", b"setWaterfallInsets", b"(Landroid/graphics/Insets;)Landroid/view/DisplayCutout$Builder;",
  false,
)

///|
/// Set the waterfall insets of the DisplayCutout.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout.Builder#setWaterfallInsets(android.graphics.Insets)>
pub fn[T : @AndroidGraphics.IsInsets] DisplayCutout_Builder::set_waterfall_insets(
  self : DisplayCutout_Builder,
  waterfall_insets : T,
) -> DisplayCutout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_display_cutout_builder__set_waterfall_insets.invoke_obj_obj(
    self.0,
    waterfall_insets.as_insets().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DisplayCutout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayCutout_Builder::from_jobject(obj)
  }
}

///|
pub fn DisplayCutout_Builder::set_waterfall_insets_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] DisplayCutout_Builder::cast(
  obj : T,
) -> DisplayCutout_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
