///|
/// Interface definition for a callback to be invoked before the ListView will be bound to an adapter.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams.OnPrepareListViewListener>
/// java: androidx.appcompat.app.AlertController$AlertParams$OnPrepareListViewListener
pub struct AlertController_AlertParams_OnPrepareListViewListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for AlertController_AlertParams_OnPrepareListViewListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlertController_AlertParams_OnPrepareListViewListener with fn from_jobject(
  obj,
) {
  AlertController_AlertParams_OnPrepareListViewListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlertController_AlertParams_OnPrepareListViewListener with fn static_class_name() {
  Some(
    b"androidx/appcompat/app/AlertController$AlertParams$OnPrepareListViewListener",
  )
}

///|
pub impl Eq for AlertController_AlertParams_OnPrepareListViewListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AlertController_AlertParams_OnPrepareListViewListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlertController_AlertParams_OnPrepareListViewListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlertController_AlertParams_OnPrepareListViewListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlertController_AlertParams_OnPrepareListViewListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend AlertController_AlertParams_OnPrepareListViewListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AlertController_AlertParams_OnPrepareListViewListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AlertController_AlertParams_OnPrepareListViewListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AlertController_AlertParams_OnPrepareListViewListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlertController_AlertParams_OnPrepareListViewListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAlertController_AlertParams_OnPrepareListViewListener {
  fn as_alert_controller_alert_params_on_prepare_list_view_listener(Self) -> AlertController_AlertParams_OnPrepareListViewListener
}

///|
pub impl IsAlertController_AlertParams_OnPrepareListViewListener for AlertController_AlertParams_OnPrepareListViewListener with fn as_alert_controller_alert_params_on_prepare_list_view_listener(
  self,
) {
  self
}

///|
pub extend AlertController_AlertParams_OnPrepareListViewListener with IsAlertController_AlertParams_OnPrepareListViewListener::{
  as_alert_controller_alert_params_on_prepare_list_view_listener,
}

///|
pub impl @JavaLang.IsObject for AlertController_AlertParams_OnPrepareListViewListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AlertController_AlertParams_OnPrepareListViewListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_alert_controller_alert_params_on_prepare_list_view_listener__on_prepare_list_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams$OnPrepareListViewListener",
  b"onPrepareListView", b"(Landroid/widget/ListView;)V", false,
)

///|
/// Called before the ListView is bound to an adapter.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams.OnPrepareListViewListener#onPrepareListView(android.widget.ListView)>
pub fn[T : @AndroidWidget.IsListView] AlertController_AlertParams_OnPrepareListViewListener::on_prepare_list_view(
  self : AlertController_AlertParams_OnPrepareListViewListener,
  list_view : T,
) -> Unit {
  m_alert_controller_alert_params_on_prepare_list_view_listener__on_prepare_list_view.invoke_void_obj(
    self.0,
    list_view.as_list_view().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AlertController_AlertParams_OnPrepareListViewListener::cast(
  obj : T,
) -> AlertController_AlertParams_OnPrepareListViewListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.app.AlertController$AlertParams$OnPrepareListViewListener.onPrepareListView`.
pub fn AlertController_AlertParams_OnPrepareListViewListener::implement(
  on_prepare_list_view : (@AndroidWidget.ListView?) -> Unit raise?,
) -> AlertController_AlertParams_OnPrepareListViewListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/appcompat/app/AlertController$AlertParams$OnPrepareListViewListener",
    ],
    (__sig, __args) => {
      if __sig == "onPrepareListView(Landroid/widget/ListView;)V" &&
        __args.length() >= 1 {
        let __a0 : @AndroidWidget.ListView? = match __args[0] {
          None => None
          Some(obj) => Some(@AndroidWidget.ListView::from_jobject(obj))
        }
        on_prepare_list_view(__a0)
        None
      } else {
        None
      }
    },
  )
  AlertController_AlertParams_OnPrepareListViewListener::from_jobject(__proxy)
}
