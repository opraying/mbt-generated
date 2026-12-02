/// An `AccessibilityDelegate` intended to be set on an `EditText` or TextInputEditText} with TextInputLayout#setTextInputAccessibilityDelegate(TextInputLayout.AccessibilityDelegate)} to provide
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout.AccessibilityDelegate>
/// java: com.google.android.material.textfield.TextInputLayout$AccessibilityDelegate
pub struct TextInputLayout_AccessibilityDelegate(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for TextInputLayout_AccessibilityDelegate with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for TextInputLayout_AccessibilityDelegate with from_jobject(obj) {
  TextInputLayout_AccessibilityDelegate(obj)
}

pub impl @JniRuntime.JavaObject for TextInputLayout_AccessibilityDelegate with static_class_name() {
  Some(b"com/google/android/material/textfield/TextInputLayout$AccessibilityDelegate")
}

pub impl Eq for TextInputLayout_AccessibilityDelegate with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for TextInputLayout_AccessibilityDelegate with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for TextInputLayout_AccessibilityDelegate with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend TextInputLayout_AccessibilityDelegate with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend TextInputLayout_AccessibilityDelegate with Eq::{equal, not_equal}

pub extend TextInputLayout_AccessibilityDelegate with Hash::{hash_combine, hash}

pub extend TextInputLayout_AccessibilityDelegate with Show::{output, to_string}

pub impl @debug.Debug for TextInputLayout_AccessibilityDelegate with to_repr(self) {
  @debug.Repr::opaque_("TextInputLayout_AccessibilityDelegate", @debug.Repr::literal(self.0.to_string()))
}

pub extend TextInputLayout_AccessibilityDelegate with @debug.Debug::{to_repr}

pub(open) trait IsTextInputLayout_AccessibilityDelegate {
  as_text_input_layout_accessibility_delegate(Self) -> TextInputLayout_AccessibilityDelegate
}

pub impl IsTextInputLayout_AccessibilityDelegate for TextInputLayout_AccessibilityDelegate with as_text_input_layout_accessibility_delegate(self) {
  self
}

pub extend TextInputLayout_AccessibilityDelegate with IsTextInputLayout_AccessibilityDelegate::{as_text_input_layout_accessibility_delegate}

pub impl @AndroidxCoreView.IsAccessibilityDelegateCompat for TextInputLayout_AccessibilityDelegate with as_accessibility_delegate_compat(self) {
  @AndroidxCoreView.AccessibilityDelegateCompat::from_jobject(self.0)
}

pub extend TextInputLayout_AccessibilityDelegate with @AndroidxCoreView.IsAccessibilityDelegateCompat::{as_accessibility_delegate_compat}

pub impl @JavaLang.IsObject for TextInputLayout_AccessibilityDelegate with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend TextInputLayout_AccessibilityDelegate with @JavaLang.IsObject::{as_object}

let m_text_input_layout_accessibility_delegate__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"com/google/android/material/textfield/TextInputLayout$AccessibilityDelegate", b"<init>", b"(Lcom/google/android/material/textfield/TextInputLayout;)V", false)
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout.AccessibilityDelegate#AccessibilityDelegate(com.google.android.material.textfield.TextInputLayout)>
pub fn[T : IsTextInputLayout] TextInputLayout_AccessibilityDelegate::new(layout : T) -> TextInputLayout_AccessibilityDelegate {
  let made = m_text_input_layout_accessibility_delegate__new.invoke_new_obj(layout.as_text_input_layout().as_jobject())
  match made {
    Some(obj) => TextInputLayout_AccessibilityDelegate::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextInputLayout_AccessibilityDelegate::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_text_input_layout_accessibility_delegate__on_initialize_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"com/google/android/material/textfield/TextInputLayout$AccessibilityDelegate", b"onInitializeAccessibilityNodeInfo", b"(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V", false)
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout.AccessibilityDelegate#onInitializeAccessibilityNodeInfo(android.view.View,%20androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat] TextInputLayout_AccessibilityDelegate::on_initialize_accessibility_node_info(self : TextInputLayout_AccessibilityDelegate, host : T0, info : T1) -> Unit {
  let args = m_text_input_layout_accessibility_delegate__on_initialize_accessibility_node_info.borrow_args(2)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = info.as_accessibility_node_info_compat().as_jobject()
  args.set_obj(1, held1)
  m_text_input_layout_accessibility_delegate__on_initialize_accessibility_node_info.invoke_void(self.0, args)
  m_text_input_layout_accessibility_delegate__on_initialize_accessibility_node_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_text_input_layout_accessibility_delegate__on_populate_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"com/google/android/material/textfield/TextInputLayout$AccessibilityDelegate", b"onPopulateAccessibilityEvent", b"(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V", false)
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout.AccessibilityDelegate#onPopulateAccessibilityEvent(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidViewAccessibility.IsAccessibilityEvent] TextInputLayout_AccessibilityDelegate::on_populate_accessibility_event(self : TextInputLayout_AccessibilityDelegate, host : T0, event : T1) -> Unit {
  let args = m_text_input_layout_accessibility_delegate__on_populate_accessibility_event.borrow_args(2)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_accessibility_event().as_jobject()
  args.set_obj(1, held1)
  m_text_input_layout_accessibility_delegate__on_populate_accessibility_event.invoke_void(self.0, args)
  m_text_input_layout_accessibility_delegate__on_populate_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] TextInputLayout_AccessibilityDelegate::cast(obj : T) -> TextInputLayout_AccessibilityDelegate? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Sends an accessibility event of the given type.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#sendAccessibilityEvent(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] TextInputLayout_AccessibilityDelegate::send_accessibility_event(self : TextInputLayout_AccessibilityDelegate, host : T, event_type : Int) -> Unit {
  self.as_accessibility_delegate_compat().send_accessibility_event(host, event_type)
}

/// Sends an accessibility event.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#sendAccessibilityEventUnchecked(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidViewAccessibility.IsAccessibilityEvent] TextInputLayout_AccessibilityDelegate::send_accessibility_event_unchecked(self : TextInputLayout_AccessibilityDelegate, host : T0, event : T1) -> Unit {
  self.as_accessibility_delegate_compat().send_accessibility_event_unchecked(host, event)
}

/// Dispatches an `AccessibilityEvent` to the host `View` first and then to its children for adding their text content to the event.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#dispatchPopulateAccessibilityEvent(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidViewAccessibility.IsAccessibilityEvent] TextInputLayout_AccessibilityDelegate::dispatch_populate_accessibility_event(self : TextInputLayout_AccessibilityDelegate, host : T0, event : T1) -> Bool {
  self.as_accessibility_delegate_compat().dispatch_populate_accessibility_event(host, event)
}

/// Initializes an `AccessibilityEvent` with information about the the host View which is the event source.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#onInitializeAccessibilityEvent(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidViewAccessibility.IsAccessibilityEvent] TextInputLayout_AccessibilityDelegate::on_initialize_accessibility_event(self : TextInputLayout_AccessibilityDelegate, host : T0, event : T1) -> Unit {
  self.as_accessibility_delegate_compat().on_initialize_accessibility_event(host, event)
}

/// Called when a child of the host View has requested sending an `AccessibilityEvent` and gives an opportunity to the parent (the host) to augment the event.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#onRequestSendAccessibilityEvent(android.view.ViewGroup,%20android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T0 : @AndroidView.IsViewGroup, T1 : @AndroidView.IsView, T2 : @AndroidViewAccessibility.IsAccessibilityEvent] TextInputLayout_AccessibilityDelegate::on_request_send_accessibility_event(self : TextInputLayout_AccessibilityDelegate, host : T0, child : T1, event : T2) -> Bool {
  self.as_accessibility_delegate_compat().on_request_send_accessibility_event(host, child, event)
}

/// Gets the provider for managing a virtual view hierarchy rooted at this View and reported to `AccessibilityService`s that explore the window content.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#getAccessibilityNodeProvider(android.view.View)>
pub fn[T : @AndroidView.IsView] TextInputLayout_AccessibilityDelegate::get_accessibility_node_provider(self : TextInputLayout_AccessibilityDelegate, host : T) -> @AndroidxCoreViewAccessibility.AccessibilityNodeProviderCompat? {
  self.as_accessibility_delegate_compat().get_accessibility_node_provider(host)
}

/// Performs the specified accessibility action on the view.
/// Docs: <https://developer.android.com/reference/androidx/core/view/AccessibilityDelegateCompat#performAccessibilityAction(android.view.View,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidOs.IsBundle] TextInputLayout_AccessibilityDelegate::perform_accessibility_action(self : TextInputLayout_AccessibilityDelegate, host : T0, action : Int, args_ : T2?) -> Bool {
  self.as_accessibility_delegate_compat().perform_accessibility_action(host, action, args_)
}

