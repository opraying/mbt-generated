///|
/// Page identification and lifecycle APIs.
/// Docs: <https://developer.android.com/reference/androidx/webkit/NavigationListener>
/// java: androidx.webkit.NavigationListener
pub struct NavigationListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NavigationListener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NavigationListener with fn from_jobject(obj) {
  NavigationListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for NavigationListener with fn static_class_name() {
  Some(b"androidx/webkit/NavigationListener")
}

///|
pub impl Eq for NavigationListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NavigationListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NavigationListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigationListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigationListener with Eq::{equal, not_equal}

///|
pub extend NavigationListener with Hash::{hash_combine, hash}

///|
pub extend NavigationListener with Show::{output, to_string}

///|
pub impl @debug.Debug for NavigationListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NavigationListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NavigationListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavigationListener {
  fn as_navigation_listener(Self) -> NavigationListener
}

///|
pub impl IsNavigationListener for NavigationListener with fn as_navigation_listener(
  self,
) {
  self
}

///|
pub extend NavigationListener with IsNavigationListener::{
  as_navigation_listener,
}

///|
pub impl @JavaLang.IsObject for NavigationListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NavigationListener with @JavaLang.IsObject::{as_object}

///|
let m_navigation_listener__on_first_contentful_paint_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/NavigationListener", b"onFirstContentfulPaintMillis", b"(Landroidx/webkit/Page;J)V",
  false,
)

///|
/// Called when the page achieves "First Contentful Paint".
/// Docs: <https://developer.android.com/reference/androidx/webkit/NavigationListener#onFirstContentfulPaintMillis(androidx.webkit.Page,%20long)>
pub fn[T : IsPage] NavigationListener::on_first_contentful_paint_millis(
  self : NavigationListener,
  page : T,
  duration_millis : Int64,
) -> Unit {
  let args = m_navigation_listener__on_first_contentful_paint_millis.borrow_args(
    2,
  )
  let held0 = page.as_page().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, duration_millis)
  m_navigation_listener__on_first_contentful_paint_millis.invoke_void(
    self.0,
    args,
  )
  m_navigation_listener__on_first_contentful_paint_millis.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_navigation_listener__on_largest_contentful_paint_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/NavigationListener", b"onLargestContentfulPaintMillis", b"(Landroidx/webkit/Page;J)V",
  false,
)

///|
/// Called when the page fires a "Largest Contentful Paint" event.
/// Docs: <https://developer.android.com/reference/androidx/webkit/NavigationListener#onLargestContentfulPaintMillis(androidx.webkit.Page,%20long)>
pub fn[T : IsPage] NavigationListener::on_largest_contentful_paint_millis(
  self : NavigationListener,
  page : T,
  duration_millis : Int64,
) -> Unit {
  let args = m_navigation_listener__on_largest_contentful_paint_millis.borrow_args(
    2,
  )
  let held0 = page.as_page().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, duration_millis)
  m_navigation_listener__on_largest_contentful_paint_millis.invoke_void(
    self.0,
    args,
  )
  m_navigation_listener__on_largest_contentful_paint_millis.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_navigation_listener__on_navigation_completed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/NavigationListener", b"onNavigationCompleted", b"(Landroidx/webkit/Navigation;)V",
  false,
)

///|
/// Called when a navigation completes.
/// Docs: <https://developer.android.com/reference/androidx/webkit/NavigationListener#onNavigationCompleted(androidx.webkit.Navigation)>
pub fn[T : IsNavigation] NavigationListener::on_navigation_completed(
  self : NavigationListener,
  navigation : T,
) -> Unit {
  m_navigation_listener__on_navigation_completed.invoke_void_obj(
    self.0,
    navigation.as_navigation().as_jobject(),
  )
}

///|
let m_navigation_listener__on_navigation_redirected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/NavigationListener", b"onNavigationRedirected", b"(Landroidx/webkit/Navigation;)V",
  false,
)

///|
/// Called when a navigation is redirected.
/// Docs: <https://developer.android.com/reference/androidx/webkit/NavigationListener#onNavigationRedirected(androidx.webkit.Navigation)>
pub fn[T : IsNavigation] NavigationListener::on_navigation_redirected(
  self : NavigationListener,
  navigation : T,
) -> Unit {
  m_navigation_listener__on_navigation_redirected.invoke_void_obj(
    self.0,
    navigation.as_navigation().as_jobject(),
  )
}

///|
let m_navigation_listener__on_navigation_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/NavigationListener", b"onNavigationStarted", b"(Landroidx/webkit/Navigation;)V",
  false,
)

///|
/// Called when a navigation starts, including same-document navigations.
/// Docs: <https://developer.android.com/reference/androidx/webkit/NavigationListener#onNavigationStarted(androidx.webkit.Navigation)>
pub fn[T : IsNavigation] NavigationListener::on_navigation_started(
  self : NavigationListener,
  navigation : T,
) -> Unit {
  m_navigation_listener__on_navigation_started.invoke_void_obj(
    self.0,
    navigation.as_navigation().as_jobject(),
  )
}

///|
let m_navigation_listener__on_page_deleted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/NavigationListener", b"onPageDeleted", b"(Landroidx/webkit/Page;)V",
  false,
)

///|
/// Called when any Page is evicted/destroyed.
/// Docs: <https://developer.android.com/reference/androidx/webkit/NavigationListener#onPageDeleted(androidx.webkit.Page)>
pub fn[T : IsPage] NavigationListener::on_page_deleted(
  self : NavigationListener,
  page : T,
) -> Unit {
  m_navigation_listener__on_page_deleted.invoke_void_obj(
    self.0,
    page.as_page().as_jobject(),
  )
}

///|
let m_navigation_listener__on_page_dom_content_loaded_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/NavigationListener", b"onPageDomContentLoadedEvent", b"(Landroidx/webkit/Page;)V",
  false,
)

///|
/// Called when the `DOMContentLoaded` event is fired for the current page.
/// Docs: <https://developer.android.com/reference/androidx/webkit/NavigationListener#onPageDomContentLoadedEvent(androidx.webkit.Page)>
pub fn[T : IsPage] NavigationListener::on_page_dom_content_loaded_event(
  self : NavigationListener,
  page : T,
) -> Unit {
  m_navigation_listener__on_page_dom_content_loaded_event.invoke_void_obj(
    self.0,
    page.as_page().as_jobject(),
  )
}

///|
let m_navigation_listener__on_page_load_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/NavigationListener", b"onPageLoadEvent", b"(Landroidx/webkit/Page;)V",
  false,
)

///|
/// Called when the `window.load` event is fired for the current page.
/// Docs: <https://developer.android.com/reference/androidx/webkit/NavigationListener#onPageLoadEvent(androidx.webkit.Page)>
pub fn[T : IsPage] NavigationListener::on_page_load_event(
  self : NavigationListener,
  page : T,
) -> Unit {
  m_navigation_listener__on_page_load_event.invoke_void_obj(
    self.0,
    page.as_page().as_jobject(),
  )
}

///|
let m_navigation_listener__on_performance_mark_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/NavigationListener", b"onPerformanceMarkMillis", b"(Landroidx/webkit/Page;Ljava/lang/String;J)V",
  false,
)

///|
/// Called when the page registers a performance mark.
/// Docs: <https://developer.android.com/reference/androidx/webkit/NavigationListener#onPerformanceMarkMillis(androidx.webkit.Page,%20java.lang.String,%20long)>
pub fn[T : IsPage] NavigationListener::on_performance_mark_millis(
  self : NavigationListener,
  page : T,
  mark_name : String,
  mark_time_millis : Int64,
) -> Unit {
  let args = m_navigation_listener__on_performance_mark_millis.borrow_args(3)
  let held0 = page.as_page().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mark_name)
  args.set_i64(2, mark_time_millis)
  m_navigation_listener__on_performance_mark_millis.invoke_void(self.0, args)
  args.drop_locals()
  m_navigation_listener__on_performance_mark_millis.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] NavigationListener::cast(
  obj : T,
) -> NavigationListener? {
  @JniRuntime.cast(obj.as_jobject())
}
