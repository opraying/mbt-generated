///|
/// Callback interface invoked when a tab's selection state changes.
/// signature: <T:Lcom/google/android/material/tabs/TabLayout$Tab;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.BaseOnTabSelectedListener>
/// java: com.google.android.material.tabs.TabLayout$BaseOnTabSelectedListener
pub struct TabLayout_BaseOnTabSelectedListener[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for TabLayout_BaseOnTabSelectedListener[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for TabLayout_BaseOnTabSelectedListener[T] with fn from_jobject(
  obj,
) {
  TabLayout_BaseOnTabSelectedListener(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for TabLayout_BaseOnTabSelectedListener[T] with fn static_class_name() {
  Some(b"com/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener")
}

///|
pub impl[T] Eq for TabLayout_BaseOnTabSelectedListener[T] with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl[T] Hash for TabLayout_BaseOnTabSelectedListener[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for TabLayout_BaseOnTabSelectedListener[T] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TabLayout_BaseOnTabSelectedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TabLayout_BaseOnTabSelectedListener with Eq::{equal, not_equal}

///|
pub extend TabLayout_BaseOnTabSelectedListener with Hash::{hash_combine, hash}

///|
pub extend TabLayout_BaseOnTabSelectedListener with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for TabLayout_BaseOnTabSelectedListener[T] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TabLayout_BaseOnTabSelectedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TabLayout_BaseOnTabSelectedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsTabLayout_BaseOnTabSelectedListener {
  fn as_tab_layout_base_on_tab_selected_listener(Self) -> TabLayout_BaseOnTabSelectedListener[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsTabLayout_BaseOnTabSelectedListener for TabLayout_BaseOnTabSelectedListener[
  T,
] with fn as_tab_layout_base_on_tab_selected_listener(self) {
  TabLayout_BaseOnTabSelectedListener::from_jobject(self.0)
}

///|
pub extend TabLayout_BaseOnTabSelectedListener with IsTabLayout_BaseOnTabSelectedListener::{
  as_tab_layout_base_on_tab_selected_listener,
}

///|
pub impl[T] @JavaLang.IsObject for TabLayout_BaseOnTabSelectedListener[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TabLayout_BaseOnTabSelectedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_tab_layout_base_on_tab_selected_listener__on_tab_reselected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener", b"onTabReselected",
  b"(Lcom/google/android/material/tabs/TabLayout$Tab;)V", false,
)

///|
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.BaseOnTabSelectedListener#onTabReselected(com.google.android.material.tabs.TabLayout.Tab)>
pub fn[T : @JniRuntime.JavaObject] TabLayout_BaseOnTabSelectedListener::on_tab_reselected(
  self : TabLayout_BaseOnTabSelectedListener[T],
  tab : T,
) -> Unit {
  m_tab_layout_base_on_tab_selected_listener__on_tab_reselected.invoke_void_obj(
    self.0,
    tab.as_jobject(),
  )
}

///|
let m_tab_layout_base_on_tab_selected_listener__on_tab_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener", b"onTabSelected",
  b"(Lcom/google/android/material/tabs/TabLayout$Tab;)V", false,
)

///|
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.BaseOnTabSelectedListener#onTabSelected(com.google.android.material.tabs.TabLayout.Tab)>
pub fn[T : @JniRuntime.JavaObject] TabLayout_BaseOnTabSelectedListener::on_tab_selected(
  self : TabLayout_BaseOnTabSelectedListener[T],
  tab : T,
) -> Unit {
  m_tab_layout_base_on_tab_selected_listener__on_tab_selected.invoke_void_obj(
    self.0,
    tab.as_jobject(),
  )
}

///|
let m_tab_layout_base_on_tab_selected_listener__on_tab_unselected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener", b"onTabUnselected",
  b"(Lcom/google/android/material/tabs/TabLayout$Tab;)V", false,
)

///|
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.BaseOnTabSelectedListener#onTabUnselected(com.google.android.material.tabs.TabLayout.Tab)>
pub fn[T : @JniRuntime.JavaObject] TabLayout_BaseOnTabSelectedListener::on_tab_unselected(
  self : TabLayout_BaseOnTabSelectedListener[T],
  tab : T,
) -> Unit {
  m_tab_layout_base_on_tab_selected_listener__on_tab_unselected.invoke_void_obj(
    self.0,
    tab.as_jobject(),
  )
}

///|
pub fn[W : @JniRuntime.JavaObject, T] TabLayout_BaseOnTabSelectedListener::cast(
  obj : W,
) -> TabLayout_BaseOnTabSelectedListener[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.tabs.TabLayout$BaseOnTabSelectedListener`.
pub fn[T : @JniRuntime.JavaObject] TabLayout_BaseOnTabSelectedListener::implement(
  on_tab_selected? : (T?) -> Unit raise?,
  on_tab_unselected? : (T?) -> Unit raise?,
  on_tab_reselected? : (T?) -> Unit raise?,
) -> TabLayout_BaseOnTabSelectedListener[T] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"com/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener"],
    (__sig, __args) => {
      if __sig ==
        "onTabSelected(Lcom/google/android/material/tabs/TabLayout$Tab;)V" &&
        __args.length() >= 1 {
        match on_tab_selected {
          None => None
          Some(__cb) => {
            let __a0 : T? = match __args[0] {
              None => None
              Some(obj) => Some(T::from_jobject(obj))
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
            let __a0 : T? = match __args[0] {
              None => None
              Some(obj) => Some(T::from_jobject(obj))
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
            let __a0 : T? = match __args[0] {
              None => None
              Some(obj) => Some(T::from_jobject(obj))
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
  TabLayout_BaseOnTabSelectedListener::from_jobject(__proxy)
}
