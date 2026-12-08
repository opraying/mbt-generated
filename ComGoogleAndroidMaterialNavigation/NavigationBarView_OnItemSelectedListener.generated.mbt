///|
/// Listener for handling selection events on navigation items.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarView.OnItemSelectedListener>
/// java: com.google.android.material.navigation.NavigationBarView$OnItemSelectedListener
pub struct NavigationBarView_OnItemSelectedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NavigationBarView_OnItemSelectedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NavigationBarView_OnItemSelectedListener with fn from_jobject(
  obj,
) {
  NavigationBarView_OnItemSelectedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for NavigationBarView_OnItemSelectedListener with fn static_class_name() {
  Some(
    b"com/google/android/material/navigation/NavigationBarView$OnItemSelectedListener",
  )
}

///|
pub impl Eq for NavigationBarView_OnItemSelectedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NavigationBarView_OnItemSelectedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NavigationBarView_OnItemSelectedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigationBarView_OnItemSelectedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigationBarView_OnItemSelectedListener with Eq::{equal, not_equal}

///|
pub extend NavigationBarView_OnItemSelectedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NavigationBarView_OnItemSelectedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for NavigationBarView_OnItemSelectedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NavigationBarView_OnItemSelectedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NavigationBarView_OnItemSelectedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavigationBarView_OnItemSelectedListener {
  fn as_navigation_bar_view_on_item_selected_listener(Self) -> NavigationBarView_OnItemSelectedListener
}

///|
pub impl IsNavigationBarView_OnItemSelectedListener for NavigationBarView_OnItemSelectedListener with fn as_navigation_bar_view_on_item_selected_listener(
  self,
) {
  self
}

///|
pub extend NavigationBarView_OnItemSelectedListener with IsNavigationBarView_OnItemSelectedListener::{
  as_navigation_bar_view_on_item_selected_listener,
}

///|
pub impl @JavaLang.IsObject for NavigationBarView_OnItemSelectedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NavigationBarView_OnItemSelectedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_navigation_bar_view_on_item_selected_listener__on_navigation_item_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarView$OnItemSelectedListener",
  b"onNavigationItemSelected", b"(Landroid/view/MenuItem;)Z", false,
)

///|
/// Called when an item in the navigation menu is selected.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarView.OnItemSelectedListener#onNavigationItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] NavigationBarView_OnItemSelectedListener::on_navigation_item_selected(
  self : NavigationBarView_OnItemSelectedListener,
  item : T,
) -> Bool {
  let value = m_navigation_bar_view_on_item_selected_listener__on_navigation_item_selected.invoke_bool_obj(
    self.0,
    item.as_menu_item().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] NavigationBarView_OnItemSelectedListener::cast(
  obj : T,
) -> NavigationBarView_OnItemSelectedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.navigation.NavigationBarView$OnItemSelectedListener.onNavigationItemSelected`.
pub fn NavigationBarView_OnItemSelectedListener::implement(
  on_navigation_item_selected : (@AndroidView.MenuItem) -> Bool raise?,
) -> NavigationBarView_OnItemSelectedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"com/google/android/material/navigation/NavigationBarView$OnItemSelectedListener",
    ],
    (__sig, __args) => {
      if __sig == "onNavigationItemSelected(Landroid/view/MenuItem;)Z" &&
        __args.length() >= 1 {
        let __a0 : @AndroidView.MenuItem = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @AndroidView.MenuItem::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @AndroidView.MenuItem::from_jobject(obj)
        }
        Some(@JniRuntime.box_bool(on_navigation_item_selected(__a0)))
      } else {
        None
      }
    },
  )
  NavigationBarView_OnItemSelectedListener::from_jobject(__proxy)
}

///|
/// MoonBit side of `mbt.sub.com.google.android.material.navigation.NavigationBarView$OnItemSelectedListener`, a generated Java class implementing this type.
/// Each method gets the Java object first. A `raise` becomes a
/// `RuntimeException` in Java. Methods marked `= _` default to nothing (when
/// void auto-super runs first) or call `super_<method>`.
pub(open) trait NavigationBarView_OnItemSelectedListenerImpl {
  fn on_navigation_item_selected(
    Self,
    NavigationBarView_OnItemSelectedListener,
    @AndroidView.MenuItem,
  ) -> Bool raise
}

///|
fn dispatch_navigation_bar_view_on_item_selected_listener_impl(
  target : &NavigationBarView_OnItemSelectedListenerImpl,
  obj : @JniRuntime.JObject,
  key : String,
  args : Array[@JniRuntime.JObject?],
) -> @JniRuntime.JObject? raise {
  ignore(args)
  let host : NavigationBarView_OnItemSelectedListener = NavigationBarView_OnItemSelectedListener::from_jobject(
    obj,
  )
  match key {
    "on_navigation_item_selected" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          @AndroidView.MenuItem::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => @AndroidView.MenuItem::from_jobject(obj)
      }
      Some(@JniRuntime.box_bool(target.on_navigation_item_selected(host, a0)))
    }
    _ => None
  }
}

///|
fn dispatch_navigation_bar_view_on_item_selected_listener_impl_fast(
  target : &NavigationBarView_OnItemSelectedListenerImpl,
  obj : @JniRuntime.JObject,
  key : String,
  obj0 : @JniRuntime.JObject?,
  a0 : Int32,
  a1 : Int32,
  a2 : Int32,
  a3 : Int32,
  a4 : Int32,
) -> Int32 raise {
  ignore(obj0)
  ignore(a0)
  ignore(a1)
  ignore(a2)
  ignore(a3)
  ignore(a4)
  let host : NavigationBarView_OnItemSelectedListener = NavigationBarView_OnItemSelectedListener::from_jobject(
    obj,
  )
  match key {
    "on_navigation_item_selected" => {
      let arg0 = match obj0 {
        None => {
          @JniRuntime.abort_null()
          @AndroidView.MenuItem::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => @AndroidView.MenuItem::from_jobject(obj)
      }
      if target.on_navigation_item_selected(host, arg0) {
        1
      } else {
        0
      }
    }
    _ => 0
  }
}

///|
let m_navigation_bar_view_on_item_selected_listener_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/com/google/android/material/navigation/NavigationBarView$OnItemSelectedListener",
  b"<init>", b"(J)V", false,
)

///|
/// A new `mbt.sub.com.google.android.material.navigation.NavigationBarView$OnItemSelectedListener` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn NavigationBarView_OnItemSelectedListener::from_impl(
  target : &NavigationBarView_OnItemSelectedListenerImpl,
) -> NavigationBarView_OnItemSelectedListener raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => {
      dispatch_navigation_bar_view_on_item_selected_listener_impl(
        target, obj, key, args,
      )
    },
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_navigation_bar_view_on_item_selected_listener_impl_fast(
        target, obj, key, obj0, a0, a1, a2, a3, a4,
      )
    },
  )
  let args = @JniRuntime.Args::make(1)
  args.set_i64(0, handle)
  let made = m_navigation_bar_view_on_item_selected_listener_impl_new.invoke_new(
    args,
  )
  match made {
    Some(obj) => NavigationBarView_OnItemSelectedListener::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
/// Java code that creates `mbt.sub.com.google.android.material.navigation.NavigationBarView$OnItemSelectedListener` itself (WorkManager, FragmentManager,
/// a manifest entry) gets its MoonBit side from `make`. One factory per class:
/// raises `JniError` (`IllegalStateException`) when one is registered already;
/// use `NavigationBarView_OnItemSelectedListener::replace_impl_factory` to swap it.
pub fn NavigationBarView_OnItemSelectedListener::register_impl_factory(
  make : (NavigationBarView_OnItemSelectedListener) -> &NavigationBarView_OnItemSelectedListenerImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.register_override_factory(
    "mbt/sub/com/google/android/material/navigation/NavigationBarView$OnItemSelectedListener",
    obj => {
      let target = make(
        NavigationBarView_OnItemSelectedListener::from_jobject(obj),
      )
      @JniRuntime.pin_override_fast(
        (stub, key, args) => {
          dispatch_navigation_bar_view_on_item_selected_listener_impl(
            target, stub, key, args,
          )
        },
        (stub, key, obj0, a0, a1, a2, a3, a4) => {
          dispatch_navigation_bar_view_on_item_selected_listener_impl_fast(
            target, stub, key, obj0, a0, a1, a2, a3, a4,
          )
        },
      )
    },
  )
}

///|
/// Installs `make` as the factory of `mbt.sub.com.google.android.material.navigation.NavigationBarView$OnItemSelectedListener`, replacing an earlier one
/// (or registering the first). A Java constructor already running the old
/// factory finishes with it; the old factory is released after.
pub fn NavigationBarView_OnItemSelectedListener::replace_impl_factory(
  make : (NavigationBarView_OnItemSelectedListener) -> &NavigationBarView_OnItemSelectedListenerImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.replace_override_factory(
    "mbt/sub/com/google/android/material/navigation/NavigationBarView$OnItemSelectedListener",
    obj => {
      let target = make(
        NavigationBarView_OnItemSelectedListener::from_jobject(obj),
      )
      @JniRuntime.pin_override_fast(
        (stub, key, args) => {
          dispatch_navigation_bar_view_on_item_selected_listener_impl(
            target, stub, key, args,
          )
        },
        (stub, key, obj0, a0, a1, a2, a3, a4) => {
          dispatch_navigation_bar_view_on_item_selected_listener_impl_fast(
            target, stub, key, obj0, a0, a1, a2, a3, a4,
          )
        },
      )
    },
  )
}

///|
/// `mbt.sub.com.google.android.material.navigation.NavigationBarView$OnItemSelectedListener`, for `Class` arguments and manifests.
pub fn NavigationBarView_OnItemSelectedListener::impl_class_name() -> String {
  "mbt.sub.com.google.android.material.navigation.NavigationBarView$OnItemSelectedListener"
}
