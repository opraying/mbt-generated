///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModel>
/// java: androidx.lifecycle.ViewModel
pub struct ViewModel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewModel with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewModel with fn from_jobject(obj) {
  ViewModel(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewModel with fn static_class_name() {
  Some(b"androidx/lifecycle/ViewModel")
}

///|
pub impl Eq for ViewModel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewModel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewModel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewModel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewModel with Eq::{equal, not_equal}

///|
pub extend ViewModel with Hash::{hash_combine, hash}

///|
pub extend ViewModel with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewModel with fn to_repr(self) {
  @debug.Repr::opaque_("ViewModel", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ViewModel with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewModel {
  fn as_view_model(Self) -> ViewModel
}

///|
pub impl IsViewModel for ViewModel with fn as_view_model(self) {
  self
}

///|
pub extend ViewModel with IsViewModel::{as_view_model}

///|
pub impl @JavaLang.IsObject for ViewModel with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewModel with @JavaLang.IsObject::{as_object}

///|
let m_view_model__add_closeable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModel", b"addCloseable", b"(Ljava/lang/AutoCloseable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModel#addCloseable(java.lang.AutoCloseable)>
pub fn[T : @JavaLang.IsAutoCloseable] ViewModel::add_closeable(
  self : ViewModel,
  closeable : T,
) -> Unit {
  m_view_model__add_closeable.invoke_void_obj(
    self.0,
    closeable.as_auto_closeable().as_jobject(),
  )
}

///|
let m_view_model__add_closeable_string_auto_closeable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModel", b"addCloseable", b"(Ljava/lang/String;Ljava/lang/AutoCloseable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModel#addCloseable(java.lang.String,%20java.lang.AutoCloseable)>
pub fn[T : @JavaLang.IsAutoCloseable] ViewModel::add_closeable_string_auto_closeable(
  self : ViewModel,
  key : String,
  closeable : T,
) -> Unit {
  let args = m_view_model__add_closeable_string_auto_closeable.borrow_args(2)
  args.set_string(0, key)
  let held1 = closeable.as_auto_closeable().as_jobject()
  args.set_obj(1, held1)
  m_view_model__add_closeable_string_auto_closeable.invoke_void(self.0, args)
  args.drop_locals()
  m_view_model__add_closeable_string_auto_closeable.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_view_model__get_closeable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModel", b"getCloseable", b"(Ljava/lang/String;)Ljava/lang/AutoCloseable;",
  false,
)

///|
/// signature: <T::Ljava/lang/AutoCloseable;>(Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModel#getCloseable(java.lang.String)>
pub fn ViewModel::get_closeable(
  self : ViewModel,
  key : String,
) -> @JavaLang.AutoCloseable? {
  let args = m_view_model__get_closeable.borrow_args(1)
  args.set_string(0, key)
  let value = m_view_model__get_closeable.invoke_obj(self.0, args)
  args.drop_locals()
  m_view_model__get_closeable.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.AutoCloseable::from_jobject(obj))
  }
}

///|
let m_view_model__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModel", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModel#ViewModel()>
pub fn ViewModel::new() -> ViewModel {
  let made = m_view_model__new.invoke_new_0()
  match made {
    Some(obj) => ViewModel::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewModel::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_model__new_array_auto_closeable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModel", b"<init>", b"([Ljava/lang/AutoCloseable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModel#ViewModel(java.lang.AutoCloseable[])>
pub fn ViewModel::new_array_auto_closeable(
  closeables : @JniRuntime.JObjectArray[@JavaLang.AutoCloseable],
) -> ViewModel {
  let made = m_view_model__new_array_auto_closeable.invoke_new_obj(
    closeables.as_jobject(),
  )
  match made {
    Some(obj) => ViewModel::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewModel::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_model__new_coroutine_scope : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModel", b"<init>", b"(Lkotlinx/coroutines/CoroutineScope;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModel#ViewModel(kotlinx.coroutines.CoroutineScope)>
pub fn[T : @KotlinxCoroutines.IsCoroutineScope] ViewModel::new_coroutine_scope(
  view_model_scope : T,
) -> ViewModel {
  let made = m_view_model__new_coroutine_scope.invoke_new_obj(
    view_model_scope.as_coroutine_scope().as_jobject(),
  )
  match made {
    Some(obj) => ViewModel::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewModel::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_model__new_coroutine_scope_array_auto_closeable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModel", b"<init>", b"(Lkotlinx/coroutines/CoroutineScope;[Ljava/lang/AutoCloseable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModel#ViewModel(kotlinx.coroutines.CoroutineScope,%20java.lang.AutoCloseable[])>
pub fn[T : @KotlinxCoroutines.IsCoroutineScope] ViewModel::new_coroutine_scope_array_auto_closeable(
  view_model_scope : T,
  closeables : @JniRuntime.JObjectArray[@JavaLang.AutoCloseable],
) -> ViewModel {
  let args = m_view_model__new_coroutine_scope_array_auto_closeable.borrow_args(
    2,
  )
  let held0 = view_model_scope.as_coroutine_scope().as_jobject()
  args.set_obj(0, held0)
  let held1 = closeables.as_jobject()
  args.set_obj(1, held1)
  let made = m_view_model__new_coroutine_scope_array_auto_closeable.invoke_new(
    args,
  )
  m_view_model__new_coroutine_scope_array_auto_closeable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ViewModel::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewModel::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_model__on_cleared : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModel", b"onCleared", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModel#onCleared()>
pub fn ViewModel::on_cleared(self : ViewModel) -> Unit {
  m_view_model__on_cleared.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewModel::cast(obj : T) -> ViewModel? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// MoonBit side of `mbt.sub.androidx.lifecycle.ViewModel`, a generated Java subclass of this type.
/// Each method gets the Java object first. A `raise` becomes a
/// `RuntimeException` in Java. Methods marked `= _` default to nothing (when
/// void auto-super runs first) or call `super_<method>`.
pub(open) trait ViewModelImpl {
  fn on_cleared(Self, ViewModel) -> Unit raise = _
}

///|
let m_view_model_super_on_cleared : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModel", b"onCleared", b"()V", false,
)

///|
/// Calls `super.onCleared` non-virtually on `androidx.lifecycle.ViewModel`.
pub fn ViewModel::super_on_cleared(
  self : ViewModel,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"androidx/lifecycle/ViewModel") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = @JniRuntime.Args::make(0)
  m_view_model_super_on_cleared.invoke_nonvirtual_void(self.0, super_cls, args)
  @JniRuntime.check_jni()
}

///|
/// Java already ran `super.onCleared`.
impl ViewModelImpl with fn on_cleared(_self, _host) {
  ()
}

///|
fn dispatch_view_model_impl(
  target : &ViewModelImpl,
  obj : @JniRuntime.JObject,
  key : String,
  args : Array[@JniRuntime.JObject?],
) -> @JniRuntime.JObject? raise {
  ignore(args)
  let host : ViewModel = ViewModel::from_jobject(obj)
  match key {
    "on_cleared" => {
      target.on_cleared(host)
      None
    }
    _ => None
  }
}

///|
fn dispatch_view_model_impl_fast(
  target : &ViewModelImpl,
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
  let host : ViewModel = ViewModel::from_jobject(obj)
  match key {
    "on_cleared" => {
      target.on_cleared(host)
      0
    }
    _ => 0
  }
}

///|
let m_view_model_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/androidx/lifecycle/ViewModel", b"<init>", b"(J)V", false,
)

///|
/// A new `mbt.sub.androidx.lifecycle.ViewModel` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn ViewModel::from_impl(
  target : &ViewModelImpl,
) -> ViewModel raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => dispatch_view_model_impl(target, obj, key, args),
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_view_model_impl_fast(target, obj, key, obj0, a0, a1, a2, a3, a4)
    },
  )
  let args = @JniRuntime.Args::make(1)
  args.set_i64(0, handle)
  let made = m_view_model_impl_new.invoke_new(args)
  match made {
    Some(obj) => ViewModel::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
let m_view_model_impl_new_coroutine_scope : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/androidx/lifecycle/ViewModel", b"<init>", b"(JLkotlinx/coroutines/CoroutineScope;)V",
  false,
)

///|
/// A new `mbt.sub.androidx.lifecycle.ViewModel` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn ViewModel::from_impl_coroutine_scope(
  target : &ViewModelImpl,
  view_model_scope : @KotlinxCoroutines.CoroutineScope,
) -> ViewModel raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => dispatch_view_model_impl(target, obj, key, args),
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_view_model_impl_fast(target, obj, key, obj0, a0, a1, a2, a3, a4)
    },
  )
  let args = @JniRuntime.Args::make(2)
  args.set_i64(0, handle)
  let held0 = view_model_scope.as_jobject()
  args.set_obj(1, held0)
  let made = m_view_model_impl_new_coroutine_scope.invoke_new(args)
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ViewModel::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
let m_view_model_impl_new_array_auto_closeable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/androidx/lifecycle/ViewModel", b"<init>", b"(J[Ljava/lang/AutoCloseable;)V",
  false,
)

///|
/// A new `mbt.sub.androidx.lifecycle.ViewModel` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn ViewModel::from_impl_array_auto_closeable(
  target : &ViewModelImpl,
  closeables : @JniRuntime.JObjectArray[@JavaLang.AutoCloseable],
) -> ViewModel raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => dispatch_view_model_impl(target, obj, key, args),
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_view_model_impl_fast(target, obj, key, obj0, a0, a1, a2, a3, a4)
    },
  )
  let args = @JniRuntime.Args::make(2)
  args.set_i64(0, handle)
  let held0 = closeables.as_jobject()
  args.set_obj(1, held0)
  let made = m_view_model_impl_new_array_auto_closeable.invoke_new(args)
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ViewModel::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
let m_view_model_impl_new_coroutine_scope_array_auto_closeable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/androidx/lifecycle/ViewModel", b"<init>", b"(JLkotlinx/coroutines/CoroutineScope;[Ljava/lang/AutoCloseable;)V",
  false,
)

///|
/// A new `mbt.sub.androidx.lifecycle.ViewModel` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn ViewModel::from_impl_coroutine_scope_array_auto_closeable(
  target : &ViewModelImpl,
  view_model_scope : @KotlinxCoroutines.CoroutineScope,
  closeables : @JniRuntime.JObjectArray[@JavaLang.AutoCloseable],
) -> ViewModel raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => dispatch_view_model_impl(target, obj, key, args),
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_view_model_impl_fast(target, obj, key, obj0, a0, a1, a2, a3, a4)
    },
  )
  let args = @JniRuntime.Args::make(3)
  args.set_i64(0, handle)
  let held0 = view_model_scope.as_jobject()
  args.set_obj(1, held0)
  let held1 = closeables.as_jobject()
  args.set_obj(2, held1)
  let made = m_view_model_impl_new_coroutine_scope_array_auto_closeable.invoke_new(
    args,
  )
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ViewModel::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
/// Java code that creates `mbt.sub.androidx.lifecycle.ViewModel` itself (WorkManager, FragmentManager,
/// a manifest entry) gets its MoonBit side from `make`. One factory per class:
/// raises `JniError` (`IllegalStateException`) when one is registered already;
/// use `ViewModel::replace_impl_factory` to swap it.
pub fn ViewModel::register_impl_factory(
  make : (ViewModel) -> &ViewModelImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.register_override_factory(
    "mbt/sub/androidx/lifecycle/ViewModel",
    obj => {
      let target = make(ViewModel::from_jobject(obj))
      @JniRuntime.pin_override_fast(
        (stub, key, args) => dispatch_view_model_impl(target, stub, key, args),
        (stub, key, obj0, a0, a1, a2, a3, a4) => {
          dispatch_view_model_impl_fast(
            target, stub, key, obj0, a0, a1, a2, a3, a4,
          )
        },
      )
    },
  )
}

///|
/// Installs `make` as the factory of `mbt.sub.androidx.lifecycle.ViewModel`, replacing an earlier one
/// (or registering the first). A Java constructor already running the old
/// factory finishes with it; the old factory is released after.
pub fn ViewModel::replace_impl_factory(
  make : (ViewModel) -> &ViewModelImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.replace_override_factory("mbt/sub/androidx/lifecycle/ViewModel", obj => {
    let target = make(ViewModel::from_jobject(obj))
    @JniRuntime.pin_override_fast(
      (stub, key, args) => dispatch_view_model_impl(target, stub, key, args),
      (stub, key, obj0, a0, a1, a2, a3, a4) => {
        dispatch_view_model_impl_fast(
          target, stub, key, obj0, a0, a1, a2, a3, a4,
        )
      },
    )
  })
}

///|
/// `mbt.sub.androidx.lifecycle.ViewModel`, for `Class` arguments and manifests.
pub fn ViewModel::impl_class_name() -> String {
  "mbt.sub.androidx.lifecycle.ViewModel"
}
