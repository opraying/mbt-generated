///|
/// A View that displays web pages.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView>
/// java: android.webkit.WebView
pub struct WebView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebView with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebView with fn from_jobject(obj) {
  WebView(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebView with fn static_class_name() {
  Some(b"android/webkit/WebView")
}

///|
pub impl Eq for WebView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebView with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebView with Eq::{equal, not_equal}

///|
pub extend WebView with Hash::{hash_combine, hash}

///|
pub extend WebView with Show::{output, to_string}

///|
pub impl @debug.Debug for WebView with fn to_repr(self) {
  @debug.Repr::opaque_("WebView", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WebView with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebView {
  fn as_web_view(Self) -> WebView
}

///|
pub impl IsWebView for WebView with fn as_web_view(self) {
  self
}

///|
pub extend WebView with IsWebView::{as_web_view}

///|
pub impl @AndroidGraphicsDrawable.IsDrawable_Callback for WebView with fn as_drawable_callback(
  self,
) {
  @AndroidGraphicsDrawable.Drawable_Callback::from_jobject(self.0)
}

///|
pub extend WebView with @AndroidGraphicsDrawable.IsDrawable_Callback::{
  as_drawable_callback,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for WebView with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend WebView with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsView for WebView with fn as_view(self) {
  @AndroidView.View::from_jobject(self.0)
}

///|
pub extend WebView with @AndroidView.IsView::{as_view}

///|
pub impl @AndroidView.IsViewGroup for WebView with fn as_view_group(self) {
  @AndroidView.ViewGroup::from_jobject(self.0)
}

///|
pub extend WebView with @AndroidView.IsViewGroup::{as_view_group}

///|
pub impl @AndroidView.IsViewGroup_OnHierarchyChangeListener for WebView with fn as_view_group_on_hierarchy_change_listener(
  self,
) {
  @AndroidView.ViewGroup_OnHierarchyChangeListener::from_jobject(self.0)
}

///|
pub extend WebView with @AndroidView.IsViewGroup_OnHierarchyChangeListener::{
  as_view_group_on_hierarchy_change_listener,
}

///|
pub impl @AndroidView.IsViewManager for WebView with fn as_view_manager(self) {
  @AndroidView.ViewManager::from_jobject(self.0)
}

///|
pub extend WebView with @AndroidView.IsViewManager::{as_view_manager}

///|
pub impl @AndroidView.IsViewParent for WebView with fn as_view_parent(self) {
  @AndroidView.ViewParent::from_jobject(self.0)
}

///|
pub extend WebView with @AndroidView.IsViewParent::{as_view_parent}

///|
pub impl @AndroidView.IsViewTreeObserver_OnGlobalFocusChangeListener for WebView with fn as_view_tree_observer_on_global_focus_change_listener(
  self,
) {
  @AndroidView.ViewTreeObserver_OnGlobalFocusChangeListener::from_jobject(
    self.0,
  )
}

///|
pub extend WebView with @AndroidView.IsViewTreeObserver_OnGlobalFocusChangeListener::{
  as_view_tree_observer_on_global_focus_change_listener,
}

///|
pub impl @AndroidViewAccessibility.IsAccessibilityEventSource for WebView with fn as_accessibility_event_source(
  self,
) {
  @AndroidViewAccessibility.AccessibilityEventSource::from_jobject(self.0)
}

///|
pub extend WebView with @AndroidViewAccessibility.IsAccessibilityEventSource::{
  as_accessibility_event_source,
}

///|
pub fn WebView::as_absolute_layout(self : WebView) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @JavaLang.IsObject for WebView with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebView with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#RENDERER_PRIORITY_BOUND>
pub const WebView_RENDERER_PRIORITY_BOUND : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#RENDERER_PRIORITY_IMPORTANT>
pub const WebView_RENDERER_PRIORITY_IMPORTANT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#RENDERER_PRIORITY_WAIVED>
pub const WebView_RENDERER_PRIORITY_WAIVED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#SCHEME_GEO>
pub const WebView_SCHEME_GEO : String = "geo:0,0?q="

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#SCHEME_MAILTO>
pub const WebView_SCHEME_MAILTO : String = "mailto:"

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#SCHEME_TEL>
pub const WebView_SCHEME_TEL : String = "tel:"

///|
let m_web_view__accessibility_class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getAccessibilityClassName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getAccessibilityClassName()>
pub fn WebView::accessibility_class_name(
  self : WebView,
) -> @JavaLang.CharSequence? {
  let value = m_web_view__accessibility_class_name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_web_view__accessibility_node_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getAccessibilityNodeProvider", b"()Landroid/view/accessibility/AccessibilityNodeProvider;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getAccessibilityNodeProvider()>
pub fn WebView::accessibility_node_provider(
  self : WebView,
) -> @AndroidViewAccessibility.AccessibilityNodeProvider? {
  let value = m_web_view__accessibility_node_provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(
        @AndroidViewAccessibility.AccessibilityNodeProvider::from_jobject(obj),
      )
  }
}

///|
let m_web_view__add_javascript_interface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"addJavascriptInterface", b"(Ljava/lang/Object;Ljava/lang/String;)V",
  false,
)

///|
/// Injects the supplied Java object into this WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#addJavascriptInterface(java.lang.Object,%20java.lang.String)>
pub fn[T : @JavaLang.IsObject] WebView::add_javascript_interface(
  self : WebView,
  object : T,
  name : String,
) -> Unit {
  let args = m_web_view__add_javascript_interface.borrow_args(2)
  let held0 = object.as_object().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  m_web_view__add_javascript_interface.invoke_void(self.0, args)
  args.drop_locals()
  m_web_view__add_javascript_interface.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_view__autofill : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"autofill", b"(Landroid/util/SparseArray;)V", false,
)

///|
/// signature: (Landroid/util/SparseArray<Landroid/view/autofill/AutofillValue;>;)V
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#autofill(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] WebView::autofill(
  self : WebView,
  values : T,
) -> Unit {
  m_web_view__autofill.invoke_void_obj(
    self.0,
    values.as_sparse_array().as_jobject(),
  )
}

///|
let m_web_view__can_go_back : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"canGoBack", b"()Z", false,
)

///|
/// Gets whether this WebView has a back history item.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#canGoBack()>
pub fn WebView::can_go_back(self : WebView) -> Bool {
  let value = m_web_view__can_go_back.invoke_bool_0(self.0)
  value
}

///|
let m_web_view__can_go_back_or_forward : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"canGoBackOrForward", b"(I)Z", false,
)

///|
/// Gets whether the page can go back or forward the given number of steps.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#canGoBackOrForward(int)>
pub fn WebView::can_go_back_or_forward(self : WebView, steps : Int32) -> Bool {
  let value = m_web_view__can_go_back_or_forward.invoke_bool_i32(self.0, steps)
  value
}

///|
let m_web_view__can_go_forward : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"canGoForward", b"()Z", false,
)

///|
/// Gets whether this WebView has a forward history item.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#canGoForward()>
pub fn WebView::can_go_forward(self : WebView) -> Bool {
  let value = m_web_view__can_go_forward.invoke_bool_0(self.0)
  value
}

///|
let m_web_view__can_zoom_in : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"canZoomIn", b"()Z", false,
)

///|
/// Gets whether this WebView can be zoomed in.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#canZoomIn()>
pub fn WebView::can_zoom_in(self : WebView) -> Bool {
  let value = m_web_view__can_zoom_in.invoke_bool_0(self.0)
  value
}

///|
let m_web_view__can_zoom_out : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"canZoomOut", b"()Z", false,
)

///|
/// Gets whether this WebView can be zoomed out.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#canZoomOut()>
pub fn WebView::can_zoom_out(self : WebView) -> Bool {
  let value = m_web_view__can_zoom_out.invoke_bool_0(self.0)
  value
}

///|
let m_web_view__capture_picture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"capturePicture", b"()Landroid/graphics/Picture;",
  false,
)

///|
/// Gets a new picture that captures the current contents of this WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#capturePicture()>
pub fn WebView::capture_picture(self : WebView) -> @AndroidGraphics.Picture? {
  let value = m_web_view__capture_picture.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Picture::from_jobject(obj))
  }
}

///|
let m_web_view__certificate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getCertificate", b"()Landroid/net/http/SslCertificate;",
  false,
)

///|
/// Gets the SSL certificate for the main top-level page or `null` if there is no certificate (the site is not secure).
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getCertificate()>
pub fn WebView::certificate(self : WebView) -> @AndroidNetHttp.SslCertificate? {
  let value = m_web_view__certificate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNetHttp.SslCertificate::from_jobject(obj))
  }
}

///|
let m_web_view__clear_cache : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"clearCache", b"(Z)V", false,
)

///|
/// Clears the resource cache.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#clearCache(boolean)>
pub fn WebView::clear_cache(self : WebView, include_disk_files : Bool) -> Unit {
  m_web_view__clear_cache.invoke_void_bool(self.0, include_disk_files)
}

///|
let m_web_view__clear_client_cert_preferences : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"clearClientCertPreferences", b"(Ljava/lang/Runnable;)V",
  true,
)

///|
/// Clears the client certificate preferences stored in response to proceeding/cancelling client cert requests.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#clearClientCertPreferences(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] WebView::clear_client_cert_preferences(
  on_cleared : T?,
) -> Unit {
  let held0 = match on_cleared {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_runnable().as_jobject()
  }
  m_web_view__clear_client_cert_preferences.invoke_static_void_obj(held0)
}

///|
let m_web_view__clear_form_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"clearFormData", b"()V", false,
)

///|
/// Removes the autocomplete popup from the currently focused form field, if present.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#clearFormData()>
pub fn WebView::clear_form_data(self : WebView) -> Unit {
  m_web_view__clear_form_data.invoke_void_0(self.0)
}

///|
let m_web_view__clear_history : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"clearHistory", b"()V", false,
)

///|
/// Tells this WebView to clear its internal back/forward list.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#clearHistory()>
pub fn WebView::clear_history(self : WebView) -> Unit {
  m_web_view__clear_history.invoke_void_0(self.0)
}

///|
let m_web_view__clear_matches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"clearMatches", b"()V", false,
)

///|
/// Clears the highlighting surrounding text matches created by `#findAllAsync`.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#clearMatches()>
pub fn WebView::clear_matches(self : WebView) -> Unit {
  m_web_view__clear_matches.invoke_void_0(self.0)
}

///|
let m_web_view__clear_ssl_preferences : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"clearSslPreferences", b"()V", false,
)

///|
/// Clears the SSL preferences table stored in response to proceeding with SSL certificate errors.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#clearSslPreferences()>
pub fn WebView::clear_ssl_preferences(self : WebView) -> Unit {
  m_web_view__clear_ssl_preferences.invoke_void_0(self.0)
}

///|
let m_web_view__clear_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"clearView", b"()V", false,
)

///|
/// Clears this WebView so that onDraw() will draw nothing but white background, and onMeasure() will return 0 if MeasureSpec is not MeasureSpec.EXACTLY.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#clearView()>
pub fn WebView::clear_view(self : WebView) -> Unit {
  m_web_view__clear_view.invoke_void_0(self.0)
}

///|
let m_web_view__compute_horizontal_scroll_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"computeHorizontalScrollOffset", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#computeHorizontalScrollOffset()>
pub fn WebView::compute_horizontal_scroll_offset(self : WebView) -> Int32 {
  let value = m_web_view__compute_horizontal_scroll_offset.invoke_i32_0(self.0)
  value
}

///|
let m_web_view__compute_horizontal_scroll_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"computeHorizontalScrollRange", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#computeHorizontalScrollRange()>
pub fn WebView::compute_horizontal_scroll_range(self : WebView) -> Int32 {
  let value = m_web_view__compute_horizontal_scroll_range.invoke_i32_0(self.0)
  value
}

///|
let m_web_view__compute_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"computeScroll", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#computeScroll()>
pub fn WebView::compute_scroll(self : WebView) -> Unit {
  m_web_view__compute_scroll.invoke_void_0(self.0)
}

///|
let m_web_view__compute_vertical_scroll_extent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"computeVerticalScrollExtent", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#computeVerticalScrollExtent()>
pub fn WebView::compute_vertical_scroll_extent(self : WebView) -> Int32 {
  let value = m_web_view__compute_vertical_scroll_extent.invoke_i32_0(self.0)
  value
}

///|
let m_web_view__compute_vertical_scroll_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"computeVerticalScrollOffset", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#computeVerticalScrollOffset()>
pub fn WebView::compute_vertical_scroll_offset(self : WebView) -> Int32 {
  let value = m_web_view__compute_vertical_scroll_offset.invoke_i32_0(self.0)
  value
}

///|
let m_web_view__compute_vertical_scroll_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"computeVerticalScrollRange", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#computeVerticalScrollRange()>
pub fn WebView::compute_vertical_scroll_range(self : WebView) -> Int32 {
  let value = m_web_view__compute_vertical_scroll_range.invoke_i32_0(self.0)
  value
}

///|
let m_web_view__content_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getContentHeight", b"()I", false,
)

///|
/// Gets the height of the HTML content.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getContentHeight()>
pub fn WebView::content_height(self : WebView) -> Int32 {
  let value = m_web_view__content_height.invoke_i32_0(self.0)
  value
}

///|
let m_web_view__copy_back_forward_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"copyBackForwardList", b"()Landroid/webkit/WebBackForwardList;",
  false,
)

///|
/// Gets the WebBackForwardList for this WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#copyBackForwardList()>
pub fn WebView::copy_back_forward_list(self : WebView) -> WebBackForwardList {
  let value = m_web_view__copy_back_forward_list.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WebBackForwardList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebBackForwardList::from_jobject(obj)
  }
}

///|
let m_web_view__create_print_document_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"createPrintDocumentAdapter", b"()Landroid/print/PrintDocumentAdapter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#createPrintDocumentAdapter()>
pub fn WebView::create_print_document_adapter(
  self : WebView,
) -> @AndroidPrint.PrintDocumentAdapter? {
  let value = m_web_view__create_print_document_adapter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidPrint.PrintDocumentAdapter::from_jobject(obj))
  }
}

///|
let m_web_view__create_print_document_adapter_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"createPrintDocumentAdapter", b"(Ljava/lang/String;)Landroid/print/PrintDocumentAdapter;",
  false,
)

///|
/// Creates a PrintDocumentAdapter that provides the content of this WebView for printing.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#createPrintDocumentAdapter(java.lang.String)>
pub fn WebView::create_print_document_adapter_string(
  self : WebView,
  document_name : String,
) -> @AndroidPrint.PrintDocumentAdapter {
  let args = m_web_view__create_print_document_adapter_string.borrow_args(1)
  args.set_string(0, document_name)
  let value = m_web_view__create_print_document_adapter_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_web_view__create_print_document_adapter_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidPrint.PrintDocumentAdapter::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidPrint.PrintDocumentAdapter::from_jobject(obj)
  }
}

///|
let m_web_view__create_web_message_channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"createWebMessageChannel", b"()[Landroid/webkit/WebMessagePort;",
  false,
)

///|
/// Creates a message channel to communicate with JS and returns the message ports that represent the endpoints of this message channel.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#createWebMessageChannel()>
pub fn WebView::create_web_message_channel(
  self : WebView,
) -> @JniRuntime.JObjectArray[WebMessagePort] {
  let value = m_web_view__create_web_message_channel.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_web_view__current_web_view_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getCurrentWebViewPackage", b"()Landroid/content/pm/PackageInfo;",
  true,
)

///|
/// If WebView has already been loaded into the current process this method will return the package that was used to load it.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getCurrentWebViewPackage()>
pub fn WebView::current_web_view_package() -> @AndroidContentPm.PackageInfo? {
  let value = m_web_view__current_web_view_package.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@AndroidContentPm.PackageInfo::from_jobject(obj))
  }
}

///|
let m_web_view__destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"destroy", b"()V", false,
)

///|
/// Destroys the internal state of this WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#destroy()>
pub fn WebView::destroy(self : WebView) -> Unit {
  m_web_view__destroy.invoke_void_0(self.0)
}

///|
let m_web_view__disable_web_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"disableWebView", b"()V", true,
)

///|
/// Indicate that the current process does not intend to use WebView, and that an exception should be thrown if a WebView is created or any other methods in the android.webkit package are
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#disableWebView()>
pub fn WebView::disable_web_view() -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_web_view__disable_web_view.invoke_static_void_0()
}

///|
pub fn WebView::disable_web_view_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_web_view__dispatch_create_view_translation_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"dispatchCreateViewTranslationRequest", b"(Ljava/util/Map;[ILandroid/view/translation/TranslationCapability;Ljava/util/List;)V",
  false,
)

///|
/// signature: (Ljava/util/Map<Landroid/view/autofill/AutofillId;[J>;[ILandroid/view/translation/TranslationCapability;Ljava/util/List<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#dispatchCreateViewTranslationRequest(java.util.Map,%20int[],%20android.view.translation.TranslationCapability,%20java.util.List)>
pub fn[
  T0 : @JavaUtil.IsMap,
  T2 : @AndroidViewTranslation.IsTranslationCapability,
  T3 : @JavaUtil.IsList,
] WebView::dispatch_create_view_translation_request(
  self : WebView,
  view_ids : T0,
  supported_formats : @JniRuntime.JIntArray,
  capability : T2?,
  requests : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_web_view__dispatch_create_view_translation_request.borrow_args(4)
  let held0 = view_ids.as_map().as_jobject()
  args.set_obj(0, held0)
  let held1 = supported_formats.as_jobject()
  args.set_obj(1, held1)
  let held2 = match capability {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_translation_capability().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = requests.as_list().as_jobject()
  args.set_obj(3, held3)
  m_web_view__dispatch_create_view_translation_request.invoke_void(self.0, args)
  m_web_view__dispatch_create_view_translation_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn WebView::dispatch_create_view_translation_request_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_web_view__dispatch_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"dispatchDraw", b"(Landroid/graphics/Canvas;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#dispatchDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] WebView::dispatch_draw(
  self : WebView,
  canvas : T,
) -> Unit {
  m_web_view__dispatch_draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_web_view__dispatch_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"dispatchKeyEvent", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] WebView::dispatch_key_event(
  self : WebView,
  event : T,
) -> Bool {
  let value = m_web_view__dispatch_key_event.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_web_view__document_has_images : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"documentHasImages", b"(Landroid/os/Message;)V", false,
)

///|
/// Queries the document to see if it contains any image references.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#documentHasImages(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] WebView::document_has_images(
  self : WebView,
  response : T,
) -> Unit {
  m_web_view__document_has_images.invoke_void_obj(
    self.0,
    response.as_message().as_jobject(),
  )
}

///|
let m_web_view__enable_slow_whole_document_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"enableSlowWholeDocumentDraw", b"()V", true,
)

///|
/// For apps targeting the L release, WebView has a new default behavior that reduces memory footprint and increases performance by intelligently choosing the portion of the HTML document
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#enableSlowWholeDocumentDraw()>
pub fn WebView::enable_slow_whole_document_draw() -> Unit {
  m_web_view__enable_slow_whole_document_draw.invoke_static_void_0()
}

///|
let m_web_view__evaluate_javascript : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"evaluateJavascript", b"(Ljava/lang/String;Landroid/webkit/ValueCallback;)V",
  false,
)

///|
/// Asynchronously evaluates JavaScript in the context of the currently displayed page.
/// signature: (Ljava/lang/String;Landroid/webkit/ValueCallback<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#evaluateJavascript(java.lang.String,%20android.webkit.ValueCallback)>
pub fn[T : IsValueCallback] WebView::evaluate_javascript(
  self : WebView,
  script : String,
  result_callback : T?,
) -> Unit {
  let args = m_web_view__evaluate_javascript.borrow_args(2)
  args.set_string(0, script)
  let held1 = match result_callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_value_callback().as_jobject()
  }
  args.set_obj(1, held1)
  m_web_view__evaluate_javascript.invoke_void(self.0, args)
  args.drop_locals()
  m_web_view__evaluate_javascript.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_web_view__favicon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getFavicon", b"()Landroid/graphics/Bitmap;", false,
)

///|
/// Gets the favicon for the current page.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getFavicon()>
pub fn WebView::favicon(self : WebView) -> @AndroidGraphics.Bitmap? {
  let value = m_web_view__favicon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_web_view__find_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"findAddress", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Gets the first substring which appears to be the address of a physical location.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#findAddress(java.lang.String)>
pub fn WebView::find_address(addr : String) -> String? {
  let args = m_web_view__find_address.borrow_args(1)
  args.set_string(0, addr)
  let value = m_web_view__find_address.invoke_static_string(args)
  args.drop_locals()
  m_web_view__find_address.release_args()
  value
}

///|
let m_web_view__find_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"findAll", b"(Ljava/lang/String;)I", false,
)

///|
/// Finds all instances of find on the page and highlights them.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#findAll(java.lang.String)>
pub fn WebView::find_all(self : WebView, find : String) -> Int32 {
  let args = m_web_view__find_all.borrow_args(1)
  args.set_string(0, find)
  let value = m_web_view__find_all.invoke_i32(self.0, args)
  args.drop_locals()
  m_web_view__find_all.release_args()
  value
}

///|
let m_web_view__find_all_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"findAllAsync", b"(Ljava/lang/String;)V", false,
)

///|
/// Finds all instances of find on the page and highlights them, asynchronously.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#findAllAsync(java.lang.String)>
pub fn WebView::find_all_async(self : WebView, find : String) -> Unit {
  let args = m_web_view__find_all_async.borrow_args(1)
  args.set_string(0, find)
  m_web_view__find_all_async.invoke_void(self.0, args)
  args.drop_locals()
  m_web_view__find_all_async.release_args()
}

///|
let m_web_view__find_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"findFocus", b"()Landroid/view/View;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#findFocus()>
pub fn WebView::find_focus(self : WebView) -> @AndroidView.View? {
  let value = m_web_view__find_focus.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_web_view__find_next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"findNext", b"(Z)V", false,
)

///|
/// Highlights and scrolls to the next match found by `#findAllAsync`, wrapping around page boundaries as necessary.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#findNext(boolean)>
pub fn WebView::find_next(self : WebView, forward : Bool) -> Unit {
  m_web_view__find_next.invoke_void_bool(self.0, forward)
}

///|
let m_web_view__fling_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"flingScroll", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#flingScroll(int,%20int)>
pub fn WebView::fling_scroll(self : WebView, vx : Int32, vy : Int32) -> Unit {
  m_web_view__fling_scroll.invoke_void_i32_i32(self.0, vx, vy)
}

///|
let m_web_view__free_memory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"freeMemory", b"()V", false,
)

///|
/// Informs this WebView that memory is low so that it can free any available memory.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#freeMemory()>
pub fn WebView::free_memory(self : WebView) -> Unit {
  m_web_view__free_memory.invoke_void_0(self.0)
}

///|
let m_web_view__get_http_auth_username_password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getHttpAuthUsernamePassword", b"(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;",
  false,
)

///|
/// Retrieves HTTP authentication credentials for a given host and realm from the WebViewDatabase} instance.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getHttpAuthUsernamePassword(java.lang.String,%20java.lang.String)>
pub fn WebView::get_http_auth_username_password(
  self : WebView,
  host : String,
  realm : String,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_web_view__get_http_auth_username_password.borrow_args(2)
  args.set_string(0, host)
  args.set_string(1, realm)
  let value = m_web_view__get_http_auth_username_password.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_web_view__get_http_auth_username_password.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_web_view__go_back : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"goBack", b"()V", false,
)

///|
/// Goes back in the history of this WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#goBack()>
pub fn WebView::go_back(self : WebView) -> Unit {
  m_web_view__go_back.invoke_void_0(self.0)
}

///|
let m_web_view__go_back_or_forward : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"goBackOrForward", b"(I)V", false,
)

///|
/// Goes to the history item that is the number of steps away from the current item.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#goBackOrForward(int)>
pub fn WebView::go_back_or_forward(self : WebView, steps : Int32) -> Unit {
  m_web_view__go_back_or_forward.invoke_void_i32(self.0, steps)
}

///|
let m_web_view__go_forward : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"goForward", b"()V", false,
)

///|
/// Goes forward in the history of this WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#goForward()>
pub fn WebView::go_forward(self : WebView) -> Unit {
  m_web_view__go_forward.invoke_void_0(self.0)
}

///|
let m_web_view__handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getHandler", b"()Landroid/os/Handler;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getHandler()>
pub fn WebView::handler(self : WebView) -> @AndroidOs.Handler? {
  let value = m_web_view__handler.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Handler::from_jobject(obj))
  }
}

///|
let m_web_view__hit_test_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getHitTestResult", b"()Landroid/webkit/WebView$HitTestResult;",
  false,
)

///|
/// Gets a HitTestResult based on the current cursor node.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getHitTestResult()>
pub fn WebView::hit_test_result(self : WebView) -> WebView_HitTestResult {
  let value = m_web_view__hit_test_result.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WebView_HitTestResult::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebView_HitTestResult::from_jobject(obj)
  }
}

///|
let m_web_view__invoke_zoom_picker : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"invokeZoomPicker", b"()V", false,
)

///|
/// Invokes the graphical zoom picker widget for this WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#invokeZoomPicker()>
pub fn WebView::invoke_zoom_picker(self : WebView) -> Unit {
  m_web_view__invoke_zoom_picker.invoke_void_0(self.0)
}

///|
let m_web_view__is_private_browsing_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"isPrivateBrowsingEnabled", b"()Z", false,
)

///|
/// Gets whether private browsing is enabled in this WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#isPrivateBrowsingEnabled()>
pub fn WebView::is_private_browsing_enabled(self : WebView) -> Bool {
  let value = m_web_view__is_private_browsing_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_web_view__is_visible_to_user_for_autofill : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"isVisibleToUserForAutofill", b"(I)Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#isVisibleToUserForAutofill(int)>
pub fn WebView::is_visible_to_user_for_autofill(
  self : WebView,
  virtual_id : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_web_view__is_visible_to_user_for_autofill.invoke_bool_i32(
    self.0,
    virtual_id,
  )
  value
}

///|
pub fn WebView::is_visible_to_user_for_autofill_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_web_view__load_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"loadData", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Loads the given data into this WebView using a 'data' scheme URL.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#loadData(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn WebView::load_data(
  self : WebView,
  data : String,
  mime_type : String?,
  encoding : String?,
) -> Unit {
  let args = m_web_view__load_data.borrow_args(3)
  args.set_string(0, data)
  args.set_string_opt(1, mime_type)
  args.set_string_opt(2, encoding)
  m_web_view__load_data.invoke_void(self.0, args)
  args.drop_locals()
  m_web_view__load_data.release_args()
}

///|
let m_web_view__load_data_with_base_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"loadDataWithBaseURL", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Loads the given data into this WebView, using baseUrl as the base URL for the content.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#loadDataWithBaseURL(java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn WebView::load_data_with_base_url(
  self : WebView,
  base_url : String?,
  data : String,
  mime_type : String?,
  encoding : String?,
  history_url : String?,
) -> Unit {
  let args = m_web_view__load_data_with_base_url.borrow_args(5)
  args.set_string_opt(0, base_url)
  args.set_string(1, data)
  args.set_string_opt(2, mime_type)
  args.set_string_opt(3, encoding)
  args.set_string_opt(4, history_url)
  m_web_view__load_data_with_base_url.invoke_void(self.0, args)
  args.drop_locals()
  m_web_view__load_data_with_base_url.release_args()
}

///|
let m_web_view__load_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"loadUrl", b"(Ljava/lang/String;)V", false,
)

///|
/// Loads the given URL.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#loadUrl(java.lang.String)>
pub fn WebView::load_url(self : WebView, url : String) -> Unit {
  let args = m_web_view__load_url.borrow_args(1)
  args.set_string(0, url)
  m_web_view__load_url.invoke_void(self.0, args)
  args.drop_locals()
  m_web_view__load_url.release_args()
}

///|
let m_web_view__load_url_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"loadUrl", b"(Ljava/lang/String;Ljava/util/Map;)V",
  false,
)

///|
/// Loads the given URL with additional HTTP headers, specified as a map from name to value.
/// signature: (Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#loadUrl(java.lang.String,%20java.util.Map)>
pub fn[T : @JavaUtil.IsMap] WebView::load_url_map(
  self : WebView,
  url : String,
  additional_http_headers : T,
) -> Unit {
  let args = m_web_view__load_url_map.borrow_args(2)
  args.set_string(0, url)
  let held1 = additional_http_headers.as_map().as_jobject()
  args.set_obj(1, held1)
  m_web_view__load_url_map.invoke_void(self.0, args)
  args.drop_locals()
  m_web_view__load_url_map.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_web_view__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Constructs a new WebView with an Activity Context object.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#WebView(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] WebView::new(context : T) -> WebView {
  let made = m_web_view__new.invoke_new_obj(context.as_context().as_jobject())
  match made {
    Some(obj) => WebView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_view__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Constructs a new WebView with layout parameters.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#WebView(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] WebView::new_attribute_set(
  context : T0,
  attrs : T1?,
) -> WebView {
  let args = m_web_view__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_web_view__new_attribute_set.invoke_new(args)
  m_web_view__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => WebView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_view__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Constructs a new WebView with layout parameters and a default style.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#WebView(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] WebView::new_attribute_set_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
) -> WebView {
  let args = m_web_view__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_web_view__new_attribute_set_int.invoke_new(args)
  m_web_view__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => WebView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_view__new_attribute_set_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;IZ)V",
  false,
)

///|
/// Constructs a new WebView with layout parameters and a default style.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#WebView(android.content.Context,%20android.util.AttributeSet,%20int,%20boolean)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] WebView::new_attribute_set_int_bool(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
  private_browsing : Bool,
) -> WebView {
  let args = m_web_view__new_attribute_set_int_bool.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_bool(3, private_browsing)
  let made = m_web_view__new_attribute_set_int_bool.invoke_new(args)
  m_web_view__new_attribute_set_int_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => WebView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_view__new_attribute_set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// Constructs a new WebView with layout parameters and a default style.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#WebView(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] WebView::new_attribute_set_int_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> WebView {
  let args = m_web_view__new_attribute_set_int_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let made = m_web_view__new_attribute_set_int_int.invoke_new(args)
  m_web_view__new_attribute_set_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => WebView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_view__on_apply_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onApplyWindowInsets", b"(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] WebView::on_apply_window_insets(
  self : WebView,
  insets : T,
) -> @AndroidView.WindowInsets? {
  let value = m_web_view__on_apply_window_insets.invoke_obj_obj(
    self.0,
    insets.as_window_insets().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.WindowInsets::from_jobject(obj))
  }
}

///|
let m_web_view__on_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onAttachedToWindow", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onAttachedToWindow()>
pub fn WebView::on_attached_to_window(self : WebView) -> Unit {
  m_web_view__on_attached_to_window.invoke_void_0(self.0)
}

///|
let m_web_view__on_check_is_text_editor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onCheckIsTextEditor", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onCheckIsTextEditor()>
pub fn WebView::on_check_is_text_editor(self : WebView) -> Bool {
  let value = m_web_view__on_check_is_text_editor.invoke_bool_0(self.0)
  value
}

///|
let m_web_view__on_child_view_added : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onChildViewAdded", b"(Landroid/view/View;Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onChildViewAdded(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] WebView::on_child_view_added(
  self : WebView,
  parent : T0,
  child : T1,
) -> Unit {
  m_web_view__on_child_view_added.invoke_void_obj_obj(
    self.0,
    parent.as_view().as_jobject(),
    child.as_view().as_jobject(),
  )
}

///|
let m_web_view__on_child_view_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onChildViewRemoved", b"(Landroid/view/View;Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onChildViewRemoved(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] WebView::on_child_view_removed(
  self : WebView,
  p : T0,
  child : T1,
) -> Unit {
  m_web_view__on_child_view_removed.invoke_void_obj_obj(
    self.0,
    p.as_view().as_jobject(),
    child.as_view().as_jobject(),
  )
}

///|
let m_web_view__on_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onConfigurationChanged", b"(Landroid/content/res/Configuration;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] WebView::on_configuration_changed(
  self : WebView,
  new_config : T,
) -> Unit {
  m_web_view__on_configuration_changed.invoke_void_obj(
    self.0,
    new_config.as_configuration().as_jobject(),
  )
}

///|
let m_web_view__on_create_input_connection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onCreateInputConnection", b"(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;",
  false,
)

///|
/// Creates a new InputConnection for an InputMethod to interact with the WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onCreateInputConnection(android.view.inputmethod.EditorInfo)>
pub fn[T : @AndroidViewInputmethod.IsEditorInfo] WebView::on_create_input_connection(
  self : WebView,
  out_attrs : T,
) -> @AndroidViewInputmethod.InputConnection? {
  let value = m_web_view__on_create_input_connection.invoke_obj_obj(
    self.0,
    out_attrs.as_editor_info().as_jobject(),
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidViewInputmethod.InputConnection::from_jobject(obj))
  }
}

///|
let m_web_view__on_create_virtual_view_translation_requests : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onCreateVirtualViewTranslationRequests", b"([J[ILjava/util/function/Consumer;)V",
  false,
)

///|
/// signature: ([J[ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onCreateVirtualViewTranslationRequests(long[],%20int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] WebView::on_create_virtual_view_translation_requests(
  self : WebView,
  virtual_ids : @JniRuntime.JLongArray,
  supported_formats : @JniRuntime.JIntArray,
  requests_collector : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_web_view__on_create_virtual_view_translation_requests.borrow_args(
    3,
  )
  let held0 = virtual_ids.as_jobject()
  args.set_obj(0, held0)
  let held1 = supported_formats.as_jobject()
  args.set_obj(1, held1)
  let held2 = requests_collector.as_consumer().as_jobject()
  args.set_obj(2, held2)
  m_web_view__on_create_virtual_view_translation_requests.invoke_void(
    self.0,
    args,
  )
  m_web_view__on_create_virtual_view_translation_requests.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn WebView::on_create_virtual_view_translation_requests_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_web_view__on_drag_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onDragEvent", b"(Landroid/view/DragEvent;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] WebView::on_drag_event(
  self : WebView,
  event : T,
) -> Bool {
  let value = m_web_view__on_drag_event.invoke_bool_obj(
    self.0,
    event.as_drag_event().as_jobject(),
  )
  value
}

///|
let m_web_view__on_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onDraw", b"(Landroid/graphics/Canvas;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] WebView::on_draw(
  self : WebView,
  canvas : T,
) -> Unit {
  m_web_view__on_draw.invoke_void_obj(self.0, canvas.as_canvas().as_jobject())
}

///|
let m_web_view__on_finish_temporary_detach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onFinishTemporaryDetach", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onFinishTemporaryDetach()>
pub fn WebView::on_finish_temporary_detach(self : WebView) -> Unit {
  m_web_view__on_finish_temporary_detach.invoke_void_0(self.0)
}

///|
let m_web_view__on_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onFocusChanged", b"(ZILandroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onFocusChanged(boolean,%20int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] WebView::on_focus_changed(
  self : WebView,
  focused : Bool,
  direction : Int32,
  previously_focused_rect : T,
) -> Unit {
  let args = m_web_view__on_focus_changed.borrow_args(3)
  args.set_bool(0, focused)
  args.set_i32(1, direction)
  let held2 = previously_focused_rect.as_rect().as_jobject()
  args.set_obj(2, held2)
  m_web_view__on_focus_changed.invoke_void(self.0, args)
  m_web_view__on_focus_changed.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_web_view__on_generic_motion_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onGenericMotionEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] WebView::on_generic_motion_event(
  self : WebView,
  event : T,
) -> Bool {
  let value = m_web_view__on_generic_motion_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_web_view__on_global_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onGlobalFocusChanged", b"(Landroid/view/View;Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onGlobalFocusChanged(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] WebView::on_global_focus_changed(
  self : WebView,
  old_focus : T0,
  new_focus : T1,
) -> Unit {
  m_web_view__on_global_focus_changed.invoke_void_obj_obj(
    self.0,
    old_focus.as_view().as_jobject(),
    new_focus.as_view().as_jobject(),
  )
}

///|
let m_web_view__on_hover_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onHoverEvent", b"(Landroid/view/MotionEvent;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] WebView::on_hover_event(
  self : WebView,
  event : T,
) -> Bool {
  let value = m_web_view__on_hover_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_web_view__on_key_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onKeyDown", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] WebView::on_key_down(
  self : WebView,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_web_view__on_key_down.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_web_view__on_key_down.invoke_bool(self.0, args)
  m_web_view__on_key_down.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_web_view__on_key_multiple : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onKeyMultiple", b"(IILandroid/view/KeyEvent;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] WebView::on_key_multiple(
  self : WebView,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  let args = m_web_view__on_key_multiple.borrow_args(3)
  args.set_i32(0, key_code)
  args.set_i32(1, repeat_count)
  let held2 = event.as_key_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_web_view__on_key_multiple.invoke_bool(self.0, args)
  m_web_view__on_key_multiple.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_web_view__on_key_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onKeyUp", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] WebView::on_key_up(
  self : WebView,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_web_view__on_key_up.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_web_view__on_key_up.invoke_bool(self.0, args)
  m_web_view__on_key_up.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_web_view__on_measure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onMeasure", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onMeasure(int,%20int)>
pub fn WebView::on_measure(
  self : WebView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  m_web_view__on_measure.invoke_void_i32_i32(
    self.0,
    width_measure_spec,
    height_measure_spec,
  )
}

///|
let m_web_view__on_over_scrolled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onOverScrolled", b"(IIZZ)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onOverScrolled(int,%20int,%20boolean,%20boolean)>
pub fn WebView::on_over_scrolled(
  self : WebView,
  scroll_x : Int32,
  scroll_y : Int32,
  clamped_x : Bool,
  clamped_y : Bool,
) -> Unit {
  let args = m_web_view__on_over_scrolled.borrow_args(4)
  args.set_i32(0, scroll_x)
  args.set_i32(1, scroll_y)
  args.set_bool(2, clamped_x)
  args.set_bool(3, clamped_y)
  m_web_view__on_over_scrolled.invoke_void(self.0, args)
  m_web_view__on_over_scrolled.release_args()
}

///|
let m_web_view__on_pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onPause", b"()V", false,
)

///|
/// Does a best-effort attempt to pause any processing that can be paused safely, such as animations and geolocation.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onPause()>
pub fn WebView::on_pause(self : WebView) -> Unit {
  m_web_view__on_pause.invoke_void_0(self.0)
}

///|
let m_web_view__on_provide_autofill_virtual_structure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onProvideAutofillVirtualStructure", b"(Landroid/view/ViewStructure;I)V",
  false,
)

///|
/// The `ViewStructure` traditionally represents a `View`, while for web pages it represent HTML nodes.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onProvideAutofillVirtualStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] WebView::on_provide_autofill_virtual_structure(
  self : WebView,
  structure : T,
  flags : Int32,
) -> Unit {
  m_web_view__on_provide_autofill_virtual_structure.invoke_void_obj_i32(
    self.0,
    structure.as_view_structure().as_jobject(),
    flags,
  )
}

///|
let m_web_view__on_provide_content_capture_structure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onProvideContentCaptureStructure", b"(Landroid/view/ViewStructure;I)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onProvideContentCaptureStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] WebView::on_provide_content_capture_structure(
  self : WebView,
  structure : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_web_view__on_provide_content_capture_structure.invoke_void_obj_i32(
    self.0,
    structure.as_view_structure().as_jobject(),
    flags,
  )
}

///|
pub fn WebView::on_provide_content_capture_structure_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_web_view__on_provide_virtual_structure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onProvideVirtualStructure", b"(Landroid/view/ViewStructure;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onProvideVirtualStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] WebView::on_provide_virtual_structure(
  self : WebView,
  structure : T,
) -> Unit {
  m_web_view__on_provide_virtual_structure.invoke_void_obj(
    self.0,
    structure.as_view_structure().as_jobject(),
  )
}

///|
let m_web_view__on_resolve_pointer_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onResolvePointerIcon", b"(Landroid/view/MotionEvent;I)Landroid/view/PointerIcon;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onResolvePointerIcon(android.view.MotionEvent,%20int)>
pub fn[T : @AndroidView.IsMotionEvent] WebView::on_resolve_pointer_icon(
  self : WebView,
  event : T,
  pointer_index : Int32,
) -> @AndroidView.PointerIcon? {
  let args = m_web_view__on_resolve_pointer_icon.borrow_args(2)
  let held0 = event.as_motion_event().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, pointer_index)
  let value = m_web_view__on_resolve_pointer_icon.invoke_obj(self.0, args)
  m_web_view__on_resolve_pointer_icon.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.PointerIcon::from_jobject(obj))
  }
}

///|
let m_web_view__on_resume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onResume", b"()V", false,
)

///|
/// Resumes a WebView after a previous call to `#onPause`.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onResume()>
pub fn WebView::on_resume(self : WebView) -> Unit {
  m_web_view__on_resume.invoke_void_0(self.0)
}

///|
let m_web_view__on_scroll_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onScrollChanged", b"(IIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onScrollChanged(int,%20int,%20int,%20int)>
pub fn WebView::on_scroll_changed(
  self : WebView,
  l : Int32,
  t : Int32,
  oldl : Int32,
  oldt : Int32,
) -> Unit {
  m_web_view__on_scroll_changed.invoke_void_i32_i32_i32_i32(
    self.0,
    l,
    t,
    oldl,
    oldt,
  )
}

///|
let m_web_view__on_size_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onSizeChanged", b"(IIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onSizeChanged(int,%20int,%20int,%20int)>
pub fn WebView::on_size_changed(
  self : WebView,
  w : Int32,
  h : Int32,
  ow : Int32,
  oh : Int32,
) -> Unit {
  m_web_view__on_size_changed.invoke_void_i32_i32_i32_i32(self.0, w, h, ow, oh)
}

///|
let m_web_view__on_start_temporary_detach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onStartTemporaryDetach", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onStartTemporaryDetach()>
pub fn WebView::on_start_temporary_detach(self : WebView) -> Unit {
  m_web_view__on_start_temporary_detach.invoke_void_0(self.0)
}

///|
let m_web_view__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onTouchEvent", b"(Landroid/view/MotionEvent;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] WebView::on_touch_event(
  self : WebView,
  event : T,
) -> Bool {
  let value = m_web_view__on_touch_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_web_view__on_trackball_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onTrackballEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] WebView::on_trackball_event(
  self : WebView,
  event : T,
) -> Bool {
  let value = m_web_view__on_trackball_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_web_view__on_virtual_view_translation_responses : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onVirtualViewTranslationResponses", b"(Landroid/util/LongSparseArray;)V",
  false,
)

///|
/// signature: (Landroid/util/LongSparseArray<Landroid/view/translation/ViewTranslationResponse;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onVirtualViewTranslationResponses(android.util.LongSparseArray)>
pub fn[T : @AndroidUtil.IsLongSparseArray] WebView::on_virtual_view_translation_responses(
  self : WebView,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_web_view__on_virtual_view_translation_responses.invoke_void_obj(
    self.0,
    response.as_long_sparse_array().as_jobject(),
  )
}

///|
pub fn WebView::on_virtual_view_translation_responses_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_web_view__on_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onVisibilityChanged", b"(Landroid/view/View;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] WebView::on_visibility_changed(
  self : WebView,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  m_web_view__on_visibility_changed.invoke_void_obj_i32(
    self.0,
    changed_view.as_view().as_jobject(),
    visibility,
  )
}

///|
let m_web_view__on_window_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onWindowFocusChanged", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onWindowFocusChanged(boolean)>
pub fn WebView::on_window_focus_changed(
  self : WebView,
  has_window_focus : Bool,
) -> Unit {
  m_web_view__on_window_focus_changed.invoke_void_bool(self.0, has_window_focus)
}

///|
let m_web_view__on_window_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"onWindowVisibilityChanged", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#onWindowVisibilityChanged(int)>
pub fn WebView::on_window_visibility_changed(
  self : WebView,
  visibility : Int32,
) -> Unit {
  m_web_view__on_window_visibility_changed.invoke_void_i32(self.0, visibility)
}

///|
let m_web_view__original_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getOriginalUrl", b"()Ljava/lang/String;", false,
)

///|
/// Gets the original URL for the current page.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getOriginalUrl()>
pub fn WebView::original_url(self : WebView) -> String? {
  let value = m_web_view__original_url.invoke_string_0(self.0)
  value
}

///|
let m_web_view__overlay_horizontal_scrollbar : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"overlayHorizontalScrollbar", b"()Z", false,
)

///|
/// Gets whether horizontal scrollbar has overlay style.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#overlayHorizontalScrollbar()>
pub fn WebView::overlay_horizontal_scrollbar(self : WebView) -> Bool {
  let value = m_web_view__overlay_horizontal_scrollbar.invoke_bool_0(self.0)
  value
}

///|
let m_web_view__overlay_vertical_scrollbar : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"overlayVerticalScrollbar", b"()Z", false,
)

///|
/// Gets whether vertical scrollbar has overlay style.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#overlayVerticalScrollbar()>
pub fn WebView::overlay_vertical_scrollbar(self : WebView) -> Bool {
  let value = m_web_view__overlay_vertical_scrollbar.invoke_bool_0(self.0)
  value
}

///|
let m_web_view__page_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"pageDown", b"(Z)Z", false,
)

///|
/// Scrolls the contents of this WebView down by half the page size.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#pageDown(boolean)>
pub fn WebView::page_down(self : WebView, bottom : Bool) -> Bool {
  let args = m_web_view__page_down.borrow_args(1)
  args.set_bool(0, bottom)
  let value = m_web_view__page_down.invoke_bool(self.0, args)
  m_web_view__page_down.release_args()
  value
}

///|
let m_web_view__page_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"pageUp", b"(Z)Z", false,
)

///|
/// Scrolls the contents of this WebView up by half the view size.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#pageUp(boolean)>
pub fn WebView::page_up(self : WebView, top : Bool) -> Bool {
  let args = m_web_view__page_up.borrow_args(1)
  args.set_bool(0, top)
  let value = m_web_view__page_up.invoke_bool(self.0, args)
  m_web_view__page_up.release_args()
  value
}

///|
let m_web_view__pause_timers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"pauseTimers", b"()V", false,
)

///|
/// Pauses all layout, parsing, and JavaScript timers for all WebViews.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#pauseTimers()>
pub fn WebView::pause_timers(self : WebView) -> Unit {
  m_web_view__pause_timers.invoke_void_0(self.0)
}

///|
let m_web_view__perform_long_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"performLongClick", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#performLongClick()>
pub fn WebView::perform_long_click(self : WebView) -> Bool {
  let value = m_web_view__perform_long_click.invoke_bool_0(self.0)
  value
}

///|
let m_web_view__post_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"postUrl", b"(Ljava/lang/String;[B)V", false,
)

///|
/// Loads the URL with postData using "POST" method into this WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#postUrl(java.lang.String,%20byte[])>
pub fn WebView::post_url(
  self : WebView,
  url : String,
  post_data : @JniRuntime.JByteArray,
) -> Unit {
  let args = m_web_view__post_url.borrow_args(2)
  args.set_string(0, url)
  let held1 = post_data.as_jobject()
  args.set_obj(1, held1)
  m_web_view__post_url.invoke_void(self.0, args)
  args.drop_locals()
  m_web_view__post_url.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_web_view__post_visual_state_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"postVisualStateCallback", b"(JLandroid/webkit/WebView$VisualStateCallback;)V",
  false,
)

///|
/// Posts a `VisualStateCallback`, which will be called when the current state of the WebView is ready to be drawn.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#postVisualStateCallback(long,%20android.webkit.WebView.VisualStateCallback)>
pub fn[T : IsWebView_VisualStateCallback] WebView::post_visual_state_callback(
  self : WebView,
  request_id : Int64,
  callback : T,
) -> Unit {
  let args = m_web_view__post_visual_state_callback.borrow_args(2)
  args.set_i64(0, request_id)
  let held1 = callback.as_web_view_visual_state_callback().as_jobject()
  args.set_obj(1, held1)
  m_web_view__post_visual_state_callback.invoke_void(self.0, args)
  m_web_view__post_visual_state_callback.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_web_view__post_web_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"postWebMessage", b"(Landroid/webkit/WebMessage;Landroid/net/Uri;)V",
  false,
)

///|
/// Post a message to main frame.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#postWebMessage(android.webkit.WebMessage,%20android.net.Uri)>
pub fn[T0 : IsWebMessage, T1 : @AndroidNet.IsUri] WebView::post_web_message(
  self : WebView,
  message : T0,
  target_origin : T1,
) -> Unit {
  m_web_view__post_web_message.invoke_void_obj_obj(
    self.0,
    message.as_web_message().as_jobject(),
    target_origin.as_uri().as_jobject(),
  )
}

///|
let m_web_view__progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getProgress", b"()I", false,
)

///|
/// Gets the progress for the current page.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getProgress()>
pub fn WebView::progress(self : WebView) -> Int32 {
  let value = m_web_view__progress.invoke_i32_0(self.0)
  value
}

///|
let m_web_view__reload : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"reload", b"()V", false,
)

///|
/// Reloads the current URL.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#reload()>
pub fn WebView::reload(self : WebView) -> Unit {
  m_web_view__reload.invoke_void_0(self.0)
}

///|
let m_web_view__remove_javascript_interface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"removeJavascriptInterface", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Removes a previously injected Java object from this WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#removeJavascriptInterface(java.lang.String)>
pub fn WebView::remove_javascript_interface(
  self : WebView,
  name : String,
) -> Unit {
  let args = m_web_view__remove_javascript_interface.borrow_args(1)
  args.set_string(0, name)
  m_web_view__remove_javascript_interface.invoke_void(self.0, args)
  args.drop_locals()
  m_web_view__remove_javascript_interface.release_args()
}

///|
let m_web_view__renderer_priority_waived_when_not_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getRendererPriorityWaivedWhenNotVisible", b"()Z",
  false,
)

///|
/// Return whether this WebView requests a priority of `#RENDERER_PRIORITY_WAIVED` when not visible.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getRendererPriorityWaivedWhenNotVisible()>
pub fn WebView::renderer_priority_waived_when_not_visible(
  self : WebView,
) -> Bool {
  let value = m_web_view__renderer_priority_waived_when_not_visible.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_web_view__renderer_requested_priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getRendererRequestedPriority", b"()I", false,
)

///|
/// Get the requested renderer priority for this WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getRendererRequestedPriority()>
pub fn WebView::renderer_requested_priority(self : WebView) -> Int32 {
  let value = m_web_view__renderer_requested_priority.invoke_i32_0(self.0)
  value
}

///|
let m_web_view__request_child_rectangle_on_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"requestChildRectangleOnScreen", b"(Landroid/view/View;Landroid/graphics/Rect;Z)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#requestChildRectangleOnScreen(android.view.View,%20android.graphics.Rect,%20boolean)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] WebView::request_child_rectangle_on_screen(
  self : WebView,
  child : T0,
  rect : T1,
  immediate : Bool,
) -> Bool {
  let args = m_web_view__request_child_rectangle_on_screen.borrow_args(3)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = rect.as_rect().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, immediate)
  let value = m_web_view__request_child_rectangle_on_screen.invoke_bool(
    self.0,
    args,
  )
  m_web_view__request_child_rectangle_on_screen.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_web_view__request_focus_int_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"requestFocus", b"(ILandroid/graphics/Rect;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#requestFocus(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] WebView::request_focus_int_rect(
  self : WebView,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  let args = m_web_view__request_focus_int_rect.borrow_args(2)
  args.set_i32(0, direction)
  let held1 = previously_focused_rect.as_rect().as_jobject()
  args.set_obj(1, held1)
  let value = m_web_view__request_focus_int_rect.invoke_bool(self.0, args)
  m_web_view__request_focus_int_rect.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_web_view__request_focus_node_href : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"requestFocusNodeHref", b"(Landroid/os/Message;)V",
  false,
)

///|
/// Requests the anchor or image element URL at the last tapped point.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#requestFocusNodeHref(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] WebView::request_focus_node_href(
  self : WebView,
  href_msg : T?,
) -> Unit {
  let held0 = match href_msg {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_message().as_jobject()
  }
  m_web_view__request_focus_node_href.invoke_void_obj(self.0, held0)
}

///|
let m_web_view__request_image_ref : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"requestImageRef", b"(Landroid/os/Message;)V", false,
)

///|
/// Requests the URL of the image last touched by the user.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#requestImageRef(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] WebView::request_image_ref(
  self : WebView,
  msg : T,
) -> Unit {
  m_web_view__request_image_ref.invoke_void_obj(
    self.0,
    msg.as_message().as_jobject(),
  )
}

///|
let m_web_view__restore_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"restoreState", b"(Landroid/os/Bundle;)Landroid/webkit/WebBackForwardList;",
  false,
)

///|
/// Restores the state of this WebView from the given Bundle.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#restoreState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] WebView::restore_state(
  self : WebView,
  in_state : T,
) -> WebBackForwardList? {
  let value = m_web_view__restore_state.invoke_obj_obj(
    self.0,
    in_state.as_bundle().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(WebBackForwardList::from_jobject(obj))
  }
}

///|
let m_web_view__resume_timers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"resumeTimers", b"()V", false,
)

///|
/// Resumes all layout, parsing, and JavaScript timers for all WebViews.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#resumeTimers()>
pub fn WebView::resume_timers(self : WebView) -> Unit {
  m_web_view__resume_timers.invoke_void_0(self.0)
}

///|
let m_web_view__safe_browsing_privacy_policy_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getSafeBrowsingPrivacyPolicyUrl", b"()Landroid/net/Uri;",
  true,
)

///|
/// Returns a URL pointing to the privacy policy for Safe Browsing reporting.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getSafeBrowsingPrivacyPolicyUrl()>
pub fn WebView::safe_browsing_privacy_policy_url() -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_web_view__safe_browsing_privacy_policy_url.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn WebView::safe_browsing_privacy_policy_url_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_web_view__save_password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"savePassword", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Sets a username and password pair for the specified host.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#savePassword(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn WebView::save_password(
  self : WebView,
  host : String,
  username : String,
  password : String,
) -> Unit {
  let args = m_web_view__save_password.borrow_args(3)
  args.set_string(0, host)
  args.set_string(1, username)
  args.set_string(2, password)
  m_web_view__save_password.invoke_void(self.0, args)
  args.drop_locals()
  m_web_view__save_password.release_args()
}

///|
let m_web_view__save_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"saveState", b"(Landroid/os/Bundle;)Landroid/webkit/WebBackForwardList;",
  false,
)

///|
/// Saves the state of this WebView used in `android.app.Activity#onSaveInstanceState`.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#saveState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] WebView::save_state(
  self : WebView,
  out_state : T,
) -> WebBackForwardList? {
  let value = m_web_view__save_state.invoke_obj_obj(
    self.0,
    out_state.as_bundle().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(WebBackForwardList::from_jobject(obj))
  }
}

///|
let m_web_view__save_web_archive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"saveWebArchive", b"(Ljava/lang/String;)V", false,
)

///|
/// Saves the current view as a web archive.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#saveWebArchive(java.lang.String)>
pub fn WebView::save_web_archive(self : WebView, filename : String) -> Unit {
  let args = m_web_view__save_web_archive.borrow_args(1)
  args.set_string(0, filename)
  m_web_view__save_web_archive.invoke_void(self.0, args)
  args.drop_locals()
  m_web_view__save_web_archive.release_args()
}

///|
let m_web_view__save_web_archive_bool_value_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"saveWebArchive", b"(Ljava/lang/String;ZLandroid/webkit/ValueCallback;)V",
  false,
)

///|
/// Saves the current view as a web archive.
/// signature: (Ljava/lang/String;ZLandroid/webkit/ValueCallback<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#saveWebArchive(java.lang.String,%20boolean,%20android.webkit.ValueCallback)>
pub fn[T : IsValueCallback] WebView::save_web_archive_bool_value_callback(
  self : WebView,
  basename : String,
  autoname : Bool,
  callback : T?,
) -> Unit {
  let args = m_web_view__save_web_archive_bool_value_callback.borrow_args(3)
  args.set_string(0, basename)
  args.set_bool(1, autoname)
  let held2 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_value_callback().as_jobject()
  }
  args.set_obj(2, held2)
  m_web_view__save_web_archive_bool_value_callback.invoke_void(self.0, args)
  args.drop_locals()
  m_web_view__save_web_archive_bool_value_callback.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_web_view__scale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getScale", b"()F", false,
)

///|
/// Gets the current scale of this WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getScale()>
pub fn WebView::scale(self : WebView) -> Float {
  let value = m_web_view__scale.invoke_f32_0(self.0)
  value
}

///|
let m_web_view__set_background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setBackgroundColor", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setBackgroundColor(int)>
pub fn WebView::set_background_color(self : WebView, color : Int32) -> Unit {
  m_web_view__set_background_color.invoke_void_i32(self.0, color)
}

///|
let m_web_view__set_certificate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setCertificate", b"(Landroid/net/http/SslCertificate;)V",
  false,
)

///|
/// Sets the SSL certificate for the main top-level page.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setCertificate(android.net.http.SslCertificate)>
pub fn[T : @AndroidNetHttp.IsSslCertificate] WebView::set_certificate(
  self : WebView,
  certificate : T,
) -> Unit {
  m_web_view__set_certificate.invoke_void_obj(
    self.0,
    certificate.as_ssl_certificate().as_jobject(),
  )
}

///|
let m_web_view__set_data_directory_suffix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setDataDirectorySuffix", b"(Ljava/lang/String;)V",
  true,
)

///|
/// Define the directory used to store WebView data for the current process.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setDataDirectorySuffix(java.lang.String)>
pub fn WebView::set_data_directory_suffix(
  suffix : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_web_view__set_data_directory_suffix.borrow_args(1)
  args.set_string(0, suffix)
  m_web_view__set_data_directory_suffix.invoke_static_void(args)
  args.drop_locals()
  m_web_view__set_data_directory_suffix.release_args()
}

///|
pub fn WebView::set_data_directory_suffix_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_web_view__set_download_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setDownloadListener", b"(Landroid/webkit/DownloadListener;)V",
  false,
)

///|
/// Registers the interface to be used when content can not be handled by the rendering engine, and should be downloaded instead.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setDownloadListener(android.webkit.DownloadListener)>
pub fn[T : IsDownloadListener] WebView::set_download_listener(
  self : WebView,
  listener : T?,
) -> Unit {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_download_listener().as_jobject()
  }
  m_web_view__set_download_listener.invoke_void_obj(self.0, held0)
}

///|
let m_web_view__set_find_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setFindListener", b"(Landroid/webkit/WebView$FindListener;)V",
  false,
)

///|
/// Registers the listener to be notified as find-on-page operations progress.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setFindListener(android.webkit.WebView.FindListener)>
pub fn[T : IsWebView_FindListener] WebView::set_find_listener(
  self : WebView,
  listener : T?,
) -> Unit {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_web_view_find_listener().as_jobject()
  }
  m_web_view__set_find_listener.invoke_void_obj(self.0, held0)
}

///|
let m_web_view__set_horizontal_scrollbar_overlay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setHorizontalScrollbarOverlay", b"(Z)V", false,
)

///|
/// Specifies whether the horizontal scrollbar has overlay style.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setHorizontalScrollbarOverlay(boolean)>
pub fn WebView::set_horizontal_scrollbar_overlay(
  self : WebView,
  overlay : Bool,
) -> Unit {
  m_web_view__set_horizontal_scrollbar_overlay.invoke_void_bool(self.0, overlay)
}

///|
let m_web_view__set_http_auth_username_password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setHttpAuthUsernamePassword", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Stores HTTP authentication credentials for a given host and realm to the `WebViewDatabase` instance.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setHttpAuthUsernamePassword(java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn WebView::set_http_auth_username_password(
  self : WebView,
  host : String,
  realm : String,
  username : String,
  password : String,
) -> Unit {
  let args = m_web_view__set_http_auth_username_password.borrow_args(4)
  args.set_string(0, host)
  args.set_string(1, realm)
  args.set_string(2, username)
  args.set_string(3, password)
  m_web_view__set_http_auth_username_password.invoke_void(self.0, args)
  args.drop_locals()
  m_web_view__set_http_auth_username_password.release_args()
}

///|
let m_web_view__set_initial_scale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setInitialScale", b"(I)V", false,
)

///|
/// Sets the initial scale for this WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setInitialScale(int)>
pub fn WebView::set_initial_scale(
  self : WebView,
  scale_in_percent : Int32,
) -> Unit {
  m_web_view__set_initial_scale.invoke_void_i32(self.0, scale_in_percent)
}

///|
let m_web_view__set_layer_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setLayerType", b"(ILandroid/graphics/Paint;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setLayerType(int,%20android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] WebView::set_layer_type(
  self : WebView,
  layer_type : Int32,
  paint : T,
) -> Unit {
  m_web_view__set_layer_type.invoke_void_i32_obj(
    self.0,
    layer_type,
    paint.as_paint().as_jobject(),
  )
}

///|
let m_web_view__set_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setLayoutParams", b"(Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] WebView::set_layout_params(
  self : WebView,
  params : T,
) -> Unit {
  m_web_view__set_layout_params.invoke_void_obj(
    self.0,
    params.as_view_group_layout_params().as_jobject(),
  )
}

///|
let m_web_view__set_map_trackball_to_arrow_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setMapTrackballToArrowKeys", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setMapTrackballToArrowKeys(boolean)>
pub fn WebView::set_map_trackball_to_arrow_keys(
  self : WebView,
  set_map : Bool,
) -> Unit {
  m_web_view__set_map_trackball_to_arrow_keys.invoke_void_bool(self.0, set_map)
}

///|
let m_web_view__set_network_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setNetworkAvailable", b"(Z)V", false,
)

///|
/// Informs WebView of the network state.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setNetworkAvailable(boolean)>
pub fn WebView::set_network_available(
  self : WebView,
  network_up : Bool,
) -> Unit {
  m_web_view__set_network_available.invoke_void_bool(self.0, network_up)
}

///|
let m_web_view__set_over_scroll_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setOverScrollMode", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setOverScrollMode(int)>
pub fn WebView::set_over_scroll_mode(self : WebView, mode : Int32) -> Unit {
  m_web_view__set_over_scroll_mode.invoke_void_i32(self.0, mode)
}

///|
let m_web_view__set_picture_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setPictureListener", b"(Landroid/webkit/WebView$PictureListener;)V",
  false,
)

///|
/// Sets the Picture listener.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setPictureListener(android.webkit.WebView.PictureListener)>
pub fn[T : IsWebView_PictureListener] WebView::set_picture_listener(
  self : WebView,
  listener : T,
) -> Unit {
  m_web_view__set_picture_listener.invoke_void_obj(
    self.0,
    listener.as_web_view_picture_listener().as_jobject(),
  )
}

///|
let m_web_view__set_renderer_priority_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setRendererPriorityPolicy", b"(IZ)V", false,
)

///|
/// Set the renderer priority policy for this `WebView`.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setRendererPriorityPolicy(int,%20boolean)>
pub fn WebView::set_renderer_priority_policy(
  self : WebView,
  renderer_requested_priority : Int32,
  waived_when_not_visible : Bool,
) -> Unit {
  let args = m_web_view__set_renderer_priority_policy.borrow_args(2)
  args.set_i32(0, renderer_requested_priority)
  args.set_bool(1, waived_when_not_visible)
  m_web_view__set_renderer_priority_policy.invoke_void(self.0, args)
  m_web_view__set_renderer_priority_policy.release_args()
}

///|
let m_web_view__set_safe_browsing_whitelist : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setSafeBrowsingWhitelist", b"(Ljava/util/List;Landroid/webkit/ValueCallback;)V",
  true,
)

///|
/// Sets the list of hosts (domain names/IP addresses) that are exempt from SafeBrowsing checks.
/// signature: (Ljava/util/List<Ljava/lang/String;>;Landroid/webkit/ValueCallback<Ljava/lang/Boolean;>;)V
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setSafeBrowsingWhitelist(java.util.List,%20android.webkit.ValueCallback)>
pub fn[T0 : @JavaUtil.IsList, T1 : IsValueCallback] WebView::set_safe_browsing_whitelist(
  hosts : T0,
  callback : T1?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let args = m_web_view__set_safe_browsing_whitelist.borrow_args(2)
  let held0 = hosts.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_value_callback().as_jobject()
  }
  args.set_obj(1, held1)
  m_web_view__set_safe_browsing_whitelist.invoke_static_void(args)
  m_web_view__set_safe_browsing_whitelist.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn WebView::set_safe_browsing_whitelist_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_web_view__set_scroll_bar_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setScrollBarStyle", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setScrollBarStyle(int)>
pub fn WebView::set_scroll_bar_style(self : WebView, style : Int32) -> Unit {
  m_web_view__set_scroll_bar_style.invoke_void_i32(self.0, style)
}

///|
let m_web_view__set_text_classifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setTextClassifier", b"(Landroid/view/textclassifier/TextClassifier;)V",
  false,
)

///|
/// Sets the `TextClassifier` for this WebView.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setTextClassifier(android.view.textclassifier.TextClassifier)>
pub fn[T : @AndroidViewTextclassifier.IsTextClassifier] WebView::set_text_classifier(
  self : WebView,
  text_classifier : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let held0 = match text_classifier {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_text_classifier().as_jobject()
  }
  m_web_view__set_text_classifier.invoke_void_obj(self.0, held0)
}

///|
pub fn WebView::set_text_classifier_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_web_view__set_vertical_scrollbar_overlay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setVerticalScrollbarOverlay", b"(Z)V", false,
)

///|
/// Specifies whether the vertical scrollbar has overlay style.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setVerticalScrollbarOverlay(boolean)>
pub fn WebView::set_vertical_scrollbar_overlay(
  self : WebView,
  overlay : Bool,
) -> Unit {
  m_web_view__set_vertical_scrollbar_overlay.invoke_void_bool(self.0, overlay)
}

///|
let m_web_view__set_web_chrome_client : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setWebChromeClient", b"(Landroid/webkit/WebChromeClient;)V",
  false,
)

///|
/// Sets the chrome handler.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setWebChromeClient(android.webkit.WebChromeClient)>
pub fn[T : IsWebChromeClient] WebView::set_web_chrome_client(
  self : WebView,
  client : T?,
) -> Unit {
  let held0 = match client {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_web_chrome_client().as_jobject()
  }
  m_web_view__set_web_chrome_client.invoke_void_obj(self.0, held0)
}

///|
let m_web_view__set_web_contents_debugging_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setWebContentsDebuggingEnabled", b"(Z)V", true,
)

///|
/// Enables debugging of web contents (HTML / CSS / JavaScript) loaded into any WebViews of this application.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setWebContentsDebuggingEnabled(boolean)>
pub fn WebView::set_web_contents_debugging_enabled(enabled : Bool) -> Unit {
  let args = m_web_view__set_web_contents_debugging_enabled.borrow_args(1)
  args.set_bool(0, enabled)
  m_web_view__set_web_contents_debugging_enabled.invoke_static_void(args)
  m_web_view__set_web_contents_debugging_enabled.release_args()
}

///|
let m_web_view__set_web_view_client : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setWebViewClient", b"(Landroid/webkit/WebViewClient;)V",
  false,
)

///|
/// Sets the WebViewClient that will receive various notifications and requests.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setWebViewClient(android.webkit.WebViewClient)>
pub fn[T : IsWebViewClient] WebView::set_web_view_client(
  self : WebView,
  client : T,
) -> Unit {
  m_web_view__set_web_view_client.invoke_void_obj(
    self.0,
    client.as_web_view_client().as_jobject(),
  )
}

///|
let m_web_view__set_web_view_render_process_client : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setWebViewRenderProcessClient", b"(Landroid/webkit/WebViewRenderProcessClient;)V",
  false,
)

///|
/// Sets the renderer client object associated with this WebView.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setWebViewRenderProcessClient(android.webkit.WebViewRenderProcessClient)>
pub fn[T : IsWebViewRenderProcessClient] WebView::set_web_view_render_process_client(
  self : WebView,
  web_view_render_process_client : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match web_view_render_process_client {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_web_view_render_process_client().as_jobject()
  }
  m_web_view__set_web_view_render_process_client.invoke_void_obj(self.0, held0)
}

///|
pub fn WebView::set_web_view_render_process_client_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_web_view__set_web_view_render_process_client_executor_web_view_render_process_client : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"setWebViewRenderProcessClient", b"(Ljava/util/concurrent/Executor;Landroid/webkit/WebViewRenderProcessClient;)V",
  false,
)

///|
/// Sets the renderer client object associated with this WebView.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#setWebViewRenderProcessClient(java.util.concurrent.Executor,%20android.webkit.WebViewRenderProcessClient)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : IsWebViewRenderProcessClient] WebView::set_web_view_render_process_client_executor_web_view_render_process_client(
  self : WebView,
  executor : T0,
  web_view_render_process_client : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_web_view__set_web_view_render_process_client_executor_web_view_render_process_client.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    web_view_render_process_client
    .as_web_view_render_process_client()
    .as_jobject(),
  )
}

///|
pub fn WebView::set_web_view_render_process_client_executor_web_view_render_process_client_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_web_view__settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getSettings", b"()Landroid/webkit/WebSettings;", false,
)

///|
/// Gets the WebSettings object used to control the settings for this WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getSettings()>
pub fn WebView::settings(self : WebView) -> WebSettings {
  let value = m_web_view__settings.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WebSettings::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebSettings::from_jobject(obj)
  }
}

///|
let m_web_view__should_delay_child_pressed_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"shouldDelayChildPressedState", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#shouldDelayChildPressedState()>
pub fn WebView::should_delay_child_pressed_state(self : WebView) -> Bool {
  let value = m_web_view__should_delay_child_pressed_state.invoke_bool_0(self.0)
  value
}

///|
let m_web_view__show_find_dialog : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"showFindDialog", b"(Ljava/lang/String;Z)Z", false,
)

///|
/// Starts an ActionMode for finding text in this WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#showFindDialog(java.lang.String,%20boolean)>
pub fn WebView::show_find_dialog(
  self : WebView,
  text : String?,
  show_ime : Bool,
) -> Bool {
  let args = m_web_view__show_find_dialog.borrow_args(2)
  args.set_string_opt(0, text)
  args.set_bool(1, show_ime)
  let value = m_web_view__show_find_dialog.invoke_bool(self.0, args)
  args.drop_locals()
  m_web_view__show_find_dialog.release_args()
  value
}

///|
let m_web_view__start_safe_browsing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"startSafeBrowsing", b"(Landroid/content/Context;Landroid/webkit/ValueCallback;)V",
  true,
)

///|
/// Starts Safe Browsing initialization.
/// signature: (Landroid/content/Context;Landroid/webkit/ValueCallback<Ljava/lang/Boolean;>;)V
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#startSafeBrowsing(android.content.Context,%20android.webkit.ValueCallback)>
pub fn[T0 : @AndroidContent.IsContext, T1 : IsValueCallback] WebView::start_safe_browsing(
  context : T0,
  callback : T1?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let args = m_web_view__start_safe_browsing.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_value_callback().as_jobject()
  }
  args.set_obj(1, held1)
  m_web_view__start_safe_browsing.invoke_static_void(args)
  m_web_view__start_safe_browsing.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn WebView::start_safe_browsing_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_web_view__stop_loading : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"stopLoading", b"()V", false,
)

///|
/// Stops the current load.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#stopLoading()>
pub fn WebView::stop_loading(self : WebView) -> Unit {
  m_web_view__stop_loading.invoke_void_0(self.0)
}

///|
let m_web_view__text_classifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getTextClassifier", b"()Landroid/view/textclassifier/TextClassifier;",
  false,
)

///|
/// Returns the `TextClassifier` used by this WebView.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getTextClassifier()>
pub fn WebView::text_classifier(
  self : WebView,
) -> @AndroidViewTextclassifier.TextClassifier raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_web_view__text_classifier.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidViewTextclassifier.TextClassifier::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidViewTextclassifier.TextClassifier::from_jobject(obj)
  }
}

///|
pub fn WebView::text_classifier_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_web_view__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getTitle", b"()Ljava/lang/String;", false,
)

///|
/// Gets the title for the current page.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getTitle()>
pub fn WebView::title(self : WebView) -> String? {
  let value = m_web_view__title.invoke_string_0(self.0)
  value
}

///|
let m_web_view__url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getUrl", b"()Ljava/lang/String;", false,
)

///|
/// Gets the URL for the current page.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getUrl()>
pub fn WebView::url(self : WebView) -> String? {
  let value = m_web_view__url.invoke_string_0(self.0)
  value
}

///|
let m_web_view__web_chrome_client : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getWebChromeClient", b"()Landroid/webkit/WebChromeClient;",
  false,
)

///|
/// Gets the chrome handler.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getWebChromeClient()>
pub fn WebView::web_chrome_client(self : WebView) -> WebChromeClient? {
  let value = m_web_view__web_chrome_client.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WebChromeClient::from_jobject(obj))
  }
}

///|
let m_web_view__web_view_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getWebViewClassLoader", b"()Ljava/lang/ClassLoader;",
  true,
)

///|
/// Returns the `ClassLoader` used to load internal WebView classes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getWebViewClassLoader()>
pub fn WebView::web_view_class_loader() -> @JavaLang.ClassLoader raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_web_view__web_view_class_loader.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.ClassLoader::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.ClassLoader::from_jobject(obj)
  }
}

///|
pub fn WebView::web_view_class_loader_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_web_view__web_view_client : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getWebViewClient", b"()Landroid/webkit/WebViewClient;",
  false,
)

///|
/// Gets the WebViewClient.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getWebViewClient()>
pub fn WebView::web_view_client(self : WebView) -> WebViewClient {
  let value = m_web_view__web_view_client.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WebViewClient::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebViewClient::from_jobject(obj)
  }
}

///|
let m_web_view__web_view_looper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getWebViewLooper", b"()Landroid/os/Looper;", false,
)

///|
/// Returns the `Looper` corresponding to the thread on which WebView calls must be made.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getWebViewLooper()>
pub fn WebView::web_view_looper(
  self : WebView,
) -> @AndroidOs.Looper raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_web_view__web_view_looper.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Looper::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Looper::from_jobject(obj)
  }
}

///|
pub fn WebView::web_view_looper_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_web_view__web_view_render_process : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getWebViewRenderProcess", b"()Landroid/webkit/WebViewRenderProcess;",
  false,
)

///|
/// Gets a handle to the WebView renderer process associated with this WebView.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getWebViewRenderProcess()>
pub fn WebView::web_view_render_process(
  self : WebView,
) -> WebViewRenderProcess? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_web_view__web_view_render_process.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WebViewRenderProcess::from_jobject(obj))
  }
}

///|
pub fn WebView::web_view_render_process_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_web_view__web_view_render_process_client : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"getWebViewRenderProcessClient", b"()Landroid/webkit/WebViewRenderProcessClient;",
  false,
)

///|
/// Gets the renderer client object associated with this WebView.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#getWebViewRenderProcessClient()>
pub fn WebView::web_view_render_process_client(
  self : WebView,
) -> WebViewRenderProcessClient? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_web_view__web_view_render_process_client.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WebViewRenderProcessClient::from_jobject(obj))
  }
}

///|
pub fn WebView::web_view_render_process_client_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_web_view__zoom_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"zoomBy", b"(F)V", false,
)

///|
/// Performs a zoom operation in this WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#zoomBy(float)>
pub fn WebView::zoom_by(self : WebView, zoom_factor : Float) -> Unit {
  m_web_view__zoom_by.invoke_void_f32(self.0, zoom_factor)
}

///|
let m_web_view__zoom_in : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"zoomIn", b"()Z", false,
)

///|
/// Performs zoom in in this WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#zoomIn()>
pub fn WebView::zoom_in(self : WebView) -> Bool {
  let value = m_web_view__zoom_in.invoke_bool_0(self.0)
  value
}

///|
let m_web_view__zoom_out : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView", b"zoomOut", b"()Z", false,
)

///|
/// Performs zoom out in this WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView#zoomOut()>
pub fn WebView::zoom_out(self : WebView) -> Bool {
  let value = m_web_view__zoom_out.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WebView::cast(obj : T) -> WebView? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Gets the descendant focusability of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getDescendantFocusability()>
pub fn WebView::descendant_focusability(self : WebView) -> Int32 {
  self.as_view_group().descendant_focusability()
}

///|
/// Set the descendant focusability of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setDescendantFocusability(int)>
pub fn WebView::set_descendant_focusability(
  self : WebView,
  focusability : Int32,
) -> Unit {
  self.as_view_group().set_descendant_focusability(focusability)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestChildFocus(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] WebView::request_child_focus(
  self : WebView,
  child : T0,
  focused : T1,
) -> Unit {
  self.as_view_group().request_child_focus(child, focused)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#focusableViewAvailable(android.view.View)>
pub fn[T : @AndroidView.IsView] WebView::focusable_view_available(
  self : WebView,
  v : T,
) -> Unit {
  self.as_view_group().focusable_view_available(v)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#showContextMenuForChild(android.view.View)>
pub fn[T : @AndroidView.IsView] WebView::show_context_menu_for_child(
  self : WebView,
  original_view : T,
) -> Bool {
  self.as_view_group().show_context_menu_for_child(original_view)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#showContextMenuForChild(android.view.View,%20float,%20float)>
pub fn[T : @AndroidView.IsView] WebView::show_context_menu_for_child_float_float(
  self : WebView,
  original_view : T,
  x : Float,
  y : Float,
) -> Bool {
  self
  .as_view_group()
  .show_context_menu_for_child_float_float(original_view, x, y)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startActionModeForChild(android.view.View,%20android.view.ActionMode.Callback)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsActionMode_Callback] WebView::start_action_mode_for_child(
  self : WebView,
  original_view : T0,
  callback : T1,
) -> @AndroidView.ActionMode? {
  self.as_view_group().start_action_mode_for_child(original_view, callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startActionModeForChild(android.view.View,%20android.view.ActionMode.Callback,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsActionMode_Callback] WebView::start_action_mode_for_child_int(
  self : WebView,
  original_view : T0,
  callback : T1,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self
  .as_view_group()
  .start_action_mode_for_child_int(original_view, callback, type_)
}

///|
/// Find the nearest view in the specified direction that wants to take focus.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#focusSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] WebView::focus_search_view_int(
  self : WebView,
  focused : T,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view_group().focus_search_view_int(focused, direction)
}

///|
/// Called when a child view has changed whether or not it is tracking transient state.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#childHasTransientStateChanged(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] WebView::child_has_transient_state_changed(
  self : WebView,
  child : T,
  child_has_transient_state : Bool,
) -> Unit {
  self
  .as_view_group()
  .child_has_transient_state_changed(child, child_has_transient_state)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#hasTransientState()>
pub fn WebView::has_transient_state(self : WebView) -> Bool {
  self.as_view_group().has_transient_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchUnhandledMove(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] WebView::dispatch_unhandled_move(
  self : WebView,
  focused : T,
  direction : Int32,
) -> Bool {
  self.as_view_group().dispatch_unhandled_move(focused, direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearChildFocus(android.view.View)>
pub fn[T : @AndroidView.IsView] WebView::clear_child_focus(
  self : WebView,
  child : T,
) -> Unit {
  self.as_view_group().clear_child_focus(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearFocus()>
pub fn WebView::clear_focus(self : WebView) -> Unit {
  self.as_view_group().clear_focus()
}

///|
/// Returns the focused child of this view, if any.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getFocusedChild()>
pub fn WebView::focused_child(self : WebView) -> @AndroidView.View? {
  self.as_view_group().focused_child()
}

///|
/// Returns true if this view has or contains focus
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#hasFocus()>
pub fn WebView::has_focus(self : WebView) -> Bool {
  self.as_view_group().has_focus()
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;II)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addFocusables(java.util.ArrayList,%20int,%20int)>
pub fn[T : @JavaUtil.IsArrayList] WebView::add_focusables_int(
  self : WebView,
  views : T,
  direction : Int32,
  focusable_mode : Int32,
) -> Unit {
  self.as_view_group().add_focusables_int(views, direction, focusable_mode)
}

///|
/// signature: (Ljava/util/Collection<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addKeyboardNavigationClusters(java.util.Collection,%20int)>
pub fn[T : @JavaUtil.IsCollection] WebView::add_keyboard_navigation_clusters(
  self : WebView,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view_group().add_keyboard_navigation_clusters(views, direction)
}

///|
/// Set whether this ViewGroup should ignore focus requests for itself and its children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setTouchscreenBlocksFocus(boolean)>
pub fn WebView::set_touchscreen_blocks_focus(
  self : WebView,
  touchscreen_blocks_focus : Bool,
) -> Unit {
  self.as_view_group().set_touchscreen_blocks_focus(touchscreen_blocks_focus)
}

///|
/// Check whether this ViewGroup should ignore focus requests for itself and its children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getTouchscreenBlocksFocus()>
pub fn WebView::touchscreen_blocks_focus(self : WebView) -> Bool {
  self.as_view_group().touchscreen_blocks_focus()
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;Ljava/lang/CharSequence;I)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findViewsWithText(java.util.ArrayList,%20java.lang.CharSequence,%20int)>
pub fn[T0 : @JavaUtil.IsArrayList, T1 : @JavaLang.ToCharSequence] WebView::find_views_with_text(
  self : WebView,
  out_views : T0,
  text : T1,
  flags : Int32,
) -> Unit {
  self.as_view_group().find_views_with_text(out_views, text, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowFocusChanged(boolean)>
pub fn WebView::dispatch_window_focus_changed(
  self : WebView,
  has_focus : Bool,
) -> Unit {
  self.as_view_group().dispatch_window_focus_changed(has_focus)
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addTouchables(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] WebView::add_touchables(
  self : WebView,
  views : T,
) -> Unit {
  self.as_view_group().add_touchables(views)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDisplayHint(int)>
pub fn WebView::dispatch_display_hint(self : WebView, hint : Int32) -> Unit {
  self.as_view_group().dispatch_display_hint(hint)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] WebView::dispatch_visibility_changed(
  self : WebView,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view_group().dispatch_visibility_changed(changed_view, visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowVisibilityChanged(int)>
pub fn WebView::dispatch_window_visibility_changed(
  self : WebView,
  visibility : Int32,
) -> Unit {
  self.as_view_group().dispatch_window_visibility_changed(visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] WebView::dispatch_configuration_changed(
  self : WebView,
  new_config : T,
) -> Unit {
  self.as_view_group().dispatch_configuration_changed(new_config)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#recomputeViewAttributes(android.view.View)>
pub fn[T : @AndroidView.IsView] WebView::recompute_view_attributes(
  self : WebView,
  child : T,
) -> Unit {
  self.as_view_group().recompute_view_attributes(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#bringChildToFront(android.view.View)>
pub fn[T : @AndroidView.IsView] WebView::bring_child_to_front(
  self : WebView,
  child : T,
) -> Unit {
  self.as_view_group().bring_child_to_front(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] WebView::dispatch_drag_event(
  self : WebView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_drag_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowSystemUiVisiblityChanged(int)>
pub fn WebView::dispatch_window_system_ui_visiblity_changed(
  self : WebView,
  visible : Int32,
) -> Unit {
  self.as_view_group().dispatch_window_system_ui_visiblity_changed(visible)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSystemUiVisibilityChanged(int)>
pub fn WebView::dispatch_system_ui_visibility_changed(
  self : WebView,
  visible : Int32,
) -> Unit {
  self.as_view_group().dispatch_system_ui_visibility_changed(visible)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyEventPreIme(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] WebView::dispatch_key_event_pre_ime(
  self : WebView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_key_event_pre_ime(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] WebView::dispatch_key_shortcut_event(
  self : WebView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_key_shortcut_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] WebView::dispatch_trackball_event(
  self : WebView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_trackball_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] WebView::dispatch_captured_pointer_event(
  self : WebView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_captured_pointer_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchPointerCaptureChanged(boolean)>
pub fn WebView::dispatch_pointer_capture_changed(
  self : WebView,
  has_capture : Bool,
) -> Unit {
  self.as_view_group().dispatch_pointer_capture_changed(has_capture)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] WebView::dispatch_hover_event(
  self : WebView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_hover_event(event)
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addChildrenForAccessibility(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] WebView::add_children_for_accessibility(
  self : WebView,
  out_children : T,
) -> Unit {
  self.as_view_group().add_children_for_accessibility(out_children)
}

///|
/// Implement this method to intercept hover events before they are handled by child views.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onInterceptHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] WebView::on_intercept_hover_event(
  self : WebView,
  event : T,
) -> Bool {
  self.as_view_group().on_intercept_hover_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchGenericPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] WebView::dispatch_generic_pointer_event(
  self : WebView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_generic_pointer_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchGenericFocusedEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] WebView::dispatch_generic_focused_event(
  self : WebView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_generic_focused_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] WebView::dispatch_touch_event(
  self : WebView,
  ev : T,
) -> Bool {
  self.as_view_group().dispatch_touch_event(ev)
}

///|
/// Enable or disable the splitting of MotionEvents to multiple children during touch event dispatch.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setMotionEventSplittingEnabled(boolean)>
pub fn WebView::set_motion_event_splitting_enabled(
  self : WebView,
  split : Bool,
) -> Unit {
  self.as_view_group().set_motion_event_splitting_enabled(split)
}

///|
/// Returns true if MotionEvents dispatched to this ViewGroup can be split to multiple children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isMotionEventSplittingEnabled()>
pub fn WebView::is_motion_event_splitting_enabled(self : WebView) -> Bool {
  self.as_view_group().is_motion_event_splitting_enabled()
}

///|
/// Returns true if this ViewGroup should be considered as a single entity for removal when executing an Activity transition.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isTransitionGroup()>
pub fn WebView::is_transition_group(self : WebView) -> Bool {
  self.as_view_group().is_transition_group()
}

///|
/// Changes whether or not this ViewGroup should be treated as a single entity during Activity Transitions.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setTransitionGroup(boolean)>
pub fn WebView::set_transition_group(
  self : WebView,
  is_transition_group : Bool,
) -> Unit {
  self.as_view_group().set_transition_group(is_transition_group)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestDisallowInterceptTouchEvent(boolean)>
pub fn WebView::request_disallow_intercept_touch_event(
  self : WebView,
  disallow_intercept : Bool,
) -> Unit {
  self
  .as_view_group()
  .request_disallow_intercept_touch_event(disallow_intercept)
}

///|
/// Implement this method to intercept all touch screen motion events.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onInterceptTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] WebView::on_intercept_touch_event(
  self : WebView,
  ev : T,
) -> Bool {
  self.as_view_group().on_intercept_touch_event(ev)
}

///|
/// Look for a descendant to call `View#requestFocus` on.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onRequestFocusInDescendants(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] WebView::on_request_focus_in_descendants(
  self : WebView,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  self
  .as_view_group()
  .on_request_focus_in_descendants(direction, previously_focused_rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#restoreDefaultFocus()>
pub fn WebView::restore_default_focus(self : WebView) -> Bool {
  self.as_view_group().restore_default_focus()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchStartTemporaryDetach()>
pub fn WebView::dispatch_start_temporary_detach(self : WebView) -> Unit {
  self.as_view_group().dispatch_start_temporary_detach()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchFinishTemporaryDetach()>
pub fn WebView::dispatch_finish_temporary_detach(self : WebView) -> Unit {
  self.as_view_group().dispatch_finish_temporary_detach()
}

///|
/// Dispatch creation of `ViewStructure` down the hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] WebView::dispatch_provide_structure(
  self : WebView,
  structure : T,
) -> Unit {
  self.as_view_group().dispatch_provide_structure(structure)
}

///|
/// This implementation adds in all child views of the view group, in addition to calling the default `View` implementation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] WebView::dispatch_provide_autofill_structure(
  self : WebView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view_group().dispatch_provide_autofill_structure(structure, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#notifySubtreeAccessibilityStateChanged(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] WebView::notify_subtree_accessibility_state_changed(
  self : WebView,
  child : T0,
  source : T1,
  change_type : Int32,
) -> Unit {
  self
  .as_view_group()
  .notify_subtree_accessibility_state_changed(child, source, change_type)
}

///|
/// Subclasses should always call super.onNestedPrePerformAccessibilityAction
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedPrePerformAccessibilityAction(android.view.View,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidOs.IsBundle] WebView::on_nested_pre_perform_accessibility_action(
  self : WebView,
  target : T0,
  action : Int32,
  args_ : T2,
) -> Bool {
  self
  .as_view_group()
  .on_nested_pre_perform_accessibility_action(target, action, args_)
}

///|
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSaveInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] WebView::dispatch_save_instance_state(
  self : WebView,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_save_instance_state(container)
}

///|
/// Perform dispatching of a `#saveHierarchyState(android.util.SparseArray)` freeze()} to only this view, not to its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchFreezeSelfOnly(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] WebView::dispatch_freeze_self_only(
  self : WebView,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_freeze_self_only(container)
}

///|
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchRestoreInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] WebView::dispatch_restore_instance_state(
  self : WebView,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_restore_instance_state(container)
}

///|
/// Perform dispatching of a `#restoreHierarchyState(android.util.SparseArray)` to only this view, not to its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchThawSelfOnly(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] WebView::dispatch_thaw_self_only(
  self : WebView,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_thaw_self_only(container)
}

///|
/// Enables or disables the drawing cache for each child of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawingCacheEnabled(boolean)>
pub fn WebView::set_children_drawing_cache_enabled(
  self : WebView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawing_cache_enabled(enabled)
}

///|
/// Returns the ViewGroupOverlay for this view group, creating it if it does not yet exist.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getOverlay()>
pub fn WebView::overlay(self : WebView) -> @AndroidView.ViewGroupOverlay? {
  self.as_view_group().overlay()
}

///|
/// Converts drawing order position to container position.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildDrawingOrder(int,%20int)>
pub fn WebView::get_child_drawing_order(
  self : WebView,
  child_count : Int32,
  drawing_position : Int32,
) -> Int32 {
  self.as_view_group().get_child_drawing_order(child_count, drawing_position)
}

///|
/// Converts drawing order position to container position.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildDrawingOrder(int)>
pub fn WebView::get_child_drawing_order_ret_int(
  self : WebView,
  drawing_position : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view_group().get_child_drawing_order_ret_int(drawing_position)
}

///|
/// Draw one child of this View Group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#drawChild(android.graphics.Canvas,%20android.view.View,%20long)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T1 : @AndroidView.IsView] WebView::draw_child(
  self : WebView,
  canvas : T0,
  child : T1,
  drawing_time : Int64,
) -> Bool {
  self.as_view_group().draw_child(canvas, child, drawing_time)
}

///|
/// Returns whether this group's children are clipped to their bounds before drawing.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getClipChildren()>
pub fn WebView::clip_children(self : WebView) -> Bool {
  self.as_view_group().clip_children()
}

///|
/// By default, children are clipped to their bounds before drawing.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setClipChildren(boolean)>
pub fn WebView::set_clip_children(self : WebView, clip_children : Bool) -> Unit {
  self.as_view_group().set_clip_children(clip_children)
}

///|
/// Sets whether this ViewGroup will clip its children to its padding and resize (but not clip) any EdgeEffect to the padded region, if padding is present.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setClipToPadding(boolean)>
pub fn WebView::set_clip_to_padding(
  self : WebView,
  clip_to_padding : Bool,
) -> Unit {
  self.as_view_group().set_clip_to_padding(clip_to_padding)
}

///|
/// Returns whether this ViewGroup will clip its children to its padding, and resize (but not clip) any EdgeEffect to the padded region, if padding is present.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getClipToPadding()>
pub fn WebView::clip_to_padding(self : WebView) -> Bool {
  self.as_view_group().clip_to_padding()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetSelected(boolean)>
pub fn WebView::dispatch_set_selected(self : WebView, selected : Bool) -> Unit {
  self.as_view_group().dispatch_set_selected(selected)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetActivated(boolean)>
pub fn WebView::dispatch_set_activated(
  self : WebView,
  activated : Bool,
) -> Unit {
  self.as_view_group().dispatch_set_activated(activated)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetPressed(boolean)>
pub fn WebView::dispatch_set_pressed(self : WebView, pressed : Bool) -> Unit {
  self.as_view_group().dispatch_set_pressed(pressed)
}

///|
/// Dispatches drawable hotspot changes to child views that meet at least one of the following criteria: Returns `false` from both `View#isClickable()` and `View#isLongClickable()` Requests
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDrawableHotspotChanged(float,%20float)>
pub fn WebView::dispatch_drawable_hotspot_changed(
  self : WebView,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view_group().dispatch_drawable_hotspot_changed(x, y)
}

///|
/// When this property is set to true, this ViewGroup supports static transformations on children; this causes `#getChildStaticTransformation(View, android.view.animation.Transformation)`
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setStaticTransformationsEnabled(boolean)>
pub fn WebView::set_static_transformations_enabled(
  self : WebView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_static_transformations_enabled(enabled)
}

///|
/// Sets t to be the static transformation of the child, if set, returning a boolean to indicate whether a static transform was set.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildStaticTransformation(android.view.View,%20android.view.animation.Transformation)>
pub fn[T : @AndroidView.IsView] WebView::get_child_static_transformation(
  self : WebView,
  child : T,
  t : @JniRuntime.JObject,
) -> Bool {
  self.as_view_group().get_child_static_transformation(child, t)
}

///|
/// Adds a child view. If no layout parameters are already set on the child, the default parameters for this ViewGroup are set on the child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View)>
pub fn[T : @AndroidView.IsView] WebView::add_view(
  self : WebView,
  child : T,
) -> Unit {
  self.as_view_group().add_view(child)
}

///|
/// Adds a child view. If no layout parameters are already set on the child, the default parameters for this ViewGroup are set on the child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] WebView::add_view_int(
  self : WebView,
  child : T,
  index : Int32,
) -> Unit {
  self.as_view_group().add_view_int(child, index)
}

///|
/// Adds a child view with this ViewGroup's default layout parameters and the specified width and height.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] WebView::add_view_int_int(
  self : WebView,
  child : T,
  width : Int32,
  height : Int32,
) -> Unit {
  self.as_view_group().add_view_int_int(child, width, height)
}

///|
/// Adds a child view with the specified layout parameters.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] WebView::add_view_layout_params(
  self : WebView,
  child : T0,
  params : T1,
) -> Unit {
  self.as_view_group().add_view_layout_params(child, params)
}

///|
/// Adds a child view with the specified layout parameters.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] WebView::add_view_int_layout_params(
  self : WebView,
  child : T0,
  index : Int32,
  params : T2,
) -> Unit {
  self.as_view_group().add_view_int_layout_params(child, index, params)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#updateViewLayout(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] WebView::update_view_layout(
  self : WebView,
  view : T0,
  params : T1,
) -> Unit {
  self.as_view_group().update_view_layout(view, params)
}

///|
/// Register a callback to be invoked when a child is added to or removed from this view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setOnHierarchyChangeListener(android.view.ViewGroup.OnHierarchyChangeListener)>
pub fn[T : @AndroidView.IsViewGroup_OnHierarchyChangeListener] WebView::set_on_hierarchy_change_listener(
  self : WebView,
  listener : T,
) -> Unit {
  self.as_view_group().set_on_hierarchy_change_listener(listener)
}

///|
/// Called when a new child is added to this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onViewAdded(android.view.View)>
pub fn[T : @AndroidView.IsView] WebView::on_view_added(
  self : WebView,
  child : T,
) -> Unit {
  self.as_view_group().on_view_added(child)
}

///|
/// Called when a child view is removed from this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onViewRemoved(android.view.View)>
pub fn[T : @AndroidView.IsView] WebView::on_view_removed(
  self : WebView,
  child : T,
) -> Unit {
  self.as_view_group().on_view_removed(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onDetachedFromWindow()>
pub fn WebView::on_detached_from_window(self : WebView) -> Unit {
  self.as_view_group().on_detached_from_window()
}

///|
/// Adds a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addViewInLayout(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] WebView::add_view_in_layout(
  self : WebView,
  child : T0,
  index : Int32,
  params : T2,
) -> Bool {
  self.as_view_group().add_view_in_layout(child, index, params)
}

///|
/// Adds a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addViewInLayout(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams,%20boolean)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] WebView::add_view_in_layout_bool(
  self : WebView,
  child : T0,
  index : Int32,
  params : T2,
  prevent_request_layout : Bool,
) -> Bool {
  self
  .as_view_group()
  .add_view_in_layout_bool(child, index, params, prevent_request_layout)
}

///|
/// Prevents the specified child to be laid out during the next layout pass.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#cleanupLayoutState(android.view.View)>
pub fn[T : @AndroidView.IsView] WebView::cleanup_layout_state(
  self : WebView,
  child : T,
) -> Unit {
  self.as_view_group().cleanup_layout_state(child)
}

///|
/// Subclasses should override this method to set layout animation parameters on the supplied child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#attachLayoutAnimationParameters(android.view.View,%20android.view.ViewGroup.LayoutParams,%20int,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] WebView::attach_layout_animation_parameters(
  self : WebView,
  child : T0,
  params : T1,
  index : Int32,
  count : Int32,
) -> Unit {
  self
  .as_view_group()
  .attach_layout_animation_parameters(child, params, index, count)
}

///|
/// Note: do not invoke this method from `#draw(android.graphics.Canvas)`, `#onDraw(android.graphics.Canvas)`, `#dispatchDraw(android.graphics.Canvas)` or any related method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeView(android.view.View)>
pub fn[T : @AndroidView.IsView] WebView::remove_view(
  self : WebView,
  view : T,
) -> Unit {
  self.as_view_group().remove_view(view)
}

///|
/// Removes a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewInLayout(android.view.View)>
pub fn[T : @AndroidView.IsView] WebView::remove_view_in_layout(
  self : WebView,
  view : T,
) -> Unit {
  self.as_view_group().remove_view_in_layout(view)
}

///|
/// Removes a range of views during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewsInLayout(int,%20int)>
pub fn WebView::remove_views_in_layout(
  self : WebView,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().remove_views_in_layout(start, count)
}

///|
/// Removes the view at the specified position in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewAt(int)>
pub fn WebView::remove_view_at(self : WebView, index : Int32) -> Unit {
  self.as_view_group().remove_view_at(index)
}

///|
/// Removes the specified range of views from the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViews(int,%20int)>
pub fn WebView::remove_views(
  self : WebView,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().remove_views(start, count)
}

///|
/// Call this method to remove all child views from the ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeAllViews()>
pub fn WebView::remove_all_views(self : WebView) -> Unit {
  self.as_view_group().remove_all_views()
}

///|
/// Called by a ViewGroup subclass to remove child views from itself, when it must first know its size on screen before it can calculate how many child views it will render.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeAllViewsInLayout()>
pub fn WebView::remove_all_views_in_layout(self : WebView) -> Unit {
  self.as_view_group().remove_all_views_in_layout()
}

///|
/// Finishes the removal of a detached view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeDetachedView(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] WebView::remove_detached_view(
  self : WebView,
  child : T,
  animate : Bool,
) -> Unit {
  self.as_view_group().remove_detached_view(child, animate)
}

///|
/// Attaches a view to this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#attachViewToParent(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] WebView::attach_view_to_parent(
  self : WebView,
  child : T0,
  index : Int32,
  params : T2,
) -> Unit {
  self.as_view_group().attach_view_to_parent(child, index, params)
}

///|
/// Detaches a view from its parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewFromParent(android.view.View)>
pub fn[T : @AndroidView.IsView] WebView::detach_view_from_parent(
  self : WebView,
  child : T,
) -> Unit {
  self.as_view_group().detach_view_from_parent(child)
}

///|
/// Detaches a view from its parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewFromParent(int)>
pub fn WebView::detach_view_from_parent_int(
  self : WebView,
  index : Int32,
) -> Unit {
  self.as_view_group().detach_view_from_parent_int(index)
}

///|
/// Detaches a range of views from their parents.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewsFromParent(int,%20int)>
pub fn WebView::detach_views_from_parent(
  self : WebView,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().detach_views_from_parent(start, count)
}

///|
/// Detaches all views from the parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachAllViewsFromParent()>
pub fn WebView::detach_all_views_from_parent(self : WebView) -> Unit {
  self.as_view_group().detach_all_views_from_parent()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onDescendantInvalidated(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] WebView::on_descendant_invalidated(
  self : WebView,
  child : T0,
  target : T1,
) -> Unit {
  self.as_view_group().on_descendant_invalidated(child, target)
}

///|
/// Don't call or override this method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#invalidateChild(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] WebView::invalidate_child(
  self : WebView,
  child : T0,
  dirty : T1,
) -> Unit {
  self.as_view_group().invalidate_child(child, dirty)
}

///|
/// Don't call or override this method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#invalidateChildInParent(int[],%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] WebView::invalidate_child_in_parent(
  self : WebView,
  location : @JniRuntime.JIntArray,
  dirty : T,
) -> @AndroidView.ViewParent? {
  self.as_view_group().invalidate_child_in_parent(location, dirty)
}

///|
/// Offset a rectangle that is in a descendant's coordinate space into our coordinate space.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#offsetDescendantRectToMyCoords(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] WebView::offset_descendant_rect_to_my_coords(
  self : WebView,
  descendant : T0,
  rect : T1,
) -> Unit {
  self.as_view_group().offset_descendant_rect_to_my_coords(descendant, rect)
}

///|
/// Offset a rectangle that is in our coordinate space into an ancestor's coordinate space.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#offsetRectIntoDescendantCoords(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] WebView::offset_rect_into_descendant_coords(
  self : WebView,
  descendant : T0,
  rect : T1,
) -> Unit {
  self.as_view_group().offset_rect_into_descendant_coords(descendant, rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildVisibleRect(android.view.View,%20android.graphics.Rect,%20android.graphics.Point)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidGraphics.IsRect,
  T2 : @AndroidGraphics.IsPoint,
] WebView::get_child_visible_rect(
  self : WebView,
  child : T0,
  r : T1,
  offset : T2,
) -> Bool {
  self.as_view_group().get_child_visible_rect(child, r, offset)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#layout(int,%20int,%20int,%20int)>
pub fn WebView::layout(
  self : WebView,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  self.as_view_group().layout(l, t, r, b)
}

///|
/// Indicates whether the view group has the ability to animate its children after the first layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#canAnimate()>
pub fn WebView::can_animate(self : WebView) -> Bool {
  self.as_view_group().can_animate()
}

///|
/// Runs the layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startLayoutAnimation()>
pub fn WebView::start_layout_animation(self : WebView) -> Unit {
  self.as_view_group().start_layout_animation()
}

///|
/// Schedules the layout animation to be played after the next layout pass of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#scheduleLayoutAnimation()>
pub fn WebView::schedule_layout_animation(self : WebView) -> Unit {
  self.as_view_group().schedule_layout_animation()
}

///|
/// Sets the layout animation controller used to animate the group's children after the first layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setLayoutAnimation(android.view.animation.LayoutAnimationController)>
pub fn WebView::set_layout_animation(
  self : WebView,
  controller : @JniRuntime.JObject,
) -> Unit {
  self.as_view_group().set_layout_animation(controller)
}

///|
/// Returns the layout animation controller used to animate the group's children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getLayoutAnimation()>
pub fn WebView::layout_animation(self : WebView) -> @JniRuntime.JObject? {
  self.as_view_group().layout_animation()
}

///|
/// Indicates whether the children's drawing cache is used during a layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isAnimationCacheEnabled()>
pub fn WebView::is_animation_cache_enabled(self : WebView) -> Bool {
  self.as_view_group().is_animation_cache_enabled()
}

///|
/// Enables or disables the children's drawing cache during a layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAnimationCacheEnabled(boolean)>
pub fn WebView::set_animation_cache_enabled(
  self : WebView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_animation_cache_enabled(enabled)
}

///|
/// Indicates whether this ViewGroup will always try to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isAlwaysDrawnWithCacheEnabled()>
pub fn WebView::is_always_drawn_with_cache_enabled(self : WebView) -> Bool {
  self.as_view_group().is_always_drawn_with_cache_enabled()
}

///|
/// Indicates whether this ViewGroup will always try to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAlwaysDrawnWithCacheEnabled(boolean)>
pub fn WebView::set_always_drawn_with_cache_enabled(
  self : WebView,
  always : Bool,
) -> Unit {
  self.as_view_group().set_always_drawn_with_cache_enabled(always)
}

///|
/// Indicates whether the ViewGroup is currently drawing its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isChildrenDrawnWithCacheEnabled()>
pub fn WebView::is_children_drawn_with_cache_enabled(self : WebView) -> Bool {
  self.as_view_group().is_children_drawn_with_cache_enabled()
}

///|
/// Tells the ViewGroup to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawnWithCacheEnabled(boolean)>
pub fn WebView::set_children_drawn_with_cache_enabled(
  self : WebView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawn_with_cache_enabled(enabled)
}

///|
/// Indicates whether the ViewGroup is drawing its children in the order defined by `#getChildDrawingOrder(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isChildrenDrawingOrderEnabled()>
pub fn WebView::is_children_drawing_order_enabled(self : WebView) -> Bool {
  self.as_view_group().is_children_drawing_order_enabled()
}

///|
/// Tells the ViewGroup whether to draw its children in the order defined by the method `#getChildDrawingOrder(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawingOrderEnabled(boolean)>
pub fn WebView::set_children_drawing_order_enabled(
  self : WebView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawing_order_enabled(enabled)
}

///|
/// Returns an integer indicating what types of drawing caches are kept in memory.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getPersistentDrawingCache()>
pub fn WebView::persistent_drawing_cache(self : WebView) -> Int32 {
  self.as_view_group().persistent_drawing_cache()
}

///|
/// Indicates what types of drawing caches should be kept in memory after they have been created.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setPersistentDrawingCache(int)>
pub fn WebView::set_persistent_drawing_cache(
  self : WebView,
  drawing_cache_to_keep : Int32,
) -> Unit {
  self.as_view_group().set_persistent_drawing_cache(drawing_cache_to_keep)
}

///|
/// Returns the basis of alignment during layout operations on this ViewGroup: either `#LAYOUT_MODE_CLIP_BOUNDS` or `#LAYOUT_MODE_OPTICAL_BOUNDS`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getLayoutMode()>
pub fn WebView::layout_mode(self : WebView) -> Int32 {
  self.as_view_group().layout_mode()
}

///|
/// Sets the basis of alignment during the layout of this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setLayoutMode(int)>
pub fn WebView::set_layout_mode(self : WebView, layout_mode : Int32) -> Unit {
  self.as_view_group().set_layout_mode(layout_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#debug(int)>
pub fn WebView::debug(self : WebView, depth : Int32) -> Unit {
  self.as_view_group().debug(depth)
}

///|
/// Returns the position in the group of the specified child view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#indexOfChild(android.view.View)>
pub fn[T : @AndroidView.IsView] WebView::index_of_child(
  self : WebView,
  child : T,
) -> Int32 {
  self.as_view_group().index_of_child(child)
}

///|
/// Returns the number of children in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildCount()>
pub fn WebView::child_count(self : WebView) -> Int32 {
  self.as_view_group().child_count()
}

///|
/// Returns the view at the specified position in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildAt(int)>
pub fn WebView::get_child_at(
  self : WebView,
  index : Int32,
) -> @AndroidView.View? {
  self.as_view_group().get_child_at(index)
}

///|
/// Ask all of the children of this view to measure themselves, taking into account both the MeasureSpec requirements for this view and its padding.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChildren(int,%20int)>
pub fn WebView::measure_children(
  self : WebView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view_group().measure_children(width_measure_spec, height_measure_spec)
}

///|
/// Ask one of the children of this view to measure itself, taking into account both the MeasureSpec requirements for this view and its padding.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChild(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] WebView::measure_child(
  self : WebView,
  child : T,
  parent_width_measure_spec : Int32,
  parent_height_measure_spec : Int32,
) -> Unit {
  self
  .as_view_group()
  .measure_child(child, parent_width_measure_spec, parent_height_measure_spec)
}

///|
/// Ask one of the children of this view to measure itself, taking into account both the MeasureSpec requirements for this view and its padding and margins.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChildWithMargins(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] WebView::measure_child_with_margins(
  self : WebView,
  child : T,
  parent_width_measure_spec : Int32,
  width_used : Int32,
  parent_height_measure_spec : Int32,
  height_used : Int32,
) -> Unit {
  self
  .as_view_group()
  .measure_child_with_margins(
    child, parent_width_measure_spec, width_used, parent_height_measure_spec, height_used,
  )
}

///|
/// Removes any pending animations for views that have been removed.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearDisappearingChildren()>
pub fn WebView::clear_disappearing_children(self : WebView) -> Unit {
  self.as_view_group().clear_disappearing_children()
}

///|
/// This method tells the ViewGroup that the given View object, which should have this ViewGroup as its parent, should be kept around (re-displayed when the ViewGroup draws its children)
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startViewTransition(android.view.View)>
pub fn[T : @AndroidView.IsView] WebView::start_view_transition(
  self : WebView,
  view : T,
) -> Unit {
  self.as_view_group().start_view_transition(view)
}

///|
/// This method should always be called following an earlier call to `#startViewTransition(View)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#endViewTransition(android.view.View)>
pub fn[T : @AndroidView.IsView] WebView::end_view_transition(
  self : WebView,
  view : T,
) -> Unit {
  self.as_view_group().end_view_transition(view)
}

///|
/// Tells this ViewGroup to suppress all layout() calls until layout suppression is disabled with a later call to suppressLayout(false).
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#suppressLayout(boolean)>
pub fn WebView::suppress_layout(
  self : WebView,
  suppress : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().suppress_layout(suppress)
}

///|
/// Returns whether layout calls on this container are currently being suppressed, due to an earlier call to `#suppressLayout(boolean)`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isLayoutSuppressed()>
pub fn WebView::is_layout_suppressed(
  self : WebView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view_group().is_layout_suppressed()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#gatherTransparentRegion(android.graphics.Region)>
pub fn[T : @AndroidGraphics.IsRegion] WebView::gather_transparent_region(
  self : WebView,
  region : T,
) -> Bool {
  self.as_view_group().gather_transparent_region(region)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestTransparentRegion(android.view.View)>
pub fn[T : @AndroidView.IsView] WebView::request_transparent_region(
  self : WebView,
  child : T,
) -> Unit {
  self.as_view_group().request_transparent_region(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] WebView::dispatch_apply_window_insets(
  self : WebView,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view_group().dispatch_apply_window_insets(insets)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setWindowInsetsAnimationCallback(android.view.WindowInsetsAnimation.Callback)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation_Callback] WebView::set_window_insets_animation_callback(
  self : WebView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().set_window_insets_animation_callback(callback)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationPrepare(android.view.WindowInsetsAnimation)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation] WebView::dispatch_window_insets_animation_prepare(
  self : WebView,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().dispatch_window_insets_animation_prepare(animation)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationStart(android.view.WindowInsetsAnimation,%20android.view.WindowInsetsAnimation.Bounds)>
pub fn[
  T0 : @AndroidView.IsWindowInsetsAnimation,
  T1 : @AndroidView.IsWindowInsetsAnimation_Bounds,
] WebView::dispatch_window_insets_animation_start(
  self : WebView,
  animation : T0,
  bounds : T1,
) -> @AndroidView.WindowInsetsAnimation_Bounds raise @JniRuntime.JniError {
  self.as_view_group().dispatch_window_insets_animation_start(animation, bounds)
}

///|
/// signature: (Landroid/view/WindowInsets;Ljava/util/List<Landroid/view/WindowInsetsAnimation;>;)Landroid/view/WindowInsets;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationProgress(android.view.WindowInsets,%20java.util.List)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @JavaUtil.IsList] WebView::dispatch_window_insets_animation_progress(
  self : WebView,
  insets : T0,
  running_animations : T1,
) -> @AndroidView.WindowInsets raise @JniRuntime.JniError {
  self
  .as_view_group()
  .dispatch_window_insets_animation_progress(insets, running_animations)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationEnd(android.view.WindowInsetsAnimation)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation] WebView::dispatch_window_insets_animation_end(
  self : WebView,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().dispatch_window_insets_animation_end(animation)
}

///|
/// Handle the scroll capture search request by checking this view if applicable, then to each child view.
/// signature: (Landroid/graphics/Rect;Landroid/graphics/Point;Ljava/util/function/Consumer<Landroid/view/ScrollCaptureTarget;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchScrollCaptureSearch(android.graphics.Rect,%20android.graphics.Point,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidGraphics.IsRect,
  T1 : @AndroidGraphics.IsPoint,
  T2 : @JavaUtilFunction.IsConsumer,
] WebView::dispatch_scroll_capture_search(
  self : WebView,
  local_visible_rect : T0,
  window_offset : T1,
  targets : T2,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view_group()
  .dispatch_scroll_capture_search(local_visible_rect, window_offset, targets)
}

///|
/// Returns the animation listener to which layout animation events are sent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getLayoutAnimationListener()>
pub fn WebView::layout_animation_listener(
  self : WebView,
) -> @JniRuntime.JObject? {
  self.as_view_group().layout_animation_listener()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#drawableStateChanged()>
pub fn WebView::drawable_state_changed(self : WebView) -> Unit {
  self.as_view_group().drawable_state_changed()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#jumpDrawablesToCurrentState()>
pub fn WebView::jump_drawables_to_current_state(self : WebView) -> Unit {
  self.as_view_group().jump_drawables_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onCreateDrawableState(int)>
pub fn WebView::on_create_drawable_state(
  self : WebView,
  extra_space : Int32,
) -> @JniRuntime.JIntArray? {
  self.as_view_group().on_create_drawable_state(extra_space)
}

///|
/// Sets whether this ViewGroup's drawable states also include its children's drawable states.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAddStatesFromChildren(boolean)>
pub fn WebView::set_add_states_from_children(
  self : WebView,
  adds_states : Bool,
) -> Unit {
  self.as_view_group().set_add_states_from_children(adds_states)
}

///|
/// Returns whether this ViewGroup's drawable states also include its children's drawable states.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addStatesFromChildren()>
pub fn WebView::add_states_from_children(self : WebView) -> Bool {
  self.as_view_group().add_states_from_children()
}

///|
/// If `#addStatesFromChildren` is true, refreshes this group's drawable state (to include the states from its children).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#childDrawableStateChanged(android.view.View)>
pub fn[T : @AndroidView.IsView] WebView::child_drawable_state_changed(
  self : WebView,
  child : T,
) -> Unit {
  self.as_view_group().child_drawable_state_changed(child)
}

///|
/// Specifies the animation listener to which layout animation events must be sent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setLayoutAnimationListener(android.view.animation.Animation.AnimationListener)>
pub fn WebView::set_layout_animation_listener(
  self : WebView,
  animation_listener : @JniRuntime.JObject,
) -> Unit {
  self.as_view_group().set_layout_animation_listener(animation_listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onStartNestedScroll(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] WebView::on_start_nested_scroll(
  self : WebView,
  child : T0,
  target : T1,
  nested_scroll_axes : Int32,
) -> Bool {
  self.as_view_group().on_start_nested_scroll(child, target, nested_scroll_axes)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedScrollAccepted(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] WebView::on_nested_scroll_accepted(
  self : WebView,
  child : T0,
  target : T1,
  axes : Int32,
) -> Unit {
  self.as_view_group().on_nested_scroll_accepted(child, target, axes)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onStopNestedScroll(android.view.View)>
pub fn[T : @AndroidView.IsView] WebView::on_stop_nested_scroll(
  self : WebView,
  child : T,
) -> Unit {
  self.as_view_group().on_stop_nested_scroll(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedScroll(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] WebView::on_nested_scroll(
  self : WebView,
  target : T,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
) -> Unit {
  self
  .as_view_group()
  .on_nested_scroll(
    target, dx_consumed, dy_consumed, dx_unconsumed, dy_unconsumed,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedPreScroll(android.view.View,%20int,%20int,%20int[])>
pub fn[T : @AndroidView.IsView] WebView::on_nested_pre_scroll(
  self : WebView,
  target : T,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view_group().on_nested_pre_scroll(target, dx, dy, consumed)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedFling(android.view.View,%20float,%20float,%20boolean)>
pub fn[T : @AndroidView.IsView] WebView::on_nested_fling(
  self : WebView,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  self.as_view_group().on_nested_fling(target, velocity_x, velocity_y, consumed)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedPreFling(android.view.View,%20float,%20float)>
pub fn[T : @AndroidView.IsView] WebView::on_nested_pre_fling(
  self : WebView,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  self.as_view_group().on_nested_pre_fling(target, velocity_x, velocity_y)
}

///|
/// Return the current axes of nested scrolling for this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getNestedScrollAxes()>
pub fn WebView::nested_scroll_axes(self : WebView) -> Int32 {
  self.as_view_group().nested_scroll_axes()
}

///|
/// Walk up the View hierarchy to find the nearest `OnBackInvokedDispatcher`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findOnBackInvokedDispatcherForChild(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] WebView::find_on_back_invoked_dispatcher_for_child(
  self : WebView,
  child : T0,
  requester : T1,
) -> @AndroidWindow.OnBackInvokedDispatcher? raise @JniRuntime.JniError {
  self
  .as_view_group()
  .find_on_back_invoked_dispatcher_for_child(child, requester)
}

///|
/// Called when something has changed which has invalidated the layout of a child of this view parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#requestLayout()>
pub fn WebView::request_layout(self : WebView) -> Unit {
  self.as_view_parent().request_layout()
}

///|
/// Indicates whether layout was requested on this view parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isLayoutRequested()>
pub fn WebView::is_layout_requested(self : WebView) -> Bool {
  self.as_view_parent().is_layout_requested()
}

///|
/// Returns the parent if it exists, or null.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getParent()>
pub fn WebView::parent(self : WebView) -> @AndroidView.ViewParent? {
  self.as_view_parent().parent()
}

///|
/// Find the nearest keyboard navigation cluster in the specified direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#keyboardNavigationClusterSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] WebView::keyboard_navigation_cluster_search(
  self : WebView,
  current_cluster : T,
  direction : Int32,
) -> @AndroidView.View? {
  self
  .as_view_parent()
  .keyboard_navigation_cluster_search(current_cluster, direction)
}

///|
/// Have the parent populate the specified context menu if it has anything to add (and then recurse on its parent).
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#createContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] WebView::create_context_menu(
  self : WebView,
  menu : T,
) -> Unit {
  self.as_view_parent().create_context_menu(menu)
}

///|
/// Ask that a new dispatch of `View#fitSystemWindows(Rect)` View.fitSystemWindows(Rect)} be performed.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#requestFitSystemWindows()>
pub fn WebView::request_fit_system_windows(self : WebView) -> Unit {
  self.as_view_parent().request_fit_system_windows()
}

///|
/// Gets the parent of a given View for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getParentForAccessibility()>
pub fn WebView::parent_for_accessibility(
  self : WebView,
) -> @AndroidView.ViewParent? {
  self.as_view_parent().parent_for_accessibility()
}

///|
/// Tells if this view parent can resolve the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveLayoutDirection()>
pub fn WebView::can_resolve_layout_direction(self : WebView) -> Bool {
  self.as_view_parent().can_resolve_layout_direction()
}

///|
/// Tells if this view parent layout direction is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isLayoutDirectionResolved()>
pub fn WebView::is_layout_direction_resolved(self : WebView) -> Bool {
  self.as_view_parent().is_layout_direction_resolved()
}

///|
/// Return this view parent layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getLayoutDirection()>
pub fn WebView::layout_direction(self : WebView) -> Int32 {
  self.as_view_parent().layout_direction()
}

///|
/// Tells if this view parent can resolve the text direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveTextDirection()>
pub fn WebView::can_resolve_text_direction(self : WebView) -> Bool {
  self.as_view_parent().can_resolve_text_direction()
}

///|
/// Tells if this view parent text direction is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isTextDirectionResolved()>
pub fn WebView::is_text_direction_resolved(self : WebView) -> Bool {
  self.as_view_parent().is_text_direction_resolved()
}

///|
/// Return this view parent text direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getTextDirection()>
pub fn WebView::text_direction(self : WebView) -> Int32 {
  self.as_view_parent().text_direction()
}

///|
/// Tells if this view parent can resolve the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveTextAlignment()>
pub fn WebView::can_resolve_text_alignment(self : WebView) -> Bool {
  self.as_view_parent().can_resolve_text_alignment()
}

///|
/// Tells if this view parent text alignment is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isTextAlignmentResolved()>
pub fn WebView::is_text_alignment_resolved(self : WebView) -> Bool {
  self.as_view_parent().is_text_alignment_resolved()
}

///|
/// Return this view parent text alignment.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getTextAlignment()>
pub fn WebView::text_alignment(self : WebView) -> Int32 {
  self.as_view_parent().text_alignment()
}

///|
/// Returns the ordered list of resource ID that are considered when resolving attribute values for this `View`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeResolutionStack(int)>
pub fn WebView::get_attribute_resolution_stack(
  self : WebView,
  attribute : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_view().get_attribute_resolution_stack(attribute)
}

///|
/// Returns the mapping of attribute resource ID to source resource ID where the attribute value was set.
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeSourceResourceMap()>
pub fn WebView::attribute_source_resource_map(
  self : WebView,
) -> @JavaUtil.Map[@JavaLang.Integer, @JavaLang.Integer] raise @JniRuntime.JniError {
  self.as_view().attribute_source_resource_map()
}

///|
/// Returns the resource ID for the style specified using `style="..."` in the `AttributeSet`'s backing XML element or `Resources#ID_NULL` otherwise if not specified or otherwise not applicable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getExplicitStyle()>
pub fn WebView::explicit_style(
  self : WebView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().explicit_style()
}

///|
/// Returns `true` when the View is attached and the system developer setting to show the layout bounds is enabled or `false` otherwise.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isShowingLayoutBounds()>
pub fn WebView::is_showing_layout_bounds(
  self : WebView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_showing_layout_bounds()
}

///|
/// Stores debugging information about attributes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#saveAttributeDataForStyleable(android.content.Context,%20int[],%20android.util.AttributeSet,%20android.content.res.TypedArray,%20int,%20int)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsTypedArray,
] WebView::save_attribute_data_for_styleable(
  self : WebView,
  context : T0,
  styleable : @JniRuntime.JIntArray,
  attrs : T2?,
  t : T3,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .save_attribute_data_for_styleable(
    context, styleable, attrs, t, def_style_attr, def_style_res,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#toString()>
pub fn WebView::to_string_(self : WebView) -> String? {
  self.as_view().to_string_()
}

///|
/// Returns the size of the vertical faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalFadingEdgeLength()>
pub fn WebView::vertical_fading_edge_length(self : WebView) -> Int32 {
  self.as_view().vertical_fading_edge_length()
}

///|
/// Set the size of the faded edge used to indicate that more content in this view is available.
/// Docs: <https://developer.android.com/reference/android/view/View#setFadingEdgeLength(int)>
pub fn WebView::set_fading_edge_length(self : WebView, length : Int32) -> Unit {
  self.as_view().set_fading_edge_length(length)
}

///|
/// Clears the request and callback previously set through `View#setPendingCredentialRequest`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearPendingCredentialRequest()>
pub fn WebView::clear_pending_credential_request(
  self : WebView,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_pending_credential_request()
}

///|
/// Sets a `CredentialManager` request to retrieve credentials, when the user focuses on this given view.
/// signature: (Landroid/credentials/GetCredentialRequest;Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPendingCredentialRequest(android.credentials.GetCredentialRequest,%20android.os.OutcomeReceiver)>
pub fn[
  T0 : @AndroidCredentials.IsGetCredentialRequest,
  T1 : @AndroidOs.IsOutcomeReceiver,
] WebView::set_pending_credential_request(
  self : WebView,
  request : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_pending_credential_request(request, callback)
}

///|
/// Returns the size of the horizontal faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalFadingEdgeLength()>
pub fn WebView::horizontal_fading_edge_length(self : WebView) -> Int32 {
  self.as_view().horizontal_fading_edge_length()
}

///|
/// Returns the width of the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarWidth()>
pub fn WebView::vertical_scrollbar_width(self : WebView) -> Int32 {
  self.as_view().vertical_scrollbar_width()
}

///|
/// Returns the height of the horizontal scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarHeight()>
pub fn WebView::horizontal_scrollbar_height(self : WebView) -> Int32 {
  self.as_view().horizontal_scrollbar_height()
}

///|
/// Defines the vertical scrollbar thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] WebView::set_vertical_scrollbar_thumb_drawable(
  self : WebView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the vertical scrollbar track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] WebView::set_vertical_scrollbar_track_drawable(
  self : WebView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_track_drawable(drawable)
}

///|
/// Defines the horizontal thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] WebView::set_horizontal_scrollbar_thumb_drawable(
  self : WebView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the horizontal track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] WebView::set_horizontal_scrollbar_track_drawable(
  self : WebView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_track_drawable(drawable)
}

///|
/// Returns the currently configured Drawable for the thumb of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarThumbDrawable()>
pub fn WebView::vertical_scrollbar_thumb_drawable(
  self : WebView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarTrackDrawable()>
pub fn WebView::vertical_scrollbar_track_drawable(
  self : WebView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_track_drawable()
}

///|
/// Returns the currently configured Drawable for the thumb of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarThumbDrawable()>
pub fn WebView::horizontal_scrollbar_thumb_drawable(
  self : WebView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarTrackDrawable()>
pub fn WebView::horizontal_scrollbar_track_drawable(
  self : WebView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_track_drawable()
}

///|
/// Set the position of the vertical scroll bar.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarPosition(int)>
pub fn WebView::set_vertical_scrollbar_position(
  self : WebView,
  position : Int32,
) -> Unit {
  self.as_view().set_vertical_scrollbar_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarPosition()>
pub fn WebView::vertical_scrollbar_position(self : WebView) -> Int32 {
  self.as_view().vertical_scrollbar_position()
}

///|
/// Sets the state of all scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int)>
pub fn WebView::set_scroll_indicators(
  self : WebView,
  indicators : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators(indicators)
}

///|
/// Sets the state of the scroll indicators specified by the mask.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int,%20int)>
pub fn WebView::set_scroll_indicators_int(
  self : WebView,
  indicators : Int32,
  mask : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators_int(indicators, mask)
}

///|
/// Returns a bitmask representing the enabled scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollIndicators()>
pub fn WebView::scroll_indicators(self : WebView) -> Int32 {
  self.as_view().scroll_indicators()
}

///|
/// Register a callback to be invoked when the scroll X or Y positions of this view change.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnScrollChangeListener(android.view.View.OnScrollChangeListener)>
pub fn[T : @AndroidView.IsView_OnScrollChangeListener] WebView::set_on_scroll_change_listener(
  self : WebView,
  l : T,
) -> Unit {
  self.as_view().set_on_scroll_change_listener(l)
}

///|
/// Register a callback to be invoked when focus of this view changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnFocusChangeListener(android.view.View.OnFocusChangeListener)>
pub fn[T : @AndroidView.IsView_OnFocusChangeListener] WebView::set_on_focus_change_listener(
  self : WebView,
  l : T,
) -> Unit {
  self.as_view().set_on_focus_change_listener(l)
}

///|
/// Add a listener that will be called when the bounds of the view change due to layout processing.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] WebView::add_on_layout_change_listener(
  self : WebView,
  listener : T,
) -> Unit {
  self.as_view().add_on_layout_change_listener(listener)
}

///|
/// Remove a listener for layout changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] WebView::remove_on_layout_change_listener(
  self : WebView,
  listener : T,
) -> Unit {
  self.as_view().remove_on_layout_change_listener(listener)
}

///|
/// Add a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] WebView::add_on_attach_state_change_listener(
  self : WebView,
  listener : T,
) -> Unit {
  self.as_view().add_on_attach_state_change_listener(listener)
}

///|
/// Remove a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] WebView::remove_on_attach_state_change_listener(
  self : WebView,
  listener : T,
) -> Unit {
  self.as_view().remove_on_attach_state_change_listener(listener)
}

///|
/// Returns the focus-change callback registered for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOnFocusChangeListener()>
pub fn WebView::on_focus_change_listener(
  self : WebView,
) -> @AndroidView.View_OnFocusChangeListener? {
  self.as_view().on_focus_change_listener()
}

///|
/// Register a callback to be invoked when this view is clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnClickListener(android.view.View.OnClickListener)>
pub fn[T : @AndroidView.IsView_OnClickListener] WebView::set_on_click_listener(
  self : WebView,
  l : T?,
) -> Unit {
  self.as_view().set_on_click_listener(l)
}

///|
/// Return whether this view has an attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnClickListeners()>
pub fn WebView::has_on_click_listeners(self : WebView) -> Bool {
  self.as_view().has_on_click_listeners()
}

///|
/// Register a callback to be invoked when this view is clicked and held.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnLongClickListener(android.view.View.OnLongClickListener)>
pub fn[T : @AndroidView.IsView_OnLongClickListener] WebView::set_on_long_click_listener(
  self : WebView,
  l : T?,
) -> Unit {
  self.as_view().set_on_long_click_listener(l)
}

///|
/// Return whether this view has an attached OnLongClickListener.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnLongClickListeners()>
pub fn WebView::has_on_long_click_listeners(
  self : WebView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().has_on_long_click_listeners()
}

///|
/// Register a callback to be invoked when this view is context clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnContextClickListener(android.view.View.OnContextClickListener)>
pub fn[T : @AndroidView.IsView_OnContextClickListener] WebView::set_on_context_click_listener(
  self : WebView,
  l : T?,
) -> Unit {
  self.as_view().set_on_context_click_listener(l)
}

///|
/// Register a callback to be invoked when the context menu for this view is being built.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCreateContextMenuListener(android.view.View.OnCreateContextMenuListener)>
pub fn[T : @AndroidView.IsView_OnCreateContextMenuListener] WebView::set_on_create_context_menu_listener(
  self : WebView,
  l : T,
) -> Unit {
  self.as_view().set_on_create_context_menu_listener(l)
}

///|
/// Call this view's OnClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performClick()>
pub fn WebView::perform_click(self : WebView) -> Bool {
  self.as_view().perform_click()
}

///|
/// Directly call any attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#callOnClick()>
pub fn WebView::call_on_click(self : WebView) -> Bool {
  self.as_view().call_on_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick(float,%20float)>
pub fn WebView::perform_long_click_float_float(
  self : WebView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_long_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick(float,%20float)>
pub fn WebView::perform_context_click_float_float(
  self : WebView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_context_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick()>
pub fn WebView::perform_context_click(self : WebView) -> Bool {
  self.as_view().perform_context_click()
}

///|
/// Shows the context menu for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#showContextMenu()>
pub fn WebView::show_context_menu(self : WebView) -> Bool {
  self.as_view().show_context_menu()
}

///|
/// Shows the context menu for this view anchored to the specified view-relative coordinate.
/// Docs: <https://developer.android.com/reference/android/view/View#showContextMenu(float,%20float)>
pub fn WebView::show_context_menu_float_float(
  self : WebView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().show_context_menu_float_float(x, y)
}

///|
/// Start an action mode with the default type `ActionMode#TYPE_PRIMARY`.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] WebView::start_action_mode(
  self : WebView,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode(callback)
}

///|
/// Start an action mode with the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] WebView::start_action_mode_int(
  self : WebView,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode_int(callback, type_)
}

///|
/// Register a callback to be invoked when a hardware key is pressed in this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnKeyListener(android.view.View.OnKeyListener)>
pub fn[T : @AndroidView.IsView_OnKeyListener] WebView::set_on_key_listener(
  self : WebView,
  l : T,
) -> Unit {
  self.as_view().set_on_key_listener(l)
}

///|
/// Register a callback to be invoked when a touch event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnTouchListener(android.view.View.OnTouchListener)>
pub fn[T : @AndroidView.IsView_OnTouchListener] WebView::set_on_touch_listener(
  self : WebView,
  l : T,
) -> Unit {
  self.as_view().set_on_touch_listener(l)
}

///|
/// Register a callback to be invoked when a generic motion event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnGenericMotionListener(android.view.View.OnGenericMotionListener)>
pub fn[T : @AndroidView.IsView_OnGenericMotionListener] WebView::set_on_generic_motion_listener(
  self : WebView,
  l : T,
) -> Unit {
  self.as_view().set_on_generic_motion_listener(l)
}

///|
/// Register a callback to be invoked when a hover event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnHoverListener(android.view.View.OnHoverListener)>
pub fn[T : @AndroidView.IsView_OnHoverListener] WebView::set_on_hover_listener(
  self : WebView,
  l : T,
) -> Unit {
  self.as_view().set_on_hover_listener(l)
}

///|
/// Register a drag event listener callback object for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnDragListener(android.view.View.OnDragListener)>
pub fn[T : @AndroidView.IsView_OnDragListener] WebView::set_on_drag_listener(
  self : WebView,
  l : T,
) -> Unit {
  self.as_view().set_on_drag_listener(l)
}

///|
/// Sets this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setRevealOnFocusHint(boolean)>
pub fn WebView::set_reveal_on_focus_hint(
  self : WebView,
  reveal_on_focus : Bool,
) -> Unit {
  self.as_view().set_reveal_on_focus_hint(reveal_on_focus)
}

///|
/// Returns this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#getRevealOnFocusHint()>
pub fn WebView::reveal_on_focus_hint(self : WebView) -> Bool {
  self.as_view().reveal_on_focus_hint()
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] WebView::request_rectangle_on_screen(
  self : WebView,
  rectangle : T,
) -> Bool {
  self.as_view().request_rectangle_on_screen(rectangle)
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect,%20boolean)>
pub fn[T : @AndroidGraphics.IsRect] WebView::request_rectangle_on_screen_bool(
  self : WebView,
  rectangle : T,
  immediate : Bool,
) -> Bool {
  self.as_view().request_rectangle_on_screen_bool(rectangle, immediate)
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocusable()>
pub fn WebView::has_focusable(self : WebView) -> Bool {
  self.as_view().has_focusable()
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasExplicitFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasExplicitFocusable()>
pub fn WebView::has_explicit_focusable(self : WebView) -> Bool {
  self.as_view().has_explicit_focusable()
}

///|
/// Visually distinct portion of a window with window-like semantics are considered panes for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityPaneTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] WebView::set_accessibility_pane_title(
  self : WebView,
  accessibility_pane_title : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_pane_title(accessibility_pane_title)
}

///|
/// Get the title of the pane for purposes of accessibility.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityPaneTitle()>
pub fn WebView::accessibility_pane_title(
  self : WebView,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().accessibility_pane_title()
}

///|
/// Sends an accessibility event of the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#sendAccessibilityEvent(int)>
pub fn WebView::send_accessibility_event(
  self : WebView,
  event_type : Int32,
) -> Unit {
  self.as_view().send_accessibility_event(event_type)
}

///|
/// Convenience method for sending a `AccessibilityEvent#TYPE_ANNOUNCEMENT` `AccessibilityEvent` to suggest that an accessibility service announce the specified text to its users.
/// Docs: <https://developer.android.com/reference/android/view/View#announceForAccessibility(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] WebView::announce_for_accessibility(
  self : WebView,
  text : T,
) -> Unit {
  self.as_view().announce_for_accessibility(text)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData`.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] WebView::on_provide_structure(
  self : WebView,
  structure : T,
) -> Unit {
  self.as_view().on_provide_structure(structure)
}

///|
/// Populates a `ViewStructure` to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] WebView::on_provide_autofill_structure(
  self : WebView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_structure(structure, flags)
}

///|
/// Sets the listener to be `#performReceiveContent used` to handle insertion of content into this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOnReceiveContentListener(java.lang.String[],%20android.view.OnReceiveContentListener)>
pub fn[T : @AndroidView.IsOnReceiveContentListener] WebView::set_on_receive_content_listener(
  self : WebView,
  mime_types : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  listener : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_on_receive_content_listener(mime_types, listener)
}

///|
/// Receives the given content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#performReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] WebView::perform_receive_content(
  self : WebView,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().perform_receive_content(payload)
}

///|
/// Implements the default behavior for receiving content for this type of view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] WebView::on_receive_content(
  self : WebView,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().on_receive_content(payload)
}

///|
/// Returns the MIME types accepted by `#performReceiveContent` for this view, as configured via `#setOnReceiveContentListener`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getReceiveContentMimeTypes()>
pub fn WebView::receive_content_mime_types(
  self : WebView,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  self.as_view().receive_content_mime_types()
}

///|
/// Automatically fills the content of this view with the `value`.
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.view.autofill.AutofillValue)>
pub fn[T : @AndroidViewAutofill.IsAutofillValue] WebView::autofill_autofill_value(
  self : WebView,
  value : T,
) -> Unit {
  self.as_view().autofill_autofill_value(value)
}

///|
/// Gets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillId()>
pub fn WebView::autofill_id(self : WebView) -> @AndroidViewAutofill.AutofillId? {
  self.as_view().autofill_id()
}

///|
/// Returns the `GetCredentialRequest` associated with the view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialRequest()>
pub fn WebView::pending_credential_request(
  self : WebView,
) -> @AndroidCredentials.GetCredentialRequest? raise @JniRuntime.JniError {
  self.as_view().pending_credential_request()
}

///|
/// Returns the callback that has previously been set up on this view through the `#setPendingCredentialRequest` API.
/// signature: ()Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialCallback()>
pub fn WebView::pending_credential_callback(
  self : WebView,
) -> @AndroidOs.OutcomeReceiver[
  @AndroidCredentials.GetCredentialResponse,
  @AndroidCredentials.GetCredentialException,
]? raise @JniRuntime.JniError {
  self.as_view().pending_credential_callback()
}

///|
/// Sets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillId(android.view.autofill.AutofillId)>
pub fn[T : @AndroidViewAutofill.IsAutofillId] WebView::set_autofill_id(
  self : WebView,
  id : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_autofill_id(id)
}

///|
/// Describes the autofill type of this view, so an `android.service.autofill.AutofillService` can create the proper `AutofillValue` when autofilling the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillType()>
pub fn WebView::autofill_type(self : WebView) -> Int32 {
  self.as_view().autofill_type()
}

///|
/// Gets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillHints()>
pub fn WebView::autofill_hints(
  self : WebView,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_view().autofill_hints()
}

///|
/// Gets the `View`'s current autofill value.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillValue()>
pub fn WebView::autofill_value(
  self : WebView,
) -> @AndroidViewAutofill.AutofillValue? {
  self.as_view().autofill_value()
}

///|
/// Gets the mode for determining whether this view is important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAutofill()>
pub fn WebView::important_for_autofill(self : WebView) -> Int32 {
  self.as_view().important_for_autofill()
}

///|
/// Sets the mode for determining whether this view is considered important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAutofill(int)>
pub fn WebView::set_important_for_autofill(
  self : WebView,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_autofill(mode)
}

///|
/// Hints the Android System whether the `android.app.assist.AssistStructure.ViewNode` associated with this view is considered important for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAutofill()>
pub fn WebView::is_important_for_autofill(self : WebView) -> Bool {
  self.as_view().is_important_for_autofill()
}

///|
/// Sets content sensitivity mode to determine whether this view displays sensitive content (e.g.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentSensitivity(int)>
pub fn WebView::set_content_sensitivity(
  self : WebView,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_sensitivity(mode)
}

///|
/// Gets content sensitivity mode to determine whether this view displays sensitive content.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentSensitivity()>
pub fn WebView::content_sensitivity(
  self : WebView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().content_sensitivity()
}

///|
/// Returns whether this view displays sensitive content, based on the value explicitly set by `#setContentSensitivity(int)`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isContentSensitive()>
pub fn WebView::is_content_sensitive(
  self : WebView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_content_sensitive()
}

///|
/// Gets the mode for determining whether this view is important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForContentCapture()>
pub fn WebView::important_for_content_capture(
  self : WebView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().important_for_content_capture()
}

///|
/// Sets the mode for determining whether this view is considered important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForContentCapture(int)>
pub fn WebView::set_important_for_content_capture(
  self : WebView,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_important_for_content_capture(mode)
}

///|
/// Hints the Android System whether this view is considered important for content capture, based on the value explicitly set by `#setImportantForContentCapture(int)` and heuristics when
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForContentCapture()>
pub fn WebView::is_important_for_content_capture(
  self : WebView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_important_for_content_capture()
}

///|
/// Sets the (optional) `ContentCaptureSession` associated with this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentCaptureSession(android.view.contentcapture.ContentCaptureSession)>
pub fn[T : @AndroidViewContentcapture.IsContentCaptureSession] WebView::set_content_capture_session(
  self : WebView,
  content_capture_session : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_capture_session(content_capture_session)
}

///|
/// Gets the session used to notify content capture events.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentCaptureSession()>
pub fn WebView::content_capture_session(
  self : WebView,
) -> @AndroidViewContentcapture.ContentCaptureSession? raise @JniRuntime.JniError {
  self.as_view().content_capture_session()
}

///|
/// Returns the delegate for implementing accessibility support via composition.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityDelegate()>
pub fn WebView::accessibility_delegate(
  self : WebView,
) -> @AndroidView.View_AccessibilityDelegate? raise @JniRuntime.JniError {
  self.as_view().accessibility_delegate()
}

///|
/// Sets a delegate for implementing accessibility support via composition (as opposed to inheritance).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDelegate(android.view.View.AccessibilityDelegate)>
pub fn[T : @AndroidView.IsView_AccessibilityDelegate] WebView::set_accessibility_delegate(
  self : WebView,
  delegate : T?,
) -> Unit {
  self.as_view().set_accessibility_delegate(delegate)
}

///|
/// Returns the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getStateDescription()>
pub fn WebView::state_description(
  self : WebView,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().state_description()
}

///|
/// Returns the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#getContentDescription()>
pub fn WebView::content_description(self : WebView) -> @JavaLang.CharSequence? {
  self.as_view().content_description()
}

///|
/// Sets the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setStateDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] WebView::set_state_description(
  self : WebView,
  state_description : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_state_description(state_description)
}

///|
/// Sets the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] WebView::set_content_description(
  self : WebView,
  content_description : T,
) -> Unit {
  self.as_view().set_content_description(content_description)
}

///|
/// Sets the id of a view that screen readers are requested to visit after this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalBefore(int)>
pub fn WebView::set_accessibility_traversal_before(
  self : WebView,
  before_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_before(before_id)
}

///|
/// Gets the id of a view before which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalBefore()>
pub fn WebView::accessibility_traversal_before(self : WebView) -> Int32 {
  self.as_view().accessibility_traversal_before()
}

///|
/// Sets the id of a view that screen readers are requested to visit before this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalAfter(int)>
pub fn WebView::set_accessibility_traversal_after(
  self : WebView,
  after_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_after(after_id)
}

///|
/// Gets the id of a view after which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalAfter()>
pub fn WebView::accessibility_traversal_after(self : WebView) -> Int32 {
  self.as_view().accessibility_traversal_after()
}

///|
/// Gets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getLabelFor()>
pub fn WebView::label_for(self : WebView) -> Int32 {
  self.as_view().label_for()
}

///|
/// Sets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#setLabelFor(int)>
pub fn WebView::set_label_for(self : WebView, id : Int32) -> Unit {
  self.as_view().set_label_for(id)
}

///|
/// Returns true if this view has focus
/// Docs: <https://developer.android.com/reference/android/view/View#isFocused()>
pub fn WebView::is_focused(self : WebView) -> Bool {
  self.as_view().is_focused()
}

///|
/// Indicates whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollContainer()>
pub fn WebView::is_scroll_container(self : WebView) -> Bool {
  self.as_view().is_scroll_container()
}

///|
/// Change whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollContainer(boolean)>
pub fn WebView::set_scroll_container(
  self : WebView,
  is_scroll_container : Bool,
) -> Unit {
  self.as_view().set_scroll_container(is_scroll_container)
}

///|
/// Returns the quality of the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheQuality()>
pub fn WebView::drawing_cache_quality(self : WebView) -> Int32 {
  self.as_view().drawing_cache_quality()
}

///|
/// Set the drawing cache quality of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheQuality(int)>
pub fn WebView::set_drawing_cache_quality(
  self : WebView,
  quality : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_quality(quality)
}

///|
/// Returns whether the screen should remain on, corresponding to the current value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeepScreenOn()>
pub fn WebView::keep_screen_on(self : WebView) -> Bool {
  self.as_view().keep_screen_on()
}

///|
/// Controls whether the screen should remain on, modifying the value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeepScreenOn(boolean)>
pub fn WebView::set_keep_screen_on(
  self : WebView,
  keep_screen_on : Bool,
) -> Unit {
  self.as_view().set_keep_screen_on(keep_screen_on)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusLeftId()>
pub fn WebView::next_focus_left_id(self : WebView) -> Int32 {
  self.as_view().next_focus_left_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusLeftId(int)>
pub fn WebView::set_next_focus_left_id(
  self : WebView,
  next_focus_left_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_left_id(next_focus_left_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusRightId()>
pub fn WebView::next_focus_right_id(self : WebView) -> Int32 {
  self.as_view().next_focus_right_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusRightId(int)>
pub fn WebView::set_next_focus_right_id(
  self : WebView,
  next_focus_right_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_right_id(next_focus_right_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusUpId()>
pub fn WebView::next_focus_up_id(self : WebView) -> Int32 {
  self.as_view().next_focus_up_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusUpId(int)>
pub fn WebView::set_next_focus_up_id(
  self : WebView,
  next_focus_up_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_up_id(next_focus_up_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusDownId()>
pub fn WebView::next_focus_down_id(self : WebView) -> Int32 {
  self.as_view().next_focus_down_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusDownId(int)>
pub fn WebView::set_next_focus_down_id(
  self : WebView,
  next_focus_down_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_down_id(next_focus_down_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusForwardId()>
pub fn WebView::next_focus_forward_id(self : WebView) -> Int32 {
  self.as_view().next_focus_forward_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusForwardId(int)>
pub fn WebView::set_next_focus_forward_id(
  self : WebView,
  next_focus_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_forward_id(next_focus_forward_id)
}

///|
/// Gets the id of the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextClusterForwardId()>
pub fn WebView::next_cluster_forward_id(self : WebView) -> Int32 {
  self.as_view().next_cluster_forward_id()
}

///|
/// Sets the id of the view to use as the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextClusterForwardId(int)>
pub fn WebView::set_next_cluster_forward_id(
  self : WebView,
  next_cluster_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_cluster_forward_id(next_cluster_forward_id)
}

///|
/// Returns the visibility of this view and all of its ancestors
/// Docs: <https://developer.android.com/reference/android/view/View#isShown()>
pub fn WebView::is_shown(self : WebView) -> Bool {
  self.as_view().is_shown()
}

///|
/// Called by the view hierarchy when the content insets for a window have changed, to allow it to adjust its content to fit within those windows.
/// Docs: <https://developer.android.com/reference/android/view/View#fitSystemWindows(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] WebView::fit_system_windows(
  self : WebView,
  insets : T,
) -> Bool {
  self.as_view().fit_system_windows(insets)
}

///|
/// Set an `OnApplyWindowInsetsListener` to take over the policy for applying window insets to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnApplyWindowInsetsListener(android.view.View.OnApplyWindowInsetsListener)>
pub fn[T : @AndroidView.IsView_OnApplyWindowInsetsListener] WebView::set_on_apply_window_insets_listener(
  self : WebView,
  listener : T,
) -> Unit {
  self.as_view().set_on_apply_window_insets_listener(listener)
}

///|
/// Sets a list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemGestureExclusionRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] WebView::set_system_gesture_exclusion_rects(
  self : WebView,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_system_gesture_exclusion_rects(rects)
}

///|
/// Retrieve the list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemGestureExclusionRects()>
pub fn WebView::system_gesture_exclusion_rects(
  self : WebView,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().system_gesture_exclusion_rects()
}

///|
/// Set a preference to keep the bounds of this view clear from floating windows above this view's window.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClear(boolean)>
pub fn WebView::set_prefer_keep_clear(
  self : WebView,
  prefer_keep_clear : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear(prefer_keep_clear)
}

///|
/// Retrieve the preference for this view to be kept clear.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPreferKeepClear()>
pub fn WebView::is_prefer_keep_clear(
  self : WebView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_prefer_keep_clear()
}

///|
/// Set a preference to keep the provided rects clear from floating windows above this view's window.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClearRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] WebView::set_prefer_keep_clear_rects(
  self : WebView,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear_rects(rects)
}

///|
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPreferKeepClearRects()>
pub fn WebView::prefer_keep_clear_rects(
  self : WebView,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().prefer_keep_clear_rects()
}

///|
/// Set the amount of offset applied to this view's stylus handwriting bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingBoundsOffsets(float,%20float,%20float,%20float)>
pub fn WebView::set_handwriting_bounds_offsets(
  self : WebView,
  offset_left : Float,
  offset_top : Float,
  offset_right : Float,
  offset_bottom : Float,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .set_handwriting_bounds_offsets(
    offset_left, offset_top, offset_right, offset_bottom,
  )
}

///|
/// Return the amount of offset applied to the left edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetLeft()>
pub fn WebView::handwriting_bounds_offset_left(
  self : WebView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_left()
}

///|
/// Return the amount of offset applied to the top edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetTop()>
pub fn WebView::handwriting_bounds_offset_top(
  self : WebView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_top()
}

///|
/// Return the amount of offset applied to the right edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetRight()>
pub fn WebView::handwriting_bounds_offset_right(
  self : WebView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_right()
}

///|
/// Return the amount of offset applied to the bottom edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetBottom()>
pub fn WebView::handwriting_bounds_offset_bottom(
  self : WebView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_bottom()
}

///|
/// Sets a callback which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegatorCallback(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] WebView::set_handwriting_delegator_callback(
  self : WebView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegator_callback(callback)
}

///|
/// Returns the callback set by `#setHandwritingDelegatorCallback` which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegatorCallback()>
pub fn WebView::handwriting_delegator_callback(
  self : WebView,
) -> @JavaLang.Runnable? raise @JniRuntime.JniError {
  self.as_view().handwriting_delegator_callback()
}

///|
/// Specifies that this view may act as a handwriting initiation delegator for a delegate editor view from the specified package.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatePackage(java.lang.String)>
pub fn WebView::set_allowed_handwriting_delegate_package(
  self : WebView,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegate_package(allowed_package_name)
}

///|
/// Returns the allowed package for delegate editor views for which this view may act as a handwriting delegator, as set by `#setAllowedHandwritingDelegatePackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatePackageName()>
pub fn WebView::allowed_handwriting_delegate_package_name(
  self : WebView,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegate_package_name()
}

///|
/// Sets this view to be a handwriting delegate.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsHandwritingDelegate(boolean)>
pub fn WebView::set_is_handwriting_delegate(
  self : WebView,
  is_handwriting_delegate : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_handwriting_delegate(is_handwriting_delegate)
}

///|
/// Returns whether this view has been set as a handwriting delegate by #setIsHandwritingDelegate}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isHandwritingDelegate()>
pub fn WebView::is_handwriting_delegate(
  self : WebView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_handwriting_delegate()
}

///|
/// Specifies that a view from the specified package may act as a handwriting delegator for this delegate editor view.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatorPackage(java.lang.String)>
pub fn WebView::set_allowed_handwriting_delegator_package(
  self : WebView,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegator_package(allowed_package_name)
}

///|
/// Returns the allowed package for views which may act as a handwriting delegator for this delegate editor view, as set by `#setAllowedHandwritingDelegatorPackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatorPackageName()>
pub fn WebView::allowed_handwriting_delegator_package_name(
  self : WebView,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegator_package_name()
}

///|
/// Sets flags configuring the handwriting delegation behavior for this delegate editor view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegateFlags(int)>
pub fn WebView::set_handwriting_delegate_flags(
  self : WebView,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegate_flags(flags)
}

///|
/// Returns flags configuring the handwriting delegation behavior for this delegate editor view, as set by `#setHandwritingDelegateFlags`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegateFlags()>
pub fn WebView::handwriting_delegate_flags(
  self : WebView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().handwriting_delegate_flags()
}

///|
/// Gets the coordinates of this view in the coordinate space of the `Surface` that contains the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInSurface(int[])>
pub fn WebView::get_location_in_surface(
  self : WebView,
  location : @JniRuntime.JIntArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().get_location_in_surface(location)
}

///|
/// Provide original WindowInsets that are dispatched to the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootWindowInsets()>
pub fn WebView::root_window_insets(
  self : WebView,
) -> @AndroidView.WindowInsets? {
  self.as_view().root_window_insets()
}

///|
/// Retrieves the single `WindowInsetsController` of the window this view is attached to.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowInsetsController()>
pub fn WebView::window_insets_controller(
  self : WebView,
) -> @AndroidView.WindowInsetsController? raise @JniRuntime.JniError {
  self.as_view().window_insets_controller()
}

///|
/// Walk up the View hierarchy to find the nearest `OnBackInvokedDispatcher`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#findOnBackInvokedDispatcher()>
pub fn WebView::find_on_back_invoked_dispatcher(
  self : WebView,
) -> @AndroidWindow.OnBackInvokedDispatcher? raise @JniRuntime.JniError {
  self.as_view().find_on_back_invoked_dispatcher()
}

///|
/// Compute insets that should be consumed by this view and the ones that should propagate to those under it.
/// Docs: <https://developer.android.com/reference/android/view/View#computeSystemWindowInsets(android.view.WindowInsets,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @AndroidGraphics.IsRect] WebView::compute_system_window_insets(
  self : WebView,
  in_ : T0,
  out_local_insets : T1,
) -> @AndroidView.WindowInsets? {
  self.as_view().compute_system_window_insets(in_, out_local_insets)
}

///|
/// Sets whether or not this view should account for system screen decorations such as the status bar and inset its content; that is, controlling whether the default implementation of `#fitSystemWindows(Rect)`
/// Docs: <https://developer.android.com/reference/android/view/View#setFitsSystemWindows(boolean)>
pub fn WebView::set_fits_system_windows(
  self : WebView,
  fit_system_windows : Bool,
) -> Unit {
  self.as_view().set_fits_system_windows(fit_system_windows)
}

///|
/// Check for state of `#setFitsSystemWindows(boolean)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getFitsSystemWindows()>
pub fn WebView::fits_system_windows(self : WebView) -> Bool {
  self.as_view().fits_system_windows()
}

///|
/// Ask that a new dispatch of `#onApplyWindowInsets(WindowInsets)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestApplyInsets()>
pub fn WebView::request_apply_insets(self : WebView) -> Unit {
  self.as_view().request_apply_insets()
}

///|
/// Returns the visibility status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getVisibility()>
pub fn WebView::visibility(self : WebView) -> Int32 {
  self.as_view().visibility()
}

///|
/// Set the visibility state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setVisibility(int)>
pub fn WebView::set_visibility(self : WebView, visibility : Int32) -> Unit {
  self.as_view().set_visibility(visibility)
}

///|
/// Returns the enabled status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isEnabled()>
pub fn WebView::is_enabled(self : WebView) -> Bool {
  self.as_view().is_enabled()
}

///|
/// Set the enabled state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setEnabled(boolean)>
pub fn WebView::set_enabled(self : WebView, enabled : Bool) -> Unit {
  self.as_view().set_enabled(enabled)
}

///|
/// Set whether this view can receive the focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(boolean)>
pub fn WebView::set_focusable(self : WebView, focusable : Bool) -> Unit {
  self.as_view().set_focusable(focusable)
}

///|
/// Sets whether this view can receive focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(int)>
pub fn WebView::set_focusable_int(self : WebView, focusable : Int32) -> Unit {
  self.as_view().set_focusable_int(focusable)
}

///|
/// Set whether this view can receive focus while in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusableInTouchMode(boolean)>
pub fn WebView::set_focusable_in_touch_mode(
  self : WebView,
  focusable_in_touch_mode : Bool,
) -> Unit {
  self.as_view().set_focusable_in_touch_mode(focusable_in_touch_mode)
}

///|
/// Sets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillHints(java.lang.String[])>
pub fn WebView::set_autofill_hints(
  self : WebView,
  autofill_hints : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_view().set_autofill_hints(autofill_hints)
}

///|
/// Set whether this view should have sound effects enabled for events such as clicking and touching.
/// Docs: <https://developer.android.com/reference/android/view/View#setSoundEffectsEnabled(boolean)>
pub fn WebView::set_sound_effects_enabled(
  self : WebView,
  sound_effects_enabled : Bool,
) -> Unit {
  self.as_view().set_sound_effects_enabled(sound_effects_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isSoundEffectsEnabled()>
pub fn WebView::is_sound_effects_enabled(self : WebView) -> Bool {
  self.as_view().is_sound_effects_enabled()
}

///|
/// Set whether this view should have haptic feedback for events such as long presses.
/// Docs: <https://developer.android.com/reference/android/view/View#setHapticFeedbackEnabled(boolean)>
pub fn WebView::set_haptic_feedback_enabled(
  self : WebView,
  haptic_feedback_enabled : Bool,
) -> Unit {
  self.as_view().set_haptic_feedback_enabled(haptic_feedback_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isHapticFeedbackEnabled()>
pub fn WebView::is_haptic_feedback_enabled(self : WebView) -> Bool {
  self.as_view().is_haptic_feedback_enabled()
}

///|
/// Set the layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutDirection(int)>
pub fn WebView::set_layout_direction(
  self : WebView,
  layout_direction : Int32,
) -> Unit {
  self.as_view().set_layout_direction(layout_direction)
}

///|
/// Set whether this view is currently tracking transient state that the framework should attempt to preserve when possible.
/// Docs: <https://developer.android.com/reference/android/view/View#setHasTransientState(boolean)>
pub fn WebView::set_has_transient_state(
  self : WebView,
  has_transient_state : Bool,
) -> Unit {
  self.as_view().set_has_transient_state(has_transient_state)
}

///|
/// Returns true if this view is currently attached to a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isAttachedToWindow()>
pub fn WebView::is_attached_to_window(self : WebView) -> Bool {
  self.as_view().is_attached_to_window()
}

///|
/// Returns true if this view has been through at least one layout since it was last attached to or detached from a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isLaidOut()>
pub fn WebView::is_laid_out(self : WebView) -> Bool {
  self.as_view().is_laid_out()
}

///|
/// If this view doesn't do any drawing on its own, set this flag to allow further optimizations.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotDraw(boolean)>
pub fn WebView::set_will_not_draw(self : WebView, will_not_draw : Bool) -> Unit {
  self.as_view().set_will_not_draw(will_not_draw)
}

///|
/// Returns whether or not this View draws on its own.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotDraw()>
pub fn WebView::will_not_draw(self : WebView) -> Bool {
  self.as_view().will_not_draw()
}

///|
/// When a View's drawing cache is enabled, drawing is redirected to an offscreen bitmap.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotCacheDrawing(boolean)>
pub fn WebView::set_will_not_cache_drawing(
  self : WebView,
  will_not_cache_drawing : Bool,
) -> Unit {
  self.as_view().set_will_not_cache_drawing(will_not_cache_drawing)
}

///|
/// Returns whether or not this View can cache its drawing or not.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotCacheDrawing()>
pub fn WebView::will_not_cache_drawing(self : WebView) -> Bool {
  self.as_view().will_not_cache_drawing()
}

///|
/// Indicates whether this view reacts to click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isClickable()>
pub fn WebView::is_clickable(self : WebView) -> Bool {
  self.as_view().is_clickable()
}

///|
/// Enables or disables click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setClickable(boolean)>
pub fn WebView::set_clickable(self : WebView, clickable : Bool) -> Unit {
  self.as_view().set_clickable(clickable)
}

///|
/// Enables or disables click events for this view when disabled.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowClickWhenDisabled(boolean)>
pub fn WebView::set_allow_click_when_disabled(
  self : WebView,
  clickable_when_disabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allow_click_when_disabled(clickable_when_disabled)
}

///|
/// Indicates whether this view reacts to long click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isLongClickable()>
pub fn WebView::is_long_clickable(self : WebView) -> Bool {
  self.as_view().is_long_clickable()
}

///|
/// Enables or disables long click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLongClickable(boolean)>
pub fn WebView::set_long_clickable(
  self : WebView,
  long_clickable : Bool,
) -> Unit {
  self.as_view().set_long_clickable(long_clickable)
}

///|
/// Indicates whether this view reacts to context clicks or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isContextClickable()>
pub fn WebView::is_context_clickable(self : WebView) -> Bool {
  self.as_view().is_context_clickable()
}

///|
/// Enables or disables context clicking for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setContextClickable(boolean)>
pub fn WebView::set_context_clickable(
  self : WebView,
  context_clickable : Bool,
) -> Unit {
  self.as_view().set_context_clickable(context_clickable)
}

///|
/// Sets the pressed state for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPressed(boolean)>
pub fn WebView::set_pressed(self : WebView, pressed : Bool) -> Unit {
  self.as_view().set_pressed(pressed)
}

///|
/// Indicates whether the view is currently in pressed state.
/// Docs: <https://developer.android.com/reference/android/view/View#isPressed()>
pub fn WebView::is_pressed(self : WebView) -> Bool {
  self.as_view().is_pressed()
}

///|
/// Indicates whether this view will save its state (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveEnabled()>
pub fn WebView::is_save_enabled(self : WebView) -> Bool {
  self.as_view().is_save_enabled()
}

///|
/// Controls whether the saving of this view's state is enabled (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveEnabled(boolean)>
pub fn WebView::set_save_enabled(self : WebView, enabled : Bool) -> Unit {
  self.as_view().set_save_enabled(enabled)
}

///|
/// Gets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#getFilterTouchesWhenObscured()>
pub fn WebView::filter_touches_when_obscured(self : WebView) -> Bool {
  self.as_view().filter_touches_when_obscured()
}

///|
/// Sets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#setFilterTouchesWhenObscured(boolean)>
pub fn WebView::set_filter_touches_when_obscured(
  self : WebView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_filter_touches_when_obscured(enabled)
}

///|
/// Indicates whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveFromParentEnabled()>
pub fn WebView::is_save_from_parent_enabled(self : WebView) -> Bool {
  self.as_view().is_save_from_parent_enabled()
}

///|
/// Controls whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveFromParentEnabled(boolean)>
pub fn WebView::set_save_from_parent_enabled(
  self : WebView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_from_parent_enabled(enabled)
}

///|
/// Returns whether this View is currently able to take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusable()>
pub fn WebView::is_focusable(self : WebView) -> Bool {
  self.as_view().is_focusable()
}

///|
/// Returns the focusable setting for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusable()>
pub fn WebView::focusable(self : WebView) -> Int32 {
  self.as_view().focusable()
}

///|
/// When a view is focusable, it may not want to take focus when in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusableInTouchMode()>
pub fn WebView::is_focusable_in_touch_mode(self : WebView) -> Bool {
  self.as_view().is_focusable_in_touch_mode()
}

///|
/// Returns whether the view should be treated as a focusable unit by screen reader accessibility tools.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isScreenReaderFocusable()>
pub fn WebView::is_screen_reader_focusable(
  self : WebView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_screen_reader_focusable()
}

///|
/// Sets whether this View should be a focusable element for screen readers and include non-focusable Views from its subtree when providing feedback.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScreenReaderFocusable(boolean)>
pub fn WebView::set_screen_reader_focusable(
  self : WebView,
  screen_reader_focusable : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_screen_reader_focusable(screen_reader_focusable)
}

///|
/// Gets whether this view is a heading for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityHeading()>
pub fn WebView::is_accessibility_heading(
  self : WebView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_heading()
}

///|
/// Set if view is a heading for a section of content for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityHeading(boolean)>
pub fn WebView::set_accessibility_heading(
  self : WebView,
  is_heading : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_heading(is_heading)
}

///|
/// Find the nearest view in the specified direction that can take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#focusSearch(int)>
pub fn WebView::focus_search(
  self : WebView,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view().focus_search(direction)
}

///|
/// Returns whether this View is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#isKeyboardNavigationCluster()>
pub fn WebView::is_keyboard_navigation_cluster(self : WebView) -> Bool {
  self.as_view().is_keyboard_navigation_cluster()
}

///|
/// Set whether this view is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeyboardNavigationCluster(boolean)>
pub fn WebView::set_keyboard_navigation_cluster(
  self : WebView,
  is_cluster : Bool,
) -> Unit {
  self.as_view().set_keyboard_navigation_cluster(is_cluster)
}

///|
/// Returns whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusedByDefault()>
pub fn WebView::is_focused_by_default(self : WebView) -> Bool {
  self.as_view().is_focused_by_default()
}

///|
/// Sets whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusedByDefault(boolean)>
pub fn WebView::set_focused_by_default(
  self : WebView,
  is_focused_by_default : Bool,
) -> Unit {
  self.as_view().set_focused_by_default(is_focused_by_default)
}

///|
/// Sets whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#setDefaultFocusHighlightEnabled(boolean)>
pub fn WebView::set_default_focus_highlight_enabled(
  self : WebView,
  default_focus_highlight_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_default_focus_highlight_enabled(default_focus_highlight_enabled)
}

///|
/// Returns whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#getDefaultFocusHighlightEnabled()>
pub fn WebView::default_focus_highlight_enabled(self : WebView) -> Bool {
  self.as_view().default_focus_highlight_enabled()
}

///|
/// Find and return all focusable views that are descendants of this view, possibly including this view if it is focusable itself.
/// signature: (I)Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusables(int)>
pub fn WebView::get_focusables(
  self : WebView,
  direction : Int32,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().get_focusables(direction)
}

///|
/// Add any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int)>
pub fn[T : @JavaUtil.IsArrayList] WebView::add_focusables(
  self : WebView,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view().add_focusables(views, direction)
}

///|
/// Find and return all touchable views that are descendants of this view, possibly including this view if it is touchable itself.
/// signature: ()Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchables()>
pub fn WebView::touchables(
  self : WebView,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().touchables()
}

///|
/// Returns whether this View is accessibility focused.
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityFocused()>
pub fn WebView::is_accessibility_focused(self : WebView) -> Bool {
  self.as_view().is_accessibility_focused()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus()>
pub fn WebView::request_focus(self : WebView) -> Bool {
  self.as_view().request_focus()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it a hint about what direction focus is heading.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int)>
pub fn WebView::request_focus_int(self : WebView, direction : Int32) -> Bool {
  self.as_view().request_focus_int(direction)
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocusFromTouch()>
pub fn WebView::request_focus_from_touch(self : WebView) -> Bool {
  self.as_view().request_focus_from_touch()
}

///|
/// Gets the mode for determining whether this View is important for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAccessibility()>
pub fn WebView::important_for_accessibility(self : WebView) -> Int32 {
  self.as_view().important_for_accessibility()
}

///|
/// Sets the live region mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityLiveRegion(int)>
pub fn WebView::set_accessibility_live_region(
  self : WebView,
  mode : Int32,
) -> Unit {
  self.as_view().set_accessibility_live_region(mode)
}

///|
/// Gets the live region mode for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityLiveRegion()>
pub fn WebView::accessibility_live_region(self : WebView) -> Int32 {
  self.as_view().accessibility_live_region()
}

///|
/// Sets how to determine whether this view is important for accessibility which is if it fires accessibility events and if it is reported to accessibility services that query the screen.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int)>
pub fn WebView::set_important_for_accessibility(
  self : WebView,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_accessibility(mode)
}

///|
/// Computes whether this view should be exposed for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAccessibility()>
pub fn WebView::is_important_for_accessibility(self : WebView) -> Bool {
  self.as_view().is_important_for_accessibility()
}

///|
/// Whether this view should restrict accessibility service access only to services that have the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool` property set
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityDataSensitive()>
pub fn WebView::is_accessibility_data_sensitive(
  self : WebView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_data_sensitive()
}

///|
/// Specifies whether this view should only allow interactions from `android.accessibilityservice.AccessibilityService`s with the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDataSensitive(int)>
pub fn WebView::set_accessibility_data_sensitive(
  self : WebView,
  accessibility_data_sensitive : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_data_sensitive(accessibility_data_sensitive)
}

///|
/// Changes the visibility of this View without triggering any other changes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionVisibility(int)>
pub fn WebView::set_transition_visibility(
  self : WebView,
  visibility : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_visibility(visibility)
}

///|
/// Report an accessibility action to this view's parents for delegated processing.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPrePerformAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] WebView::dispatch_nested_pre_perform_accessibility_action(
  self : WebView,
  action : Int32,
  arguments : T?,
) -> Bool {
  self
  .as_view()
  .dispatch_nested_pre_perform_accessibility_action(action, arguments)
}

///|
/// Performs the specified accessibility action on the view.
/// Docs: <https://developer.android.com/reference/android/view/View#performAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] WebView::perform_accessibility_action(
  self : WebView,
  action : Int32,
  arguments : T?,
) -> Bool {
  self.as_view().perform_accessibility_action(action, arguments)
}

///|
/// Tells whether the `View` is in the state between `#onStartTemporaryDetach()` and `#onFinishTemporaryDetach()`.
/// Docs: <https://developer.android.com/reference/android/view/View#isTemporarilyDetached()>
pub fn WebView::is_temporarily_detached(self : WebView) -> Bool {
  self.as_view().is_temporarily_detached()
}

///|
/// Return the global `KeyEvent.DispatcherState KeyEvent.DispatcherState` for this view's window.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeyDispatcherState()>
pub fn WebView::key_dispatcher_state(
  self : WebView,
) -> @AndroidView.KeyEvent_DispatcherState? {
  self.as_view().key_dispatcher_state()
}

///|
/// Filter the touch event to apply security policies.
/// Docs: <https://developer.android.com/reference/android/view/View#onFilterTouchEventForSecurity(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] WebView::on_filter_touch_event_for_security(
  self : WebView,
  event : T,
) -> Bool {
  self.as_view().on_filter_touch_event_for_security(event)
}

///|
/// Dispatch a generic motion event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] WebView::dispatch_generic_motion_event(
  self : WebView,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_motion_event(event)
}

///|
/// Returns true if this view is in a window that currently has window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasWindowFocus()>
pub fn WebView::has_window_focus(self : WebView) -> Bool {
  self.as_view().has_window_focus()
}

///|
/// Gives this view a hint about whether is displayed or not.
/// Docs: <https://developer.android.com/reference/android/view/View#onDisplayHint(int)>
pub fn WebView::on_display_hint(self : WebView, hint : Int32) -> Unit {
  self.as_view().on_display_hint(hint)
}

///|
/// Called when the user-visibility of this View is potentially affected by a change to this view itself, an ancestor view or the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityAggregated(boolean)>
pub fn WebView::on_visibility_aggregated(
  self : WebView,
  is_visible : Bool,
) -> Unit {
  self.as_view().on_visibility_aggregated(is_visible)
}

///|
/// Returns the current visibility of the window this view is attached to (either `#GONE`, `#INVISIBLE`, or `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibility()>
pub fn WebView::window_visibility(self : WebView) -> Int32 {
  self.as_view().window_visibility()
}

///|
/// Retrieve the overall visible display size in which the window this view is attached to has been positioned in.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibleDisplayFrame(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] WebView::get_window_visible_display_frame(
  self : WebView,
  out_rect : T,
) -> Unit {
  self.as_view().get_window_visible_display_frame(out_rect)
}

///|
/// Returns the touch mode state associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isInTouchMode()>
pub fn WebView::is_in_touch_mode(self : WebView) -> Bool {
  self.as_view().is_in_touch_mode()
}

///|
/// Returns the context the view is running in, through which it can access the current theme, resources, etc.
/// Docs: <https://developer.android.com/reference/android/view/View#getContext()>
pub fn WebView::context(self : WebView) -> @AndroidContent.Context {
  self.as_view().context()
}

///|
/// Handle a key event before it is processed by any input method associated with the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyPreIme(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] WebView::on_key_pre_ime(
  self : WebView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_pre_ime(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] WebView::on_key_long_press(
  self : WebView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_long_press(key_code, event)
}

///|
/// Called on the focused view when a key shortcut event is not handled.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] WebView::on_key_shortcut(
  self : WebView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_shortcut(key_code, event)
}

///|
/// Called by the `android.view.inputmethod.InputMethodManager` when a view who is not the current input connection target is trying to make a call on the manager.
/// Docs: <https://developer.android.com/reference/android/view/View#checkInputConnectionProxy(android.view.View)>
pub fn[T : @AndroidView.IsView] WebView::check_input_connection_proxy(
  self : WebView,
  view : T,
) -> Bool {
  self.as_view().check_input_connection_proxy(view)
}

///|
/// Views should implement this if they have extra information to associate with the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#getContextMenuInfo()>
pub fn WebView::context_menu_info(
  self : WebView,
) -> @AndroidView.ContextMenu_ContextMenuInfo? {
  self.as_view().context_menu_info()
}

///|
/// Views should implement this if the view itself is going to add items to the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] WebView::on_create_context_menu(
  self : WebView,
  menu : T,
) -> Unit {
  self.as_view().on_create_context_menu(menu)
}

///|
/// Returns true if the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#isHovered()>
pub fn WebView::is_hovered(self : WebView) -> Bool {
  self.as_view().is_hovered()
}

///|
/// Sets whether the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#setHovered(boolean)>
pub fn WebView::set_hovered(self : WebView, hovered : Bool) -> Unit {
  self.as_view().set_hovered(hovered)
}

///|
/// Implement this method to handle hover state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverChanged(boolean)>
pub fn WebView::on_hover_changed(self : WebView, hovered : Bool) -> Unit {
  self.as_view().on_hover_changed(hovered)
}

///|
/// Cancels a pending long press.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelLongPress()>
pub fn WebView::cancel_long_press(self : WebView) -> Unit {
  self.as_view().cancel_long_press()
}

///|
/// Sets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setTouchDelegate(android.view.TouchDelegate)>
pub fn[T : @AndroidView.IsTouchDelegate] WebView::set_touch_delegate(
  self : WebView,
  delegate : T,
) -> Unit {
  self.as_view().set_touch_delegate(delegate)
}

///|
/// Gets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchDelegate()>
pub fn WebView::touch_delegate(self : WebView) -> @AndroidView.TouchDelegate? {
  self.as_view().touch_delegate()
}

///|
/// Request unbuffered dispatch of the given stream of MotionEvents to this View.
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] WebView::request_unbuffered_dispatch(
  self : WebView,
  event : T,
) -> Unit {
  self.as_view().request_unbuffered_dispatch(event)
}

///|
/// Request unbuffered dispatch of the given event source class to this view.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(int)>
pub fn WebView::request_unbuffered_dispatch_int(
  self : WebView,
  source : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().request_unbuffered_dispatch_int(source)
}

///|
/// Change the view's z order in the tree, so it's on top of other sibling views.
/// Docs: <https://developer.android.com/reference/android/view/View#bringToFront()>
pub fn WebView::bring_to_front(self : WebView) -> Unit {
  self.as_view().bring_to_front()
}

///|
/// Set the horizontal scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollX(int)>
pub fn WebView::set_scroll_x(self : WebView, value : Int32) -> Unit {
  self.as_view().set_scroll_x(value)
}

///|
/// Set the vertical scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollY(int)>
pub fn WebView::set_scroll_y(self : WebView, value : Int32) -> Unit {
  self.as_view().set_scroll_y(value)
}

///|
/// Return the scrolled left position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollX()>
pub fn WebView::scroll_x(self : WebView) -> Int32 {
  self.as_view().scroll_x()
}

///|
/// Return the scrolled top position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollY()>
pub fn WebView::scroll_y(self : WebView) -> Int32 {
  self.as_view().scroll_y()
}

///|
/// Return the width of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getWidth()>
pub fn WebView::width(self : WebView) -> Int32 {
  self.as_view().width()
}

///|
/// Return the height of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getHeight()>
pub fn WebView::height(self : WebView) -> Int32 {
  self.as_view().height()
}

///|
/// Return the visible drawing bounds of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] WebView::get_drawing_rect(
  self : WebView,
  out_rect : T,
) -> Unit {
  self.as_view().get_drawing_rect(out_rect)
}

///|
/// Like `#getMeasuredWidthAndState()`, but only returns the raw width component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidth()>
pub fn WebView::measured_width(self : WebView) -> Int32 {
  self.as_view().measured_width()
}

///|
/// Return the full width measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidthAndState()>
pub fn WebView::measured_width_and_state(self : WebView) -> Int32 {
  self.as_view().measured_width_and_state()
}

///|
/// Like `#getMeasuredHeightAndState()`, but only returns the raw height component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeight()>
pub fn WebView::measured_height(self : WebView) -> Int32 {
  self.as_view().measured_height()
}

///|
/// Return the full height measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeightAndState()>
pub fn WebView::measured_height_and_state(self : WebView) -> Int32 {
  self.as_view().measured_height_and_state()
}

///|
/// Return only the state bits of `#getMeasuredWidthAndState()` and `#getMeasuredHeightAndState()`, combined into one integer.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredState()>
pub fn WebView::measured_state(self : WebView) -> Int32 {
  self.as_view().measured_state()
}

///|
/// The transform matrix of this view, which is calculated based on the current rotation, scale, and pivot properties.
/// Docs: <https://developer.android.com/reference/android/view/View#getMatrix()>
pub fn WebView::matrix(self : WebView) -> @AndroidGraphics.Matrix? {
  self.as_view().matrix()
}

///|
/// Gets the distance along the Z axis from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getCameraDistance()>
pub fn WebView::camera_distance(self : WebView) -> Float {
  self.as_view().camera_distance()
}

///|
/// Sets the distance along the Z axis (orthogonal to the X/Y plane on which views are drawn) from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setCameraDistance(float)>
pub fn WebView::set_camera_distance(self : WebView, distance : Float) -> Unit {
  self.as_view().set_camera_distance(distance)
}

///|
/// The degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotation()>
pub fn WebView::rotation(self : WebView) -> Float {
  self.as_view().rotation()
}

///|
/// Sets the degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotation(float)>
pub fn WebView::set_rotation(self : WebView, rotation : Float) -> Unit {
  self.as_view().set_rotation(rotation)
}

///|
/// The degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationY()>
pub fn WebView::rotation_y(self : WebView) -> Float {
  self.as_view().rotation_y()
}

///|
/// Sets the degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationY(float)>
pub fn WebView::set_rotation_y(self : WebView, rotation_y : Float) -> Unit {
  self.as_view().set_rotation_y(rotation_y)
}

///|
/// The degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationX()>
pub fn WebView::rotation_x(self : WebView) -> Float {
  self.as_view().rotation_x()
}

///|
/// Sets the degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationX(float)>
pub fn WebView::set_rotation_x(self : WebView, rotation_x : Float) -> Unit {
  self.as_view().set_rotation_x(rotation_x)
}

///|
/// The amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleX()>
pub fn WebView::scale_x(self : WebView) -> Float {
  self.as_view().scale_x()
}

///|
/// Sets the amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleX(float)>
pub fn WebView::set_scale_x(self : WebView, scale_x : Float) -> Unit {
  self.as_view().set_scale_x(scale_x)
}

///|
/// The amount that the view is scaled in y around the pivot point, as a proportion of the view's unscaled height.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleY()>
pub fn WebView::scale_y(self : WebView) -> Float {
  self.as_view().scale_y()
}

///|
/// Sets the amount that the view is scaled in Y around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleY(float)>
pub fn WebView::set_scale_y(self : WebView, scale_y : Float) -> Unit {
  self.as_view().set_scale_y(scale_y)
}

///|
/// The x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotX()>
pub fn WebView::pivot_x(self : WebView) -> Float {
  self.as_view().pivot_x()
}

///|
/// Sets the x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotX(float)>
pub fn WebView::set_pivot_x(self : WebView, pivot_x : Float) -> Unit {
  self.as_view().set_pivot_x(pivot_x)
}

///|
/// The y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotY()>
pub fn WebView::pivot_y(self : WebView) -> Float {
  self.as_view().pivot_y()
}

///|
/// Sets the y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotY(float)>
pub fn WebView::set_pivot_y(self : WebView, pivot_y : Float) -> Unit {
  self.as_view().set_pivot_y(pivot_y)
}

///|
/// Returns whether or not a pivot has been set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPivotSet()>
pub fn WebView::is_pivot_set(self : WebView) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_pivot_set()
}

///|
/// Clears any pivot previously set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#resetPivot()>
pub fn WebView::reset_pivot(self : WebView) -> Unit raise @JniRuntime.JniError {
  self.as_view().reset_pivot()
}

///|
/// The opacity of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAlpha()>
pub fn WebView::alpha(self : WebView) -> Float {
  self.as_view().alpha()
}

///|
/// Sets the behavior for overlapping rendering for this view (see #hasOverlappingRendering()} for more details on this behavior).
/// Docs: <https://developer.android.com/reference/android/view/View#forceHasOverlappingRendering(boolean)>
pub fn WebView::force_has_overlapping_rendering(
  self : WebView,
  has_overlapping_rendering : Bool,
) -> Unit {
  self.as_view().force_has_overlapping_rendering(has_overlapping_rendering)
}

///|
/// Returns the value for overlapping rendering that is used internally.
/// Docs: <https://developer.android.com/reference/android/view/View#getHasOverlappingRendering()>
pub fn WebView::get_has_overlapping_rendering(self : WebView) -> Bool {
  self.as_view().get_has_overlapping_rendering()
}

///|
/// Returns whether this View has content which overlaps.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOverlappingRendering()>
pub fn WebView::has_overlapping_rendering(self : WebView) -> Bool {
  self.as_view().has_overlapping_rendering()
}

///|
/// Sets the opacity of the view to a value from 0 to 1, where 0 means the view is completely transparent and 1 means the view is completely opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#setAlpha(float)>
pub fn WebView::set_alpha(self : WebView, alpha : Float) -> Unit {
  self.as_view().set_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionAlpha(float)>
pub fn WebView::set_transition_alpha(
  self : WebView,
  alpha : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionAlpha()>
pub fn WebView::transition_alpha(
  self : WebView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().transition_alpha()
}

///|
/// Sets whether or not to allow force dark to apply to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForceDarkAllowed(boolean)>
pub fn WebView::set_force_dark_allowed(
  self : WebView,
  allow : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_force_dark_allowed(allow)
}

///|
/// See `#setForceDarkAllowed(boolean)`
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isForceDarkAllowed()>
pub fn WebView::is_force_dark_allowed(
  self : WebView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_force_dark_allowed()
}

///|
/// Top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getTop()>
pub fn WebView::top(self : WebView) -> Int32 {
  self.as_view().top()
}

///|
/// Sets the top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setTop(int)>
pub fn WebView::set_top(self : WebView, top : Int32) -> Unit {
  self.as_view().set_top(top)
}

///|
/// Bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottom()>
pub fn WebView::bottom(self : WebView) -> Int32 {
  self.as_view().bottom()
}

///|
/// True if this view has changed since the last time being drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#isDirty()>
pub fn WebView::is_dirty(self : WebView) -> Bool {
  self.as_view().is_dirty()
}

///|
/// Sets the bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setBottom(int)>
pub fn WebView::set_bottom(self : WebView, bottom : Int32) -> Unit {
  self.as_view().set_bottom(bottom)
}

///|
/// Left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeft()>
pub fn WebView::left(self : WebView) -> Int32 {
  self.as_view().left()
}

///|
/// Sets the left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setLeft(int)>
pub fn WebView::set_left(self : WebView, left : Int32) -> Unit {
  self.as_view().set_left(left)
}

///|
/// Right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getRight()>
pub fn WebView::right(self : WebView) -> Int32 {
  self.as_view().right()
}

///|
/// Sets the right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setRight(int)>
pub fn WebView::set_right(self : WebView, right : Int32) -> Unit {
  self.as_view().set_right(right)
}

///|
/// The visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getX()>
pub fn WebView::x(self : WebView) -> Float {
  self.as_view().x()
}

///|
/// Sets the visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setX(float)>
pub fn WebView::set_x(self : WebView, x : Float) -> Unit {
  self.as_view().set_x(x)
}

///|
/// The visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getY()>
pub fn WebView::y(self : WebView) -> Float {
  self.as_view().y()
}

///|
/// Sets the visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setY(float)>
pub fn WebView::set_y(self : WebView, y : Float) -> Unit {
  self.as_view().set_y(y)
}

///|
/// The visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getZ()>
pub fn WebView::z(self : WebView) -> Float {
  self.as_view().z()
}

///|
/// Sets the visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setZ(float)>
pub fn WebView::set_z(self : WebView, z : Float) -> Unit {
  self.as_view().set_z(z)
}

///|
/// The base elevation of this view relative to its parent, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getElevation()>
pub fn WebView::elevation(self : WebView) -> Float {
  self.as_view().elevation()
}

///|
/// Sets the base elevation of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setElevation(float)>
pub fn WebView::set_elevation(self : WebView, elevation : Float) -> Unit {
  self.as_view().set_elevation(elevation)
}

///|
/// The horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationX()>
pub fn WebView::translation_x(self : WebView) -> Float {
  self.as_view().translation_x()
}

///|
/// Sets the horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationX(float)>
pub fn WebView::set_translation_x(
  self : WebView,
  translation_x : Float,
) -> Unit {
  self.as_view().set_translation_x(translation_x)
}

///|
/// The vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationY()>
pub fn WebView::translation_y(self : WebView) -> Float {
  self.as_view().translation_y()
}

///|
/// Sets the vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationY(float)>
pub fn WebView::set_translation_y(
  self : WebView,
  translation_y : Float,
) -> Unit {
  self.as_view().set_translation_y(translation_y)
}

///|
/// The depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationZ()>
pub fn WebView::translation_z(self : WebView) -> Float {
  self.as_view().translation_z()
}

///|
/// Sets the depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationZ(float)>
pub fn WebView::set_translation_z(
  self : WebView,
  translation_z : Float,
) -> Unit {
  self.as_view().set_translation_z(translation_z)
}

///|
/// Changes the transformation matrix on the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAnimationMatrix(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] WebView::set_animation_matrix(
  self : WebView,
  matrix : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_animation_matrix(matrix)
}

///|
/// Return the current transformation matrix of the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAnimationMatrix()>
pub fn WebView::animation_matrix(
  self : WebView,
) -> @AndroidGraphics.Matrix? raise @JniRuntime.JniError {
  self.as_view().animation_matrix()
}

///|
/// Returns whether the Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipToOutline()>
pub fn WebView::clip_to_outline(self : WebView) -> Bool {
  self.as_view().clip_to_outline()
}

///|
/// Sets whether the View's Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipToOutline(boolean)>
pub fn WebView::set_clip_to_outline(
  self : WebView,
  clip_to_outline : Bool,
) -> Unit {
  self.as_view().set_clip_to_outline(clip_to_outline)
}

///|
/// Sets the `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineProvider(android.view.ViewOutlineProvider)>
pub fn[T : @AndroidView.IsViewOutlineProvider] WebView::set_outline_provider(
  self : WebView,
  provider : T,
) -> Unit {
  self.as_view().set_outline_provider(provider)
}

///|
/// Returns the current `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineProvider()>
pub fn WebView::outline_provider(
  self : WebView,
) -> @AndroidView.ViewOutlineProvider? {
  self.as_view().outline_provider()
}

///|
/// Called to rebuild this View's Outline from its `ViewOutlineProvider outline provider`
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateOutline()>
pub fn WebView::invalidate_outline(self : WebView) -> Unit {
  self.as_view().invalidate_outline()
}

///|
/// Sets the color of the spot shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineSpotShadowColor(int)>
pub fn WebView::set_outline_spot_shadow_color(
  self : WebView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_spot_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineSpotShadowColor()>
pub fn WebView::outline_spot_shadow_color(
  self : WebView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_spot_shadow_color()
}

///|
/// Sets the color of the ambient shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineAmbientShadowColor(int)>
pub fn WebView::set_outline_ambient_shadow_color(
  self : WebView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_ambient_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineAmbientShadowColor()>
pub fn WebView::outline_ambient_shadow_color(
  self : WebView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_ambient_shadow_color()
}

///|
/// Hit rectangle in parent's coordinates
/// Docs: <https://developer.android.com/reference/android/view/View#getHitRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] WebView::get_hit_rect(
  self : WebView,
  out_rect : T,
) -> Unit {
  self.as_view().get_hit_rect(out_rect)
}

///|
/// When a view has focus and the user navigates away from it, the next view is searched for starting from the rectangle filled in by this method.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusedRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] WebView::get_focused_rect(
  self : WebView,
  r : T,
) -> Unit {
  self.as_view().get_focused_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsPoint] WebView::get_global_visible_rect_point(
  self : WebView,
  r : T0,
  global_offset : T1,
) -> Bool {
  self.as_view().get_global_visible_rect_point(r, global_offset)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] WebView::get_global_visible_rect(
  self : WebView,
  r : T,
) -> Bool {
  self.as_view().get_global_visible_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view relative to the top left corner of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] WebView::get_local_visible_rect(
  self : WebView,
  r : T,
) -> Bool {
  self.as_view().get_local_visible_rect(r)
}

///|
/// Offset this view's vertical location by the specified number of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetTopAndBottom(int)>
pub fn WebView::offset_top_and_bottom(self : WebView, offset : Int32) -> Unit {
  self.as_view().offset_top_and_bottom(offset)
}

///|
/// Offset this view's horizontal location by the specified amount of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetLeftAndRight(int)>
pub fn WebView::offset_left_and_right(self : WebView, offset : Int32) -> Unit {
  self.as_view().offset_left_and_right(offset)
}

///|
/// Get the LayoutParams associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutParams()>
pub fn WebView::layout_params(
  self : WebView,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_view().layout_params()
}

///|
/// Set the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollTo(int,%20int)>
pub fn WebView::scroll_to(self : WebView, x : Int32, y : Int32) -> Unit {
  self.as_view().scroll_to(x, y)
}

///|
/// Move the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollBy(int,%20int)>
pub fn WebView::scroll_by(self : WebView, x : Int32, y : Int32) -> Unit {
  self.as_view().scroll_by(x, y)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars()>
pub fn WebView::awaken_scroll_bars(self : WebView) -> Bool {
  self.as_view().awaken_scroll_bars()
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int)>
pub fn WebView::awaken_scroll_bars_int(
  self : WebView,
  start_delay : Int32,
) -> Bool {
  self.as_view().awaken_scroll_bars_int(start_delay)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int,%20boolean)>
pub fn WebView::awaken_scroll_bars_int_bool(
  self : WebView,
  start_delay : Int32,
  invalidate : Bool,
) -> Bool {
  self.as_view().awaken_scroll_bars_int_bool(start_delay, invalidate)
}

///|
/// Mark the area defined by dirty as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] WebView::invalidate_rect(
  self : WebView,
  dirty : T,
) -> Unit {
  self.as_view().invalidate_rect(dirty)
}

///|
/// Mark the area defined by the rect (l,t,r,b) as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(int,%20int,%20int,%20int)>
pub fn WebView::invalidate_int_int_int_int(
  self : WebView,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  self.as_view().invalidate_int_int_int_int(l, t, r, b)
}

///|
/// Invalidate the whole view.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate()>
pub fn WebView::invalidate(self : WebView) -> Unit {
  self.as_view().invalidate()
}

///|
/// Indicates whether this View is opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#isOpaque()>
pub fn WebView::is_opaque(self : WebView) -> Bool {
  self.as_view().is_opaque()
}

///|
/// Causes the Runnable to be added to the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#post(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] WebView::post(
  self : WebView,
  action : T,
) -> Bool {
  self.as_view().post(action)
}

///|
/// Causes the Runnable to be added to the message queue, to be run after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] WebView::post_delayed(
  self : WebView,
  action : T,
  delay_millis : Int64,
) -> Bool {
  self.as_view().post_delayed(action, delay_millis)
}

///|
/// Causes the Runnable to execute on the next animation time step.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimation(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] WebView::post_on_animation(
  self : WebView,
  action : T,
) -> Unit {
  self.as_view().post_on_animation(action)
}

///|
/// Causes the Runnable to execute on the next animation time step, after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimationDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] WebView::post_on_animation_delayed(
  self : WebView,
  action : T,
  delay_millis : Int64,
) -> Unit {
  self.as_view().post_on_animation_delayed(action, delay_millis)
}

///|
/// Removes the specified Runnable from the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] WebView::remove_callbacks(
  self : WebView,
  action : T,
) -> Bool {
  self.as_view().remove_callbacks(action)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate()>
pub fn WebView::post_invalidate(self : WebView) -> Unit {
  self.as_view().post_invalidate()
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate(int,%20int,%20int,%20int)>
pub fn WebView::post_invalidate_int_int_int_int(
  self : WebView,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_view().post_invalidate_int_int_int_int(left, top, right, bottom)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long)>
pub fn WebView::post_invalidate_delayed(
  self : WebView,
  delay_milliseconds : Int64,
) -> Unit {
  self.as_view().post_invalidate_delayed(delay_milliseconds)
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long,%20int,%20int,%20int,%20int)>
pub fn WebView::post_invalidate_delayed_int_int_int_int(
  self : WebView,
  delay_milliseconds : Int64,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_view()
  .post_invalidate_delayed_int_int_int_int(
    delay_milliseconds, left, top, right, bottom,
  )
}

///|
/// Cause an invalidate to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation()>
pub fn WebView::post_invalidate_on_animation(self : WebView) -> Unit {
  self.as_view().post_invalidate_on_animation()
}

///|
/// Cause an invalidate of the specified area to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation(int,%20int,%20int,%20int)>
pub fn WebView::post_invalidate_on_animation_int_int_int_int(
  self : WebView,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_view()
  .post_invalidate_on_animation_int_int_int_int(left, top, right, bottom)
}

///|
/// Indicate whether the horizontal edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalFadingEdgeEnabled()>
pub fn WebView::is_horizontal_fading_edge_enabled(self : WebView) -> Bool {
  self.as_view().is_horizontal_fading_edge_enabled()
}

///|
/// Define whether the horizontal edges should be faded when this view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalFadingEdgeEnabled(boolean)>
pub fn WebView::set_horizontal_fading_edge_enabled(
  self : WebView,
  horizontal_fading_edge_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_fading_edge_enabled(horizontal_fading_edge_enabled)
}

///|
/// Indicate whether the vertical edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalFadingEdgeEnabled()>
pub fn WebView::is_vertical_fading_edge_enabled(self : WebView) -> Bool {
  self.as_view().is_vertical_fading_edge_enabled()
}

///|
/// Define whether the vertical edges should be faded when this view is scrolled vertically.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalFadingEdgeEnabled(boolean)>
pub fn WebView::set_vertical_fading_edge_enabled(
  self : WebView,
  vertical_fading_edge_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_fading_edge_enabled(vertical_fading_edge_enabled)
}

///|
/// Returns the strength, or intensity, of the top faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopFadingEdgeStrength()>
pub fn WebView::top_fading_edge_strength(self : WebView) -> Float {
  self.as_view().top_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the bottom faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomFadingEdgeStrength()>
pub fn WebView::bottom_fading_edge_strength(self : WebView) -> Float {
  self.as_view().bottom_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the left faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftFadingEdgeStrength()>
pub fn WebView::left_fading_edge_strength(self : WebView) -> Float {
  self.as_view().left_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the right faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightFadingEdgeStrength()>
pub fn WebView::right_fading_edge_strength(self : WebView) -> Float {
  self.as_view().right_fading_edge_strength()
}

///|
/// Indicate whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalScrollBarEnabled()>
pub fn WebView::is_horizontal_scroll_bar_enabled(self : WebView) -> Bool {
  self.as_view().is_horizontal_scroll_bar_enabled()
}

///|
/// Define whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollBarEnabled(boolean)>
pub fn WebView::set_horizontal_scroll_bar_enabled(
  self : WebView,
  horizontal_scroll_bar_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_scroll_bar_enabled(horizontal_scroll_bar_enabled)
}

///|
/// Indicate whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalScrollBarEnabled()>
pub fn WebView::is_vertical_scroll_bar_enabled(self : WebView) -> Bool {
  self.as_view().is_vertical_scroll_bar_enabled()
}

///|
/// Define whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollBarEnabled(boolean)>
pub fn WebView::set_vertical_scroll_bar_enabled(
  self : WebView,
  vertical_scroll_bar_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_scroll_bar_enabled(vertical_scroll_bar_enabled)
}

///|
/// Define whether scrollbars will fade when the view is not scrolling.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollbarFadingEnabled(boolean)>
pub fn WebView::set_scrollbar_fading_enabled(
  self : WebView,
  fade_scrollbars : Bool,
) -> Unit {
  self.as_view().set_scrollbar_fading_enabled(fade_scrollbars)
}

///|
/// Returns true if scrollbars will fade when this view is not scrolling
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollbarFadingEnabled()>
pub fn WebView::is_scrollbar_fading_enabled(self : WebView) -> Bool {
  self.as_view().is_scrollbar_fading_enabled()
}

///|
/// Returns the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarDefaultDelayBeforeFade()>
pub fn WebView::scroll_bar_default_delay_before_fade(self : WebView) -> Int32 {
  self.as_view().scroll_bar_default_delay_before_fade()
}

///|
/// Define the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarDefaultDelayBeforeFade(int)>
pub fn WebView::set_scroll_bar_default_delay_before_fade(
  self : WebView,
  scroll_bar_default_delay_before_fade : Int32,
) -> Unit {
  self
  .as_view()
  .set_scroll_bar_default_delay_before_fade(
    scroll_bar_default_delay_before_fade,
  )
}

///|
/// Returns the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarFadeDuration()>
pub fn WebView::scroll_bar_fade_duration(self : WebView) -> Int32 {
  self.as_view().scroll_bar_fade_duration()
}

///|
/// Define the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarFadeDuration(int)>
pub fn WebView::set_scroll_bar_fade_duration(
  self : WebView,
  scroll_bar_fade_duration : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_fade_duration(scroll_bar_fade_duration)
}

///|
/// Returns the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarSize()>
pub fn WebView::scroll_bar_size(self : WebView) -> Int32 {
  self.as_view().scroll_bar_size()
}

///|
/// Define the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarSize(int)>
pub fn WebView::set_scroll_bar_size(
  self : WebView,
  scroll_bar_size : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_size(scroll_bar_size)
}

///|
/// Returns the current scrollbar style.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarStyle()>
pub fn WebView::scroll_bar_style(self : WebView) -> Int32 {
  self.as_view().scroll_bar_style()
}

///|
/// Compute the horizontal extent of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollExtent()>
pub fn WebView::compute_horizontal_scroll_extent(self : WebView) -> Int32 {
  self.as_view().compute_horizontal_scroll_extent()
}

///|
/// Check if this view can be scrolled horizontally in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollHorizontally(int)>
pub fn WebView::can_scroll_horizontally(
  self : WebView,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_horizontally(direction)
}

///|
/// Check if this view can be scrolled vertically in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollVertically(int)>
pub fn WebView::can_scroll_vertically(
  self : WebView,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_vertically(direction)
}

///|
/// Request the drawing of the horizontal and the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawScrollBars(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] WebView::on_draw_scroll_bars(
  self : WebView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_scroll_bars(canvas)
}

///|
/// This method is called whenever the state of the screen this view is attached to changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onScreenStateChanged(int)>
pub fn WebView::on_screen_state_changed(
  self : WebView,
  screen_state : Int32,
) -> Unit {
  self.as_view().on_screen_state_changed(screen_state)
}

///|
/// Called when any RTL property (layout direction or text direction or text alignment) has been changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onRtlPropertiesChanged(int)>
pub fn WebView::on_rtl_properties_changed(
  self : WebView,
  layout_direction : Int32,
) -> Unit {
  self.as_view().on_rtl_properties_changed(layout_direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowAttachCount()>
pub fn WebView::window_attach_count(self : WebView) -> Int32 {
  self.as_view().window_attach_count()
}

///|
/// Retrieve a unique token identifying the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowToken()>
pub fn WebView::window_token(self : WebView) -> @AndroidOs.IBinder? {
  self.as_view().window_token()
}

///|
/// Retrieve the `WindowId` for the window this view is currently attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowId()>
pub fn WebView::window_id(self : WebView) -> @AndroidView.WindowId? {
  self.as_view().window_id()
}

///|
/// Retrieve a unique token identifying the top-level "real" window of the window that this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getApplicationWindowToken()>
pub fn WebView::application_window_token(self : WebView) -> @AndroidOs.IBinder? {
  self.as_view().application_window_token()
}

///|
/// Gets the logical display to which the view's window has been attached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDisplay()>
pub fn WebView::display(self : WebView) -> @AndroidView.Display? {
  self.as_view().display()
}

///|
/// Cancel any deferred high-level input events that were previously posted to the event queue.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelPendingInputEvents()>
pub fn WebView::cancel_pending_input_events(self : WebView) -> Unit {
  self.as_view().cancel_pending_input_events()
}

///|
/// Called as the result of a call to `#cancelPendingInputEvents()` on this view or a parent view.
/// Docs: <https://developer.android.com/reference/android/view/View#onCancelPendingInputEvents()>
pub fn WebView::on_cancel_pending_input_events(self : WebView) -> Unit {
  self.as_view().on_cancel_pending_input_events()
}

///|
/// Store this view hierarchy's frozen state into the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#saveHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] WebView::save_hierarchy_state(
  self : WebView,
  container : T,
) -> Unit {
  self.as_view().save_hierarchy_state(container)
}

///|
/// Hook allowing a view to generate a representation of its internal state that can later be used to create a new instance with that same state.
/// Docs: <https://developer.android.com/reference/android/view/View#onSaveInstanceState()>
pub fn WebView::on_save_instance_state(
  self : WebView,
) -> @AndroidOs.Parcelable? {
  self.as_view().on_save_instance_state()
}

///|
/// Restore this view hierarchy's frozen state from the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#restoreHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] WebView::restore_hierarchy_state(
  self : WebView,
  container : T,
) -> Unit {
  self.as_view().restore_hierarchy_state(container)
}

///|
/// Hook allowing a view to re-apply a representation of its internal state that had previously been generated by `#onSaveInstanceState`.
/// Docs: <https://developer.android.com/reference/android/view/View#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] WebView::on_restore_instance_state(
  self : WebView,
  state : T,
) -> Unit {
  self.as_view().on_restore_instance_state(state)
}

///|
/// Return the time at which the drawing of the view hierarchy started.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingTime()>
pub fn WebView::drawing_time(self : WebView) -> Int64 {
  self.as_view().drawing_time()
}

///|
/// Enables or disables the duplication of the parent's state into this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDuplicateParentStateEnabled(boolean)>
pub fn WebView::set_duplicate_parent_state_enabled(
  self : WebView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_duplicate_parent_state_enabled(enabled)
}

///|
/// Indicates whether this duplicates its drawable state from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isDuplicateParentStateEnabled()>
pub fn WebView::is_duplicate_parent_state_enabled(self : WebView) -> Bool {
  self.as_view().is_duplicate_parent_state_enabled()
}

///|
/// Configure the `android.graphics.RenderEffect` to apply to this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRenderEffect(android.graphics.RenderEffect)>
pub fn[T : @AndroidGraphics.IsRenderEffect] WebView::set_render_effect(
  self : WebView,
  render_effect : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_render_effect(render_effect)
}

///|
/// Updates the `Paint` object used with the current layer (used only if the current layer type is not set to `#LAYER_TYPE_NONE`).
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerPaint(android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] WebView::set_layer_paint(
  self : WebView,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_paint(paint)
}

///|
/// Indicates what type of layer is currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayerType()>
pub fn WebView::layer_type(self : WebView) -> Int32 {
  self.as_view().layer_type()
}

///|
/// Forces this view's layer to be created and this view to be rendered into its layer.
/// Docs: <https://developer.android.com/reference/android/view/View#buildLayer()>
pub fn WebView::build_layer(self : WebView) -> Unit {
  self.as_view().build_layer()
}

///|
/// Enables or disables the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheEnabled(boolean)>
pub fn WebView::set_drawing_cache_enabled(
  self : WebView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_drawing_cache_enabled(enabled)
}

///|
/// Indicates whether the drawing cache is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isDrawingCacheEnabled()>
pub fn WebView::is_drawing_cache_enabled(self : WebView) -> Bool {
  self.as_view().is_drawing_cache_enabled()
}

///|
/// Calling this method is equivalent to calling getDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache()>
pub fn WebView::drawing_cache(self : WebView) -> @AndroidGraphics.Bitmap? {
  self.as_view().drawing_cache()
}

///|
/// Returns the bitmap in which this view drawing is cached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache(boolean)>
pub fn WebView::get_drawing_cache(
  self : WebView,
  auto_scale : Bool,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().get_drawing_cache(auto_scale)
}

///|
/// Frees the resources used by the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#destroyDrawingCache()>
pub fn WebView::destroy_drawing_cache(self : WebView) -> Unit {
  self.as_view().destroy_drawing_cache()
}

///|
/// Setting a solid background color for the drawing cache's bitmaps will improve performance and memory usage.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheBackgroundColor(int)>
pub fn WebView::set_drawing_cache_background_color(
  self : WebView,
  color : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_background_color(color)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheBackgroundColor()>
pub fn WebView::drawing_cache_background_color(self : WebView) -> Int32 {
  self.as_view().drawing_cache_background_color()
}

///|
/// Calling this method is equivalent to calling buildDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache()>
pub fn WebView::build_drawing_cache(self : WebView) -> Unit {
  self.as_view().build_drawing_cache()
}

///|
/// Forces the drawing cache to be built if the drawing cache is invalid.
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache(boolean)>
pub fn WebView::build_drawing_cache_bool(
  self : WebView,
  auto_scale : Bool,
) -> Unit {
  self.as_view().build_drawing_cache_bool(auto_scale)
}

///|
/// Indicates whether this View is currently in edit mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isInEditMode()>
pub fn WebView::is_in_edit_mode(self : WebView) -> Bool {
  self.as_view().is_in_edit_mode()
}

///|
/// If the View draws content inside its padding and enables fading edges, it needs to support padding offsets.
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingOffsetRequired()>
pub fn WebView::is_padding_offset_required(self : WebView) -> Bool {
  self.as_view().is_padding_offset_required()
}

///|
/// Amount by which to extend the left fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftPaddingOffset()>
pub fn WebView::left_padding_offset(self : WebView) -> Int32 {
  self.as_view().left_padding_offset()
}

///|
/// Amount by which to extend the right fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightPaddingOffset()>
pub fn WebView::right_padding_offset(self : WebView) -> Int32 {
  self.as_view().right_padding_offset()
}

///|
/// Amount by which to extend the top fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopPaddingOffset()>
pub fn WebView::top_padding_offset(self : WebView) -> Int32 {
  self.as_view().top_padding_offset()
}

///|
/// Amount by which to extend the bottom fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomPaddingOffset()>
pub fn WebView::bottom_padding_offset(self : WebView) -> Int32 {
  self.as_view().bottom_padding_offset()
}

///|
/// Indicates whether this view is attached to a hardware accelerated window or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHardwareAccelerated()>
pub fn WebView::is_hardware_accelerated(self : WebView) -> Bool {
  self.as_view().is_hardware_accelerated()
}

///|
/// Sets a rectangular area on this view to which the view will be clipped when it is drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] WebView::set_clip_bounds(
  self : WebView,
  clip_bounds : T,
) -> Unit {
  self.as_view().set_clip_bounds(clip_bounds)
}

///|
/// Returns a copy of the current `#setClipBounds(Rect) clipBounds`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds()>
pub fn WebView::clip_bounds(self : WebView) -> @AndroidGraphics.Rect? {
  self.as_view().clip_bounds()
}

///|
/// Populates an output rectangle with the clip bounds of the view, returning `true` if successful or `false` if the view's clip bounds are `null`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] WebView::get_clip_bounds(
  self : WebView,
  out_rect : T,
) -> Bool {
  self.as_view().get_clip_bounds(out_rect)
}

///|
/// Manually render this view (and all of its children) to the given Canvas.
/// Docs: <https://developer.android.com/reference/android/view/View#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] WebView::draw(
  self : WebView,
  canvas : T,
) -> Unit {
  self.as_view().draw(canvas)
}

///|
/// Override this if your view is known to always be drawn on top of a solid color background, and needs to draw fading edges.
/// Docs: <https://developer.android.com/reference/android/view/View#getSolidColor()>
pub fn WebView::solid_color(self : WebView) -> Int32 {
  self.as_view().solid_color()
}

///|
/// Assign a size and position to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setLeftTopRightBottom(int,%20int,%20int,%20int)>
pub fn WebView::set_left_top_right_bottom(
  self : WebView,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_left_top_right_bottom(left, top, right, bottom)
}

///|
/// Finalize inflating a view from XML.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishInflate()>
pub fn WebView::on_finish_inflate(self : WebView) -> Unit {
  self.as_view().on_finish_inflate()
}

///|
/// Returns the resources associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getResources()>
pub fn WebView::resources(self : WebView) -> @AndroidContentRes.Resources {
  self.as_view().resources()
}

///|
/// Invalidates the specified Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] WebView::invalidate_drawable(
  self : WebView,
  drawable : T,
) -> Unit {
  self.as_view().invalidate_drawable(drawable)
}

///|
/// Schedules an action on a drawable to occur at a specified time.
/// Docs: <https://developer.android.com/reference/android/view/View#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] WebView::schedule_drawable(
  self : WebView,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_view().schedule_drawable(who, what, when)
}

///|
/// Cancels a scheduled action on a drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] WebView::unschedule_drawable_runnable(
  self : WebView,
  who : T0,
  what : T1,
) -> Unit {
  self.as_view().unschedule_drawable_runnable(who, what)
}

///|
/// Unschedule any events associated with the given Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] WebView::unschedule_drawable(
  self : WebView,
  who : T,
) -> Unit {
  self.as_view().unschedule_drawable(who)
}

///|
/// If your view subclass is displaying its own Drawable objects, it should override this function and return true for any Drawable it is displaying.
/// Docs: <https://developer.android.com/reference/android/view/View#verifyDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] WebView::verify_drawable(
  self : WebView,
  who : T,
) -> Bool {
  self.as_view().verify_drawable(who)
}

///|
/// This function is called whenever the view hotspot changes and needs to be propagated to drawables or child views managed by the view.
/// Docs: <https://developer.android.com/reference/android/view/View#drawableHotspotChanged(float,%20float)>
pub fn WebView::drawable_hotspot_changed(
  self : WebView,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view().drawable_hotspot_changed(x, y)
}

///|
/// Call this to force a view to update its drawable state.
/// Docs: <https://developer.android.com/reference/android/view/View#refreshDrawableState()>
pub fn WebView::refresh_drawable_state(self : WebView) -> Unit {
  self.as_view().refresh_drawable_state()
}

///|
/// Return an array of resource IDs of the drawable states representing the current state of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawableState()>
pub fn WebView::drawable_state(self : WebView) -> @JniRuntime.JIntArray? {
  self.as_view().drawable_state()
}

///|
/// Set the background to a given resource.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundResource(int)>
pub fn WebView::set_background_resource(self : WebView, resid : Int32) -> Unit {
  self.as_view().set_background_resource(resid)
}

///|
/// Set the background to a given Drawable, or remove the background.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] WebView::set_background(
  self : WebView,
  background : T,
) -> Unit {
  self.as_view().set_background(background)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] WebView::set_background_drawable(
  self : WebView,
  background : T,
) -> Unit {
  self.as_view().set_background_drawable(background)
}

///|
/// Gets the background drawable
/// Docs: <https://developer.android.com/reference/android/view/View#getBackground()>
pub fn WebView::background(
  self : WebView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().background()
}

///|
/// Applies a tint to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] WebView::set_background_tint_list(
  self : WebView,
  tint : T?,
) -> Unit {
  self.as_view().set_background_tint_list(tint)
}

///|
/// Return the tint applied to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintList()>
pub fn WebView::background_tint_list(
  self : WebView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().background_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] WebView::set_background_tint_mode(
  self : WebView,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_background_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] WebView::set_background_tint_blend_mode(
  self : WebView,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_background_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintMode()>
pub fn WebView::background_tint_mode(
  self : WebView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().background_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintBlendMode()>
pub fn WebView::background_tint_blend_mode(
  self : WebView,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().background_tint_blend_mode()
}

///|
/// Returns the drawable used as the foreground of this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getForeground()>
pub fn WebView::foreground(
  self : WebView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().foreground()
}

///|
/// Supply a Drawable that is to be rendered on top of all of the content in the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setForeground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] WebView::set_foreground(
  self : WebView,
  foreground : T,
) -> Unit {
  self.as_view().set_foreground(foreground)
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundGravity()>
pub fn WebView::foreground_gravity(self : WebView) -> Int32 {
  self.as_view().foreground_gravity()
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundGravity(int)>
pub fn WebView::set_foreground_gravity(self : WebView, gravity : Int32) -> Unit {
  self.as_view().set_foreground_gravity(gravity)
}

///|
/// Applies a tint to the foreground drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] WebView::set_foreground_tint_list(
  self : WebView,
  tint : T?,
) -> Unit {
  self.as_view().set_foreground_tint_list(tint)
}

///|
/// Return the tint applied to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintList()>
pub fn WebView::foreground_tint_list(
  self : WebView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().foreground_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] WebView::set_foreground_tint_mode(
  self : WebView,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_foreground_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] WebView::set_foreground_tint_blend_mode(
  self : WebView,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_foreground_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintMode()>
pub fn WebView::foreground_tint_mode(
  self : WebView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().foreground_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintBlendMode()>
pub fn WebView::foreground_tint_blend_mode(
  self : WebView,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().foreground_tint_blend_mode()
}

///|
/// Draw any foreground content for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawForeground(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] WebView::on_draw_foreground(
  self : WebView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_foreground(canvas)
}

///|
/// Sets the padding. The view may add on the space required to display the scrollbars, depending on the style and visibility of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setPadding(int,%20int,%20int,%20int)>
pub fn WebView::set_padding(
  self : WebView,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_view().set_padding(left, top, right, bottom)
}

///|
/// Sets the relative padding.
/// Docs: <https://developer.android.com/reference/android/view/View#setPaddingRelative(int,%20int,%20int,%20int)>
pub fn WebView::set_padding_relative(
  self : WebView,
  start : Int32,
  top : Int32,
  end : Int32,
  bottom : Int32,
) -> Unit {
  self.as_view().set_padding_relative(start, top, end, bottom)
}

///|
/// A `View` can be inflated from an XML layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSourceLayoutResId()>
pub fn WebView::source_layout_res_id(
  self : WebView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().source_layout_res_id()
}

///|
/// Returns the top padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingTop()>
pub fn WebView::padding_top(self : WebView) -> Int32 {
  self.as_view().padding_top()
}

///|
/// Returns the bottom padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingBottom()>
pub fn WebView::padding_bottom(self : WebView) -> Int32 {
  self.as_view().padding_bottom()
}

///|
/// Returns the left padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingLeft()>
pub fn WebView::padding_left(self : WebView) -> Int32 {
  self.as_view().padding_left()
}

///|
/// Returns the start padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingStart()>
pub fn WebView::padding_start(self : WebView) -> Int32 {
  self.as_view().padding_start()
}

///|
/// Returns the right padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingRight()>
pub fn WebView::padding_right(self : WebView) -> Int32 {
  self.as_view().padding_right()
}

///|
/// Returns the end padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingEnd()>
pub fn WebView::padding_end(self : WebView) -> Int32 {
  self.as_view().padding_end()
}

///|
/// Return if the padding has been set through relative values `#setPaddingRelative(int, int, int, int)` or through
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingRelative()>
pub fn WebView::is_padding_relative(self : WebView) -> Bool {
  self.as_view().is_padding_relative()
}

///|
/// Changes the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setSelected(boolean)>
pub fn WebView::set_selected(self : WebView, selected : Bool) -> Unit {
  self.as_view().set_selected(selected)
}

///|
/// Indicates the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isSelected()>
pub fn WebView::is_selected(self : WebView) -> Bool {
  self.as_view().is_selected()
}

///|
/// Changes the activated state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setActivated(boolean)>
pub fn WebView::set_activated(self : WebView, activated : Bool) -> Unit {
  self.as_view().set_activated(activated)
}

///|
/// Indicates the activation state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isActivated()>
pub fn WebView::is_activated(self : WebView) -> Bool {
  self.as_view().is_activated()
}

///|
/// Returns the ViewTreeObserver for this view's hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTreeObserver()>
pub fn WebView::view_tree_observer(
  self : WebView,
) -> @AndroidView.ViewTreeObserver? {
  self.as_view().view_tree_observer()
}

///|
/// Finds the topmost view in the current view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootView()>
pub fn WebView::root_view(self : WebView) -> @AndroidView.View? {
  self.as_view().root_view()
}

///|
/// Modifies the input matrix such that it maps view-local coordinates to on-screen coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToGlobal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] WebView::transform_matrix_to_global(
  self : WebView,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_global(matrix)
}

///|
/// Modifies the input matrix such that it maps on-screen coordinates to view-local coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToLocal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] WebView::transform_matrix_to_local(
  self : WebView,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_local(matrix)
}

///|
/// Gets the coordinates of this view in the coordinate space of the device screen, irrespective of system decorations and whether the system is in multi-window mode.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationOnScreen(int[])>
pub fn WebView::get_location_on_screen(
  self : WebView,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_on_screen(out_location)
}

///|
/// Gets the coordinates of this view in the coordinate space of the window that contains the view, irrespective of system decorations.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInWindow(int[])>
pub fn WebView::get_location_in_window(
  self : WebView,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_in_window(out_location)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or `null` if the ID is invalid (< 0) or there is no matching view in the hierarchy.
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewById(int)>
pub fn WebView::find_view_by_id(
  self : WebView,
  id : Int32,
) -> @AndroidView.View? {
  self.as_view().find_view_by_id(id)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or throws an IllegalArgumentException if the ID is invalid or there is no matching view
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requireViewById(int)>
pub fn WebView::require_view_by_id(
  self : WebView,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_view().require_view_by_id(id)
}

///|
/// Look for a child view with the given tag.
/// signature: <T:Landroid/view/View;>(Ljava/lang/Object;)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewWithTag(java.lang.Object)>
pub fn[W : @JavaLang.IsObject] WebView::find_view_with_tag(
  self : WebView,
  tag : W,
) -> @AndroidView.View? {
  self.as_view().find_view_with_tag(tag)
}

///|
/// Sets the identifier for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setId(int)>
pub fn WebView::set_id(self : WebView, id : Int32) -> Unit {
  self.as_view().set_id(id)
}

///|
/// Returns this view's identifier.
/// Docs: <https://developer.android.com/reference/android/view/View#getId()>
pub fn WebView::id(self : WebView) -> Int32 {
  self.as_view().id()
}

///|
/// Get the identifier used for this view by the drawing system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getUniqueDrawingId()>
pub fn WebView::unique_drawing_id(
  self : WebView,
) -> Int64 raise @JniRuntime.JniError {
  self.as_view().unique_drawing_id()
}

///|
/// Returns this view's tag.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag()>
pub fn WebView::tag(self : WebView) -> @JavaLang.Object? {
  self.as_view().tag()
}

///|
/// Sets the tag associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WebView::set_tag(
  self : WebView,
  tag : T,
) -> Unit {
  self.as_view().set_tag(tag)
}

///|
/// Returns the tag associated with this view and the specified key.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag(int)>
pub fn WebView::get_tag(self : WebView, key : Int32) -> @JavaLang.Object? {
  self.as_view().get_tag(key)
}

///|
/// Sets a tag associated with this view and a key.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WebView::set_tag_int_object(
  self : WebView,
  key : Int32,
  tag : T,
) -> Unit {
  self.as_view().set_tag_int_object(key, tag)
}

///|
/// Return the offset of the widget's text baseline from the widget's top boundary.
/// Docs: <https://developer.android.com/reference/android/view/View#getBaseline()>
pub fn WebView::baseline(self : WebView) -> Int32 {
  self.as_view().baseline()
}

///|
/// Returns whether the view hierarchy is currently undergoing a layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isInLayout()>
pub fn WebView::is_in_layout(self : WebView) -> Bool {
  self.as_view().is_in_layout()
}

///|
/// Forces this view to be laid out during the next layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#forceLayout()>
pub fn WebView::force_layout(self : WebView) -> Unit {
  self.as_view().force_layout()
}

///|
/// This is called to find out how big a view should be.
/// Docs: <https://developer.android.com/reference/android/view/View#measure(int,%20int)>
pub fn WebView::measure(
  self : WebView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view().measure(width_measure_spec, height_measure_spec)
}

///|
/// This method must be called by `#onMeasure(int, int)` to store the measured width and measured height.
/// Docs: <https://developer.android.com/reference/android/view/View#setMeasuredDimension(int,%20int)>
pub fn WebView::set_measured_dimension(
  self : WebView,
  measured_width : Int32,
  measured_height : Int32,
) -> Unit {
  self.as_view().set_measured_dimension(measured_width, measured_height)
}

///|
/// Returns the suggested minimum height that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumHeight()>
pub fn WebView::suggested_minimum_height(self : WebView) -> Int32 {
  self.as_view().suggested_minimum_height()
}

///|
/// Returns the suggested minimum width that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumWidth()>
pub fn WebView::suggested_minimum_width(self : WebView) -> Int32 {
  self.as_view().suggested_minimum_width()
}

///|
/// Returns the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumHeight()>
pub fn WebView::minimum_height(self : WebView) -> Int32 {
  self.as_view().minimum_height()
}

///|
/// Sets the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumHeight(int)>
pub fn WebView::set_minimum_height(self : WebView, min_height : Int32) -> Unit {
  self.as_view().set_minimum_height(min_height)
}

///|
/// Returns the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumWidth()>
pub fn WebView::minimum_width(self : WebView) -> Int32 {
  self.as_view().minimum_width()
}

///|
/// Sets the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumWidth(int)>
pub fn WebView::set_minimum_width(self : WebView, min_width : Int32) -> Unit {
  self.as_view().set_minimum_width(min_width)
}

///|
/// Get the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAnimation()>
pub fn WebView::animation(self : WebView) -> @JniRuntime.JObject? {
  self.as_view().animation()
}

///|
/// Start the specified animation now.
/// Docs: <https://developer.android.com/reference/android/view/View#startAnimation(android.view.animation.Animation)>
pub fn WebView::start_animation(
  self : WebView,
  animation : @JniRuntime.JObject,
) -> Unit {
  self.as_view().start_animation(animation)
}

///|
/// Cancels any animations for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#clearAnimation()>
pub fn WebView::clear_animation(self : WebView) -> Unit {
  self.as_view().clear_animation()
}

///|
/// Sets the next animation to play for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAnimation(android.view.animation.Animation)>
pub fn WebView::set_animation(
  self : WebView,
  animation : @JniRuntime.JObject,
) -> Unit {
  self.as_view().set_animation(animation)
}

///|
/// Invoked by a parent ViewGroup to notify the start of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationStart()>
pub fn WebView::on_animation_start(self : WebView) -> Unit {
  self.as_view().on_animation_start()
}

///|
/// Invoked by a parent ViewGroup to notify the end of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationEnd()>
pub fn WebView::on_animation_end(self : WebView) -> Unit {
  self.as_view().on_animation_end()
}

///|
/// Invoked if there is a Transform that involves alpha.
/// Docs: <https://developer.android.com/reference/android/view/View#onSetAlpha(int)>
pub fn WebView::on_set_alpha(self : WebView, alpha : Int32) -> Bool {
  self.as_view().on_set_alpha(alpha)
}

///|
/// Play a sound effect for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#playSoundEffect(int)>
pub fn WebView::play_sound_effect(
  self : WebView,
  sound_constant : Int32,
) -> Unit {
  self.as_view().play_sound_effect(sound_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int)>
pub fn WebView::perform_haptic_feedback(
  self : WebView,
  feedback_constant : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback(feedback_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int,%20int)>
pub fn WebView::perform_haptic_feedback_int(
  self : WebView,
  feedback_constant : Int32,
  flags : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback_int(feedback_constant, flags)
}

///|
/// Request that the visibility of the status bar or other screen/window decorations be changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemUiVisibility(int)>
pub fn WebView::set_system_ui_visibility(
  self : WebView,
  visibility : Int32,
) -> Unit {
  self.as_view().set_system_ui_visibility(visibility)
}

///|
/// Returns the last `#setSystemUiVisibility(int)` that this view has requested.
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemUiVisibility()>
pub fn WebView::system_ui_visibility(self : WebView) -> Int32 {
  self.as_view().system_ui_visibility()
}

///|
/// Returns the current system UI visibility that is currently set for the entire window.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowSystemUiVisibility()>
pub fn WebView::window_system_ui_visibility(self : WebView) -> Int32 {
  self.as_view().window_system_ui_visibility()
}

///|
/// Override to find out when the window's requested system UI visibility has changed, that is the value returned by `#getWindowSystemUiVisibility()`.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowSystemUiVisibilityChanged(int)>
pub fn WebView::on_window_system_ui_visibility_changed(
  self : WebView,
  visible : Int32,
) -> Unit {
  self.as_view().on_window_system_ui_visibility_changed(visible)
}

///|
/// Set a listener to receive callbacks when the visibility of the system bar changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnSystemUiVisibilityChangeListener(android.view.View.OnSystemUiVisibilityChangeListener)>
pub fn[T : @AndroidView.IsView_OnSystemUiVisibilityChangeListener] WebView::set_on_system_ui_visibility_change_listener(
  self : WebView,
  l : T,
) -> Unit {
  self.as_view().set_on_system_ui_visibility_change_listener(l)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#startDrag(android.content.ClipData,%20android.view.View.DragShadowBuilder,%20java.lang.Object,%20int)>
pub fn[
  T0 : @AndroidContent.IsClipData,
  T1 : @AndroidView.IsView_DragShadowBuilder,
  T2 : @JavaLang.IsObject,
] WebView::start_drag(
  self : WebView,
  data : T0,
  shadow_builder : T1,
  my_local_state : T2,
  flags : Int32,
) -> Bool {
  self.as_view().start_drag(data, shadow_builder, my_local_state, flags)
}

///|
/// Starts a drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#startDragAndDrop(android.content.ClipData,%20android.view.View.DragShadowBuilder,%20java.lang.Object,%20int)>
pub fn[
  T0 : @AndroidContent.IsClipData,
  T1 : @AndroidView.IsView_DragShadowBuilder,
  T2 : @JavaLang.IsObject,
] WebView::start_drag_and_drop(
  self : WebView,
  data : T0,
  shadow_builder : T1,
  my_local_state : T2,
  flags : Int32,
) -> Bool {
  self
  .as_view()
  .start_drag_and_drop(data, shadow_builder, my_local_state, flags)
}

///|
/// Cancels an ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelDragAndDrop()>
pub fn WebView::cancel_drag_and_drop(self : WebView) -> Unit {
  self.as_view().cancel_drag_and_drop()
}

///|
/// Updates the drag shadow for the ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#updateDragShadow(android.view.View.DragShadowBuilder)>
pub fn[T : @AndroidView.IsView_DragShadowBuilder] WebView::update_drag_shadow(
  self : WebView,
  shadow_builder : T,
) -> Unit {
  self.as_view().update_drag_shadow(shadow_builder)
}

///|
/// Scroll the view with standard behavior for scrolling beyond the normal content boundaries.
/// Docs: <https://developer.android.com/reference/android/view/View#overScrollBy(int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20boolean)>
pub fn WebView::over_scroll_by(
  self : WebView,
  delta_x : Int32,
  delta_y : Int32,
  scroll_x : Int32,
  scroll_y : Int32,
  scroll_range_x : Int32,
  scroll_range_y : Int32,
  max_over_scroll_x : Int32,
  max_over_scroll_y : Int32,
  is_touch_event : Bool,
) -> Bool {
  self
  .as_view()
  .over_scroll_by(
    delta_x, delta_y, scroll_x, scroll_y, scroll_range_x, scroll_range_y, max_over_scroll_x,
    max_over_scroll_y, is_touch_event,
  )
}

///|
/// Returns the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOverScrollMode()>
pub fn WebView::over_scroll_mode(self : WebView) -> Int32 {
  self.as_view().over_scroll_mode()
}

///|
/// Enable or disable nested scrolling for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setNestedScrollingEnabled(boolean)>
pub fn WebView::set_nested_scrolling_enabled(
  self : WebView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_nested_scrolling_enabled(enabled)
}

///|
/// Returns true if nested scrolling is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isNestedScrollingEnabled()>
pub fn WebView::is_nested_scrolling_enabled(self : WebView) -> Bool {
  self.as_view().is_nested_scrolling_enabled()
}

///|
/// Begin a nestable scroll operation along the given axes.
/// Docs: <https://developer.android.com/reference/android/view/View#startNestedScroll(int)>
pub fn WebView::start_nested_scroll(self : WebView, axes : Int32) -> Bool {
  self.as_view().start_nested_scroll(axes)
}

///|
/// Stop a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#stopNestedScroll()>
pub fn WebView::stop_nested_scroll(self : WebView) -> Unit {
  self.as_view().stop_nested_scroll()
}

///|
/// Returns true if this view has a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#hasNestedScrollingParent()>
pub fn WebView::has_nested_scrolling_parent(self : WebView) -> Bool {
  self.as_view().has_nested_scrolling_parent()
}

///|
/// Dispatch one step of a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[])>
pub fn WebView::dispatch_nested_scroll(
  self : WebView,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  self
  .as_view()
  .dispatch_nested_scroll(
    dx_consumed, dy_consumed, dx_unconsumed, dy_unconsumed, offset_in_window,
  )
}

///|
/// Dispatch one step of a nested scroll in progress before this view consumes any portion of it.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreScroll(int,%20int,%20int[],%20int[])>
pub fn WebView::dispatch_nested_pre_scroll(
  self : WebView,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray?,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  self.as_view().dispatch_nested_pre_scroll(dx, dy, consumed, offset_in_window)
}

///|
/// Dispatch a fling to a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedFling(float,%20float,%20boolean)>
pub fn WebView::dispatch_nested_fling(
  self : WebView,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  self.as_view().dispatch_nested_fling(velocity_x, velocity_y, consumed)
}

///|
/// Dispatch a fling to a nested scrolling parent before it is processed by this view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreFling(float,%20float)>
pub fn WebView::dispatch_nested_pre_fling(
  self : WebView,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  self.as_view().dispatch_nested_pre_fling(velocity_x, velocity_y)
}

///|
/// Set the text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextDirection(int)>
pub fn WebView::set_text_direction(
  self : WebView,
  text_direction : Int32,
) -> Unit {
  self.as_view().set_text_direction(text_direction)
}

///|
/// Set the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextAlignment(int)>
pub fn WebView::set_text_alignment(
  self : WebView,
  text_alignment : Int32,
) -> Unit {
  self.as_view().set_text_alignment(text_alignment)
}

///|
/// Set the pointer icon to be used for a mouse pointer in the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPointerIcon(android.view.PointerIcon)>
pub fn[T : @AndroidView.IsPointerIcon] WebView::set_pointer_icon(
  self : WebView,
  pointer_icon : T,
) -> Unit {
  self.as_view().set_pointer_icon(pointer_icon)
}

///|
/// Gets the mouse pointer icon for the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPointerIcon()>
pub fn WebView::pointer_icon(self : WebView) -> @AndroidView.PointerIcon? {
  self.as_view().pointer_icon()
}

///|
/// Checks pointer capture status.
/// Docs: <https://developer.android.com/reference/android/view/View#hasPointerCapture()>
pub fn WebView::has_pointer_capture(self : WebView) -> Bool {
  self.as_view().has_pointer_capture()
}

///|
/// Requests pointer capture mode.
/// Docs: <https://developer.android.com/reference/android/view/View#requestPointerCapture()>
pub fn WebView::request_pointer_capture(self : WebView) -> Unit {
  self.as_view().request_pointer_capture()
}

///|
/// Releases the pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#releasePointerCapture()>
pub fn WebView::release_pointer_capture(self : WebView) -> Unit {
  self.as_view().release_pointer_capture()
}

///|
/// Called when the window has just acquired or lost pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#onPointerCaptureChange(boolean)>
pub fn WebView::on_pointer_capture_change(
  self : WebView,
  has_capture : Bool,
) -> Unit {
  self.as_view().on_pointer_capture_change(has_capture)
}

///|
/// Implement this method to handle captured pointer events
/// Docs: <https://developer.android.com/reference/android/view/View#onCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] WebView::on_captured_pointer_event(
  self : WebView,
  event : T,
) -> Bool {
  self.as_view().on_captured_pointer_event(event)
}

///|
/// Set a listener to receive callbacks when the pointer capture state of a view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCapturedPointerListener(android.view.View.OnCapturedPointerListener)>
pub fn[T : @AndroidView.IsView_OnCapturedPointerListener] WebView::set_on_captured_pointer_listener(
  self : WebView,
  l : T,
) -> Unit {
  self.as_view().set_on_captured_pointer_listener(l)
}

///|
/// This method returns a ViewPropertyAnimator object, which can be used to animate specific properties on this View.
/// Docs: <https://developer.android.com/reference/android/view/View#animate()>
pub fn WebView::animate(self : WebView) -> @AndroidView.ViewPropertyAnimator? {
  self.as_view().animate()
}

///|
/// Sets the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionName(java.lang.String)>
pub fn WebView::set_transition_name(
  self : WebView,
  transition_name : String,
) -> Unit {
  self.as_view().set_transition_name(transition_name)
}

///|
/// Returns the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionName()>
pub fn WebView::transition_name(self : WebView) -> String? {
  self.as_view().transition_name()
}

///|
/// Returns the current scroll capture hint for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollCaptureHint()>
pub fn WebView::scroll_capture_hint(
  self : WebView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().scroll_capture_hint()
}

///|
/// Sets the scroll capture hint for this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureHint(int)>
pub fn WebView::set_scroll_capture_hint(
  self : WebView,
  hint : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_hint(hint)
}

///|
/// Sets the callback to receive scroll capture requests.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureCallback(android.view.ScrollCaptureCallback)>
pub fn[T : @AndroidView.IsScrollCaptureCallback] WebView::set_scroll_capture_callback(
  self : WebView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_callback(callback)
}

///|
/// Called when scroll capture is requested, to search for appropriate content to scroll.
/// signature: (Landroid/graphics/Rect;Landroid/graphics/Point;Ljava/util/function/Consumer<Landroid/view/ScrollCaptureTarget;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onScrollCaptureSearch(android.graphics.Rect,%20android.graphics.Point,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidGraphics.IsRect,
  T1 : @AndroidGraphics.IsPoint,
  T2 : @JavaUtilFunction.IsConsumer,
] WebView::on_scroll_capture_search(
  self : WebView,
  local_visible_rect : T0,
  window_offset : T1,
  targets : T2,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .on_scroll_capture_search(local_visible_rect, window_offset, targets)
}

///|
/// Sets the tooltip text which will be displayed in a small popup next to the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTooltipText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] WebView::set_tooltip_text(
  self : WebView,
  tooltip_text : T,
) -> Unit {
  self.as_view().set_tooltip_text(tooltip_text)
}

///|
/// Returns the view's tooltip text.
/// Docs: <https://developer.android.com/reference/android/view/View#getTooltipText()>
pub fn WebView::tooltip_text(self : WebView) -> @JavaLang.CharSequence? {
  self.as_view().tooltip_text()
}

///|
/// Adds a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#addOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] WebView::add_on_unhandled_key_event_listener(
  self : WebView,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().add_on_unhandled_key_event_listener(listener)
}

///|
/// Removes a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] WebView::remove_on_unhandled_key_event_listener(
  self : WebView,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().remove_on_unhandled_key_event_listener(listener)
}

///|
/// Sets whether this view is a credential for Credential Manager purposes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsCredential(boolean)>
pub fn WebView::set_is_credential(
  self : WebView,
  is_credential : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_credential(is_credential)
}

///|
/// Gets the mode for determining whether this view is a credential.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isCredential()>
pub fn WebView::is_credential(
  self : WebView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_credential()
}

///|
/// Set whether this view enables automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutoHandwritingEnabled(boolean)>
pub fn WebView::set_auto_handwriting_enabled(
  self : WebView,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_auto_handwriting_enabled(enabled)
}

///|
/// Return whether the View allows automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAutoHandwritingEnabled()>
pub fn WebView::is_auto_handwriting_enabled(
  self : WebView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_auto_handwriting_enabled()
}

///|
/// Collects a `ViewTranslationRequest` which represents the content to be translated in the view.
/// signature: ([ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateViewTranslationRequest(int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] WebView::on_create_view_translation_request(
  self : WebView,
  supported_formats : @JniRuntime.JIntArray,
  requests_collector : T,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .on_create_view_translation_request(supported_formats, requests_collector)
}

///|
/// Sets a `ViewTranslationCallback` that is used to display/hide the translated information.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setViewTranslationCallback(android.view.translation.ViewTranslationCallback)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationCallback] WebView::set_view_translation_callback(
  self : WebView,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_view_translation_callback(callback)
}

///|
/// Clear the `ViewTranslationCallback` from this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearViewTranslationCallback()>
pub fn WebView::clear_view_translation_callback(
  self : WebView,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_view_translation_callback()
}

///|
/// Returns the `ViewTranslationResponse` associated with this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTranslationResponse()>
pub fn WebView::view_translation_response(
  self : WebView,
) -> @AndroidViewTranslation.ViewTranslationResponse? raise @JniRuntime.JniError {
  self.as_view().view_translation_response()
}

///|
/// Called when the content from `View#onCreateViewTranslationRequest` had been translated by the TranslationService.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onViewTranslationResponse(android.view.translation.ViewTranslationResponse)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationResponse] WebView::on_view_translation_response(
  self : WebView,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_view_translation_response(response)
}

///|
/// Called to generate a `DisplayHash` for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#generateDisplayHash(java.lang.String,%20android.graphics.Rect,%20java.util.concurrent.Executor,%20android.view.displayhash.DisplayHashResultCallback)>
pub fn[
  T1 : @AndroidGraphics.IsRect,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidViewDisplayhash.IsDisplayHashResultCallback,
] WebView::generate_display_hash(
  self : WebView,
  hash_algorithm : String,
  bounds : T1?,
  executor : T2,
  callback : T3,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .generate_display_hash(hash_algorithm, bounds, executor, callback)
}

///|
/// The AttachedSurfaceControl itself is not a View, it is just the interface to the windowing-system object that contains the entire view hierarchy.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRootSurfaceControl()>
pub fn WebView::root_surface_control(
  self : WebView,
) -> @AndroidView.AttachedSurfaceControl? raise @JniRuntime.JniError {
  self.as_view().root_surface_control()
}

///|
/// Set the current velocity of the View, we only track positive value.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setFrameContentVelocity(float)>
pub fn WebView::set_frame_content_velocity(
  self : WebView,
  pixels_per_second : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_frame_content_velocity(pixels_per_second)
}

///|
/// Get the current velocity of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getFrameContentVelocity()>
pub fn WebView::frame_content_velocity(
  self : WebView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().frame_content_velocity()
}

///|
/// You can set the preferred frame rate for a View using a positive number or by specifying the preferred frame rate category using constants, including REQUESTED_FRAME_RATE_CATEGORY_NO_PREFERENCE,
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRequestedFrameRate(float)>
pub fn WebView::set_requested_frame_rate(
  self : WebView,
  frame_rate : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_requested_frame_rate(frame_rate)
}

///|
/// Get the current preferred frame rate of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRequestedFrameRate()>
pub fn WebView::requested_frame_rate(
  self : WebView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().requested_frame_rate()
}
