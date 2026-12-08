///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanCallback>
/// java: android.bluetooth.le.ScanCallback
pub struct ScanCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScanCallback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScanCallback with fn from_jobject(obj) {
  ScanCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScanCallback with fn static_class_name() {
  Some(b"android/bluetooth/le/ScanCallback")
}

///|
pub impl Eq for ScanCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScanCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScanCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScanCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScanCallback with Eq::{equal, not_equal}

///|
pub extend ScanCallback with Hash::{hash_combine, hash}

///|
pub extend ScanCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for ScanCallback with fn to_repr(self) {
  @debug.Repr::opaque_("ScanCallback", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ScanCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsScanCallback {
  fn as_scan_callback(Self) -> ScanCallback
}

///|
pub impl IsScanCallback for ScanCallback with fn as_scan_callback(self) {
  self
}

///|
pub extend ScanCallback with IsScanCallback::{as_scan_callback}

///|
pub impl @JavaLang.IsObject for ScanCallback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScanCallback with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanCallback#SCAN_FAILED_ALREADY_STARTED>
pub const ScanCallback_SCAN_FAILED_ALREADY_STARTED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanCallback#SCAN_FAILED_APPLICATION_REGISTRATION_FAILED>
pub const ScanCallback_SCAN_FAILED_APPLICATION_REGISTRATION_FAILED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanCallback#SCAN_FAILED_FEATURE_UNSUPPORTED>
pub const ScanCallback_SCAN_FAILED_FEATURE_UNSUPPORTED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanCallback#SCAN_FAILED_INTERNAL_ERROR>
pub const ScanCallback_SCAN_FAILED_INTERNAL_ERROR : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanCallback#SCAN_FAILED_OUT_OF_HARDWARE_RESOURCES>
pub const ScanCallback_SCAN_FAILED_OUT_OF_HARDWARE_RESOURCES : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanCallback#SCAN_FAILED_SCANNING_TOO_FREQUENTLY>
pub const ScanCallback_SCAN_FAILED_SCANNING_TOO_FREQUENTLY : Int32 = 6

///|
let m_scan_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanCallback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanCallback#ScanCallback()>
pub fn ScanCallback::new() -> ScanCallback {
  let made = m_scan_callback__new.invoke_new_0()
  match made {
    Some(obj) => ScanCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ScanCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_scan_callback__on_batch_scan_results : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanCallback", b"onBatchScanResults", b"(Ljava/util/List;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/bluetooth/le/ScanResult;>;)V
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanCallback#onBatchScanResults(java.util.List)>
pub fn[T : @JavaUtil.IsList] ScanCallback::on_batch_scan_results(
  self : ScanCallback,
  results : T,
) -> Unit {
  m_scan_callback__on_batch_scan_results.invoke_void_obj(
    self.0,
    results.as_list().as_jobject(),
  )
}

///|
let m_scan_callback__on_scan_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanCallback", b"onScanFailed", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanCallback#onScanFailed(int)>
pub fn ScanCallback::on_scan_failed(
  self : ScanCallback,
  error_code : Int32,
) -> Unit {
  m_scan_callback__on_scan_failed.invoke_void_i32(self.0, error_code)
}

///|
let m_scan_callback__on_scan_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanCallback", b"onScanResult", b"(ILandroid/bluetooth/le/ScanResult;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanCallback#onScanResult(int,%20android.bluetooth.le.ScanResult)>
pub fn[T : IsScanResult] ScanCallback::on_scan_result(
  self : ScanCallback,
  callback_type : Int32,
  result : T,
) -> Unit {
  m_scan_callback__on_scan_result.invoke_void_i32_obj(
    self.0,
    callback_type,
    result.as_scan_result().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ScanCallback::cast(obj : T) -> ScanCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// MoonBit side of `mbt.sub.android.bluetooth.le.ScanCallback`, a generated Java subclass of this type.
/// Each method gets the Java object first. A `raise` becomes a
/// `RuntimeException` in Java. Methods marked `= _` default to nothing (when
/// void auto-super runs first) or call `super_<method>`.
pub(open) trait ScanCallbackImpl {
  fn on_scan_result(Self, ScanCallback, Int32, ScanResult?) -> Unit raise = _
  fn on_batch_scan_results(
    Self,
    ScanCallback,
    @JavaUtil.List[@JniRuntime.JObject]?,
  ) -> Unit raise = _
  fn on_scan_failed(Self, ScanCallback, Int32) -> Unit raise = _
}

///|
let m_scan_callback_super_on_scan_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanCallback", b"onScanResult", b"(ILandroid/bluetooth/le/ScanResult;)V",
  false,
)

///|
/// Calls `super.onScanResult` non-virtually on `android.bluetooth.le.ScanCallback`.
pub fn ScanCallback::super_on_scan_result(
  self : ScanCallback,
  a0 : Int32,
  a1 : ScanResult?,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"android/bluetooth/le/ScanCallback") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_scan_callback_super_on_scan_result.borrow_args(2)
  args.set_i32(0, a0)
  let held1 = match a1 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(1, held1)
  m_scan_callback_super_on_scan_result.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_scan_callback_super_on_scan_result.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
let m_scan_callback_super_on_batch_scan_results : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanCallback", b"onBatchScanResults", b"(Ljava/util/List;)V",
  false,
)

///|
/// Calls `super.onBatchScanResults` non-virtually on `android.bluetooth.le.ScanCallback`.
pub fn ScanCallback::super_on_batch_scan_results(
  self : ScanCallback,
  a0 : @JavaUtil.List[@JniRuntime.JObject]?,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"android/bluetooth/le/ScanCallback") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_scan_callback_super_on_batch_scan_results.borrow_args(1)
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  m_scan_callback_super_on_batch_scan_results.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_scan_callback_super_on_batch_scan_results.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_scan_callback_super_on_scan_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanCallback", b"onScanFailed", b"(I)V", false,
)

///|
/// Calls `super.onScanFailed` non-virtually on `android.bluetooth.le.ScanCallback`.
pub fn ScanCallback::super_on_scan_failed(
  self : ScanCallback,
  a0 : Int32,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"android/bluetooth/le/ScanCallback") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_scan_callback_super_on_scan_failed.borrow_args(1)
  args.set_i32(0, a0)
  m_scan_callback_super_on_scan_failed.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_scan_callback_super_on_scan_failed.release_args()
  @JniRuntime.check_jni()
}

///|
/// Java already ran `super.onScanResult`.
impl ScanCallbackImpl with fn on_scan_result(_self, _host, _a0, _a1) {
  ()
}

///|
/// Java already ran `super.onBatchScanResults`.
impl ScanCallbackImpl with fn on_batch_scan_results(_self, _host, _a0) {
  ()
}

///|
/// Java already ran `super.onScanFailed`.
impl ScanCallbackImpl with fn on_scan_failed(_self, _host, _a0) {
  ()
}

///|
fn dispatch_scan_callback_impl(
  target : &ScanCallbackImpl,
  obj : @JniRuntime.JObject,
  key : String,
  args : Array[@JniRuntime.JObject?],
) -> @JniRuntime.JObject? raise {
  ignore(args)
  let host : ScanCallback = ScanCallback::from_jobject(obj)
  match key {
    "on_scan_result" => {
      let a0 = @JniRuntime.unbox_int(args[1])
      let a1 = match args[2] {
        None => None
        Some(obj) => Some(ScanResult::from_jobject(obj))
      }
      target.on_scan_result(host, a0, a1)
      None
    }
    "on_batch_scan_results" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
      }
      target.on_batch_scan_results(host, a0)
      None
    }
    "on_scan_failed" => {
      let a0 = @JniRuntime.unbox_int(args[1])
      target.on_scan_failed(host, a0)
      None
    }
    _ => None
  }
}

///|
fn dispatch_scan_callback_impl_fast(
  target : &ScanCallbackImpl,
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
  let host : ScanCallback = ScanCallback::from_jobject(obj)
  match key {
    "on_batch_scan_results" => {
      let arg0 = match obj0 {
        None => None
        Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
      }
      target.on_batch_scan_results(host, arg0)
      0
    }
    "on_scan_failed" => {
      target.on_scan_failed(host, a0)
      0
    }
    _ => 0
  }
}

///|
let m_scan_callback_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/android/bluetooth/le/ScanCallback", b"<init>", b"(J)V", false,
)

///|
/// A new `mbt.sub.android.bluetooth.le.ScanCallback` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn ScanCallback::from_impl(
  target : &ScanCallbackImpl,
) -> ScanCallback raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => dispatch_scan_callback_impl(target, obj, key, args),
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_scan_callback_impl_fast(
        target, obj, key, obj0, a0, a1, a2, a3, a4,
      )
    },
  )
  let args = @JniRuntime.Args::make(1)
  args.set_i64(0, handle)
  let made = m_scan_callback_impl_new.invoke_new(args)
  match made {
    Some(obj) => ScanCallback::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
/// Java code that creates `mbt.sub.android.bluetooth.le.ScanCallback` itself (WorkManager, FragmentManager,
/// a manifest entry) gets its MoonBit side from `make`. One factory per class:
/// raises `JniError` (`IllegalStateException`) when one is registered already;
/// use `ScanCallback::replace_impl_factory` to swap it.
pub fn ScanCallback::register_impl_factory(
  make : (ScanCallback) -> &ScanCallbackImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.register_override_factory(
    "mbt/sub/android/bluetooth/le/ScanCallback",
    obj => {
      let target = make(ScanCallback::from_jobject(obj))
      @JniRuntime.pin_override_fast(
        (stub, key, args) => {
          dispatch_scan_callback_impl(target, stub, key, args)
        },
        (stub, key, obj0, a0, a1, a2, a3, a4) => {
          dispatch_scan_callback_impl_fast(
            target, stub, key, obj0, a0, a1, a2, a3, a4,
          )
        },
      )
    },
  )
}

///|
/// Installs `make` as the factory of `mbt.sub.android.bluetooth.le.ScanCallback`, replacing an earlier one
/// (or registering the first). A Java constructor already running the old
/// factory finishes with it; the old factory is released after.
pub fn ScanCallback::replace_impl_factory(
  make : (ScanCallback) -> &ScanCallbackImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.replace_override_factory(
    "mbt/sub/android/bluetooth/le/ScanCallback",
    obj => {
      let target = make(ScanCallback::from_jobject(obj))
      @JniRuntime.pin_override_fast(
        (stub, key, args) => {
          dispatch_scan_callback_impl(target, stub, key, args)
        },
        (stub, key, obj0, a0, a1, a2, a3, a4) => {
          dispatch_scan_callback_impl_fast(
            target, stub, key, obj0, a0, a1, a2, a3, a4,
          )
        },
      )
    },
  )
}

///|
/// `mbt.sub.android.bluetooth.le.ScanCallback`, for `Class` arguments and manifests.
pub fn ScanCallback::impl_class_name() -> String {
  "mbt.sub.android.bluetooth.le.ScanCallback"
}
