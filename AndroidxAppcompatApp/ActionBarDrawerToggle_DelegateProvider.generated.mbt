///|
/// Allows an implementing Activity to return an `ActionBarDrawerToggle.Delegate` to use with ActionBarDrawerToggle.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle.DelegateProvider>
/// java: androidx.appcompat.app.ActionBarDrawerToggle$DelegateProvider
pub struct ActionBarDrawerToggle_DelegateProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBarDrawerToggle_DelegateProvider with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBarDrawerToggle_DelegateProvider with fn from_jobject(
  obj,
) {
  ActionBarDrawerToggle_DelegateProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBarDrawerToggle_DelegateProvider with fn static_class_name() {
  Some(b"androidx/appcompat/app/ActionBarDrawerToggle$DelegateProvider")
}

///|
pub impl Eq for ActionBarDrawerToggle_DelegateProvider with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBarDrawerToggle_DelegateProvider with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBarDrawerToggle_DelegateProvider with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBarDrawerToggle_DelegateProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBarDrawerToggle_DelegateProvider with Eq::{equal, not_equal}

///|
pub extend ActionBarDrawerToggle_DelegateProvider with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActionBarDrawerToggle_DelegateProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionBarDrawerToggle_DelegateProvider with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActionBarDrawerToggle_DelegateProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBarDrawerToggle_DelegateProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionBarDrawerToggle_DelegateProvider {
  fn as_action_bar_drawer_toggle_delegate_provider(Self) -> ActionBarDrawerToggle_DelegateProvider
}

///|
pub impl IsActionBarDrawerToggle_DelegateProvider for ActionBarDrawerToggle_DelegateProvider with fn as_action_bar_drawer_toggle_delegate_provider(
  self,
) {
  self
}

///|
pub extend ActionBarDrawerToggle_DelegateProvider with IsActionBarDrawerToggle_DelegateProvider::{
  as_action_bar_drawer_toggle_delegate_provider,
}

///|
pub impl @JavaLang.IsObject for ActionBarDrawerToggle_DelegateProvider with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBarDrawerToggle_DelegateProvider with @JavaLang.IsObject::{
  as_object,
}

///|
let m_action_bar_drawer_toggle_delegate_provider__drawer_toggle_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle$DelegateProvider", b"getDrawerToggleDelegate",
  b"()Landroidx/appcompat/app/ActionBarDrawerToggle$Delegate;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle.DelegateProvider#getDrawerToggleDelegate()>
pub fn ActionBarDrawerToggle_DelegateProvider::drawer_toggle_delegate(
  self : ActionBarDrawerToggle_DelegateProvider,
) -> ActionBarDrawerToggle_Delegate? {
  let value = m_action_bar_drawer_toggle_delegate_provider__drawer_toggle_delegate.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ActionBarDrawerToggle_Delegate::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionBarDrawerToggle_DelegateProvider::cast(
  obj : T,
) -> ActionBarDrawerToggle_DelegateProvider? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.app.ActionBarDrawerToggle$DelegateProvider.getDrawerToggleDelegate`.
pub fn ActionBarDrawerToggle_DelegateProvider::implement(
  drawer_toggle_delegate : () -> ActionBarDrawerToggle_Delegate? raise?,
) -> ActionBarDrawerToggle_DelegateProvider raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/app/ActionBarDrawerToggle$DelegateProvider"],
    (__sig, _args) => {
      if __sig ==
        "getDrawerToggleDelegate()Landroidx/appcompat/app/ActionBarDrawerToggle$Delegate;" {
        match drawer_toggle_delegate() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  ActionBarDrawerToggle_DelegateProvider::from_jobject(__proxy)
}
