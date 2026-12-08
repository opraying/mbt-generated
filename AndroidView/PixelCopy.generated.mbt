///|
/// Provides a mechanisms to issue pixel copy requests to allow for copy operations from `Surface` to `Bitmap`
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy>
/// java: android.view.PixelCopy
pub struct PixelCopy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PixelCopy with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PixelCopy with fn from_jobject(obj) {
  PixelCopy(obj)
}

///|
pub impl @JniRuntime.JavaObject for PixelCopy with fn static_class_name() {
  Some(b"android/view/PixelCopy")
}

///|
pub impl Eq for PixelCopy with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PixelCopy with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PixelCopy with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PixelCopy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PixelCopy with Eq::{equal, not_equal}

///|
pub extend PixelCopy with Hash::{hash_combine, hash}

///|
pub extend PixelCopy with Show::{output, to_string}

///|
pub impl @debug.Debug for PixelCopy with fn to_repr(self) {
  @debug.Repr::opaque_("PixelCopy", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PixelCopy with @debug.Debug::{to_repr}

///|
pub(open) trait IsPixelCopy {
  fn as_pixel_copy(Self) -> PixelCopy
}

///|
pub impl IsPixelCopy for PixelCopy with fn as_pixel_copy(self) {
  self
}

///|
pub extend PixelCopy with IsPixelCopy::{as_pixel_copy}

///|
pub impl @JavaLang.IsObject for PixelCopy with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PixelCopy with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy#ERROR_DESTINATION_INVALID>
pub const PixelCopy_ERROR_DESTINATION_INVALID : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy#ERROR_SOURCE_INVALID>
pub const PixelCopy_ERROR_SOURCE_INVALID : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy#ERROR_SOURCE_NO_DATA>
pub const PixelCopy_ERROR_SOURCE_NO_DATA : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy#ERROR_TIMEOUT>
pub const PixelCopy_ERROR_TIMEOUT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy#ERROR_UNKNOWN>
pub const PixelCopy_ERROR_UNKNOWN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy#SUCCESS>
pub const PixelCopy_SUCCESS : Int32 = 0

///|
let m_pixel_copy__request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PixelCopy", b"request", b"(Landroid/view/Surface;Landroid/graphics/Bitmap;Landroid/view/PixelCopy$OnPixelCopyFinishedListener;Landroid/os/Handler;)V",
  true,
)

///|
/// Requests a copy of the pixels from a `Surface` to be copied into a provided `Bitmap`.
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy#request(android.view.Surface,%20android.graphics.Bitmap,%20android.view.PixelCopy.OnPixelCopyFinishedListener,%20android.os.Handler)>
pub fn[
  T0 : IsSurface,
  T1 : @AndroidGraphics.IsBitmap,
  T2 : IsPixelCopy_OnPixelCopyFinishedListener,
  T3 : @AndroidOs.IsHandler,
] PixelCopy::request(
  source : T0,
  dest : T1,
  listener : T2,
  listener_thread : T3,
) -> Unit {
  let args = m_pixel_copy__request.borrow_args(4)
  let held0 = source.as_surface().as_jobject()
  args.set_obj(0, held0)
  let held1 = dest.as_bitmap().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener
    .as_pixel_copy_on_pixel_copy_finished_listener()
    .as_jobject()
  args.set_obj(2, held2)
  let held3 = listener_thread.as_handler().as_jobject()
  args.set_obj(3, held3)
  m_pixel_copy__request.invoke_static_void(args)
  m_pixel_copy__request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_pixel_copy__request_rect_bitmap_on_pixel_copy_finished_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PixelCopy", b"request", b"(Landroid/view/Surface;Landroid/graphics/Rect;Landroid/graphics/Bitmap;Landroid/view/PixelCopy$OnPixelCopyFinishedListener;Landroid/os/Handler;)V",
  true,
)

///|
/// Requests a copy of the pixels at the provided `Rect` from a `Surface` to be copied into a provided `Bitmap`.
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy#request(android.view.Surface,%20android.graphics.Rect,%20android.graphics.Bitmap,%20android.view.PixelCopy.OnPixelCopyFinishedListener,%20android.os.Handler)>
pub fn[
  T0 : IsSurface,
  T1 : @AndroidGraphics.IsRect,
  T2 : @AndroidGraphics.IsBitmap,
  T3 : IsPixelCopy_OnPixelCopyFinishedListener,
  T4 : @AndroidOs.IsHandler,
] PixelCopy::request_rect_bitmap_on_pixel_copy_finished_listener_handler(
  source : T0,
  src_rect : T1?,
  dest : T2,
  listener : T3,
  listener_thread : T4,
) -> Unit {
  let args = m_pixel_copy__request_rect_bitmap_on_pixel_copy_finished_listener_handler.borrow_args(
    5,
  )
  let held0 = source.as_surface().as_jobject()
  args.set_obj(0, held0)
  let held1 = match src_rect {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = dest.as_bitmap().as_jobject()
  args.set_obj(2, held2)
  let held3 = listener
    .as_pixel_copy_on_pixel_copy_finished_listener()
    .as_jobject()
  args.set_obj(3, held3)
  let held4 = listener_thread.as_handler().as_jobject()
  args.set_obj(4, held4)
  m_pixel_copy__request_rect_bitmap_on_pixel_copy_finished_listener_handler.invoke_static_void(
    args,
  )
  m_pixel_copy__request_rect_bitmap_on_pixel_copy_finished_listener_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
let m_pixel_copy__request_request_executor_consumer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PixelCopy", b"request", b"(Landroid/view/PixelCopy$Request;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V",
  true,
)

///|
/// Executes the pixel copy request
/// signature: (Landroid/view/PixelCopy$Request;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Landroid/view/PixelCopy$Result;>;)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy#request(android.view.PixelCopy.Request,%20java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[
  T0 : IsPixelCopy_Request,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : @JavaUtilFunction.IsConsumer,
] PixelCopy::request_request_executor_consumer(
  request : T0,
  callback_executor : T1,
  listener : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_pixel_copy__request_request_executor_consumer.borrow_args(3)
  let held0 = request.as_pixel_copy_request().as_jobject()
  args.set_obj(0, held0)
  let held1 = callback_executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener.as_consumer().as_jobject()
  args.set_obj(2, held2)
  m_pixel_copy__request_request_executor_consumer.invoke_static_void(args)
  m_pixel_copy__request_request_executor_consumer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn PixelCopy::request_request_executor_consumer_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_pixel_copy__request_surface_view_bitmap_on_pixel_copy_finished_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PixelCopy", b"request", b"(Landroid/view/SurfaceView;Landroid/graphics/Bitmap;Landroid/view/PixelCopy$OnPixelCopyFinishedListener;Landroid/os/Handler;)V",
  true,
)

///|
/// Requests for the display content of a `SurfaceView` to be copied into a provided `Bitmap`.
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy#request(android.view.SurfaceView,%20android.graphics.Bitmap,%20android.view.PixelCopy.OnPixelCopyFinishedListener,%20android.os.Handler)>
pub fn[
  T0 : IsSurfaceView,
  T1 : @AndroidGraphics.IsBitmap,
  T2 : IsPixelCopy_OnPixelCopyFinishedListener,
  T3 : @AndroidOs.IsHandler,
] PixelCopy::request_surface_view_bitmap_on_pixel_copy_finished_listener_handler(
  source : T0,
  dest : T1,
  listener : T2,
  listener_thread : T3,
) -> Unit {
  let args = m_pixel_copy__request_surface_view_bitmap_on_pixel_copy_finished_listener_handler.borrow_args(
    4,
  )
  let held0 = source.as_surface_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = dest.as_bitmap().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener
    .as_pixel_copy_on_pixel_copy_finished_listener()
    .as_jobject()
  args.set_obj(2, held2)
  let held3 = listener_thread.as_handler().as_jobject()
  args.set_obj(3, held3)
  m_pixel_copy__request_surface_view_bitmap_on_pixel_copy_finished_listener_handler.invoke_static_void(
    args,
  )
  m_pixel_copy__request_surface_view_bitmap_on_pixel_copy_finished_listener_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_pixel_copy__request_surface_view_rect_bitmap_on_pixel_copy_finished_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PixelCopy", b"request", b"(Landroid/view/SurfaceView;Landroid/graphics/Rect;Landroid/graphics/Bitmap;Landroid/view/PixelCopy$OnPixelCopyFinishedListener;Landroid/os/Handler;)V",
  true,
)

///|
/// Requests for the display content of a `SurfaceView` to be copied into a provided `Bitmap`.
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy#request(android.view.SurfaceView,%20android.graphics.Rect,%20android.graphics.Bitmap,%20android.view.PixelCopy.OnPixelCopyFinishedListener,%20android.os.Handler)>
pub fn[
  T0 : IsSurfaceView,
  T1 : @AndroidGraphics.IsRect,
  T2 : @AndroidGraphics.IsBitmap,
  T3 : IsPixelCopy_OnPixelCopyFinishedListener,
  T4 : @AndroidOs.IsHandler,
] PixelCopy::request_surface_view_rect_bitmap_on_pixel_copy_finished_listener_handler(
  source : T0,
  src_rect : T1?,
  dest : T2,
  listener : T3,
  listener_thread : T4,
) -> Unit {
  let args = m_pixel_copy__request_surface_view_rect_bitmap_on_pixel_copy_finished_listener_handler.borrow_args(
    5,
  )
  let held0 = source.as_surface_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match src_rect {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = dest.as_bitmap().as_jobject()
  args.set_obj(2, held2)
  let held3 = listener
    .as_pixel_copy_on_pixel_copy_finished_listener()
    .as_jobject()
  args.set_obj(3, held3)
  let held4 = listener_thread.as_handler().as_jobject()
  args.set_obj(4, held4)
  m_pixel_copy__request_surface_view_rect_bitmap_on_pixel_copy_finished_listener_handler.invoke_static_void(
    args,
  )
  m_pixel_copy__request_surface_view_rect_bitmap_on_pixel_copy_finished_listener_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
let m_pixel_copy__request_window_bitmap_on_pixel_copy_finished_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PixelCopy", b"request", b"(Landroid/view/Window;Landroid/graphics/Bitmap;Landroid/view/PixelCopy$OnPixelCopyFinishedListener;Landroid/os/Handler;)V",
  true,
)

///|
/// Requests a copy of the pixels from a `Window` to be copied into a provided `Bitmap`.
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy#request(android.view.Window,%20android.graphics.Bitmap,%20android.view.PixelCopy.OnPixelCopyFinishedListener,%20android.os.Handler)>
pub fn[
  T0 : IsWindow,
  T1 : @AndroidGraphics.IsBitmap,
  T2 : IsPixelCopy_OnPixelCopyFinishedListener,
  T3 : @AndroidOs.IsHandler,
] PixelCopy::request_window_bitmap_on_pixel_copy_finished_listener_handler(
  source : T0,
  dest : T1,
  listener : T2,
  listener_thread : T3,
) -> Unit {
  let args = m_pixel_copy__request_window_bitmap_on_pixel_copy_finished_listener_handler.borrow_args(
    4,
  )
  let held0 = source.as_window().as_jobject()
  args.set_obj(0, held0)
  let held1 = dest.as_bitmap().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener
    .as_pixel_copy_on_pixel_copy_finished_listener()
    .as_jobject()
  args.set_obj(2, held2)
  let held3 = listener_thread.as_handler().as_jobject()
  args.set_obj(3, held3)
  m_pixel_copy__request_window_bitmap_on_pixel_copy_finished_listener_handler.invoke_static_void(
    args,
  )
  m_pixel_copy__request_window_bitmap_on_pixel_copy_finished_listener_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_pixel_copy__request_window_rect_bitmap_on_pixel_copy_finished_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PixelCopy", b"request", b"(Landroid/view/Window;Landroid/graphics/Rect;Landroid/graphics/Bitmap;Landroid/view/PixelCopy$OnPixelCopyFinishedListener;Landroid/os/Handler;)V",
  true,
)

///|
/// Requests a copy of the pixels at the provided `Rect` from a `Window` to be copied into a provided `Bitmap`.
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy#request(android.view.Window,%20android.graphics.Rect,%20android.graphics.Bitmap,%20android.view.PixelCopy.OnPixelCopyFinishedListener,%20android.os.Handler)>
pub fn[
  T0 : IsWindow,
  T1 : @AndroidGraphics.IsRect,
  T2 : @AndroidGraphics.IsBitmap,
  T3 : IsPixelCopy_OnPixelCopyFinishedListener,
  T4 : @AndroidOs.IsHandler,
] PixelCopy::request_window_rect_bitmap_on_pixel_copy_finished_listener_handler(
  source : T0,
  src_rect : T1?,
  dest : T2,
  listener : T3,
  listener_thread : T4,
) -> Unit {
  let args = m_pixel_copy__request_window_rect_bitmap_on_pixel_copy_finished_listener_handler.borrow_args(
    5,
  )
  let held0 = source.as_window().as_jobject()
  args.set_obj(0, held0)
  let held1 = match src_rect {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = dest.as_bitmap().as_jobject()
  args.set_obj(2, held2)
  let held3 = listener
    .as_pixel_copy_on_pixel_copy_finished_listener()
    .as_jobject()
  args.set_obj(3, held3)
  let held4 = listener_thread.as_handler().as_jobject()
  args.set_obj(4, held4)
  m_pixel_copy__request_window_rect_bitmap_on_pixel_copy_finished_listener_handler.invoke_static_void(
    args,
  )
  m_pixel_copy__request_window_rect_bitmap_on_pixel_copy_finished_listener_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
pub fn[T : @JniRuntime.JavaObject] PixelCopy::cast(obj : T) -> PixelCopy? {
  @JniRuntime.cast(obj.as_jobject())
}
