///|
/// Callback interface invoked when a tab's selection state changes.
/// signature: Ljava/lang/Object;Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener<Lcom/google/android/material/tabs/TabLayout$Tab;>;
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.OnTabSelectedListener>
/// java: com.google.android.material.tabs.TabLayout$OnTabSelectedListener
pub struct TabLayout_OnTabSelectedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TabLayout_OnTabSelectedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TabLayout_OnTabSelectedListener with fn from_jobject(
  obj,
) {
  TabLayout_OnTabSelectedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for TabLayout_OnTabSelectedListener with fn static_class_name() {
  Some(b"com/google/android/material/tabs/TabLayout$OnTabSelectedListener")
}

///|
pub impl Eq for TabLayout_OnTabSelectedListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TabLayout_OnTabSelectedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TabLayout_OnTabSelectedListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TabLayout_OnTabSelectedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TabLayout_OnTabSelectedListener with Eq::{equal, not_equal}

///|
pub extend TabLayout_OnTabSelectedListener with Hash::{hash_combine, hash}

///|
pub extend TabLayout_OnTabSelectedListener with Show::{output, to_string}

///|
pub impl @debug.Debug for TabLayout_OnTabSelectedListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TabLayout_OnTabSelectedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TabLayout_OnTabSelectedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsTabLayout_OnTabSelectedListener {
  fn as_tab_layout_on_tab_selected_listener(Self) -> TabLayout_OnTabSelectedListener
}

///|
pub impl IsTabLayout_OnTabSelectedListener for TabLayout_OnTabSelectedListener with fn as_tab_layout_on_tab_selected_listener(
  self,
) {
  self
}

///|
pub extend TabLayout_OnTabSelectedListener with IsTabLayout_OnTabSelectedListener::{
  as_tab_layout_on_tab_selected_listener,
}

///|
pub impl IsTabLayout_BaseOnTabSelectedListener for TabLayout_OnTabSelectedListener with fn as_tab_layout_base_on_tab_selected_listener(
  self,
) {
  TabLayout_BaseOnTabSelectedListener::from_jobject(self.0)
}

///|
pub extend TabLayout_OnTabSelectedListener with IsTabLayout_BaseOnTabSelectedListener::{
  as_tab_layout_base_on_tab_selected_listener,
}

///|
pub impl @JavaLang.IsObject for TabLayout_OnTabSelectedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TabLayout_OnTabSelectedListener with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] TabLayout_OnTabSelectedListener::cast(
  obj : T,
) -> TabLayout_OnTabSelectedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.BaseOnTabSelectedListener#onTabSelected(com.google.android.material.tabs.TabLayout.Tab)>
pub fn[T : IsTabLayout_Tab] TabLayout_OnTabSelectedListener::on_tab_selected(
  self : TabLayout_OnTabSelectedListener,
  tab : T,
) -> Unit {
  let super_ : TabLayout_BaseOnTabSelectedListener[TabLayout_Tab] = TabLayout_BaseOnTabSelectedListener::from_jobject(
    self.0,
  )
  super_.on_tab_selected(tab.as_tab_layout_tab())
}

///|
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.BaseOnTabSelectedListener#onTabUnselected(com.google.android.material.tabs.TabLayout.Tab)>
pub fn[T : IsTabLayout_Tab] TabLayout_OnTabSelectedListener::on_tab_unselected(
  self : TabLayout_OnTabSelectedListener,
  tab : T,
) -> Unit {
  let super_ : TabLayout_BaseOnTabSelectedListener[TabLayout_Tab] = TabLayout_BaseOnTabSelectedListener::from_jobject(
    self.0,
  )
  super_.on_tab_unselected(tab.as_tab_layout_tab())
}

///|
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.BaseOnTabSelectedListener#onTabReselected(com.google.android.material.tabs.TabLayout.Tab)>
pub fn[T : IsTabLayout_Tab] TabLayout_OnTabSelectedListener::on_tab_reselected(
  self : TabLayout_OnTabSelectedListener,
  tab : T,
) -> Unit {
  let super_ : TabLayout_BaseOnTabSelectedListener[TabLayout_Tab] = TabLayout_BaseOnTabSelectedListener::from_jobject(
    self.0,
  )
  super_.on_tab_reselected(tab.as_tab_layout_tab())
}

///|
/// Proxy implementing `com.google.android.material.tabs.TabLayout$OnTabSelectedListener`.
pub fn TabLayout_OnTabSelectedListener::implement(
  on_tab_selected? : (TabLayout_Tab?) -> Unit raise?,
  on_tab_unselected? : (TabLayout_Tab?) -> Unit raise?,
  on_tab_reselected? : (TabLayout_Tab?) -> Unit raise?,
) -> TabLayout_OnTabSelectedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"com/google/android/material/tabs/TabLayout$OnTabSelectedListener"],
    (__sig, __args) => {
      if __sig ==
        "onTabSelected(Lcom/google/android/material/tabs/TabLayout$Tab;)V" &&
        __args.length() >= 1 {
        match on_tab_selected {
          None => None
          Some(__cb) => {
            let __a0 : TabLayout_Tab? = match __args[0] {
              None => None
              Some(obj) => Some(TabLayout_Tab::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "onTabUnselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V" &&
        __args.length() >= 1 {
        match on_tab_unselected {
          None => None
          Some(__cb) => {
            let __a0 : TabLayout_Tab? = match __args[0] {
              None => None
              Some(obj) => Some(TabLayout_Tab::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "onTabReselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V" &&
        __args.length() >= 1 {
        match on_tab_reselected {
          None => None
          Some(__cb) => {
            let __a0 : TabLayout_Tab? = match __args[0] {
              None => None
              Some(obj) => Some(TabLayout_Tab::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  TabLayout_OnTabSelectedListener::from_jobject(__proxy)
}

///|
/// MoonBit side of `mbt.sub.com.google.android.material.tabs.TabLayout$OnTabSelectedListener`, a generated Java class implementing this type.
/// Each method gets the Java object first. A `raise` becomes a
/// `RuntimeException` in Java. Methods marked `= _` default to nothing (when
/// void auto-super runs first) or call `super_<method>`.
pub(open) trait TabLayout_OnTabSelectedListenerImpl {
  fn on_tab_selected(Self, TabLayout_OnTabSelectedListener, TabLayout_Tab?) -> Unit raise
  fn on_tab_unselected(Self, TabLayout_OnTabSelectedListener, TabLayout_Tab?) -> Unit raise
  fn on_tab_reselected(Self, TabLayout_OnTabSelectedListener, TabLayout_Tab?) -> Unit raise
}

///|
fn dispatch_tab_layout_on_tab_selected_listener_impl(
  target : &TabLayout_OnTabSelectedListenerImpl,
  obj : @JniRuntime.JObject,
  key : String,
  args : Array[@JniRuntime.JObject?],
) -> @JniRuntime.JObject? raise {
  ignore(args)
  let host : TabLayout_OnTabSelectedListener = TabLayout_OnTabSelectedListener::from_jobject(
    obj,
  )
  match key {
    "on_tab_selected" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(TabLayout_Tab::from_jobject(obj))
      }
      target.on_tab_selected(host, a0)
      None
    }
    "on_tab_unselected" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(TabLayout_Tab::from_jobject(obj))
      }
      target.on_tab_unselected(host, a0)
      None
    }
    "on_tab_reselected" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(TabLayout_Tab::from_jobject(obj))
      }
      target.on_tab_reselected(host, a0)
      None
    }
    _ => None
  }
}

///|
fn dispatch_tab_layout_on_tab_selected_listener_impl_fast(
  target : &TabLayout_OnTabSelectedListenerImpl,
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
  let host : TabLayout_OnTabSelectedListener = TabLayout_OnTabSelectedListener::from_jobject(
    obj,
  )
  match key {
    "on_tab_selected" => {
      let arg0 = match obj0 {
        None => None
        Some(obj) => Some(TabLayout_Tab::from_jobject(obj))
      }
      target.on_tab_selected(host, arg0)
      0
    }
    "on_tab_unselected" => {
      let arg0 = match obj0 {
        None => None
        Some(obj) => Some(TabLayout_Tab::from_jobject(obj))
      }
      target.on_tab_unselected(host, arg0)
      0
    }
    "on_tab_reselected" => {
      let arg0 = match obj0 {
        None => None
        Some(obj) => Some(TabLayout_Tab::from_jobject(obj))
      }
      target.on_tab_reselected(host, arg0)
      0
    }
    _ => 0
  }
}

///|
let m_tab_layout_on_tab_selected_listener_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/com/google/android/material/tabs/TabLayout$OnTabSelectedListener", b"<init>",
  b"(J)V", false,
)

///|
/// A new `mbt.sub.com.google.android.material.tabs.TabLayout$OnTabSelectedListener` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn TabLayout_OnTabSelectedListener::from_impl(
  target : &TabLayout_OnTabSelectedListenerImpl,
) -> TabLayout_OnTabSelectedListener raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => {
      dispatch_tab_layout_on_tab_selected_listener_impl(target, obj, key, args)
    },
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_tab_layout_on_tab_selected_listener_impl_fast(
        target, obj, key, obj0, a0, a1, a2, a3, a4,
      )
    },
  )
  let args = @JniRuntime.Args::make(1)
  args.set_i64(0, handle)
  let made = m_tab_layout_on_tab_selected_listener_impl_new.invoke_new(args)
  match made {
    Some(obj) => TabLayout_OnTabSelectedListener::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
/// Java code that creates `mbt.sub.com.google.android.material.tabs.TabLayout$OnTabSelectedListener` itself (WorkManager, FragmentManager,
/// a manifest entry) gets its MoonBit side from `make`. One factory per class:
/// raises `JniError` (`IllegalStateException`) when one is registered already;
/// use `TabLayout_OnTabSelectedListener::replace_impl_factory` to swap it.
pub fn TabLayout_OnTabSelectedListener::register_impl_factory(
  make : (TabLayout_OnTabSelectedListener) -> &TabLayout_OnTabSelectedListenerImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.register_override_factory(
    "mbt/sub/com/google/android/material/tabs/TabLayout$OnTabSelectedListener",
    obj => {
      let target = make(TabLayout_OnTabSelectedListener::from_jobject(obj))
      @JniRuntime.pin_override_fast(
        (stub, key, args) => {
          dispatch_tab_layout_on_tab_selected_listener_impl(
            target, stub, key, args,
          )
        },
        (stub, key, obj0, a0, a1, a2, a3, a4) => {
          dispatch_tab_layout_on_tab_selected_listener_impl_fast(
            target, stub, key, obj0, a0, a1, a2, a3, a4,
          )
        },
      )
    },
  )
}

///|
/// Installs `make` as the factory of `mbt.sub.com.google.android.material.tabs.TabLayout$OnTabSelectedListener`, replacing an earlier one
/// (or registering the first). A Java constructor already running the old
/// factory finishes with it; the old factory is released after.
pub fn TabLayout_OnTabSelectedListener::replace_impl_factory(
  make : (TabLayout_OnTabSelectedListener) -> &TabLayout_OnTabSelectedListenerImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.replace_override_factory(
    "mbt/sub/com/google/android/material/tabs/TabLayout$OnTabSelectedListener",
    obj => {
      let target = make(TabLayout_OnTabSelectedListener::from_jobject(obj))
      @JniRuntime.pin_override_fast(
        (stub, key, args) => {
          dispatch_tab_layout_on_tab_selected_listener_impl(
            target, stub, key, args,
          )
        },
        (stub, key, obj0, a0, a1, a2, a3, a4) => {
          dispatch_tab_layout_on_tab_selected_listener_impl_fast(
            target, stub, key, obj0, a0, a1, a2, a3, a4,
          )
        },
      )
    },
  )
}

///|
/// `mbt.sub.com.google.android.material.tabs.TabLayout$OnTabSelectedListener`, for `Class` arguments and manifests.
pub fn TabLayout_OnTabSelectedListener::impl_class_name() -> String {
  "mbt.sub.com.google.android.material.tabs.TabLayout$OnTabSelectedListener"
}
