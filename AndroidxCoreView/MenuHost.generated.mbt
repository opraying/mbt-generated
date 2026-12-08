///|
/// A class that allows you to host and keep track of `MenuProvider`s that will supply `android.view.MenuItem`s to the app bar.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuHost>
/// java: androidx.core.view.MenuHost
pub struct MenuHost(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MenuHost with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MenuHost with fn from_jobject(obj) {
  MenuHost(obj)
}

///|
pub impl @JniRuntime.JavaObject for MenuHost with fn static_class_name() {
  Some(b"androidx/core/view/MenuHost")
}

///|
pub impl Eq for MenuHost with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MenuHost with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MenuHost with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MenuHost with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MenuHost with Eq::{equal, not_equal}

///|
pub extend MenuHost with Hash::{hash_combine, hash}

///|
pub extend MenuHost with Show::{output, to_string}

///|
pub impl @debug.Debug for MenuHost with fn to_repr(self) {
  @debug.Repr::opaque_("MenuHost", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MenuHost with @debug.Debug::{to_repr}

///|
pub(open) trait IsMenuHost {
  fn as_menu_host(Self) -> MenuHost
}

///|
pub impl IsMenuHost for MenuHost with fn as_menu_host(self) {
  self
}

///|
pub extend MenuHost with IsMenuHost::{as_menu_host}

///|
pub impl @JavaLang.IsObject for MenuHost with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MenuHost with @JavaLang.IsObject::{as_object}

///|
let m_menu_host__add_menu_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuHost", b"addMenuProvider", b"(Landroidx/core/view/MenuProvider;)V",
  false,
)

///|
/// Adds the given `MenuProvider` to this `MenuHost`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuHost#addMenuProvider(androidx.core.view.MenuProvider)>
pub fn[T : IsMenuProvider] MenuHost::add_menu_provider(
  self : MenuHost,
  provider : T,
) -> Unit {
  m_menu_host__add_menu_provider.invoke_void_obj(
    self.0,
    provider.as_menu_provider().as_jobject(),
  )
}

///|
let m_menu_host__add_menu_provider_lifecycle_owner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuHost", b"addMenuProvider", b"(Landroidx/core/view/MenuProvider;Landroidx/lifecycle/LifecycleOwner;)V",
  false,
)

///|
/// Adds the given `MenuProvider` to this `MenuHost`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuHost#addMenuProvider(androidx.core.view.MenuProvider,%20androidx.lifecycle.LifecycleOwner)>
pub fn[T0 : IsMenuProvider, T1 : @AndroidxLifecycle.IsLifecycleOwner] MenuHost::add_menu_provider_lifecycle_owner(
  self : MenuHost,
  provider : T0,
  owner : T1,
) -> Unit {
  m_menu_host__add_menu_provider_lifecycle_owner.invoke_void_obj_obj(
    self.0,
    provider.as_menu_provider().as_jobject(),
    owner.as_lifecycle_owner().as_jobject(),
  )
}

///|
let m_menu_host__add_menu_provider_lifecycle_owner_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuHost", b"addMenuProvider", b"(Landroidx/core/view/MenuProvider;Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$State;)V",
  false,
)

///|
/// Adds the given `MenuProvider` to this `MenuHost` once the given `LifecycleOwner` reaches the given `Lifecycle.State`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuHost#addMenuProvider(androidx.core.view.MenuProvider,%20androidx.lifecycle.LifecycleOwner,%20androidx.lifecycle.Lifecycle.State)>
pub fn[
  T0 : IsMenuProvider,
  T1 : @AndroidxLifecycle.IsLifecycleOwner,
  T2 : @AndroidxLifecycle.IsLifecycle_State,
] MenuHost::add_menu_provider_lifecycle_owner_state(
  self : MenuHost,
  provider : T0,
  owner : T1,
  state : T2,
) -> Unit {
  let args = m_menu_host__add_menu_provider_lifecycle_owner_state.borrow_args(3)
  let held0 = provider.as_menu_provider().as_jobject()
  args.set_obj(0, held0)
  let held1 = owner.as_lifecycle_owner().as_jobject()
  args.set_obj(1, held1)
  let held2 = state.as_lifecycle_state().as_jobject()
  args.set_obj(2, held2)
  m_menu_host__add_menu_provider_lifecycle_owner_state.invoke_void(self.0, args)
  m_menu_host__add_menu_provider_lifecycle_owner_state.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_menu_host__invalidate_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuHost", b"invalidateMenu", b"()V", false,
)

///|
/// Invalidates the `android.view.Menu` to ensure that what is displayed matches the current internal state of the menu.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuHost#invalidateMenu()>
pub fn MenuHost::invalidate_menu(self : MenuHost) -> Unit {
  m_menu_host__invalidate_menu.invoke_void_0(self.0)
}

///|
let m_menu_host__remove_menu_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuHost", b"removeMenuProvider", b"(Landroidx/core/view/MenuProvider;)V",
  false,
)

///|
/// Removes the given `MenuProvider` from this `MenuHost`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuHost#removeMenuProvider(androidx.core.view.MenuProvider)>
pub fn[T : IsMenuProvider] MenuHost::remove_menu_provider(
  self : MenuHost,
  provider : T,
) -> Unit {
  m_menu_host__remove_menu_provider.invoke_void_obj(
    self.0,
    provider.as_menu_provider().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MenuHost::cast(obj : T) -> MenuHost? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.MenuHost`.
pub fn MenuHost::implement(
  add_menu_provider? : (MenuProvider) -> Unit raise?,
  add_menu_provider_lifecycle_owner? : (
    MenuProvider,
    @AndroidxLifecycle.LifecycleOwner,
  ) -> Unit raise?,
  add_menu_provider_lifecycle_owner_state? : (
    MenuProvider,
    @AndroidxLifecycle.LifecycleOwner,
    @AndroidxLifecycle.Lifecycle_State,
  ) -> Unit raise?,
  remove_menu_provider? : (MenuProvider) -> Unit raise?,
  invalidate_menu? : () -> Unit raise?,
) -> MenuHost raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"androidx/core/view/MenuHost"], (
    __sig,
    __args,
  ) => {
    if __sig == "addMenuProvider(Landroidx/core/view/MenuProvider;)V" &&
      __args.length() >= 1 {
      match add_menu_provider {
        None => None
        Some(__cb) => {
          let __a0 : MenuProvider = match __args[0] {
            None => {
              @JniRuntime.abort_null()
              MenuProvider::from_jobject(@JniRuntime.null_object())
            }
            Some(obj) => MenuProvider::from_jobject(obj)
          }
          __cb(__a0)
          None
        }
      }
    } else if __sig ==
      "addMenuProvider(Landroidx/core/view/MenuProvider;Landroidx/lifecycle/LifecycleOwner;)V" &&
      __args.length() >= 2 {
      match add_menu_provider_lifecycle_owner {
        None => None
        Some(__cb) => {
          let __a0 : MenuProvider = match __args[0] {
            None => {
              @JniRuntime.abort_null()
              MenuProvider::from_jobject(@JniRuntime.null_object())
            }
            Some(obj) => MenuProvider::from_jobject(obj)
          }
          let __a1 : @AndroidxLifecycle.LifecycleOwner = match __args[1] {
            None => {
              @JniRuntime.abort_null()
              @AndroidxLifecycle.LifecycleOwner::from_jobject(
                @JniRuntime.null_object(),
              )
            }
            Some(obj) => @AndroidxLifecycle.LifecycleOwner::from_jobject(obj)
          }
          __cb(__a0, __a1)
          None
        }
      }
    } else if __sig ==
      "addMenuProvider(Landroidx/core/view/MenuProvider;Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$State;)V" &&
      __args.length() >= 3 {
      match add_menu_provider_lifecycle_owner_state {
        None => None
        Some(__cb) => {
          let __a0 : MenuProvider = match __args[0] {
            None => {
              @JniRuntime.abort_null()
              MenuProvider::from_jobject(@JniRuntime.null_object())
            }
            Some(obj) => MenuProvider::from_jobject(obj)
          }
          let __a1 : @AndroidxLifecycle.LifecycleOwner = match __args[1] {
            None => {
              @JniRuntime.abort_null()
              @AndroidxLifecycle.LifecycleOwner::from_jobject(
                @JniRuntime.null_object(),
              )
            }
            Some(obj) => @AndroidxLifecycle.LifecycleOwner::from_jobject(obj)
          }
          let __a2 : @AndroidxLifecycle.Lifecycle_State = match __args[2] {
            None => {
              @JniRuntime.abort_null()
              @AndroidxLifecycle.Lifecycle_State::from_jobject(
                @JniRuntime.null_object(),
              )
            }
            Some(obj) => @AndroidxLifecycle.Lifecycle_State::from_jobject(obj)
          }
          __cb(__a0, __a1, __a2)
          None
        }
      }
    } else if __sig == "removeMenuProvider(Landroidx/core/view/MenuProvider;)V" &&
      __args.length() >= 1 {
      match remove_menu_provider {
        None => None
        Some(__cb) => {
          let __a0 : MenuProvider = match __args[0] {
            None => {
              @JniRuntime.abort_null()
              MenuProvider::from_jobject(@JniRuntime.null_object())
            }
            Some(obj) => MenuProvider::from_jobject(obj)
          }
          __cb(__a0)
          None
        }
      }
    } else if __sig == "invalidateMenu()V" {
      match invalidate_menu {
        None => None
        Some(__cb) => {
          __cb()
          None
        }
      }
    } else {
      None
    }
  })
  MenuHost::from_jobject(__proxy)
}
