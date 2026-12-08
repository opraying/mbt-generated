///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProxyBillingActivity>
/// java: com.android.billingclient.api.ProxyBillingActivity
pub struct ProxyBillingActivity {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for ProxyBillingActivity with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for ProxyBillingActivity with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for ProxyBillingActivity with fn static_class_name() {
  Some(b"com/android/billingclient/api/ProxyBillingActivity")
}

///|
pub impl Eq for ProxyBillingActivity with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for ProxyBillingActivity with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for ProxyBillingActivity with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend ProxyBillingActivity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend ProxyBillingActivity with Eq::{equal, not_equal}

///|
pub extend ProxyBillingActivity with Hash::{hash_combine, hash}

///|
pub extend ProxyBillingActivity with Show::{output, to_string}

///|
pub impl @debug.Debug for ProxyBillingActivity with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProxyBillingActivity",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend ProxyBillingActivity with @debug.Debug::{to_repr}

///|
pub(open) trait IsProxyBillingActivity {
  fn as_proxy_billing_activity(Self) -> ProxyBillingActivity
}

///|
pub impl IsProxyBillingActivity for ProxyBillingActivity with fn as_proxy_billing_activity(
  self,
) {
  self
}

///|
pub extend ProxyBillingActivity with IsProxyBillingActivity::{
  as_proxy_billing_activity,
}

///|
pub impl @AndroidApp.IsActivity for ProxyBillingActivity with fn as_activity(
  self,
) {
  @AndroidApp.Activity::from_jobject(self.obj)
}

///|
pub extend ProxyBillingActivity with @AndroidApp.IsActivity::{as_activity}

///|
pub impl @AndroidContent.IsComponentCallbacks for ProxyBillingActivity with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.obj)
}

///|
pub extend ProxyBillingActivity with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsComponentCallbacks2 for ProxyBillingActivity with fn as_component_callbacks2(
  self,
) {
  @AndroidContent.ComponentCallbacks2::from_jobject(self.obj)
}

///|
pub extend ProxyBillingActivity with @AndroidContent.IsComponentCallbacks2::{
  as_component_callbacks2,
}

///|
pub impl @AndroidContent.IsContext for ProxyBillingActivity with fn as_context(
  self,
) {
  @AndroidContent.Context::from_jobject(self.obj)
}

///|
pub extend ProxyBillingActivity with @AndroidContent.IsContext::{as_context}

///|
pub impl @AndroidContent.IsContextWrapper for ProxyBillingActivity with fn as_context_wrapper(
  self,
) {
  @AndroidContent.ContextWrapper::from_jobject(self.obj)
}

///|
pub extend ProxyBillingActivity with @AndroidContent.IsContextWrapper::{
  as_context_wrapper,
}

///|
pub impl @AndroidView.IsContextThemeWrapper for ProxyBillingActivity with fn as_context_theme_wrapper(
  self,
) {
  @AndroidView.ContextThemeWrapper::from_jobject(self.obj)
}

///|
pub extend ProxyBillingActivity with @AndroidView.IsContextThemeWrapper::{
  as_context_theme_wrapper,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for ProxyBillingActivity with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.obj)
}

///|
pub extend ProxyBillingActivity with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsLayoutInflater_Factory for ProxyBillingActivity with fn as_layout_inflater_factory(
  self,
) {
  @AndroidView.LayoutInflater_Factory::from_jobject(self.obj)
}

///|
pub extend ProxyBillingActivity with @AndroidView.IsLayoutInflater_Factory::{
  as_layout_inflater_factory,
}

///|
pub impl @AndroidView.IsLayoutInflater_Factory2 for ProxyBillingActivity with fn as_layout_inflater_factory2(
  self,
) {
  @AndroidView.LayoutInflater_Factory2::from_jobject(self.obj)
}

///|
pub extend ProxyBillingActivity with @AndroidView.IsLayoutInflater_Factory2::{
  as_layout_inflater_factory2,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for ProxyBillingActivity with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.obj)
}

///|
pub extend ProxyBillingActivity with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @AndroidView.IsWindow_Callback for ProxyBillingActivity with fn as_window_callback(
  self,
) {
  @AndroidView.Window_Callback::from_jobject(self.obj)
}

///|
pub extend ProxyBillingActivity with @AndroidView.IsWindow_Callback::{
  as_window_callback,
}

///|
pub impl @JavaLang.IsObject for ProxyBillingActivity with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend ProxyBillingActivity with @JavaLang.IsObject::{as_object}

///|
let m_proxy_billing_activity_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProxyBillingActivity", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProxyBillingActivity#ProxyBillingActivity()>
pub fn ProxyBillingActivity::new() -> ProxyBillingActivity {
  let args = @JniRuntime.Args::make(0)
  let made = m_proxy_billing_activity_new.invoke_new(args)
  match made {
    Some(obj) => ProxyBillingActivity::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProxyBillingActivity::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_proxy_billing_activity_on_activity_result_ret_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProxyBillingActivity", b"onActivityResult", b"(IILandroid/content/Intent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProxyBillingActivity#onActivityResult(int,%20int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ProxyBillingActivity::on_activity_result_ret_void(
  self : ProxyBillingActivity,
  request_code : Int32,
  result_code : Int32,
  data : T?,
) -> Unit {
  let args = m_proxy_billing_activity_on_activity_result_ret_void.borrow_args(3)
  args.set_i32(0, request_code)
  args.set_i32(1, result_code)
  let held2 = match data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(2, held2)
  m_proxy_billing_activity_on_activity_result_ret_void.invoke_void(
    self.obj,
    args,
  )
  m_proxy_billing_activity_on_activity_result_ret_void.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_proxy_billing_activity_on_create_ret_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProxyBillingActivity", b"onCreate", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProxyBillingActivity#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ProxyBillingActivity::on_create_ret_void(
  self : ProxyBillingActivity,
  saved_instance_state : T?,
) -> Unit {
  let args = m_proxy_billing_activity_on_create_ret_void.borrow_args(1)
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(0, held0)
  m_proxy_billing_activity_on_create_ret_void.invoke_void(self.obj, args)
  m_proxy_billing_activity_on_create_ret_void.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_proxy_billing_activity_on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProxyBillingActivity", b"onDestroy", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProxyBillingActivity#onDestroy()>
pub fn ProxyBillingActivity::on_destroy(self : ProxyBillingActivity) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_proxy_billing_activity_on_destroy.invoke_void(self.obj, args)
}

///|
let m_proxy_billing_activity_on_save_instance_state_ret_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProxyBillingActivity", b"onSaveInstanceState",
  b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProxyBillingActivity#onSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ProxyBillingActivity::on_save_instance_state_ret_void(
  self : ProxyBillingActivity,
  out_state : T,
) -> Unit {
  let args = m_proxy_billing_activity_on_save_instance_state_ret_void.borrow_args(
    1,
  )
  let held0 = out_state.as_bundle().as_jobject()
  args.set_obj(0, held0)
  m_proxy_billing_activity_on_save_instance_state_ret_void.invoke_void(
    self.obj,
    args,
  )
  m_proxy_billing_activity_on_save_instance_state_ret_void.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ProxyBillingActivity::cast(
  obj : T,
) -> ProxyBillingActivity? {
  @JniRuntime.cast(obj.as_jobject())
}
