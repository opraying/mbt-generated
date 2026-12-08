///|
/// Builder class for `Magnifier` objects.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier.Builder>
/// java: android.widget.Magnifier$Builder
pub struct Magnifier_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Magnifier_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Magnifier_Builder with fn from_jobject(obj) {
  Magnifier_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Magnifier_Builder with fn static_class_name() {
  Some(b"android/widget/Magnifier$Builder")
}

///|
pub impl Eq for Magnifier_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Magnifier_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Magnifier_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Magnifier_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Magnifier_Builder with Eq::{equal, not_equal}

///|
pub extend Magnifier_Builder with Hash::{hash_combine, hash}

///|
pub extend Magnifier_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for Magnifier_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Magnifier_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Magnifier_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsMagnifier_Builder {
  fn as_magnifier_builder(Self) -> Magnifier_Builder
}

///|
pub impl IsMagnifier_Builder for Magnifier_Builder with fn as_magnifier_builder(
  self,
) {
  self
}

///|
pub extend Magnifier_Builder with IsMagnifier_Builder::{as_magnifier_builder}

///|
pub impl @JavaLang.IsObject for Magnifier_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Magnifier_Builder with @JavaLang.IsObject::{as_object}

///|
let m_magnifier_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier$Builder", b"build", b"()Landroid/widget/Magnifier;",
  false,
)

///|
/// Builds a `Magnifier` instance based on the configuration of this `Builder`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier.Builder#build()>
pub fn Magnifier_Builder::build(
  self : Magnifier_Builder,
) -> Magnifier raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_magnifier_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Magnifier::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Magnifier::from_jobject(obj)
  }
}

///|
pub fn Magnifier_Builder::build_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_magnifier_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier$Builder", b"<init>", b"(Landroid/view/View;)V", false,
)

///|
/// Construct a new builder for `Magnifier` objects.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier.Builder#Builder(android.view.View)>
pub fn[T : @AndroidView.IsView] Magnifier_Builder::new(
  view : T,
) -> Magnifier_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_magnifier_builder__new.invoke_new_obj(
    view.as_view().as_jobject(),
  )
  match made {
    Some(obj) => Magnifier_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Magnifier_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Magnifier_Builder::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_magnifier_builder__set_clipping_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier$Builder", b"setClippingEnabled", b"(Z)Landroid/widget/Magnifier$Builder;",
  false,
)

///|
/// Defines the behavior of the magnifier when it is requested to position outside the surface of the main application window.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier.Builder#setClippingEnabled(boolean)>
pub fn Magnifier_Builder::set_clipping_enabled(
  self : Magnifier_Builder,
  clip : Bool,
) -> Magnifier_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_magnifier_builder__set_clipping_enabled.borrow_args(1)
  args.set_bool(0, clip)
  let value = m_magnifier_builder__set_clipping_enabled.invoke_obj(self.0, args)
  m_magnifier_builder__set_clipping_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Magnifier_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Magnifier_Builder::from_jobject(obj)
  }
}

///|
pub fn Magnifier_Builder::set_clipping_enabled_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_magnifier_builder__set_corner_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier$Builder", b"setCornerRadius", b"(F)Landroid/widget/Magnifier$Builder;",
  false,
)

///|
/// Sets the corner radius of the magnifier window, in pixels.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier.Builder#setCornerRadius(float)>
pub fn Magnifier_Builder::set_corner_radius(
  self : Magnifier_Builder,
  corner_radius : Float,
) -> Magnifier_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_magnifier_builder__set_corner_radius.borrow_args(1)
  args.set_f32(0, corner_radius)
  let value = m_magnifier_builder__set_corner_radius.invoke_obj(self.0, args)
  m_magnifier_builder__set_corner_radius.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Magnifier_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Magnifier_Builder::from_jobject(obj)
  }
}

///|
pub fn Magnifier_Builder::set_corner_radius_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_magnifier_builder__set_default_source_to_magnifier_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier$Builder", b"setDefaultSourceToMagnifierOffset", b"(II)Landroid/widget/Magnifier$Builder;",
  false,
)

///|
/// Sets an offset that should be added to the content source center to obtain the position of the magnifier window, when the `#show(float, float)` method is called.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier.Builder#setDefaultSourceToMagnifierOffset(int,%20int)>
pub fn Magnifier_Builder::set_default_source_to_magnifier_offset(
  self : Magnifier_Builder,
  horizontal_offset : Int32,
  vertical_offset : Int32,
) -> Magnifier_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_magnifier_builder__set_default_source_to_magnifier_offset.invoke_obj_i32_i32(
    self.0,
    horizontal_offset,
    vertical_offset,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Magnifier_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Magnifier_Builder::from_jobject(obj)
  }
}

///|
pub fn Magnifier_Builder::set_default_source_to_magnifier_offset_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_magnifier_builder__set_elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier$Builder", b"setElevation", b"(F)Landroid/widget/Magnifier$Builder;",
  false,
)

///|
/// Sets the elevation of the magnifier window, in pixels.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier.Builder#setElevation(float)>
pub fn Magnifier_Builder::set_elevation(
  self : Magnifier_Builder,
  elevation : Float,
) -> Magnifier_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_magnifier_builder__set_elevation.borrow_args(1)
  args.set_f32(0, elevation)
  let value = m_magnifier_builder__set_elevation.invoke_obj(self.0, args)
  m_magnifier_builder__set_elevation.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Magnifier_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Magnifier_Builder::from_jobject(obj)
  }
}

///|
pub fn Magnifier_Builder::set_elevation_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_magnifier_builder__set_initial_zoom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier$Builder", b"setInitialZoom", b"(F)Landroid/widget/Magnifier$Builder;",
  false,
)

///|
/// Sets the zoom to be applied to the chosen content before being copied to the magnifier.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier.Builder#setInitialZoom(float)>
pub fn Magnifier_Builder::set_initial_zoom(
  self : Magnifier_Builder,
  zoom : Float,
) -> Magnifier_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_magnifier_builder__set_initial_zoom.borrow_args(1)
  args.set_f32(0, zoom)
  let value = m_magnifier_builder__set_initial_zoom.invoke_obj(self.0, args)
  m_magnifier_builder__set_initial_zoom.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Magnifier_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Magnifier_Builder::from_jobject(obj)
  }
}

///|
pub fn Magnifier_Builder::set_initial_zoom_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_magnifier_builder__set_overlay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier$Builder", b"setOverlay", b"(Landroid/graphics/drawable/Drawable;)Landroid/widget/Magnifier$Builder;",
  false,
)

///|
/// Sets an overlay that will be drawn on the top of the magnifier.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier.Builder#setOverlay(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] Magnifier_Builder::set_overlay(
  self : Magnifier_Builder,
  overlay : T?,
) -> Magnifier_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match overlay {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  let value = m_magnifier_builder__set_overlay.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Magnifier_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Magnifier_Builder::from_jobject(obj)
  }
}

///|
pub fn Magnifier_Builder::set_overlay_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_magnifier_builder__set_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier$Builder", b"setSize", b"(II)Landroid/widget/Magnifier$Builder;",
  false,
)

///|
/// Sets the size of the magnifier window, in pixels.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier.Builder#setSize(int,%20int)>
pub fn Magnifier_Builder::set_size(
  self : Magnifier_Builder,
  width : Int32,
  height : Int32,
) -> Magnifier_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_magnifier_builder__set_size.invoke_obj_i32_i32(
    self.0,
    width,
    height,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Magnifier_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Magnifier_Builder::from_jobject(obj)
  }
}

///|
pub fn Magnifier_Builder::set_size_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_magnifier_builder__set_source_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier$Builder", b"setSourceBounds", b"(IIII)Landroid/widget/Magnifier$Builder;",
  false,
)

///|
/// Defines the bounds of the rectangle where the magnifier will be able to copy its content from.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier.Builder#setSourceBounds(int,%20int,%20int,%20int)>
pub fn Magnifier_Builder::set_source_bounds(
  self : Magnifier_Builder,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Magnifier_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_magnifier_builder__set_source_bounds.borrow_args(4)
  args.set_i32(0, left)
  args.set_i32(1, top)
  args.set_i32(2, right)
  args.set_i32(3, bottom)
  let value = m_magnifier_builder__set_source_bounds.invoke_obj(self.0, args)
  m_magnifier_builder__set_source_bounds.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Magnifier_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Magnifier_Builder::from_jobject(obj)
  }
}

///|
pub fn Magnifier_Builder::set_source_bounds_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] Magnifier_Builder::cast(
  obj : T,
) -> Magnifier_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
