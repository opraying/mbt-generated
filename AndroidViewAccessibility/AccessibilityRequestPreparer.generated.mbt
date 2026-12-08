///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRequestPreparer>
/// java: android.view.accessibility.AccessibilityRequestPreparer
pub struct AccessibilityRequestPreparer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccessibilityRequestPreparer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityRequestPreparer with fn from_jobject(
  obj,
) {
  AccessibilityRequestPreparer(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityRequestPreparer with fn static_class_name() {
  Some(b"android/view/accessibility/AccessibilityRequestPreparer")
}

///|
pub impl Eq for AccessibilityRequestPreparer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AccessibilityRequestPreparer with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessibilityRequestPreparer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessibilityRequestPreparer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessibilityRequestPreparer with Eq::{equal, not_equal}

///|
pub extend AccessibilityRequestPreparer with Hash::{hash_combine, hash}

///|
pub extend AccessibilityRequestPreparer with Show::{output, to_string}

///|
pub impl @debug.Debug for AccessibilityRequestPreparer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AccessibilityRequestPreparer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessibilityRequestPreparer with @debug.Debug::{to_repr}

///|
pub(open) trait IsAccessibilityRequestPreparer {
  fn as_accessibility_request_preparer(Self) -> AccessibilityRequestPreparer
}

///|
pub impl IsAccessibilityRequestPreparer for AccessibilityRequestPreparer with fn as_accessibility_request_preparer(
  self,
) {
  self
}

///|
pub extend AccessibilityRequestPreparer with IsAccessibilityRequestPreparer::{
  as_accessibility_request_preparer,
}

///|
pub impl @JavaLang.IsObject for AccessibilityRequestPreparer with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AccessibilityRequestPreparer with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRequestPreparer#REQUEST_TYPE_EXTRA_DATA>
pub const AccessibilityRequestPreparer_REQUEST_TYPE_EXTRA_DATA : Int32 = 1

///|
let m_accessibility_request_preparer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRequestPreparer", b"<init>", b"(Landroid/view/View;I)V",
  false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRequestPreparer#AccessibilityRequestPreparer(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] AccessibilityRequestPreparer::new(
  view : T,
  request_types : Int32,
) -> AccessibilityRequestPreparer raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let args = m_accessibility_request_preparer__new.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_types)
  let made = m_accessibility_request_preparer__new.invoke_new(args)
  m_accessibility_request_preparer__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => AccessibilityRequestPreparer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityRequestPreparer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AccessibilityRequestPreparer::new_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_accessibility_request_preparer__on_prepare_extra_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRequestPreparer", b"onPrepareExtraData",
  b"(ILjava/lang/String;Landroid/os/Bundle;Landroid/os/Message;)V", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRequestPreparer#onPrepareExtraData(int,%20java.lang.String,%20android.os.Bundle,%20android.os.Message)>
pub fn[T2 : @AndroidOs.IsBundle, T3 : @AndroidOs.IsMessage] AccessibilityRequestPreparer::on_prepare_extra_data(
  self : AccessibilityRequestPreparer,
  arg0 : Int32,
  arg1 : String,
  arg2 : T2,
  arg3 : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let args = m_accessibility_request_preparer__on_prepare_extra_data.borrow_args(
    4,
  )
  args.set_i32(0, arg0)
  args.set_string(1, arg1)
  let held2 = arg2.as_bundle().as_jobject()
  args.set_obj(2, held2)
  let held3 = arg3.as_message().as_jobject()
  args.set_obj(3, held3)
  m_accessibility_request_preparer__on_prepare_extra_data.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_accessibility_request_preparer__on_prepare_extra_data.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn AccessibilityRequestPreparer::on_prepare_extra_data_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_accessibility_request_preparer__view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityRequestPreparer", b"getView", b"()Landroid/view/View;",
  false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRequestPreparer#getView()>
pub fn AccessibilityRequestPreparer::view(
  self : AccessibilityRequestPreparer,
) -> @AndroidView.View? raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_accessibility_request_preparer__view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
pub fn AccessibilityRequestPreparer::view_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessibilityRequestPreparer::cast(
  obj : T,
) -> AccessibilityRequestPreparer? {
  @JniRuntime.cast(obj.as_jobject())
}
