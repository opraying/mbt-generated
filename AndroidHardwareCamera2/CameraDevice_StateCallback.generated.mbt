///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice.StateCallback>
/// java: android.hardware.camera2.CameraDevice$StateCallback
pub struct CameraDevice_StateCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CameraDevice_StateCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CameraDevice_StateCallback with fn from_jobject(
  obj,
) {
  CameraDevice_StateCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for CameraDevice_StateCallback with fn static_class_name() {
  Some(b"android/hardware/camera2/CameraDevice$StateCallback")
}

///|
pub impl Eq for CameraDevice_StateCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CameraDevice_StateCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CameraDevice_StateCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CameraDevice_StateCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CameraDevice_StateCallback with Eq::{equal, not_equal}

///|
pub extend CameraDevice_StateCallback with Hash::{hash_combine, hash}

///|
pub extend CameraDevice_StateCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for CameraDevice_StateCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CameraDevice_StateCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CameraDevice_StateCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsCameraDevice_StateCallback {
  fn as_camera_device_state_callback(Self) -> CameraDevice_StateCallback
}

///|
pub impl IsCameraDevice_StateCallback for CameraDevice_StateCallback with fn as_camera_device_state_callback(
  self,
) {
  self
}

///|
pub extend CameraDevice_StateCallback with IsCameraDevice_StateCallback::{
  as_camera_device_state_callback,
}

///|
pub impl @JavaLang.IsObject for CameraDevice_StateCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CameraDevice_StateCallback with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice.StateCallback#ERROR_CAMERA_DEVICE>
pub const CameraDevice_StateCallback_ERROR_CAMERA_DEVICE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice.StateCallback#ERROR_CAMERA_DISABLED>
pub const CameraDevice_StateCallback_ERROR_CAMERA_DISABLED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice.StateCallback#ERROR_CAMERA_IN_USE>
pub const CameraDevice_StateCallback_ERROR_CAMERA_IN_USE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice.StateCallback#ERROR_CAMERA_SERVICE>
pub const CameraDevice_StateCallback_ERROR_CAMERA_SERVICE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice.StateCallback#ERROR_MAX_CAMERAS_IN_USE>
pub const CameraDevice_StateCallback_ERROR_MAX_CAMERAS_IN_USE : Int32 = 2

///|
let m_camera_device_state_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice$StateCallback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice.StateCallback#StateCallback()>
pub fn CameraDevice_StateCallback::new() -> CameraDevice_StateCallback {
  let made = m_camera_device_state_callback__new.invoke_new_0()
  match made {
    Some(obj) => CameraDevice_StateCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CameraDevice_StateCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_camera_device_state_callback__on_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice$StateCallback", b"onClosed", b"(Landroid/hardware/camera2/CameraDevice;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice.StateCallback#onClosed(android.hardware.camera2.CameraDevice)>
pub fn[T : IsCameraDevice] CameraDevice_StateCallback::on_closed(
  self : CameraDevice_StateCallback,
  camera : T,
) -> Unit {
  m_camera_device_state_callback__on_closed.invoke_void_obj(
    self.0,
    camera.as_camera_device().as_jobject(),
  )
}

///|
let m_camera_device_state_callback__on_disconnected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice$StateCallback", b"onDisconnected", b"(Landroid/hardware/camera2/CameraDevice;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice.StateCallback#onDisconnected(android.hardware.camera2.CameraDevice)>
pub fn[T : IsCameraDevice] CameraDevice_StateCallback::on_disconnected(
  self : CameraDevice_StateCallback,
  arg0 : T,
) -> Unit {
  m_camera_device_state_callback__on_disconnected.invoke_void_obj(
    self.0,
    arg0.as_camera_device().as_jobject(),
  )
}

///|
let m_camera_device_state_callback__on_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice$StateCallback", b"onError", b"(Landroid/hardware/camera2/CameraDevice;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice.StateCallback#onError(android.hardware.camera2.CameraDevice,%20int)>
pub fn[T : IsCameraDevice] CameraDevice_StateCallback::on_error(
  self : CameraDevice_StateCallback,
  arg0 : T,
  arg1 : Int32,
) -> Unit {
  m_camera_device_state_callback__on_error.invoke_void_obj_i32(
    self.0,
    arg0.as_camera_device().as_jobject(),
    arg1,
  )
}

///|
let m_camera_device_state_callback__on_opened : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice$StateCallback", b"onOpened", b"(Landroid/hardware/camera2/CameraDevice;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice.StateCallback#onOpened(android.hardware.camera2.CameraDevice)>
pub fn[T : IsCameraDevice] CameraDevice_StateCallback::on_opened(
  self : CameraDevice_StateCallback,
  arg0 : T,
) -> Unit {
  m_camera_device_state_callback__on_opened.invoke_void_obj(
    self.0,
    arg0.as_camera_device().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] CameraDevice_StateCallback::cast(
  obj : T,
) -> CameraDevice_StateCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// MoonBit side of `mbt.sub.android.hardware.camera2.CameraDevice$StateCallback`, a generated Java subclass of this type.
/// Each method gets the Java object first. A `raise` becomes a
/// `RuntimeException` in Java. Methods marked `= _` default to nothing (when
/// void auto-super runs first) or call `super_<method>`.
pub(open) trait CameraDevice_StateCallbackImpl {
  fn on_opened(Self, CameraDevice_StateCallback, CameraDevice) -> Unit raise
  fn on_closed(Self, CameraDevice_StateCallback, CameraDevice) -> Unit raise = _
  fn on_disconnected(Self, CameraDevice_StateCallback, CameraDevice) -> Unit raise
  fn on_error(Self, CameraDevice_StateCallback, CameraDevice, Int32) -> Unit raise
}

///|
let m_camera_device_state_callback_super_on_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice$StateCallback", b"onClosed", b"(Landroid/hardware/camera2/CameraDevice;)V",
  false,
)

///|
/// Calls `super.onClosed` non-virtually on `android.hardware.camera2.CameraDevice$StateCallback`.
pub fn CameraDevice_StateCallback::super_on_closed(
  self : CameraDevice_StateCallback,
  a0 : CameraDevice,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(
      b"android/hardware/camera2/CameraDevice$StateCallback",
    ) {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_camera_device_state_callback_super_on_closed.borrow_args(1)
  let held0 = a0.as_jobject()
  args.set_obj(0, held0)
  m_camera_device_state_callback_super_on_closed.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_camera_device_state_callback_super_on_closed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
/// Java already ran `super.onClosed`.
impl CameraDevice_StateCallbackImpl with fn on_closed(_self, _host, _a0) {
  ()
}

///|
fn dispatch_camera_device_state_callback_impl(
  target : &CameraDevice_StateCallbackImpl,
  obj : @JniRuntime.JObject,
  key : String,
  args : Array[@JniRuntime.JObject?],
) -> @JniRuntime.JObject? raise {
  ignore(args)
  let host : CameraDevice_StateCallback = CameraDevice_StateCallback::from_jobject(
    obj,
  )
  match key {
    "on_opened" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          CameraDevice::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => CameraDevice::from_jobject(obj)
      }
      target.on_opened(host, a0)
      None
    }
    "on_closed" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          CameraDevice::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => CameraDevice::from_jobject(obj)
      }
      target.on_closed(host, a0)
      None
    }
    "on_disconnected" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          CameraDevice::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => CameraDevice::from_jobject(obj)
      }
      target.on_disconnected(host, a0)
      None
    }
    "on_error" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          CameraDevice::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => CameraDevice::from_jobject(obj)
      }
      let a1 = @JniRuntime.unbox_int(args[2])
      target.on_error(host, a0, a1)
      None
    }
    _ => None
  }
}

///|
fn dispatch_camera_device_state_callback_impl_fast(
  target : &CameraDevice_StateCallbackImpl,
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
  let host : CameraDevice_StateCallback = CameraDevice_StateCallback::from_jobject(
    obj,
  )
  match key {
    "on_opened" => {
      let arg0 = match obj0 {
        None => {
          @JniRuntime.abort_null()
          CameraDevice::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => CameraDevice::from_jobject(obj)
      }
      target.on_opened(host, arg0)
      0
    }
    "on_closed" => {
      let arg0 = match obj0 {
        None => {
          @JniRuntime.abort_null()
          CameraDevice::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => CameraDevice::from_jobject(obj)
      }
      target.on_closed(host, arg0)
      0
    }
    "on_disconnected" => {
      let arg0 = match obj0 {
        None => {
          @JniRuntime.abort_null()
          CameraDevice::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => CameraDevice::from_jobject(obj)
      }
      target.on_disconnected(host, arg0)
      0
    }
    _ => 0
  }
}

///|
let m_camera_device_state_callback_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/android/hardware/camera2/CameraDevice$StateCallback", b"<init>", b"(J)V",
  false,
)

///|
/// A new `mbt.sub.android.hardware.camera2.CameraDevice$StateCallback` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn CameraDevice_StateCallback::from_impl(
  target : &CameraDevice_StateCallbackImpl,
) -> CameraDevice_StateCallback raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => {
      dispatch_camera_device_state_callback_impl(target, obj, key, args)
    },
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_camera_device_state_callback_impl_fast(
        target, obj, key, obj0, a0, a1, a2, a3, a4,
      )
    },
  )
  let args = @JniRuntime.Args::make(1)
  args.set_i64(0, handle)
  let made = m_camera_device_state_callback_impl_new.invoke_new(args)
  match made {
    Some(obj) => CameraDevice_StateCallback::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
/// Java code that creates `mbt.sub.android.hardware.camera2.CameraDevice$StateCallback` itself (WorkManager, FragmentManager,
/// a manifest entry) gets its MoonBit side from `make`. One factory per class:
/// raises `JniError` (`IllegalStateException`) when one is registered already;
/// use `CameraDevice_StateCallback::replace_impl_factory` to swap it.
pub fn CameraDevice_StateCallback::register_impl_factory(
  make : (CameraDevice_StateCallback) -> &CameraDevice_StateCallbackImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.register_override_factory(
    "mbt/sub/android/hardware/camera2/CameraDevice$StateCallback",
    obj => {
      let target = make(CameraDevice_StateCallback::from_jobject(obj))
      @JniRuntime.pin_override_fast(
        (stub, key, args) => {
          dispatch_camera_device_state_callback_impl(target, stub, key, args)
        },
        (stub, key, obj0, a0, a1, a2, a3, a4) => {
          dispatch_camera_device_state_callback_impl_fast(
            target, stub, key, obj0, a0, a1, a2, a3, a4,
          )
        },
      )
    },
  )
}

///|
/// Installs `make` as the factory of `mbt.sub.android.hardware.camera2.CameraDevice$StateCallback`, replacing an earlier one
/// (or registering the first). A Java constructor already running the old
/// factory finishes with it; the old factory is released after.
pub fn CameraDevice_StateCallback::replace_impl_factory(
  make : (CameraDevice_StateCallback) -> &CameraDevice_StateCallbackImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.replace_override_factory(
    "mbt/sub/android/hardware/camera2/CameraDevice$StateCallback",
    obj => {
      let target = make(CameraDevice_StateCallback::from_jobject(obj))
      @JniRuntime.pin_override_fast(
        (stub, key, args) => {
          dispatch_camera_device_state_callback_impl(target, stub, key, args)
        },
        (stub, key, obj0, a0, a1, a2, a3, a4) => {
          dispatch_camera_device_state_callback_impl_fast(
            target, stub, key, obj0, a0, a1, a2, a3, a4,
          )
        },
      )
    },
  )
}

///|
/// `mbt.sub.android.hardware.camera2.CameraDevice$StateCallback`, for `Class` arguments and manifests.
pub fn CameraDevice_StateCallback::impl_class_name() -> String {
  "mbt.sub.android.hardware.camera2.CameraDevice$StateCallback"
}
