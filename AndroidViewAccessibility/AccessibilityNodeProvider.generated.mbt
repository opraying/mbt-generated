///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeProvider>
/// java: android.view.accessibility.AccessibilityNodeProvider
pub struct AccessibilityNodeProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeProvider with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeProvider with fn from_jobject(
  obj,
) {
  AccessibilityNodeProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeProvider with fn static_class_name() {
  Some(b"android/view/accessibility/AccessibilityNodeProvider")
}

///|
pub impl Eq for AccessibilityNodeProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AccessibilityNodeProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessibilityNodeProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessibilityNodeProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessibilityNodeProvider with Eq::{equal, not_equal}

///|
pub extend AccessibilityNodeProvider with Hash::{hash_combine, hash}

///|
pub extend AccessibilityNodeProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for AccessibilityNodeProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AccessibilityNodeProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessibilityNodeProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsAccessibilityNodeProvider {
  fn as_accessibility_node_provider(Self) -> AccessibilityNodeProvider
}

///|
pub impl IsAccessibilityNodeProvider for AccessibilityNodeProvider with fn as_accessibility_node_provider(
  self,
) {
  self
}

///|
pub extend AccessibilityNodeProvider with IsAccessibilityNodeProvider::{
  as_accessibility_node_provider,
}

///|
pub impl @JavaLang.IsObject for AccessibilityNodeProvider with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AccessibilityNodeProvider with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeProvider#HOST_VIEW_ID>
pub const AccessibilityNodeProvider_HOST_VIEW_ID : Int32 = -1

///|
let m_accessibility_node_provider__add_extra_data_to_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeProvider", b"addExtraDataToAccessibilityNodeInfo",
  b"(ILandroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeProvider#addExtraDataToAccessibilityNodeInfo(int,%20android.view.accessibility.AccessibilityNodeInfo,%20java.lang.String,%20android.os.Bundle)>
pub fn[T1 : IsAccessibilityNodeInfo, T3 : @AndroidOs.IsBundle] AccessibilityNodeProvider::add_extra_data_to_accessibility_node_info(
  self : AccessibilityNodeProvider,
  virtual_view_id : Int32,
  info : T1,
  extra_data_key : String,
  arguments : T3,
) -> Unit {
  let args = m_accessibility_node_provider__add_extra_data_to_accessibility_node_info.borrow_args(
    4,
  )
  args.set_i32(0, virtual_view_id)
  let held1 = info.as_accessibility_node_info().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, extra_data_key)
  let held3 = arguments.as_bundle().as_jobject()
  args.set_obj(3, held3)
  m_accessibility_node_provider__add_extra_data_to_accessibility_node_info.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_accessibility_node_provider__add_extra_data_to_accessibility_node_info.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

///|
let m_accessibility_node_provider__create_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeProvider", b"createAccessibilityNodeInfo",
  b"(I)Landroid/view/accessibility/AccessibilityNodeInfo;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeProvider#createAccessibilityNodeInfo(int)>
pub fn AccessibilityNodeProvider::create_accessibility_node_info(
  self : AccessibilityNodeProvider,
  virtual_view_id : Int32,
) -> AccessibilityNodeInfo? {
  let value = m_accessibility_node_provider__create_accessibility_node_info.invoke_obj_i32(
    self.0,
    virtual_view_id,
  )
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_node_provider__find_accessibility_node_infos_by_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeProvider", b"findAccessibilityNodeInfosByText",
  b"(Ljava/lang/String;I)Ljava/util/List;", false,
)

///|
/// signature: (Ljava/lang/String;I)Ljava/util/List<Landroid/view/accessibility/AccessibilityNodeInfo;>;
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeProvider#findAccessibilityNodeInfosByText(java.lang.String,%20int)>
pub fn AccessibilityNodeProvider::find_accessibility_node_infos_by_text(
  self : AccessibilityNodeProvider,
  text : String,
  virtual_view_id : Int32,
) -> @JavaUtil.List[AccessibilityNodeInfo]? {
  let args = m_accessibility_node_provider__find_accessibility_node_infos_by_text.borrow_args(
    2,
  )
  args.set_string(0, text)
  args.set_i32(1, virtual_view_id)
  let value = m_accessibility_node_provider__find_accessibility_node_infos_by_text.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_accessibility_node_provider__find_accessibility_node_infos_by_text.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_accessibility_node_provider__find_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeProvider", b"findFocus", b"(I)Landroid/view/accessibility/AccessibilityNodeInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeProvider#findFocus(int)>
pub fn AccessibilityNodeProvider::find_focus(
  self : AccessibilityNodeProvider,
  focus : Int32,
) -> AccessibilityNodeInfo? {
  let value = m_accessibility_node_provider__find_focus.invoke_obj_i32(
    self.0,
    focus,
  )
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_node_provider__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeProvider", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeProvider#AccessibilityNodeProvider()>
pub fn AccessibilityNodeProvider::new() -> AccessibilityNodeProvider {
  let made = m_accessibility_node_provider__new.invoke_new_0()
  match made {
    Some(obj) => AccessibilityNodeProvider::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeProvider::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_accessibility_node_provider__perform_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeProvider", b"performAction", b"(IILandroid/os/Bundle;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeProvider#performAction(int,%20int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AccessibilityNodeProvider::perform_action(
  self : AccessibilityNodeProvider,
  virtual_view_id : Int32,
  action : Int32,
  arguments : T?,
) -> Bool {
  let args = m_accessibility_node_provider__perform_action.borrow_args(3)
  args.set_i32(0, virtual_view_id)
  args.set_i32(1, action)
  let held2 = match arguments {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_accessibility_node_provider__perform_action.invoke_bool(
    self.0,
    args,
  )
  m_accessibility_node_provider__perform_action.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessibilityNodeProvider::cast(
  obj : T,
) -> AccessibilityNodeProvider? {
  @JniRuntime.cast(obj.as_jobject())
}
