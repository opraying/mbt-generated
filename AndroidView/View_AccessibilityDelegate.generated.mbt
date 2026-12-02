/// This class represents a delegate that can be registered in a `View` to enhance accessibility support via composition rather via inheritance.
/// Docs: <https://developer.android.com/reference/android/view/View.AccessibilityDelegate>
/// java: android.view.View$AccessibilityDelegate
pub struct View_AccessibilityDelegate(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for View_AccessibilityDelegate with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for View_AccessibilityDelegate with from_jobject(obj) {
  View_AccessibilityDelegate(obj)
}

pub impl @JniRuntime.JavaObject for View_AccessibilityDelegate with static_class_name() {
  Some(b"android/view/View$AccessibilityDelegate")
}

pub impl Eq for View_AccessibilityDelegate with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for View_AccessibilityDelegate with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for View_AccessibilityDelegate with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend View_AccessibilityDelegate with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend View_AccessibilityDelegate with Eq::{equal, not_equal}

pub extend View_AccessibilityDelegate with Hash::{hash_combine, hash}

pub extend View_AccessibilityDelegate with Show::{output, to_string}

pub impl @debug.Debug for View_AccessibilityDelegate with to_repr(self) {
  @debug.Repr::opaque_("View_AccessibilityDelegate", @debug.Repr::literal(self.0.to_string()))
}

pub extend View_AccessibilityDelegate with @debug.Debug::{to_repr}

pub(open) trait IsView_AccessibilityDelegate {
  as_view_accessibility_delegate(Self) -> View_AccessibilityDelegate
}

pub impl IsView_AccessibilityDelegate for View_AccessibilityDelegate with as_view_accessibility_delegate(self) {
  self
}

pub extend View_AccessibilityDelegate with IsView_AccessibilityDelegate::{as_view_accessibility_delegate}

pub impl @JavaLang.IsObject for View_AccessibilityDelegate with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend View_AccessibilityDelegate with @JavaLang.IsObject::{as_object}

let m_view_accessibility_delegate__add_extra_data_to_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/View$AccessibilityDelegate", b"addExtraDataToAccessibilityNodeInfo", b"(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Landroid/os/Bundle;)V", false)
/// Adds extra data to an `AccessibilityNodeInfo` based on an explicit request for the additional data.
/// Docs: <https://developer.android.com/reference/android/view/View.AccessibilityDelegate#addExtraDataToAccessibilityNodeInfo(android.view.View,%20android.view.accessibility.AccessibilityNodeInfo,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : IsView, T3 : @AndroidOs.IsBundle] View_AccessibilityDelegate::add_extra_data_to_accessibility_node_info(self : View_AccessibilityDelegate, host : T0, info : @JniRuntime.JObject, extra_data_key : String, arguments : T3?) -> Unit {
  let args = m_view_accessibility_delegate__add_extra_data_to_accessibility_node_info.borrow_args(4)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = info.as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, extra_data_key)
  let held3 = match arguments {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(3, held3)
  m_view_accessibility_delegate__add_extra_data_to_accessibility_node_info.invoke_void(self.0, args)
  args.drop_locals()
  m_view_accessibility_delegate__add_extra_data_to_accessibility_node_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

let m_view_accessibility_delegate__dispatch_populate_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/View$AccessibilityDelegate", b"dispatchPopulateAccessibilityEvent", b"(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z", false)
/// Dispatches an `AccessibilityEvent` to the host `View` first and then to its children for adding their text content to the event.
/// Docs: <https://developer.android.com/reference/android/view/View.AccessibilityDelegate#dispatchPopulateAccessibilityEvent(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T : IsView] View_AccessibilityDelegate::dispatch_populate_accessibility_event(self : View_AccessibilityDelegate, host : T, event : @JniRuntime.JObject) -> Bool {
  let args = m_view_accessibility_delegate__dispatch_populate_accessibility_event.borrow_args(2)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_jobject()
  args.set_obj(1, held1)
  let value = m_view_accessibility_delegate__dispatch_populate_accessibility_event.invoke_bool(self.0, args)
  m_view_accessibility_delegate__dispatch_populate_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

let m_view_accessibility_delegate__get_accessibility_node_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/View$AccessibilityDelegate", b"getAccessibilityNodeProvider", b"(Landroid/view/View;)Landroid/view/accessibility/AccessibilityNodeProvider;", false)
/// Gets the provider for managing a virtual view hierarchy rooted at this View and reported to `android.accessibilityservice.AccessibilityService`s that explore the window content.
/// Docs: <https://developer.android.com/reference/android/view/View.AccessibilityDelegate#getAccessibilityNodeProvider(android.view.View)>
pub fn[T : IsView] View_AccessibilityDelegate::get_accessibility_node_provider(self : View_AccessibilityDelegate, host : T) -> @JniRuntime.JObject? {
  let value = m_view_accessibility_delegate__get_accessibility_node_provider.invoke_obj_obj(self.0, host.as_view().as_jobject())
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_view_accessibility_delegate__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/View$AccessibilityDelegate", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/view/View.AccessibilityDelegate#AccessibilityDelegate()>
pub fn View_AccessibilityDelegate::new() -> View_AccessibilityDelegate {
  let made = m_view_accessibility_delegate__new.invoke_new_0()
  match made {
    Some(obj) => View_AccessibilityDelegate::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      View_AccessibilityDelegate::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_view_accessibility_delegate__on_initialize_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/View$AccessibilityDelegate", b"onInitializeAccessibilityEvent", b"(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V", false)
/// Initializes an `AccessibilityEvent` with information about the the host View which is the event source.
/// Docs: <https://developer.android.com/reference/android/view/View.AccessibilityDelegate#onInitializeAccessibilityEvent(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T : IsView] View_AccessibilityDelegate::on_initialize_accessibility_event(self : View_AccessibilityDelegate, host : T, event : @JniRuntime.JObject) -> Unit {
  let args = m_view_accessibility_delegate__on_initialize_accessibility_event.borrow_args(2)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_jobject()
  args.set_obj(1, held1)
  m_view_accessibility_delegate__on_initialize_accessibility_event.invoke_void(self.0, args)
  m_view_accessibility_delegate__on_initialize_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_view_accessibility_delegate__on_initialize_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/View$AccessibilityDelegate", b"onInitializeAccessibilityNodeInfo", b"(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V", false)
/// Initializes an `AccessibilityNodeInfo` with information about the host view.
/// Docs: <https://developer.android.com/reference/android/view/View.AccessibilityDelegate#onInitializeAccessibilityNodeInfo(android.view.View,%20android.view.accessibility.AccessibilityNodeInfo)>
pub fn[T : IsView] View_AccessibilityDelegate::on_initialize_accessibility_node_info(self : View_AccessibilityDelegate, host : T, info : @JniRuntime.JObject) -> Unit {
  let args = m_view_accessibility_delegate__on_initialize_accessibility_node_info.borrow_args(2)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = info.as_jobject()
  args.set_obj(1, held1)
  m_view_accessibility_delegate__on_initialize_accessibility_node_info.invoke_void(self.0, args)
  m_view_accessibility_delegate__on_initialize_accessibility_node_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_view_accessibility_delegate__on_populate_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/View$AccessibilityDelegate", b"onPopulateAccessibilityEvent", b"(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V", false)
/// Gives a chance to the host View to populate the accessibility event with its text content.
/// Docs: <https://developer.android.com/reference/android/view/View.AccessibilityDelegate#onPopulateAccessibilityEvent(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T : IsView] View_AccessibilityDelegate::on_populate_accessibility_event(self : View_AccessibilityDelegate, host : T, event : @JniRuntime.JObject) -> Unit {
  let args = m_view_accessibility_delegate__on_populate_accessibility_event.borrow_args(2)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_jobject()
  args.set_obj(1, held1)
  m_view_accessibility_delegate__on_populate_accessibility_event.invoke_void(self.0, args)
  m_view_accessibility_delegate__on_populate_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_view_accessibility_delegate__on_request_send_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/View$AccessibilityDelegate", b"onRequestSendAccessibilityEvent", b"(Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z", false)
/// Called when a child of the host View has requested sending an `AccessibilityEvent` and gives an opportunity to the parent (the host) to augment the event.
/// Docs: <https://developer.android.com/reference/android/view/View.AccessibilityDelegate#onRequestSendAccessibilityEvent(android.view.ViewGroup,%20android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T0 : IsViewGroup, T1 : IsView] View_AccessibilityDelegate::on_request_send_accessibility_event(self : View_AccessibilityDelegate, host : T0, child : T1, event : @JniRuntime.JObject) -> Bool {
  let args = m_view_accessibility_delegate__on_request_send_accessibility_event.borrow_args(3)
  let held0 = host.as_view_group().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = event.as_jobject()
  args.set_obj(2, held2)
  let value = m_view_accessibility_delegate__on_request_send_accessibility_event.invoke_bool(self.0, args)
  m_view_accessibility_delegate__on_request_send_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

let m_view_accessibility_delegate__perform_accessibility_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/View$AccessibilityDelegate", b"performAccessibilityAction", b"(Landroid/view/View;ILandroid/os/Bundle;)Z", false)
/// Performs the specified accessibility action on the view.
/// Docs: <https://developer.android.com/reference/android/view/View.AccessibilityDelegate#performAccessibilityAction(android.view.View,%20int,%20android.os.Bundle)>
pub fn[T0 : IsView, T2 : @AndroidOs.IsBundle] View_AccessibilityDelegate::perform_accessibility_action(self : View_AccessibilityDelegate, host : T0, action : Int, args_ : T2?) -> Bool {
  let args = m_view_accessibility_delegate__perform_accessibility_action.borrow_args(3)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, action)
  let held2 = match args_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_view_accessibility_delegate__perform_accessibility_action.invoke_bool(self.0, args)
  m_view_accessibility_delegate__perform_accessibility_action.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

let m_view_accessibility_delegate__send_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/View$AccessibilityDelegate", b"sendAccessibilityEvent", b"(Landroid/view/View;I)V", false)
/// Sends an accessibility event of the given type.
/// Docs: <https://developer.android.com/reference/android/view/View.AccessibilityDelegate#sendAccessibilityEvent(android.view.View,%20int)>
pub fn[T : IsView] View_AccessibilityDelegate::send_accessibility_event(self : View_AccessibilityDelegate, host : T, event_type : Int) -> Unit {
  let args = m_view_accessibility_delegate__send_accessibility_event.borrow_args(2)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, event_type)
  m_view_accessibility_delegate__send_accessibility_event.invoke_void(self.0, args)
  m_view_accessibility_delegate__send_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
}

let m_view_accessibility_delegate__send_accessibility_event_unchecked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/View$AccessibilityDelegate", b"sendAccessibilityEventUnchecked", b"(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V", false)
/// Sends an accessibility event.
/// Docs: <https://developer.android.com/reference/android/view/View.AccessibilityDelegate#sendAccessibilityEventUnchecked(android.view.View,%20android.view.accessibility.AccessibilityEvent)>
pub fn[T : IsView] View_AccessibilityDelegate::send_accessibility_event_unchecked(self : View_AccessibilityDelegate, host : T, event : @JniRuntime.JObject) -> Unit {
  let args = m_view_accessibility_delegate__send_accessibility_event_unchecked.borrow_args(2)
  let held0 = host.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_jobject()
  args.set_obj(1, held1)
  m_view_accessibility_delegate__send_accessibility_event_unchecked.invoke_void(self.0, args)
  m_view_accessibility_delegate__send_accessibility_event_unchecked.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] View_AccessibilityDelegate::cast(obj : T) -> View_AccessibilityDelegate? {
  @JniRuntime.cast(obj.as_jobject())
}

/// MoonBit side of `mbt.sub.android.view.View$AccessibilityDelegate`, a generated Java subclass of this type.
/// Each method gets the Java object first. A `raise` becomes a
/// `RuntimeException` in Java. Methods marked `= _` default to nothing (when
/// void auto-super runs first) or call `super_<method>`.
pub(open) trait View_AccessibilityDelegateImpl {
  send_accessibility_event(Self, View_AccessibilityDelegate, View, Int) -> Unit raise = _
  perform_accessibility_action(Self, View_AccessibilityDelegate, View, Int, @AndroidOs.Bundle?) -> Bool raise = _
  on_initialize_accessibility_event(Self, View_AccessibilityDelegate, View, @JniRuntime.JObject) -> Unit raise = _
  on_initialize_accessibility_node_info(Self, View_AccessibilityDelegate, View, @JniRuntime.JObject) -> Unit raise = _
}

let m_view_accessibility_delegate_super_send_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/View$AccessibilityDelegate", b"sendAccessibilityEvent", b"(Landroid/view/View;I)V", false)

///|
/// Calls `super.sendAccessibilityEvent` non-virtually on `android.view.View$AccessibilityDelegate`.
pub fn View_AccessibilityDelegate::super_send_accessibility_event(self : View_AccessibilityDelegate, a0 : View, a1 : Int) -> Unit raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/View$AccessibilityDelegate") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_view_accessibility_delegate_super_send_accessibility_event.borrow_args(2)
  let held0 = a0.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a1)
  m_view_accessibility_delegate_super_send_accessibility_event.invoke_nonvirtual_void(self.0, super_cls, args)
  m_view_accessibility_delegate_super_send_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

let m_view_accessibility_delegate_super_perform_accessibility_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/View$AccessibilityDelegate", b"performAccessibilityAction", b"(Landroid/view/View;ILandroid/os/Bundle;)Z", false)

///|
/// Calls `super.performAccessibilityAction` non-virtually on `android.view.View$AccessibilityDelegate`.
pub fn View_AccessibilityDelegate::super_perform_accessibility_action(self : View_AccessibilityDelegate, a0 : View, a1 : Int, a2 : @AndroidOs.Bundle?) -> Bool raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/View$AccessibilityDelegate") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_view_accessibility_delegate_super_perform_accessibility_action.borrow_args(3)
  let held0 = a0.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a1)
  let held2 = match a2 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_view_accessibility_delegate_super_perform_accessibility_action.invoke_nonvirtual_bool(self.0, super_cls, args)
  m_view_accessibility_delegate_super_perform_accessibility_action.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

let m_view_accessibility_delegate_super_on_initialize_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/View$AccessibilityDelegate", b"onInitializeAccessibilityEvent", b"(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V", false)

///|
/// Calls `super.onInitializeAccessibilityEvent` non-virtually on `android.view.View$AccessibilityDelegate`.
pub fn View_AccessibilityDelegate::super_on_initialize_accessibility_event(self : View_AccessibilityDelegate, a0 : View, a1 : @JniRuntime.JObject) -> Unit raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/View$AccessibilityDelegate") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_view_accessibility_delegate_super_on_initialize_accessibility_event.borrow_args(2)
  let held0 = a0.as_jobject()
  args.set_obj(0, held0)
  let held1 = a1.as_jobject()
  args.set_obj(1, held1)
  m_view_accessibility_delegate_super_on_initialize_accessibility_event.invoke_nonvirtual_void(self.0, super_cls, args)
  m_view_accessibility_delegate_super_on_initialize_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

let m_view_accessibility_delegate_super_on_initialize_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/View$AccessibilityDelegate", b"onInitializeAccessibilityNodeInfo", b"(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V", false)

///|
/// Calls `super.onInitializeAccessibilityNodeInfo` non-virtually on `android.view.View$AccessibilityDelegate`.
pub fn View_AccessibilityDelegate::super_on_initialize_accessibility_node_info(self : View_AccessibilityDelegate, a0 : View, a1 : @JniRuntime.JObject) -> Unit raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/View$AccessibilityDelegate") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_view_accessibility_delegate_super_on_initialize_accessibility_node_info.borrow_args(2)
  let held0 = a0.as_jobject()
  args.set_obj(0, held0)
  let held1 = a1.as_jobject()
  args.set_obj(1, held1)
  m_view_accessibility_delegate_super_on_initialize_accessibility_node_info.invoke_nonvirtual_void(self.0, super_cls, args)
  m_view_accessibility_delegate_super_on_initialize_accessibility_node_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
/// Java already ran `super.sendAccessibilityEvent`.
impl View_AccessibilityDelegateImpl with send_accessibility_event(_self, _host, _a0, _a1) {
  ()
}

///|
/// Calls `super.performAccessibilityAction`.
impl View_AccessibilityDelegateImpl with perform_accessibility_action(_self, host, a0, a1, a2) {
  View_AccessibilityDelegate::super_perform_accessibility_action(host, a0, a1, a2)
}

///|
/// Java already ran `super.onInitializeAccessibilityEvent`.
impl View_AccessibilityDelegateImpl with on_initialize_accessibility_event(_self, _host, _a0, _a1) {
  ()
}

///|
/// Java already ran `super.onInitializeAccessibilityNodeInfo`.
impl View_AccessibilityDelegateImpl with on_initialize_accessibility_node_info(_self, _host, _a0, _a1) {
  ()
}

///|
fn dispatch_view_accessibility_delegate_impl(
  target : &View_AccessibilityDelegateImpl,
  obj : @JniRuntime.JObject,
  key : String,
  args : Array[@JniRuntime.JObject?],
) -> @JniRuntime.JObject? raise {
  ignore(args)
  let host : View_AccessibilityDelegate = View_AccessibilityDelegate::from_jobject(obj)
  match key {
    "send_accessibility_event" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          View::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => View::from_jobject(obj)
      }
      let a1 = @JniRuntime.unbox_int(args[2])
      target.send_accessibility_event(host, a0, a1)
      None
    }
    "perform_accessibility_action" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          View::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => View::from_jobject(obj)
      }
      let a1 = @JniRuntime.unbox_int(args[2])
      let a2 = match args[3] {
        None => None
        Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
      }
      Some(@JniRuntime.box_bool(target.perform_accessibility_action(host, a0, a1, a2)))
    }
    "on_initialize_accessibility_event" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          View::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => View::from_jobject(obj)
      }
      let a1 = match args[2] {
        None => {
          @JniRuntime.abort_null()
          @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => @JniRuntime.JObject::from_jobject(obj)
      }
      target.on_initialize_accessibility_event(host, a0, a1)
      None
    }
    "on_initialize_accessibility_node_info" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          View::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => View::from_jobject(obj)
      }
      let a1 = match args[2] {
        None => {
          @JniRuntime.abort_null()
          @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => @JniRuntime.JObject::from_jobject(obj)
      }
      target.on_initialize_accessibility_node_info(host, a0, a1)
      None
    }
    _ => None
  }
}

let m_view_accessibility_delegate_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"mbt/sub/android/view/View$AccessibilityDelegate", b"<init>", b"(J)V", false)
/// A new `mbt.sub.android.view.View$AccessibilityDelegate` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn View_AccessibilityDelegate::from_impl(target : &View_AccessibilityDelegateImpl) -> View_AccessibilityDelegate raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override((obj, key, args) => dispatch_view_accessibility_delegate_impl(target, obj, key, args))
  let args = @JniRuntime.Args::make(1)
  args.set_i64(0, handle)
  let made = m_view_accessibility_delegate_impl_new.invoke_new(args)
  match made {
    Some(obj) => View_AccessibilityDelegate::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

/// Java code that creates `mbt.sub.android.view.View$AccessibilityDelegate` itself (WorkManager, FragmentManager,
/// a manifest entry) gets its MoonBit side from `make`. One factory per class:
/// raises `JniError` (`IllegalStateException`) when one is registered already;
/// use `View_AccessibilityDelegate::replace_impl_factory` to swap it.
pub fn View_AccessibilityDelegate::register_impl_factory(make : (View_AccessibilityDelegate) -> &View_AccessibilityDelegateImpl raise) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.register_override_factory("mbt/sub/android/view/View$AccessibilityDelegate", obj => {
    let target = make(View_AccessibilityDelegate::from_jobject(obj))
    @JniRuntime.pin_override((stub, key, args) => dispatch_view_accessibility_delegate_impl(target, stub, key, args))
  })
}

/// Installs `make` as the factory of `mbt.sub.android.view.View$AccessibilityDelegate`, replacing an earlier one
/// (or registering the first). A Java constructor already running the old
/// factory finishes with it; the old factory is released after.
pub fn View_AccessibilityDelegate::replace_impl_factory(make : (View_AccessibilityDelegate) -> &View_AccessibilityDelegateImpl raise) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.replace_override_factory("mbt/sub/android/view/View$AccessibilityDelegate", obj => {
    let target = make(View_AccessibilityDelegate::from_jobject(obj))
    @JniRuntime.pin_override((stub, key, args) => dispatch_view_accessibility_delegate_impl(target, stub, key, args))
  })
}

/// `mbt.sub.android.view.View$AccessibilityDelegate`, for `Class` arguments and manifests.
pub fn View_AccessibilityDelegate::impl_class_name() -> String {
  "mbt.sub.android.view.View$AccessibilityDelegate"
}

