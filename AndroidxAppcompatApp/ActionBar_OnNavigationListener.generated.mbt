/// Listener interface for ActionBar navigation events.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.OnNavigationListener>
/// java: androidx.appcompat.app.ActionBar$OnNavigationListener
pub struct ActionBar_OnNavigationListener(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ActionBar_OnNavigationListener with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ActionBar_OnNavigationListener with from_jobject(obj) {
  ActionBar_OnNavigationListener(obj)
}

pub impl @JniRuntime.JavaObject for ActionBar_OnNavigationListener with static_class_name() {
  Some(b"androidx/appcompat/app/ActionBar$OnNavigationListener")
}

pub impl Eq for ActionBar_OnNavigationListener with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ActionBar_OnNavigationListener with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ActionBar_OnNavigationListener with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ActionBar_OnNavigationListener with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ActionBar_OnNavigationListener with Eq::{equal, not_equal}

pub extend ActionBar_OnNavigationListener with Hash::{hash_combine, hash}

pub extend ActionBar_OnNavigationListener with Show::{output, to_string}

pub impl @debug.Debug for ActionBar_OnNavigationListener with to_repr(self) {
  @debug.Repr::opaque_("ActionBar_OnNavigationListener", @debug.Repr::literal(self.0.to_string()))
}

pub extend ActionBar_OnNavigationListener with @debug.Debug::{to_repr}

pub(open) trait IsActionBar_OnNavigationListener {
  as_action_bar_on_navigation_listener(Self) -> ActionBar_OnNavigationListener
}

pub impl IsActionBar_OnNavigationListener for ActionBar_OnNavigationListener with as_action_bar_on_navigation_listener(self) {
  self
}

pub extend ActionBar_OnNavigationListener with IsActionBar_OnNavigationListener::{as_action_bar_on_navigation_listener}

pub impl @JavaLang.IsObject for ActionBar_OnNavigationListener with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ActionBar_OnNavigationListener with @JavaLang.IsObject::{as_object}

let m_action_bar_on_navigation_listener__on_navigation_item_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/ActionBar$OnNavigationListener", b"onNavigationItemSelected", b"(IJ)Z", false)
/// This method is called whenever a navigation item in your action bar is selected.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.OnNavigationListener#onNavigationItemSelected(int,%20long)>
pub fn ActionBar_OnNavigationListener::on_navigation_item_selected(self : ActionBar_OnNavigationListener, item_position : Int, item_id : Int64) -> Bool {
  let args = m_action_bar_on_navigation_listener__on_navigation_item_selected.borrow_args(2)
  args.set_i32(0, item_position)
  args.set_i64(1, item_id)
  let value = m_action_bar_on_navigation_listener__on_navigation_item_selected.invoke_bool(self.0, args)
  m_action_bar_on_navigation_listener__on_navigation_item_selected.release_args()
  value
}

pub fn[T : @JniRuntime.JavaObject] ActionBar_OnNavigationListener::cast(obj : T) -> ActionBar_OnNavigationListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.app.ActionBar$OnNavigationListener.onNavigationItemSelected`.
pub fn ActionBar_OnNavigationListener::implement(on_navigation_item_selected : (Int, Int64) -> Bool raise?) -> ActionBar_OnNavigationListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"androidx/appcompat/app/ActionBar$OnNavigationListener"], (__sig, __args) => {
    if __sig == "onNavigationItemSelected(IJ)Z" && __args.length() >= 2 {
      let __a0 = @JniRuntime.unbox_int(__args[0])
      let __a1 = @JniRuntime.unbox_long(__args[1])
      Some(@JniRuntime.box_bool(on_navigation_item_selected(__a0, __a1)))
    } else {
      None
    }
  })
  ActionBar_OnNavigationListener::from_jobject(__proxy)
}

