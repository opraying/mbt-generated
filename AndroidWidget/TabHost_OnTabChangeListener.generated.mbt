///|
/// Interface definition for a callback to be invoked when tab changed
/// Docs: <https://developer.android.com/reference/android/widget/TabHost.OnTabChangeListener>
/// java: android.widget.TabHost$OnTabChangeListener
pub struct TabHost_OnTabChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TabHost_OnTabChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TabHost_OnTabChangeListener with fn from_jobject(
  obj,
) {
  TabHost_OnTabChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for TabHost_OnTabChangeListener with fn static_class_name() {
  Some(b"android/widget/TabHost$OnTabChangeListener")
}

///|
pub impl Eq for TabHost_OnTabChangeListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TabHost_OnTabChangeListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TabHost_OnTabChangeListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TabHost_OnTabChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TabHost_OnTabChangeListener with Eq::{equal, not_equal}

///|
pub extend TabHost_OnTabChangeListener with Hash::{hash_combine, hash}

///|
pub extend TabHost_OnTabChangeListener with Show::{output, to_string}

///|
pub impl @debug.Debug for TabHost_OnTabChangeListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TabHost_OnTabChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TabHost_OnTabChangeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsTabHost_OnTabChangeListener {
  fn as_tab_host_on_tab_change_listener(Self) -> TabHost_OnTabChangeListener
}

///|
pub impl IsTabHost_OnTabChangeListener for TabHost_OnTabChangeListener with fn as_tab_host_on_tab_change_listener(
  self,
) {
  self
}

///|
pub extend TabHost_OnTabChangeListener with IsTabHost_OnTabChangeListener::{
  as_tab_host_on_tab_change_listener,
}

///|
pub impl @JavaLang.IsObject for TabHost_OnTabChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TabHost_OnTabChangeListener with @JavaLang.IsObject::{as_object}

///|
let m_tab_host_on_tab_change_listener__on_tab_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TabHost$OnTabChangeListener", b"onTabChanged", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TabHost.OnTabChangeListener#onTabChanged(java.lang.String)>
pub fn TabHost_OnTabChangeListener::on_tab_changed(
  self : TabHost_OnTabChangeListener,
  tab_id : String,
) -> Unit {
  let args = m_tab_host_on_tab_change_listener__on_tab_changed.borrow_args(1)
  args.set_string(0, tab_id)
  m_tab_host_on_tab_change_listener__on_tab_changed.invoke_void(self.0, args)
  args.drop_locals()
  m_tab_host_on_tab_change_listener__on_tab_changed.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] TabHost_OnTabChangeListener::cast(
  obj : T,
) -> TabHost_OnTabChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.TabHost$OnTabChangeListener.onTabChanged`.
pub fn TabHost_OnTabChangeListener::implement(
  on_tab_changed : (String?) -> Unit raise?,
) -> TabHost_OnTabChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/TabHost$OnTabChangeListener"],
    (__sig, __args) => {
      if __sig == "onTabChanged(Ljava/lang/String;)V" && __args.length() >= 1 {
        let __a0 : String? = match __args[0] {
          None => None
          Some(obj) => Some(obj.as_string())
        }
        on_tab_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  TabHost_OnTabChangeListener::from_jobject(__proxy)
}
