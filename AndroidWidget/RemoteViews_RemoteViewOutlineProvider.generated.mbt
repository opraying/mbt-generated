///|
/// OutlineProvider for a view with a radius set by `#setViewOutlinePreferredRadius(int, float, int)`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteViewOutlineProvider>
/// java: android.widget.RemoteViews$RemoteViewOutlineProvider
pub struct RemoteViews_RemoteViewOutlineProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoteViews_RemoteViewOutlineProvider with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteViews_RemoteViewOutlineProvider with fn from_jobject(
  obj,
) {
  RemoteViews_RemoteViewOutlineProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteViews_RemoteViewOutlineProvider with fn static_class_name() {
  Some(b"android/widget/RemoteViews$RemoteViewOutlineProvider")
}

///|
pub impl Eq for RemoteViews_RemoteViewOutlineProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteViews_RemoteViewOutlineProvider with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteViews_RemoteViewOutlineProvider with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteViews_RemoteViewOutlineProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteViews_RemoteViewOutlineProvider with Eq::{equal, not_equal}

///|
pub extend RemoteViews_RemoteViewOutlineProvider with Hash::{hash_combine, hash}

///|
pub extend RemoteViews_RemoteViewOutlineProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for RemoteViews_RemoteViewOutlineProvider with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RemoteViews_RemoteViewOutlineProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteViews_RemoteViewOutlineProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoteViews_RemoteViewOutlineProvider {
  fn as_remote_views_remote_view_outline_provider(Self) -> RemoteViews_RemoteViewOutlineProvider
}

///|
pub impl IsRemoteViews_RemoteViewOutlineProvider for RemoteViews_RemoteViewOutlineProvider with fn as_remote_views_remote_view_outline_provider(
  self,
) {
  self
}

///|
pub extend RemoteViews_RemoteViewOutlineProvider with IsRemoteViews_RemoteViewOutlineProvider::{
  as_remote_views_remote_view_outline_provider,
}

///|
pub impl @AndroidView.IsViewOutlineProvider for RemoteViews_RemoteViewOutlineProvider with fn as_view_outline_provider(
  self,
) {
  @AndroidView.ViewOutlineProvider::from_jobject(self.0)
}

///|
pub extend RemoteViews_RemoteViewOutlineProvider with @AndroidView.IsViewOutlineProvider::{
  as_view_outline_provider,
}

///|
pub impl @JavaLang.IsObject for RemoteViews_RemoteViewOutlineProvider with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteViews_RemoteViewOutlineProvider with @JavaLang.IsObject::{
  as_object,
}

///|
let m_remote_views_remote_view_outline_provider__get_outline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$RemoteViewOutlineProvider", b"getOutline", b"(Landroid/view/View;Landroid/graphics/Outline;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteViewOutlineProvider#getOutline(android.view.View,%20android.graphics.Outline)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsOutline] RemoteViews_RemoteViewOutlineProvider::get_outline(
  self : RemoteViews_RemoteViewOutlineProvider,
  view : T0,
  outline : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_remote_views_remote_view_outline_provider__get_outline.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    outline.as_outline().as_jobject(),
  )
}

///|
pub fn RemoteViews_RemoteViewOutlineProvider::get_outline_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_remote_views_remote_view_outline_provider__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$RemoteViewOutlineProvider", b"<init>", b"(F)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteViewOutlineProvider#RemoteViewOutlineProvider(float)>
pub fn RemoteViews_RemoteViewOutlineProvider::new(
  radius : Float,
) -> RemoteViews_RemoteViewOutlineProvider raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views_remote_view_outline_provider__new.borrow_args(1)
  args.set_f32(0, radius)
  let made = m_remote_views_remote_view_outline_provider__new.invoke_new(args)
  m_remote_views_remote_view_outline_provider__new.release_args()
  match made {
    Some(obj) => RemoteViews_RemoteViewOutlineProvider::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteViews_RemoteViewOutlineProvider::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn RemoteViews_RemoteViewOutlineProvider::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_remote_views_remote_view_outline_provider__radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$RemoteViewOutlineProvider", b"getRadius", b"()F",
  false,
)

///|
/// Returns the corner radius used when providing the view outline.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteViewOutlineProvider#getRadius()>
pub fn RemoteViews_RemoteViewOutlineProvider::radius(
  self : RemoteViews_RemoteViewOutlineProvider,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_remote_views_remote_view_outline_provider__radius.invoke_f32_0(
    self.0,
  )
  value
}

///|
pub fn RemoteViews_RemoteViewOutlineProvider::radius_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteViews_RemoteViewOutlineProvider::cast(
  obj : T,
) -> RemoteViews_RemoteViewOutlineProvider? {
  @JniRuntime.cast(obj.as_jobject())
}
