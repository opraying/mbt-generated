///|
/// Interface definition for a callback to be invoked when a view is clicked.
/// Docs: <https://developer.android.com/reference/android/view/View.OnClickListener>
/// java: android.view.View$OnClickListener
pub struct View_OnClickListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for View_OnClickListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for View_OnClickListener with fn from_jobject(
  obj,
) {
  View_OnClickListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for View_OnClickListener with fn static_class_name() {
  Some(b"android/view/View$OnClickListener")
}

///|
pub impl Eq for View_OnClickListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for View_OnClickListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for View_OnClickListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend View_OnClickListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend View_OnClickListener with Eq::{equal, not_equal}

///|
pub extend View_OnClickListener with Hash::{hash_combine, hash}

///|
pub extend View_OnClickListener with Show::{output, to_string}

///|
pub impl @debug.Debug for View_OnClickListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "View_OnClickListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend View_OnClickListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsView_OnClickListener {
  fn as_view_on_click_listener(Self) -> View_OnClickListener
}

///|
pub impl IsView_OnClickListener for View_OnClickListener with fn as_view_on_click_listener(
  self,
) {
  self
}

///|
pub extend View_OnClickListener with IsView_OnClickListener::{
  as_view_on_click_listener,
}

///|
pub impl @JavaLang.IsObject for View_OnClickListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend View_OnClickListener with @JavaLang.IsObject::{as_object}

///|
let m_view_on_click_listener__on_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$OnClickListener", b"onClick", b"(Landroid/view/View;)V", false,
)

///|
/// Called when a view has been clicked.
/// Docs: <https://developer.android.com/reference/android/view/View.OnClickListener#onClick(android.view.View)>
pub fn[T : IsView] View_OnClickListener::on_click(
  self : View_OnClickListener,
  v : T,
) -> Unit {
  m_view_on_click_listener__on_click.invoke_void_obj(
    self.0,
    v.as_view().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] View_OnClickListener::cast(
  obj : T,
) -> View_OnClickListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.View$OnClickListener.onClick`.
pub fn View_OnClickListener::implement(
  on_click : (View?) -> Unit raise?,
) -> View_OnClickListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/View$OnClickListener"],
    (__sig, __args) => {
      if __sig == "onClick(Landroid/view/View;)V" && __args.length() >= 1 {
        let __a0 : View? = match __args[0] {
          None => None
          Some(obj) => Some(View::from_jobject(obj))
        }
        on_click(__a0)
        None
      } else {
        None
      }
    },
  )
  View_OnClickListener::from_jobject(__proxy)
}

///|
/// MoonBit side of `mbt.sub.android.view.View$OnClickListener`, a generated Java class implementing this type.
/// Each method gets the Java object first. A `raise` becomes a
/// `RuntimeException` in Java. Methods marked `= _` default to nothing (when
/// void auto-super runs first) or call `super_<method>`.
pub(open) trait View_OnClickListenerImpl {
  fn on_click(Self, View_OnClickListener, View?) -> Unit raise
}

///|
fn dispatch_view_on_click_listener_impl(
  target : &View_OnClickListenerImpl,
  obj : @JniRuntime.JObject,
  key : String,
  args : Array[@JniRuntime.JObject?],
) -> @JniRuntime.JObject? raise {
  ignore(args)
  let host : View_OnClickListener = View_OnClickListener::from_jobject(obj)
  match key {
    "on_click" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(View::from_jobject(obj))
      }
      target.on_click(host, a0)
      None
    }
    _ => None
  }
}

///|
fn dispatch_view_on_click_listener_impl_fast(
  target : &View_OnClickListenerImpl,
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
  let host : View_OnClickListener = View_OnClickListener::from_jobject(obj)
  match key {
    "on_click" => {
      let arg0 = match obj0 {
        None => None
        Some(obj) => Some(View::from_jobject(obj))
      }
      target.on_click(host, arg0)
      0
    }
    _ => 0
  }
}

///|
let m_view_on_click_listener_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/android/view/View$OnClickListener", b"<init>", b"(J)V", false,
)

///|
/// A new `mbt.sub.android.view.View$OnClickListener` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn View_OnClickListener::from_impl(
  target : &View_OnClickListenerImpl,
) -> View_OnClickListener raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => {
      dispatch_view_on_click_listener_impl(target, obj, key, args)
    },
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_view_on_click_listener_impl_fast(
        target, obj, key, obj0, a0, a1, a2, a3, a4,
      )
    },
  )
  let args = @JniRuntime.Args::make(1)
  args.set_i64(0, handle)
  let made = m_view_on_click_listener_impl_new.invoke_new(args)
  match made {
    Some(obj) => View_OnClickListener::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
/// Java code that creates `mbt.sub.android.view.View$OnClickListener` itself (WorkManager, FragmentManager,
/// a manifest entry) gets its MoonBit side from `make`. One factory per class:
/// raises `JniError` (`IllegalStateException`) when one is registered already;
/// use `View_OnClickListener::replace_impl_factory` to swap it.
pub fn View_OnClickListener::register_impl_factory(
  make : (View_OnClickListener) -> &View_OnClickListenerImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.register_override_factory(
    "mbt/sub/android/view/View$OnClickListener",
    obj => {
      let target = make(View_OnClickListener::from_jobject(obj))
      @JniRuntime.pin_override_fast(
        (stub, key, args) => {
          dispatch_view_on_click_listener_impl(target, stub, key, args)
        },
        (stub, key, obj0, a0, a1, a2, a3, a4) => {
          dispatch_view_on_click_listener_impl_fast(
            target, stub, key, obj0, a0, a1, a2, a3, a4,
          )
        },
      )
    },
  )
}

///|
/// Installs `make` as the factory of `mbt.sub.android.view.View$OnClickListener`, replacing an earlier one
/// (or registering the first). A Java constructor already running the old
/// factory finishes with it; the old factory is released after.
pub fn View_OnClickListener::replace_impl_factory(
  make : (View_OnClickListener) -> &View_OnClickListenerImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.replace_override_factory(
    "mbt/sub/android/view/View$OnClickListener",
    obj => {
      let target = make(View_OnClickListener::from_jobject(obj))
      @JniRuntime.pin_override_fast(
        (stub, key, args) => {
          dispatch_view_on_click_listener_impl(target, stub, key, args)
        },
        (stub, key, obj0, a0, a1, a2, a3, a4) => {
          dispatch_view_on_click_listener_impl_fast(
            target, stub, key, obj0, a0, a1, a2, a3, a4,
          )
        },
      )
    },
  )
}

///|
/// `mbt.sub.android.view.View$OnClickListener`, for `Class` arguments and manifests.
pub fn View_OnClickListener::impl_class_name() -> String {
  "mbt.sub.android.view.View$OnClickListener"
}
