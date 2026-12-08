///|
/// A collection of methods that may be invoked by `BiometricPrompt` during authentication.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.AuthenticationCallback>
/// java: androidx.biometric.BiometricPrompt$AuthenticationCallback
pub struct BiometricPrompt_AuthenticationCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BiometricPrompt_AuthenticationCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BiometricPrompt_AuthenticationCallback with fn from_jobject(
  obj,
) {
  BiometricPrompt_AuthenticationCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for BiometricPrompt_AuthenticationCallback with fn static_class_name() {
  Some(b"androidx/biometric/BiometricPrompt$AuthenticationCallback")
}

///|
pub impl Eq for BiometricPrompt_AuthenticationCallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for BiometricPrompt_AuthenticationCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BiometricPrompt_AuthenticationCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BiometricPrompt_AuthenticationCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BiometricPrompt_AuthenticationCallback with Eq::{equal, not_equal}

///|
pub extend BiometricPrompt_AuthenticationCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend BiometricPrompt_AuthenticationCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for BiometricPrompt_AuthenticationCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "BiometricPrompt_AuthenticationCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BiometricPrompt_AuthenticationCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsBiometricPrompt_AuthenticationCallback {
  fn as_biometric_prompt_authentication_callback(Self) -> BiometricPrompt_AuthenticationCallback
}

///|
pub impl IsBiometricPrompt_AuthenticationCallback for BiometricPrompt_AuthenticationCallback with fn as_biometric_prompt_authentication_callback(
  self,
) {
  self
}

///|
pub extend BiometricPrompt_AuthenticationCallback with IsBiometricPrompt_AuthenticationCallback::{
  as_biometric_prompt_authentication_callback,
}

///|
pub impl @JavaLang.IsObject for BiometricPrompt_AuthenticationCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BiometricPrompt_AuthenticationCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_biometric_prompt_authentication_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$AuthenticationCallback", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.AuthenticationCallback#AuthenticationCallback()>
pub fn BiometricPrompt_AuthenticationCallback::new() -> BiometricPrompt_AuthenticationCallback {
  let made = m_biometric_prompt_authentication_callback__new.invoke_new_0()
  match made {
    Some(obj) => BiometricPrompt_AuthenticationCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_AuthenticationCallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_biometric_prompt_authentication_callback__on_authentication_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$AuthenticationCallback", b"onAuthenticationError",
  b"(ILjava/lang/CharSequence;)V", false,
)

///|
/// Called when an unrecoverable error has been encountered and authentication has stopped.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.AuthenticationCallback#onAuthenticationError(int,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] BiometricPrompt_AuthenticationCallback::on_authentication_error(
  self : BiometricPrompt_AuthenticationCallback,
  error_code : Int32,
  err_string : T,
) -> Unit {
  m_biometric_prompt_authentication_callback__on_authentication_error.invoke_void_i32_obj(
    self.0,
    error_code,
    err_string.to_char_sequence(),
  )
}

///|
let m_biometric_prompt_authentication_callback__on_authentication_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$AuthenticationCallback", b"onAuthenticationFailed",
  b"()V", false,
)

///|
/// Called when a biometric (e.g.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.AuthenticationCallback#onAuthenticationFailed()>
pub fn BiometricPrompt_AuthenticationCallback::on_authentication_failed(
  self : BiometricPrompt_AuthenticationCallback,
) -> Unit {
  m_biometric_prompt_authentication_callback__on_authentication_failed.invoke_void_0(
    self.0,
  )
}

///|
let m_biometric_prompt_authentication_callback__on_authentication_succeeded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$AuthenticationCallback", b"onAuthenticationSucceeded",
  b"(Landroidx/biometric/BiometricPrompt$AuthenticationResult;)V", false,
)

///|
/// Called when a biometric (e.g.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.AuthenticationCallback#onAuthenticationSucceeded(androidx.biometric.BiometricPrompt.AuthenticationResult)>
pub fn[T : IsBiometricPrompt_AuthenticationResult] BiometricPrompt_AuthenticationCallback::on_authentication_succeeded(
  self : BiometricPrompt_AuthenticationCallback,
  result : T,
) -> Unit {
  m_biometric_prompt_authentication_callback__on_authentication_succeeded.invoke_void_obj(
    self.0,
    result.as_biometric_prompt_authentication_result().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] BiometricPrompt_AuthenticationCallback::cast(
  obj : T,
) -> BiometricPrompt_AuthenticationCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// MoonBit side of `mbt.sub.androidx.biometric.BiometricPrompt$AuthenticationCallback`, a generated Java subclass of this type.
/// Each method gets the Java object first. A `raise` becomes a
/// `RuntimeException` in Java. Methods marked `= _` default to nothing (when
/// void auto-super runs first) or call `super_<method>`.
pub(open) trait BiometricPrompt_AuthenticationCallbackImpl {
  fn on_authentication_error(
    Self,
    BiometricPrompt_AuthenticationCallback,
    Int32,
    @JavaLang.CharSequence,
  ) -> Unit raise = _
  fn on_authentication_succeeded(
    Self,
    BiometricPrompt_AuthenticationCallback,
    BiometricPrompt_AuthenticationResult,
  ) -> Unit raise = _
  fn on_authentication_failed(Self, BiometricPrompt_AuthenticationCallback) -> Unit raise = _
}

///|
let m_biometric_prompt_authentication_callback_super_on_authentication_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$AuthenticationCallback", b"onAuthenticationError",
  b"(ILjava/lang/CharSequence;)V", false,
)

///|
/// Calls `super.onAuthenticationError` non-virtually on `androidx.biometric.BiometricPrompt$AuthenticationCallback`.
pub fn BiometricPrompt_AuthenticationCallback::super_on_authentication_error(
  self : BiometricPrompt_AuthenticationCallback,
  a0 : Int32,
  a1 : @JavaLang.CharSequence,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(
      b"androidx/biometric/BiometricPrompt$AuthenticationCallback",
    ) {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_biometric_prompt_authentication_callback_super_on_authentication_error.borrow_args(
    2,
  )
  args.set_i32(0, a0)
  let held1 = a1.as_jobject()
  args.set_obj(1, held1)
  m_biometric_prompt_authentication_callback_super_on_authentication_error.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_biometric_prompt_authentication_callback_super_on_authentication_error.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
let m_biometric_prompt_authentication_callback_super_on_authentication_succeeded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$AuthenticationCallback", b"onAuthenticationSucceeded",
  b"(Landroidx/biometric/BiometricPrompt$AuthenticationResult;)V", false,
)

///|
/// Calls `super.onAuthenticationSucceeded` non-virtually on `androidx.biometric.BiometricPrompt$AuthenticationCallback`.
pub fn BiometricPrompt_AuthenticationCallback::super_on_authentication_succeeded(
  self : BiometricPrompt_AuthenticationCallback,
  a0 : BiometricPrompt_AuthenticationResult,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(
      b"androidx/biometric/BiometricPrompt$AuthenticationCallback",
    ) {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_biometric_prompt_authentication_callback_super_on_authentication_succeeded.borrow_args(
    1,
  )
  let held0 = a0.as_jobject()
  args.set_obj(0, held0)
  m_biometric_prompt_authentication_callback_super_on_authentication_succeeded.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_biometric_prompt_authentication_callback_super_on_authentication_succeeded.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_biometric_prompt_authentication_callback_super_on_authentication_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$AuthenticationCallback", b"onAuthenticationFailed",
  b"()V", false,
)

///|
/// Calls `super.onAuthenticationFailed` non-virtually on `androidx.biometric.BiometricPrompt$AuthenticationCallback`.
pub fn BiometricPrompt_AuthenticationCallback::super_on_authentication_failed(
  self : BiometricPrompt_AuthenticationCallback,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(
      b"androidx/biometric/BiometricPrompt$AuthenticationCallback",
    ) {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = @JniRuntime.Args::make(0)
  m_biometric_prompt_authentication_callback_super_on_authentication_failed.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  @JniRuntime.check_jni()
}

///|
/// Java already ran `super.onAuthenticationError`.
impl BiometricPrompt_AuthenticationCallbackImpl with fn on_authentication_error(
  _self,
  _host,
  _a0,
  _a1,
) {
  ()
}

///|
/// Java already ran `super.onAuthenticationSucceeded`.
impl BiometricPrompt_AuthenticationCallbackImpl with fn on_authentication_succeeded(
  _self,
  _host,
  _a0,
) {
  ()
}

///|
/// Java already ran `super.onAuthenticationFailed`.
impl BiometricPrompt_AuthenticationCallbackImpl with fn on_authentication_failed(
  _self,
  _host,
) {
  ()
}

///|
fn dispatch_biometric_prompt_authentication_callback_impl(
  target : &BiometricPrompt_AuthenticationCallbackImpl,
  obj : @JniRuntime.JObject,
  key : String,
  args : Array[@JniRuntime.JObject?],
) -> @JniRuntime.JObject? raise {
  ignore(args)
  let host : BiometricPrompt_AuthenticationCallback = BiometricPrompt_AuthenticationCallback::from_jobject(
    obj,
  )
  match key {
    "on_authentication_error" => {
      let a0 = @JniRuntime.unbox_int(args[1])
      let a1 = match args[2] {
        None => {
          @JniRuntime.abort_null()
          @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
      }
      target.on_authentication_error(host, a0, a1)
      None
    }
    "on_authentication_succeeded" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          BiometricPrompt_AuthenticationResult::from_jobject(
            @JniRuntime.null_object(),
          )
        }
        Some(obj) => BiometricPrompt_AuthenticationResult::from_jobject(obj)
      }
      target.on_authentication_succeeded(host, a0)
      None
    }
    "on_authentication_failed" => {
      target.on_authentication_failed(host)
      None
    }
    _ => None
  }
}

///|
fn dispatch_biometric_prompt_authentication_callback_impl_fast(
  target : &BiometricPrompt_AuthenticationCallbackImpl,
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
  let host : BiometricPrompt_AuthenticationCallback = BiometricPrompt_AuthenticationCallback::from_jobject(
    obj,
  )
  match key {
    "on_authentication_succeeded" => {
      let arg0 = match obj0 {
        None => {
          @JniRuntime.abort_null()
          BiometricPrompt_AuthenticationResult::from_jobject(
            @JniRuntime.null_object(),
          )
        }
        Some(obj) => BiometricPrompt_AuthenticationResult::from_jobject(obj)
      }
      target.on_authentication_succeeded(host, arg0)
      0
    }
    "on_authentication_failed" => {
      target.on_authentication_failed(host)
      0
    }
    _ => 0
  }
}

///|
let m_biometric_prompt_authentication_callback_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/androidx/biometric/BiometricPrompt$AuthenticationCallback", b"<init>",
  b"(J)V", false,
)

///|
/// A new `mbt.sub.androidx.biometric.BiometricPrompt$AuthenticationCallback` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn BiometricPrompt_AuthenticationCallback::from_impl(
  target : &BiometricPrompt_AuthenticationCallbackImpl,
) -> BiometricPrompt_AuthenticationCallback raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => {
      dispatch_biometric_prompt_authentication_callback_impl(
        target, obj, key, args,
      )
    },
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_biometric_prompt_authentication_callback_impl_fast(
        target, obj, key, obj0, a0, a1, a2, a3, a4,
      )
    },
  )
  let args = @JniRuntime.Args::make(1)
  args.set_i64(0, handle)
  let made = m_biometric_prompt_authentication_callback_impl_new.invoke_new(
    args,
  )
  match made {
    Some(obj) => BiometricPrompt_AuthenticationCallback::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
/// Java code that creates `mbt.sub.androidx.biometric.BiometricPrompt$AuthenticationCallback` itself (WorkManager, FragmentManager,
/// a manifest entry) gets its MoonBit side from `make`. One factory per class:
/// raises `JniError` (`IllegalStateException`) when one is registered already;
/// use `BiometricPrompt_AuthenticationCallback::replace_impl_factory` to swap it.
pub fn BiometricPrompt_AuthenticationCallback::register_impl_factory(
  make : (BiometricPrompt_AuthenticationCallback) -> &BiometricPrompt_AuthenticationCallbackImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.register_override_factory(
    "mbt/sub/androidx/biometric/BiometricPrompt$AuthenticationCallback",
    obj => {
      let target = make(
        BiometricPrompt_AuthenticationCallback::from_jobject(obj),
      )
      @JniRuntime.pin_override_fast(
        (stub, key, args) => {
          dispatch_biometric_prompt_authentication_callback_impl(
            target, stub, key, args,
          )
        },
        (stub, key, obj0, a0, a1, a2, a3, a4) => {
          dispatch_biometric_prompt_authentication_callback_impl_fast(
            target, stub, key, obj0, a0, a1, a2, a3, a4,
          )
        },
      )
    },
  )
}

///|
/// Installs `make` as the factory of `mbt.sub.androidx.biometric.BiometricPrompt$AuthenticationCallback`, replacing an earlier one
/// (or registering the first). A Java constructor already running the old
/// factory finishes with it; the old factory is released after.
pub fn BiometricPrompt_AuthenticationCallback::replace_impl_factory(
  make : (BiometricPrompt_AuthenticationCallback) -> &BiometricPrompt_AuthenticationCallbackImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.replace_override_factory(
    "mbt/sub/androidx/biometric/BiometricPrompt$AuthenticationCallback",
    obj => {
      let target = make(
        BiometricPrompt_AuthenticationCallback::from_jobject(obj),
      )
      @JniRuntime.pin_override_fast(
        (stub, key, args) => {
          dispatch_biometric_prompt_authentication_callback_impl(
            target, stub, key, args,
          )
        },
        (stub, key, obj0, a0, a1, a2, a3, a4) => {
          dispatch_biometric_prompt_authentication_callback_impl_fast(
            target, stub, key, obj0, a0, a1, a2, a3, a4,
          )
        },
      )
    },
  )
}

///|
/// `mbt.sub.androidx.biometric.BiometricPrompt$AuthenticationCallback`, for `Class` arguments and manifests.
pub fn BiometricPrompt_AuthenticationCallback::impl_class_name() -> String {
  "mbt.sub.androidx.biometric.BiometricPrompt$AuthenticationCallback"
}
