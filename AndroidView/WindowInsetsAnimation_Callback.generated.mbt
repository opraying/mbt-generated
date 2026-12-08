///|
/// Interface that allows the application to listen to animation events for windows that cause insets.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Callback>
/// java: android.view.WindowInsetsAnimation$Callback
pub struct WindowInsetsAnimation_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimation_Callback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimation_Callback with fn from_jobject(
  obj,
) {
  WindowInsetsAnimation_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimation_Callback with fn static_class_name() {
  Some(b"android/view/WindowInsetsAnimation$Callback")
}

///|
pub impl Eq for WindowInsetsAnimation_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowInsetsAnimation_Callback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowInsetsAnimation_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowInsetsAnimation_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowInsetsAnimation_Callback with Eq::{equal, not_equal}

///|
pub extend WindowInsetsAnimation_Callback with Hash::{hash_combine, hash}

///|
pub extend WindowInsetsAnimation_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowInsetsAnimation_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WindowInsetsAnimation_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowInsetsAnimation_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowInsetsAnimation_Callback {
  fn as_window_insets_animation_callback(Self) -> WindowInsetsAnimation_Callback
}

///|
pub impl IsWindowInsetsAnimation_Callback for WindowInsetsAnimation_Callback with fn as_window_insets_animation_callback(
  self,
) {
  self
}

///|
pub extend WindowInsetsAnimation_Callback with IsWindowInsetsAnimation_Callback::{
  as_window_insets_animation_callback,
}

///|
pub impl @JavaLang.IsObject for WindowInsetsAnimation_Callback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowInsetsAnimation_Callback with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Callback#DISPATCH_MODE_CONTINUE_ON_SUBTREE>
pub const WindowInsetsAnimation_Callback_DISPATCH_MODE_CONTINUE_ON_SUBTREE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Callback#DISPATCH_MODE_STOP>
pub const WindowInsetsAnimation_Callback_DISPATCH_MODE_STOP : Int32 = 0

///|
let m_window_insets_animation_callback__dispatch_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimation$Callback", b"getDispatchMode", b"()I", false,
)

///|
/// Retrieves the dispatch mode of this listener.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Callback#getDispatchMode()>
pub fn WindowInsetsAnimation_Callback::dispatch_mode(
  self : WindowInsetsAnimation_Callback,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_animation_callback__dispatch_mode.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn WindowInsetsAnimation_Callback::dispatch_mode_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimation$Callback", b"<init>", b"(I)V", false,
)

///|
/// Creates a new `WindowInsetsAnimation` callback with the given `#getDispatchMode() dispatch mode`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Callback#Callback(int)>
pub fn WindowInsetsAnimation_Callback::new(
  dispatch_mode : Int32,
) -> WindowInsetsAnimation_Callback raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_window_insets_animation_callback__new.invoke_new_i32(
    dispatch_mode,
  )
  match made {
    Some(obj) => WindowInsetsAnimation_Callback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowInsetsAnimation_Callback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn WindowInsetsAnimation_Callback::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation_callback__on_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimation$Callback", b"onEnd", b"(Landroid/view/WindowInsetsAnimation;)V",
  false,
)

///|
/// Called when an insets animation has ended.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Callback#onEnd(android.view.WindowInsetsAnimation)>
pub fn[T : IsWindowInsetsAnimation] WindowInsetsAnimation_Callback::on_end(
  self : WindowInsetsAnimation_Callback,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_window_insets_animation_callback__on_end.invoke_void_obj(
    self.0,
    animation.as_window_insets_animation().as_jobject(),
  )
}

///|
pub fn WindowInsetsAnimation_Callback::on_end_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation_callback__on_prepare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimation$Callback", b"onPrepare", b"(Landroid/view/WindowInsetsAnimation;)V",
  false,
)

///|
/// Called when an insets animation is about to start and before the views have been laid out in the end state of the animation.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Callback#onPrepare(android.view.WindowInsetsAnimation)>
pub fn[T : IsWindowInsetsAnimation] WindowInsetsAnimation_Callback::on_prepare(
  self : WindowInsetsAnimation_Callback,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_window_insets_animation_callback__on_prepare.invoke_void_obj(
    self.0,
    animation.as_window_insets_animation().as_jobject(),
  )
}

///|
pub fn WindowInsetsAnimation_Callback::on_prepare_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation_callback__on_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimation$Callback", b"onProgress", b"(Landroid/view/WindowInsets;Ljava/util/List;)Landroid/view/WindowInsets;",
  false,
)

///|
/// Called when the insets change as part of running an animation.
/// signature: (Landroid/view/WindowInsets;Ljava/util/List<Landroid/view/WindowInsetsAnimation;>;)Landroid/view/WindowInsets;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Callback#onProgress(android.view.WindowInsets,%20java.util.List)>
pub fn[T0 : IsWindowInsets, T1 : @JavaUtil.IsList] WindowInsetsAnimation_Callback::on_progress(
  self : WindowInsetsAnimation_Callback,
  insets : T0,
  running_animations : T1,
) -> WindowInsets raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_animation_callback__on_progress.invoke_obj_obj_obj(
    self.0,
    insets.as_window_insets().as_jobject(),
    running_animations.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets::from_jobject(obj)
  }
}

///|
pub fn WindowInsetsAnimation_Callback::on_progress_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation_callback__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimation$Callback", b"onStart", b"(Landroid/view/WindowInsetsAnimation;Landroid/view/WindowInsetsAnimation$Bounds;)Landroid/view/WindowInsetsAnimation$Bounds;",
  false,
)

///|
/// Called when an insets animation gets started.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Callback#onStart(android.view.WindowInsetsAnimation,%20android.view.WindowInsetsAnimation.Bounds)>
pub fn[T0 : IsWindowInsetsAnimation, T1 : IsWindowInsetsAnimation_Bounds] WindowInsetsAnimation_Callback::on_start(
  self : WindowInsetsAnimation_Callback,
  animation : T0,
  bounds : T1,
) -> WindowInsetsAnimation_Bounds raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_animation_callback__on_start.invoke_obj_obj_obj(
    self.0,
    animation.as_window_insets_animation().as_jobject(),
    bounds.as_window_insets_animation_bounds().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsAnimation_Bounds::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsAnimation_Bounds::from_jobject(obj)
  }
}

///|
pub fn WindowInsetsAnimation_Callback::on_start_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowInsetsAnimation_Callback::cast(
  obj : T,
) -> WindowInsetsAnimation_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// MoonBit side of `mbt.sub.android.view.WindowInsetsAnimation$Callback`, a generated Java subclass of this type.
/// Each method gets the Java object first. A `raise` becomes a
/// `RuntimeException` in Java. Methods marked `= _` default to nothing (when
/// void auto-super runs first) or call `super_<method>`.
pub(open) trait WindowInsetsAnimation_CallbackImpl {
  fn on_prepare(Self, WindowInsetsAnimation_Callback, WindowInsetsAnimation) -> Unit raise = _
  fn on_start(
    Self,
    WindowInsetsAnimation_Callback,
    WindowInsetsAnimation,
    WindowInsetsAnimation_Bounds,
  ) -> WindowInsetsAnimation_Bounds raise = _
  fn on_progress(
    Self,
    WindowInsetsAnimation_Callback,
    WindowInsets,
    @JavaUtil.List[@JniRuntime.JObject],
  ) -> WindowInsets raise
  fn on_end(Self, WindowInsetsAnimation_Callback, WindowInsetsAnimation) -> Unit raise = _
}

///|
let m_window_insets_animation_callback_super_on_prepare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimation$Callback", b"onPrepare", b"(Landroid/view/WindowInsetsAnimation;)V",
  false,
)

///|
/// Calls `super.onPrepare` non-virtually on `android.view.WindowInsetsAnimation$Callback`.
pub fn WindowInsetsAnimation_Callback::super_on_prepare(
  self : WindowInsetsAnimation_Callback,
  a0 : WindowInsetsAnimation,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let super_cls = match
    @JniRuntime.cached_class(b"android/view/WindowInsetsAnimation$Callback") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_window_insets_animation_callback_super_on_prepare.borrow_args(1)
  let held0 = a0.as_jobject()
  args.set_obj(0, held0)
  m_window_insets_animation_callback_super_on_prepare.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_window_insets_animation_callback_super_on_prepare.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_window_insets_animation_callback_super_on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimation$Callback", b"onStart", b"(Landroid/view/WindowInsetsAnimation;Landroid/view/WindowInsetsAnimation$Bounds;)Landroid/view/WindowInsetsAnimation$Bounds;",
  false,
)

///|
/// Calls `super.onStart` non-virtually on `android.view.WindowInsetsAnimation$Callback`.
pub fn WindowInsetsAnimation_Callback::super_on_start(
  self : WindowInsetsAnimation_Callback,
  a0 : WindowInsetsAnimation,
  a1 : WindowInsetsAnimation_Bounds,
) -> WindowInsetsAnimation_Bounds raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let super_cls = match
    @JniRuntime.cached_class(b"android/view/WindowInsetsAnimation$Callback") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_window_insets_animation_callback_super_on_start.borrow_args(2)
  let held0 = a0.as_jobject()
  args.set_obj(0, held0)
  let held1 = a1.as_jobject()
  args.set_obj(1, held1)
  let value = m_window_insets_animation_callback_super_on_start.invoke_nonvirtual_obj(
    self.0,
    super_cls,
    args,
  )
  m_window_insets_animation_callback_super_on_start.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsAnimation_Bounds::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsAnimation_Bounds::from_jobject(obj)
  }
}

///|
let m_window_insets_animation_callback_super_on_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimation$Callback", b"onEnd", b"(Landroid/view/WindowInsetsAnimation;)V",
  false,
)

///|
/// Calls `super.onEnd` non-virtually on `android.view.WindowInsetsAnimation$Callback`.
pub fn WindowInsetsAnimation_Callback::super_on_end(
  self : WindowInsetsAnimation_Callback,
  a0 : WindowInsetsAnimation,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let super_cls = match
    @JniRuntime.cached_class(b"android/view/WindowInsetsAnimation$Callback") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_window_insets_animation_callback_super_on_end.borrow_args(1)
  let held0 = a0.as_jobject()
  args.set_obj(0, held0)
  m_window_insets_animation_callback_super_on_end.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_window_insets_animation_callback_super_on_end.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
/// Java already ran `super.onPrepare`.
impl WindowInsetsAnimation_CallbackImpl with fn on_prepare(_self, _host, _a0) {
  ()
}

///|
/// Calls `super.onStart`.
impl WindowInsetsAnimation_CallbackImpl with fn on_start(_self, host, a0, a1) {
  WindowInsetsAnimation_Callback::super_on_start(host, a0, a1)
}

///|
/// Java already ran `super.onEnd`.
impl WindowInsetsAnimation_CallbackImpl with fn on_end(_self, _host, _a0) {
  ()
}

///|
fn dispatch_window_insets_animation_callback_impl(
  target : &WindowInsetsAnimation_CallbackImpl,
  obj : @JniRuntime.JObject,
  key : String,
  args : Array[@JniRuntime.JObject?],
) -> @JniRuntime.JObject? raise {
  ignore(args)
  let host : WindowInsetsAnimation_Callback = WindowInsetsAnimation_Callback::from_jobject(
    obj,
  )
  match key {
    "on_prepare" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          WindowInsetsAnimation::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => WindowInsetsAnimation::from_jobject(obj)
      }
      target.on_prepare(host, a0)
      None
    }
    "on_start" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          WindowInsetsAnimation::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => WindowInsetsAnimation::from_jobject(obj)
      }
      let a1 = match args[2] {
        None => {
          @JniRuntime.abort_null()
          WindowInsetsAnimation_Bounds::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => WindowInsetsAnimation_Bounds::from_jobject(obj)
      }
      Some(target.on_start(host, a0, a1).as_jobject())
    }
    "on_progress" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          WindowInsets::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => WindowInsets::from_jobject(obj)
      }
      let a1 = match args[2] {
        None => {
          @JniRuntime.abort_null()
          @JavaUtil.List::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => @JavaUtil.List::from_jobject(obj)
      }
      Some(target.on_progress(host, a0, a1).as_jobject())
    }
    "on_end" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          WindowInsetsAnimation::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => WindowInsetsAnimation::from_jobject(obj)
      }
      target.on_end(host, a0)
      None
    }
    _ => None
  }
}

///|
fn dispatch_window_insets_animation_callback_impl_fast(
  target : &WindowInsetsAnimation_CallbackImpl,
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
  let host : WindowInsetsAnimation_Callback = WindowInsetsAnimation_Callback::from_jobject(
    obj,
  )
  match key {
    "on_prepare" => {
      let arg0 = match obj0 {
        None => {
          @JniRuntime.abort_null()
          WindowInsetsAnimation::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => WindowInsetsAnimation::from_jobject(obj)
      }
      target.on_prepare(host, arg0)
      0
    }
    "on_end" => {
      let arg0 = match obj0 {
        None => {
          @JniRuntime.abort_null()
          WindowInsetsAnimation::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => WindowInsetsAnimation::from_jobject(obj)
      }
      target.on_end(host, arg0)
      0
    }
    _ => 0
  }
}

///|
let m_window_insets_animation_callback_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/android/view/WindowInsetsAnimation$Callback", b"<init>", b"(JI)V", false,
)

///|
/// A new `mbt.sub.android.view.WindowInsetsAnimation$Callback` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn WindowInsetsAnimation_Callback::from_impl(
  target : &WindowInsetsAnimation_CallbackImpl,
  dispatch_mode : Int32,
) -> WindowInsetsAnimation_Callback raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => {
      dispatch_window_insets_animation_callback_impl(target, obj, key, args)
    },
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_window_insets_animation_callback_impl_fast(
        target, obj, key, obj0, a0, a1, a2, a3, a4,
      )
    },
  )
  let args = @JniRuntime.Args::make(2)
  args.set_i64(0, handle)
  args.set_i32(1, dispatch_mode)
  let made = m_window_insets_animation_callback_impl_new.invoke_new(args)
  match made {
    Some(obj) => WindowInsetsAnimation_Callback::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
/// Whether `WindowInsetsAnimation_Callback::from_impl` is available on the running Android API level (since API 30).
pub fn WindowInsetsAnimation_Callback::from_impl_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
/// Java code that creates `mbt.sub.android.view.WindowInsetsAnimation$Callback` itself (WorkManager, FragmentManager,
/// a manifest entry) gets its MoonBit side from `make`. One factory per class:
/// raises `JniError` (`IllegalStateException`) when one is registered already;
/// use `WindowInsetsAnimation_Callback::replace_impl_factory` to swap it.
pub fn WindowInsetsAnimation_Callback::register_impl_factory(
  make : (WindowInsetsAnimation_Callback) -> &WindowInsetsAnimation_CallbackImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.register_override_factory(
    "mbt/sub/android/view/WindowInsetsAnimation$Callback",
    obj => {
      let target = make(WindowInsetsAnimation_Callback::from_jobject(obj))
      @JniRuntime.pin_override_fast(
        (stub, key, args) => {
          dispatch_window_insets_animation_callback_impl(
            target, stub, key, args,
          )
        },
        (stub, key, obj0, a0, a1, a2, a3, a4) => {
          dispatch_window_insets_animation_callback_impl_fast(
            target, stub, key, obj0, a0, a1, a2, a3, a4,
          )
        },
      )
    },
  )
}

///|
/// Installs `make` as the factory of `mbt.sub.android.view.WindowInsetsAnimation$Callback`, replacing an earlier one
/// (or registering the first). A Java constructor already running the old
/// factory finishes with it; the old factory is released after.
pub fn WindowInsetsAnimation_Callback::replace_impl_factory(
  make : (WindowInsetsAnimation_Callback) -> &WindowInsetsAnimation_CallbackImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.replace_override_factory(
    "mbt/sub/android/view/WindowInsetsAnimation$Callback",
    obj => {
      let target = make(WindowInsetsAnimation_Callback::from_jobject(obj))
      @JniRuntime.pin_override_fast(
        (stub, key, args) => {
          dispatch_window_insets_animation_callback_impl(
            target, stub, key, args,
          )
        },
        (stub, key, obj0, a0, a1, a2, a3, a4) => {
          dispatch_window_insets_animation_callback_impl_fast(
            target, stub, key, obj0, a0, a1, a2, a3, a4,
          )
        },
      )
    },
  )
}

///|
/// `mbt.sub.android.view.WindowInsetsAnimation$Callback`, for `Class` arguments and manifests.
pub fn WindowInsetsAnimation_Callback::impl_class_name() -> String {
  "mbt.sub.android.view.WindowInsetsAnimation$Callback"
}
