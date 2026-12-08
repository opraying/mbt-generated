///|
/// Listener for the event of selecting a share target.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ShareActionProvider.OnShareTargetSelectedListener>
/// java: androidx.appcompat.widget.ShareActionProvider$OnShareTargetSelectedListener
pub struct ShareActionProvider_OnShareTargetSelectedListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ShareActionProvider_OnShareTargetSelectedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ShareActionProvider_OnShareTargetSelectedListener with fn from_jobject(
  obj,
) {
  ShareActionProvider_OnShareTargetSelectedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ShareActionProvider_OnShareTargetSelectedListener with fn static_class_name() {
  Some(
    b"androidx/appcompat/widget/ShareActionProvider$OnShareTargetSelectedListener",
  )
}

///|
pub impl Eq for ShareActionProvider_OnShareTargetSelectedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ShareActionProvider_OnShareTargetSelectedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ShareActionProvider_OnShareTargetSelectedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ShareActionProvider_OnShareTargetSelectedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ShareActionProvider_OnShareTargetSelectedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend ShareActionProvider_OnShareTargetSelectedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ShareActionProvider_OnShareTargetSelectedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ShareActionProvider_OnShareTargetSelectedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ShareActionProvider_OnShareTargetSelectedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ShareActionProvider_OnShareTargetSelectedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsShareActionProvider_OnShareTargetSelectedListener {
  fn as_share_action_provider_on_share_target_selected_listener(Self) -> ShareActionProvider_OnShareTargetSelectedListener
}

///|
pub impl IsShareActionProvider_OnShareTargetSelectedListener for ShareActionProvider_OnShareTargetSelectedListener with fn as_share_action_provider_on_share_target_selected_listener(
  self,
) {
  self
}

///|
pub extend ShareActionProvider_OnShareTargetSelectedListener with IsShareActionProvider_OnShareTargetSelectedListener::{
  as_share_action_provider_on_share_target_selected_listener,
}

///|
pub impl @JavaLang.IsObject for ShareActionProvider_OnShareTargetSelectedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ShareActionProvider_OnShareTargetSelectedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_share_action_provider_on_share_target_selected_listener__on_share_target_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ShareActionProvider$OnShareTargetSelectedListener",
  b"onShareTargetSelected", b"(Landroidx/appcompat/widget/ShareActionProvider;Landroid/content/Intent;)Z",
  false,
)

///|
/// Called when a share target has been selected.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ShareActionProvider.OnShareTargetSelectedListener#onShareTargetSelected(androidx.appcompat.widget.ShareActionProvider,%20android.content.Intent)>
pub fn[T0 : IsShareActionProvider, T1 : @AndroidContent.IsIntent] ShareActionProvider_OnShareTargetSelectedListener::on_share_target_selected(
  self : ShareActionProvider_OnShareTargetSelectedListener,
  source : T0,
  intent : T1,
) -> Bool {
  let args = m_share_action_provider_on_share_target_selected_listener__on_share_target_selected.borrow_args(
    2,
  )
  let held0 = source.as_share_action_provider().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  let value = m_share_action_provider_on_share_target_selected_listener__on_share_target_selected.invoke_bool(
    self.0,
    args,
  )
  m_share_action_provider_on_share_target_selected_listener__on_share_target_selected.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ShareActionProvider_OnShareTargetSelectedListener::cast(
  obj : T,
) -> ShareActionProvider_OnShareTargetSelectedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.widget.ShareActionProvider$OnShareTargetSelectedListener.onShareTargetSelected`.
pub fn ShareActionProvider_OnShareTargetSelectedListener::implement(
  on_share_target_selected : (ShareActionProvider?, @AndroidContent.Intent?) -> Bool raise?,
) -> ShareActionProvider_OnShareTargetSelectedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/appcompat/widget/ShareActionProvider$OnShareTargetSelectedListener",
    ],
    (__sig, __args) => {
      if __sig ==
        "onShareTargetSelected(Landroidx/appcompat/widget/ShareActionProvider;Landroid/content/Intent;)Z" &&
        __args.length() >= 2 {
        let __a0 : ShareActionProvider? = match __args[0] {
          None => None
          Some(obj) => Some(ShareActionProvider::from_jobject(obj))
        }
        let __a1 : @AndroidContent.Intent? = match __args[1] {
          None => None
          Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
        }
        Some(@JniRuntime.box_bool(on_share_target_selected(__a0, __a1)))
      } else {
        None
      }
    },
  )
  ShareActionProvider_OnShareTargetSelectedListener::from_jobject(__proxy)
}
