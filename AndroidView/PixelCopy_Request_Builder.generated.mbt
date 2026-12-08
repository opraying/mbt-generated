///|
/// A builder to create the complete PixelCopy request, which is then executed by calling `#request(Request, Executor, Consumer)` with the built request returned from `#build()`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy.Request.Builder>
/// java: android.view.PixelCopy$Request$Builder
pub struct PixelCopy_Request_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PixelCopy_Request_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PixelCopy_Request_Builder with fn from_jobject(
  obj,
) {
  PixelCopy_Request_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for PixelCopy_Request_Builder with fn static_class_name() {
  Some(b"android/view/PixelCopy$Request$Builder")
}

///|
pub impl Eq for PixelCopy_Request_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PixelCopy_Request_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PixelCopy_Request_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PixelCopy_Request_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PixelCopy_Request_Builder with Eq::{equal, not_equal}

///|
pub extend PixelCopy_Request_Builder with Hash::{hash_combine, hash}

///|
pub extend PixelCopy_Request_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for PixelCopy_Request_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PixelCopy_Request_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PixelCopy_Request_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsPixelCopy_Request_Builder {
  fn as_pixel_copy_request_builder(Self) -> PixelCopy_Request_Builder
}

///|
pub impl IsPixelCopy_Request_Builder for PixelCopy_Request_Builder with fn as_pixel_copy_request_builder(
  self,
) {
  self
}

///|
pub extend PixelCopy_Request_Builder with IsPixelCopy_Request_Builder::{
  as_pixel_copy_request_builder,
}

///|
pub impl @JavaLang.IsObject for PixelCopy_Request_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PixelCopy_Request_Builder with @JavaLang.IsObject::{as_object}

///|
let m_pixel_copy_request_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PixelCopy$Request$Builder", b"build", b"()Landroid/view/PixelCopy$Request;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy.Request.Builder#build()>
pub fn PixelCopy_Request_Builder::build(
  self : PixelCopy_Request_Builder,
) -> PixelCopy_Request raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_pixel_copy_request_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PixelCopy_Request::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PixelCopy_Request::from_jobject(obj)
  }
}

///|
pub fn PixelCopy_Request_Builder::build_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_pixel_copy_request_builder__of_surface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PixelCopy$Request$Builder", b"ofSurface", b"(Landroid/view/Surface;)Landroid/view/PixelCopy$Request$Builder;",
  true,
)

///|
/// Creates a PixelCopy Builder for the given `Surface`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy.Request.Builder#ofSurface(android.view.Surface)>
pub fn[T : IsSurface] PixelCopy_Request_Builder::of_surface(
  source : T,
) -> PixelCopy_Request_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_pixel_copy_request_builder__of_surface.invoke_static_obj_obj(
    source.as_surface().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PixelCopy_Request_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PixelCopy_Request_Builder::from_jobject(obj)
  }
}

///|
pub fn PixelCopy_Request_Builder::of_surface_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_pixel_copy_request_builder__of_surface_surface_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PixelCopy$Request$Builder", b"ofSurface", b"(Landroid/view/SurfaceView;)Landroid/view/PixelCopy$Request$Builder;",
  true,
)

///|
/// Creates a PixelCopy Builder for the `Surface` belonging to the given `SurfaceView`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy.Request.Builder#ofSurface(android.view.SurfaceView)>
pub fn[T : IsSurfaceView] PixelCopy_Request_Builder::of_surface_surface_view(
  source : T,
) -> PixelCopy_Request_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_pixel_copy_request_builder__of_surface_surface_view.invoke_static_obj_obj(
    source.as_surface_view().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PixelCopy_Request_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PixelCopy_Request_Builder::from_jobject(obj)
  }
}

///|
pub fn PixelCopy_Request_Builder::of_surface_surface_view_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_pixel_copy_request_builder__of_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PixelCopy$Request$Builder", b"ofWindow", b"(Landroid/view/View;)Landroid/view/PixelCopy$Request$Builder;",
  true,
)

///|
/// Creates a PixelCopy Builder for the `Window` that the given `View` is attached to.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy.Request.Builder#ofWindow(android.view.View)>
pub fn[T : IsView] PixelCopy_Request_Builder::of_window(
  source : T,
) -> PixelCopy_Request_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_pixel_copy_request_builder__of_window.invoke_static_obj_obj(
    source.as_view().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PixelCopy_Request_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PixelCopy_Request_Builder::from_jobject(obj)
  }
}

///|
pub fn PixelCopy_Request_Builder::of_window_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_pixel_copy_request_builder__of_window_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PixelCopy$Request$Builder", b"ofWindow", b"(Landroid/view/Window;)Landroid/view/PixelCopy$Request$Builder;",
  true,
)

///|
/// Creates a PixelCopy Builder for the given `Window`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy.Request.Builder#ofWindow(android.view.Window)>
pub fn[T : IsWindow] PixelCopy_Request_Builder::of_window_window(
  source : T,
) -> PixelCopy_Request_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_pixel_copy_request_builder__of_window_window.invoke_static_obj_obj(
    source.as_window().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PixelCopy_Request_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PixelCopy_Request_Builder::from_jobject(obj)
  }
}

///|
pub fn PixelCopy_Request_Builder::of_window_window_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_pixel_copy_request_builder__set_destination_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PixelCopy$Request$Builder", b"setDestinationBitmap", b"(Landroid/graphics/Bitmap;)Landroid/view/PixelCopy$Request$Builder;",
  false,
)

///|
/// Specifies the output bitmap in which to store the result.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy.Request.Builder#setDestinationBitmap(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] PixelCopy_Request_Builder::set_destination_bitmap(
  self : PixelCopy_Request_Builder,
  destination : T?,
) -> PixelCopy_Request_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held0 = match destination {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bitmap().as_jobject()
  }
  let value = m_pixel_copy_request_builder__set_destination_bitmap.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PixelCopy_Request_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PixelCopy_Request_Builder::from_jobject(obj)
  }
}

///|
pub fn PixelCopy_Request_Builder::set_destination_bitmap_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_pixel_copy_request_builder__set_source_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PixelCopy$Request$Builder", b"setSourceRect", b"(Landroid/graphics/Rect;)Landroid/view/PixelCopy$Request$Builder;",
  false,
)

///|
/// Sets the region of the source to copy from.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy.Request.Builder#setSourceRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] PixelCopy_Request_Builder::set_source_rect(
  self : PixelCopy_Request_Builder,
  src_rect : T?,
) -> PixelCopy_Request_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held0 = match src_rect {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  let value = m_pixel_copy_request_builder__set_source_rect.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PixelCopy_Request_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PixelCopy_Request_Builder::from_jobject(obj)
  }
}

///|
pub fn PixelCopy_Request_Builder::set_source_rect_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] PixelCopy_Request_Builder::cast(
  obj : T,
) -> PixelCopy_Request_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
