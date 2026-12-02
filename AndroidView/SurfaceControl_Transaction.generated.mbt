/// An atomic set of changes to a set of SurfaceControl.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction>
/// java: android.view.SurfaceControl$Transaction
pub struct SurfaceControl_Transaction(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for SurfaceControl_Transaction with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for SurfaceControl_Transaction with from_jobject(obj) {
  SurfaceControl_Transaction(obj)
}

pub impl @JniRuntime.JavaObject for SurfaceControl_Transaction with static_class_name() {
  Some(b"android/view/SurfaceControl$Transaction")
}

pub impl Eq for SurfaceControl_Transaction with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for SurfaceControl_Transaction with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for SurfaceControl_Transaction with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend SurfaceControl_Transaction with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend SurfaceControl_Transaction with Eq::{equal, not_equal}

pub extend SurfaceControl_Transaction with Hash::{hash_combine, hash}

pub extend SurfaceControl_Transaction with Show::{output, to_string}

pub impl @debug.Debug for SurfaceControl_Transaction with to_repr(self) {
  @debug.Repr::opaque_("SurfaceControl_Transaction", @debug.Repr::literal(self.0.to_string()))
}

pub extend SurfaceControl_Transaction with @debug.Debug::{to_repr}

pub(open) trait IsSurfaceControl_Transaction {
  as_surface_control_transaction(Self) -> SurfaceControl_Transaction
}

pub impl IsSurfaceControl_Transaction for SurfaceControl_Transaction with as_surface_control_transaction(self) {
  self
}

pub extend SurfaceControl_Transaction with IsSurfaceControl_Transaction::{as_surface_control_transaction}

pub impl @AndroidOs.IsParcelable for SurfaceControl_Transaction with as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

pub extend SurfaceControl_Transaction with @AndroidOs.IsParcelable::{as_parcelable}

pub impl @JavaIo.IsCloseable for SurfaceControl_Transaction with as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

pub extend SurfaceControl_Transaction with @JavaIo.IsCloseable::{as_closeable}

pub impl @JavaLang.IsAutoCloseable for SurfaceControl_Transaction with as_auto_closeable(self) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

pub extend SurfaceControl_Transaction with @JavaLang.IsAutoCloseable::{as_auto_closeable}

pub impl @JavaLang.IsObject for SurfaceControl_Transaction with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend SurfaceControl_Transaction with @JavaLang.IsObject::{as_object}

let f_surface_control_transaction__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/view/SurfaceControl$Transaction", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true)
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/SurfaceControl$Transaction;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#CREATOR>
pub fn SurfaceControl_Transaction::get_creator() -> @AndroidOs.Parcelable_Creator[@JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_surface_control_transaction__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

pub fn SurfaceControl_Transaction::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

let m_surface_control_transaction__add_transaction_committed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"addTransactionCommittedListener", b"(Ljava/util/concurrent/Executor;Landroid/view/SurfaceControl$TransactionCommittedListener;)Landroid/view/SurfaceControl$Transaction;", false)
/// Request to add a `TransactionCommittedListener`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#addTransactionCommittedListener(java.util.concurrent.Executor,%20android.view.SurfaceControl.TransactionCommittedListener)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : IsSurfaceControl_TransactionCommittedListener] SurfaceControl_Transaction::add_transaction_committed_listener(self : SurfaceControl_Transaction, executor : T0, listener : T1) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_surface_control_transaction__add_transaction_committed_listener.borrow_args(2)
  let held0 = executor.as_executor().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_surface_control_transaction_committed_listener().as_jobject()
  args.set_obj(1, held1)
  let value = m_surface_control_transaction__add_transaction_committed_listener.invoke_obj(self.0, args)
  m_surface_control_transaction__add_transaction_committed_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::add_transaction_committed_listener_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_surface_control_transaction__add_transaction_completed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"addTransactionCompletedListener", b"(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)Landroid/view/SurfaceControl$Transaction;", false)
/// Request to add a TransactionCompletedListener.
/// signature: (Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Landroid/view/SurfaceControl$TransactionStats;>;)Landroid/view/SurfaceControl$Transaction;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#addTransactionCompletedListener(java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : @JavaUtilFunction.IsConsumer] SurfaceControl_Transaction::add_transaction_completed_listener(self : SurfaceControl_Transaction, executor : T0, listener : T1) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_surface_control_transaction__add_transaction_completed_listener.borrow_args(2)
  let held0 = executor.as_executor().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_consumer().as_jobject()
  args.set_obj(1, held1)
  let value = m_surface_control_transaction__add_transaction_completed_listener.invoke_obj(self.0, args)
  m_surface_control_transaction__add_transaction_completed_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::add_transaction_completed_listener_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_surface_control_transaction__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"apply", b"()V", false)
/// Apply the transaction, clearing it's state, and making it usable as a new transaction.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#apply()>
pub fn SurfaceControl_Transaction::apply(self : SurfaceControl_Transaction) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_surface_control_transaction__apply.invoke_void_0(self.0)
}
pub fn SurfaceControl_Transaction::apply_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_surface_control_transaction__clear_frame_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"clearFrameRate", b"(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;", false)
/// Clears the frame rate which was set for the surface `SurfaceControl`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#clearFrameRate(android.view.SurfaceControl)>
pub fn[T : IsSurfaceControl] SurfaceControl_Transaction::clear_frame_rate(self : SurfaceControl_Transaction, sc : T) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_surface_control_transaction__clear_frame_rate.invoke_obj_obj(self.0, sc.as_surface_control().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::clear_frame_rate_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_surface_control_transaction__clear_trusted_presentation_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"clearTrustedPresentationCallback", b"(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;", false)
/// Clears the callback for a specific `SurfaceControl`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#clearTrustedPresentationCallback(android.view.SurfaceControl)>
pub fn[T : IsSurfaceControl] SurfaceControl_Transaction::clear_trusted_presentation_callback(self : SurfaceControl_Transaction, sc : T) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_surface_control_transaction__clear_trusted_presentation_callback.invoke_obj_obj(self.0, sc.as_surface_control().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::clear_trusted_presentation_callback_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_surface_control_transaction__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"close", b"()V", false)
/// Release the native transaction object, without applying it.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#close()>
pub fn SurfaceControl_Transaction::close(self : SurfaceControl_Transaction) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_surface_control_transaction__close.invoke_void_0(self.0)
}
pub fn SurfaceControl_Transaction::close_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_surface_control_transaction__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"describeContents", b"()I", false)
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#describeContents()>
pub fn SurfaceControl_Transaction::describe_contents(self : SurfaceControl_Transaction) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_surface_control_transaction__describe_contents.invoke_i32_0(self.0)
  value
}
pub fn SurfaceControl_Transaction::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

let m_surface_control_transaction__merge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"merge", b"(Landroid/view/SurfaceControl$Transaction;)Landroid/view/SurfaceControl$Transaction;", false)
/// Merge the other transaction into this transaction, clearing the other transaction as if it had been applied.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#merge(android.view.SurfaceControl.Transaction)>
pub fn[T : IsSurfaceControl_Transaction] SurfaceControl_Transaction::merge(self : SurfaceControl_Transaction, other : T) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_surface_control_transaction__merge.invoke_obj_obj(self.0, other.as_surface_control_transaction().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::merge_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_surface_control_transaction__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"<init>", b"()V", false)
/// Open a new transaction object.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#Transaction()>
pub fn SurfaceControl_Transaction::new() -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_surface_control_transaction__new.invoke_new_0()
  match made {
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
  }
}
pub fn SurfaceControl_Transaction::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_surface_control_transaction__reparent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"reparent", b"(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;", false)
/// Re-parents a given layer to a new parent.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#reparent(android.view.SurfaceControl,%20android.view.SurfaceControl)>
pub fn[T0 : IsSurfaceControl, T1 : IsSurfaceControl] SurfaceControl_Transaction::reparent(self : SurfaceControl_Transaction, sc : T0, new_parent : T1?) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_surface_control_transaction__reparent.borrow_args(2)
  let held0 = sc.as_surface_control().as_jobject()
  args.set_obj(0, held0)
  let held1 = match new_parent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_surface_control().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_surface_control_transaction__reparent.invoke_obj(self.0, args)
  m_surface_control_transaction__reparent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::reparent_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_surface_control_transaction__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"setAlpha", b"(Landroid/view/SurfaceControl;F)Landroid/view/SurfaceControl$Transaction;", false)
/// Set the alpha for a given surface.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#setAlpha(android.view.SurfaceControl,%20float)>
pub fn[T : IsSurfaceControl] SurfaceControl_Transaction::set_alpha(self : SurfaceControl_Transaction, sc : T, alpha : Float) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_surface_control_transaction__set_alpha.borrow_args(2)
  let held0 = sc.as_surface_control().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, alpha)
  let value = m_surface_control_transaction__set_alpha.invoke_obj(self.0, args)
  m_surface_control_transaction__set_alpha.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::set_alpha_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_surface_control_transaction__set_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"setBuffer", b"(Landroid/view/SurfaceControl;Landroid/hardware/HardwareBuffer;)Landroid/view/SurfaceControl$Transaction;", false)
/// Updates the HardwareBuffer displayed for the SurfaceControl.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#setBuffer(android.view.SurfaceControl,%20android.hardware.HardwareBuffer)>
pub fn[T0 : IsSurfaceControl, T1 : @AndroidHardware.IsHardwareBuffer] SurfaceControl_Transaction::set_buffer(self : SurfaceControl_Transaction, sc : T0, buffer : T1?) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_surface_control_transaction__set_buffer.borrow_args(2)
  let held0 = sc.as_surface_control().as_jobject()
  args.set_obj(0, held0)
  let held1 = match buffer {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_hardware_buffer().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_surface_control_transaction__set_buffer.invoke_obj(self.0, args)
  m_surface_control_transaction__set_buffer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::set_buffer_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_surface_control_transaction__set_buffer_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"setBufferSize", b"(Landroid/view/SurfaceControl;II)Landroid/view/SurfaceControl$Transaction;", false)
/// Set the default buffer size for the SurfaceControl, if there is a `Surface` associated with the control, then this will be the default size for buffers dequeued from it.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#setBufferSize(android.view.SurfaceControl,%20int,%20int)>
pub fn[T : IsSurfaceControl] SurfaceControl_Transaction::set_buffer_size(self : SurfaceControl_Transaction, sc : T, w : Int, h : Int) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_surface_control_transaction__set_buffer_size.borrow_args(3)
  let held0 = sc.as_surface_control().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, w)
  args.set_i32(2, h)
  let value = m_surface_control_transaction__set_buffer_size.invoke_obj(self.0, args)
  m_surface_control_transaction__set_buffer_size.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::set_buffer_size_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_surface_control_transaction__set_buffer_sync_fence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"setBuffer", b"(Landroid/view/SurfaceControl;Landroid/hardware/HardwareBuffer;Landroid/hardware/SyncFence;)Landroid/view/SurfaceControl$Transaction;", false)
/// Updates the HardwareBuffer displayed for the SurfaceControl.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#setBuffer(android.view.SurfaceControl,%20android.hardware.HardwareBuffer,%20android.hardware.SyncFence)>
pub fn[T0 : IsSurfaceControl, T1 : @AndroidHardware.IsHardwareBuffer, T2 : @AndroidHardware.IsSyncFence] SurfaceControl_Transaction::set_buffer_sync_fence(self : SurfaceControl_Transaction, sc : T0, buffer : T1?, fence : T2?) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_surface_control_transaction__set_buffer_sync_fence.borrow_args(3)
  let held0 = sc.as_surface_control().as_jobject()
  args.set_obj(0, held0)
  let held1 = match buffer {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_hardware_buffer().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match fence {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sync_fence().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_surface_control_transaction__set_buffer_sync_fence.invoke_obj(self.0, args)
  m_surface_control_transaction__set_buffer_sync_fence.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::set_buffer_sync_fence_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_surface_control_transaction__set_buffer_sync_fence_consumer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"setBuffer", b"(Landroid/view/SurfaceControl;Landroid/hardware/HardwareBuffer;Landroid/hardware/SyncFence;Ljava/util/function/Consumer;)Landroid/view/SurfaceControl$Transaction;", false)
/// Updates the HardwareBuffer displayed for the SurfaceControl.
/// signature: (Landroid/view/SurfaceControl;Landroid/hardware/HardwareBuffer;Landroid/hardware/SyncFence;Ljava/util/function/Consumer<Landroid/hardware/SyncFence;>;)Landroid/view/SurfaceControl$Transaction;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#setBuffer(android.view.SurfaceControl,%20android.hardware.HardwareBuffer,%20android.hardware.SyncFence,%20java.util.function.Consumer)>
pub fn[T0 : IsSurfaceControl, T1 : @AndroidHardware.IsHardwareBuffer, T2 : @AndroidHardware.IsSyncFence, T3 : @JavaUtilFunction.IsConsumer] SurfaceControl_Transaction::set_buffer_sync_fence_consumer(self : SurfaceControl_Transaction, sc : T0, buffer : T1?, fence : T2?, release_callback : T3?) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_surface_control_transaction__set_buffer_sync_fence_consumer.borrow_args(4)
  let held0 = sc.as_surface_control().as_jobject()
  args.set_obj(0, held0)
  let held1 = match buffer {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_hardware_buffer().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match fence {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sync_fence().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match release_callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_consumer().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_surface_control_transaction__set_buffer_sync_fence_consumer.invoke_obj(self.0, args)
  m_surface_control_transaction__set_buffer_sync_fence_consumer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::set_buffer_sync_fence_consumer_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_surface_control_transaction__set_buffer_transform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"setBufferTransform", b"(Landroid/view/SurfaceControl;I)Landroid/view/SurfaceControl$Transaction;", false)
/// Sets the buffer transform that should be applied to the current buffer.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#setBufferTransform(android.view.SurfaceControl,%20int)>
pub fn[T : IsSurfaceControl] SurfaceControl_Transaction::set_buffer_transform(self : SurfaceControl_Transaction, sc : T, transform : Int) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_surface_control_transaction__set_buffer_transform.borrow_args(2)
  let held0 = sc.as_surface_control().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, transform)
  let value = m_surface_control_transaction__set_buffer_transform.invoke_obj(self.0, args)
  m_surface_control_transaction__set_buffer_transform.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::set_buffer_transform_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_surface_control_transaction__set_crop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"setCrop", b"(Landroid/view/SurfaceControl;Landroid/graphics/Rect;)Landroid/view/SurfaceControl$Transaction;", false)
/// Bounds the surface and its children to the bounds specified.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#setCrop(android.view.SurfaceControl,%20android.graphics.Rect)>
pub fn[T0 : IsSurfaceControl, T1 : @AndroidGraphics.IsRect] SurfaceControl_Transaction::set_crop(self : SurfaceControl_Transaction, sc : T0, crop : T1?) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_surface_control_transaction__set_crop.borrow_args(2)
  let held0 = sc.as_surface_control().as_jobject()
  args.set_obj(0, held0)
  let held1 = match crop {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_surface_control_transaction__set_crop.invoke_obj(self.0, args)
  m_surface_control_transaction__set_crop.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::set_crop_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_surface_control_transaction__set_damage_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"setDamageRegion", b"(Landroid/view/SurfaceControl;Landroid/graphics/Region;)Landroid/view/SurfaceControl$Transaction;", false)
/// Updates the region for the content on this surface updated in this transaction.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#setDamageRegion(android.view.SurfaceControl,%20android.graphics.Region)>
pub fn[T0 : IsSurfaceControl, T1 : @AndroidGraphics.IsRegion] SurfaceControl_Transaction::set_damage_region(self : SurfaceControl_Transaction, sc : T0, region : T1?) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_surface_control_transaction__set_damage_region.borrow_args(2)
  let held0 = sc.as_surface_control().as_jobject()
  args.set_obj(0, held0)
  let held1 = match region {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_region().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_surface_control_transaction__set_damage_region.invoke_obj(self.0, args)
  m_surface_control_transaction__set_damage_region.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::set_damage_region_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_surface_control_transaction__set_data_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"setDataSpace", b"(Landroid/view/SurfaceControl;I)Landroid/view/SurfaceControl$Transaction;", false)
/// Set the dataspace for the SurfaceControl.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#setDataSpace(android.view.SurfaceControl,%20int)>
pub fn[T : IsSurfaceControl] SurfaceControl_Transaction::set_data_space(self : SurfaceControl_Transaction, sc : T, dataspace : Int) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_surface_control_transaction__set_data_space.borrow_args(2)
  let held0 = sc.as_surface_control().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dataspace)
  let value = m_surface_control_transaction__set_data_space.invoke_obj(self.0, args)
  m_surface_control_transaction__set_data_space.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::set_data_space_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_surface_control_transaction__set_desired_hdr_headroom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"setDesiredHdrHeadroom", b"(Landroid/view/SurfaceControl;F)Landroid/view/SurfaceControl$Transaction;", false)
/// Sets the desired HDR headroom for the layer.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#setDesiredHdrHeadroom(android.view.SurfaceControl,%20float)>
pub fn[T : IsSurfaceControl] SurfaceControl_Transaction::set_desired_hdr_headroom(self : SurfaceControl_Transaction, sc : T, desired_ratio : Float) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_surface_control_transaction__set_desired_hdr_headroom.borrow_args(2)
  let held0 = sc.as_surface_control().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, desired_ratio)
  let value = m_surface_control_transaction__set_desired_hdr_headroom.invoke_obj(self.0, args)
  m_surface_control_transaction__set_desired_hdr_headroom.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::set_desired_hdr_headroom_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_surface_control_transaction__set_desired_present_time_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"setDesiredPresentTimeNanos", b"(J)Landroid/view/SurfaceControl$Transaction;", false)
/// Specifies a desiredPresentTimeNanos for the transaction.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#setDesiredPresentTimeNanos(long)>
pub fn SurfaceControl_Transaction::set_desired_present_time_nanos(self : SurfaceControl_Transaction, desired_present_time_nanos : Int64) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_surface_control_transaction__set_desired_present_time_nanos.invoke_obj_i64(self.0, desired_present_time_nanos)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::set_desired_present_time_nanos_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_surface_control_transaction__set_extended_range_brightness : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"setExtendedRangeBrightness", b"(Landroid/view/SurfaceControl;FF)Landroid/view/SurfaceControl$Transaction;", false)
/// Sets the desired extended range brightness for the layer.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#setExtendedRangeBrightness(android.view.SurfaceControl,%20float,%20float)>
pub fn[T : IsSurfaceControl] SurfaceControl_Transaction::set_extended_range_brightness(self : SurfaceControl_Transaction, sc : T, current_buffer_ratio : Float, desired_ratio : Float) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_surface_control_transaction__set_extended_range_brightness.borrow_args(3)
  let held0 = sc.as_surface_control().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, current_buffer_ratio)
  args.set_f32(2, desired_ratio)
  let value = m_surface_control_transaction__set_extended_range_brightness.invoke_obj(self.0, args)
  m_surface_control_transaction__set_extended_range_brightness.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::set_extended_range_brightness_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_surface_control_transaction__set_frame_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"setFrameRate", b"(Landroid/view/SurfaceControl;FI)Landroid/view/SurfaceControl$Transaction;", false)
/// Sets the intended frame rate for this surface.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#setFrameRate(android.view.SurfaceControl,%20float,%20int)>
pub fn[T : IsSurfaceControl] SurfaceControl_Transaction::set_frame_rate(self : SurfaceControl_Transaction, sc : T, frame_rate : Float, compatibility : Int) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_surface_control_transaction__set_frame_rate.borrow_args(3)
  let held0 = sc.as_surface_control().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, frame_rate)
  args.set_i32(2, compatibility)
  let value = m_surface_control_transaction__set_frame_rate.invoke_obj(self.0, args)
  m_surface_control_transaction__set_frame_rate.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::set_frame_rate_available() -> Bool {
  @JniRuntime.api_available(30)
}

let m_surface_control_transaction__set_frame_rate_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"setFrameRate", b"(Landroid/view/SurfaceControl;FII)Landroid/view/SurfaceControl$Transaction;", false)
/// Sets the intended frame rate for the surface `SurfaceControl`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#setFrameRate(android.view.SurfaceControl,%20float,%20int,%20int)>
pub fn[T : IsSurfaceControl] SurfaceControl_Transaction::set_frame_rate_int(self : SurfaceControl_Transaction, sc : T, frame_rate : Float, compatibility : Int, change_frame_rate_strategy : Int) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_surface_control_transaction__set_frame_rate_int.borrow_args(4)
  let held0 = sc.as_surface_control().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, frame_rate)
  args.set_i32(2, compatibility)
  args.set_i32(3, change_frame_rate_strategy)
  let value = m_surface_control_transaction__set_frame_rate_int.invoke_obj(self.0, args)
  m_surface_control_transaction__set_frame_rate_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::set_frame_rate_int_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_surface_control_transaction__set_frame_timeline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"setFrameTimeline", b"(J)Landroid/view/SurfaceControl$Transaction;", false)
/// Sets the frame timeline to use in SurfaceFlinger.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#setFrameTimeline(long)>
pub fn SurfaceControl_Transaction::set_frame_timeline(self : SurfaceControl_Transaction, vsync_id : Int64) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_surface_control_transaction__set_frame_timeline.invoke_obj_i64(self.0, vsync_id)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::set_frame_timeline_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_surface_control_transaction__set_geometry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"setGeometry", b"(Landroid/view/SurfaceControl;Landroid/graphics/Rect;Landroid/graphics/Rect;I)Landroid/view/SurfaceControl$Transaction;", false)
/// Specify how the buffer associated with this Surface is mapped in to the parent coordinate space.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#setGeometry(android.view.SurfaceControl,%20android.graphics.Rect,%20android.graphics.Rect,%20int)>
pub fn[T0 : IsSurfaceControl, T1 : @AndroidGraphics.IsRect, T2 : @AndroidGraphics.IsRect] SurfaceControl_Transaction::set_geometry(self : SurfaceControl_Transaction, sc : T0, source_crop : T1?, dest_frame : T2?, orientation : Int) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_surface_control_transaction__set_geometry.borrow_args(4)
  let held0 = sc.as_surface_control().as_jobject()
  args.set_obj(0, held0)
  let held1 = match source_crop {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match dest_frame {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_i32(3, orientation)
  let value = m_surface_control_transaction__set_geometry.invoke_obj(self.0, args)
  m_surface_control_transaction__set_geometry.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::set_geometry_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_surface_control_transaction__set_layer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"setLayer", b"(Landroid/view/SurfaceControl;I)Landroid/view/SurfaceControl$Transaction;", false)
/// Set the Z-order for a given SurfaceControl, relative to it's siblings.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#setLayer(android.view.SurfaceControl,%20int)>
pub fn[T : IsSurfaceControl] SurfaceControl_Transaction::set_layer(self : SurfaceControl_Transaction, sc : T, z : Int) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_surface_control_transaction__set_layer.borrow_args(2)
  let held0 = sc.as_surface_control().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, z)
  let value = m_surface_control_transaction__set_layer.invoke_obj(self.0, args)
  m_surface_control_transaction__set_layer.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::set_layer_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_surface_control_transaction__set_opaque : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"setOpaque", b"(Landroid/view/SurfaceControl;Z)Landroid/view/SurfaceControl$Transaction;", false)
/// Indicates whether the surface must be considered opaque, even if its pixel format is set to translucent.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#setOpaque(android.view.SurfaceControl,%20boolean)>
pub fn[T : IsSurfaceControl] SurfaceControl_Transaction::set_opaque(self : SurfaceControl_Transaction, sc : T, is_opaque : Bool) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_surface_control_transaction__set_opaque.borrow_args(2)
  let held0 = sc.as_surface_control().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, is_opaque)
  let value = m_surface_control_transaction__set_opaque.invoke_obj(self.0, args)
  m_surface_control_transaction__set_opaque.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::set_opaque_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_surface_control_transaction__set_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"setPosition", b"(Landroid/view/SurfaceControl;FF)Landroid/view/SurfaceControl$Transaction;", false)
/// Sets the SurfaceControl to the specified position relative to the parent SurfaceControl
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#setPosition(android.view.SurfaceControl,%20float,%20float)>
pub fn[T : IsSurfaceControl] SurfaceControl_Transaction::set_position(self : SurfaceControl_Transaction, sc : T, x : Float, y : Float) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_surface_control_transaction__set_position.borrow_args(3)
  let held0 = sc.as_surface_control().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, x)
  args.set_f32(2, y)
  let value = m_surface_control_transaction__set_position.invoke_obj(self.0, args)
  m_surface_control_transaction__set_position.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::set_position_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_surface_control_transaction__set_scale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"setScale", b"(Landroid/view/SurfaceControl;FF)Landroid/view/SurfaceControl$Transaction;", false)
/// Sets the SurfaceControl to the specified scale with (0, 0) as the center point of the scale.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#setScale(android.view.SurfaceControl,%20float,%20float)>
pub fn[T : IsSurfaceControl] SurfaceControl_Transaction::set_scale(self : SurfaceControl_Transaction, sc : T, scale_x : Float, scale_y : Float) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_surface_control_transaction__set_scale.borrow_args(3)
  let held0 = sc.as_surface_control().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, scale_x)
  args.set_f32(2, scale_y)
  let value = m_surface_control_transaction__set_scale.invoke_obj(self.0, args)
  m_surface_control_transaction__set_scale.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::set_scale_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_surface_control_transaction__set_trusted_presentation_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"setTrustedPresentationCallback", b"(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl$TrustedPresentationThresholds;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)Landroid/view/SurfaceControl$Transaction;", false)
/// Sets a callback to receive feedback about the presentation of a `SurfaceControl`.
/// signature: (Landroid/view/SurfaceControl;Landroid/view/SurfaceControl$TrustedPresentationThresholds;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Ljava/lang/Boolean;>;)Landroid/view/SurfaceControl$Transaction;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#setTrustedPresentationCallback(android.view.SurfaceControl,%20android.view.SurfaceControl.TrustedPresentationThresholds,%20java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[T0 : IsSurfaceControl, T1 : IsSurfaceControl_TrustedPresentationThresholds, T2 : @JavaUtilConcurrent.IsExecutor, T3 : @JavaUtilFunction.IsConsumer] SurfaceControl_Transaction::set_trusted_presentation_callback(self : SurfaceControl_Transaction, sc : T0, thresholds : T1, executor : T2, listener : T3) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_surface_control_transaction__set_trusted_presentation_callback.borrow_args(4)
  let held0 = sc.as_surface_control().as_jobject()
  args.set_obj(0, held0)
  let held1 = thresholds.as_surface_control_trusted_presentation_thresholds().as_jobject()
  args.set_obj(1, held1)
  let held2 = executor.as_executor().as_jobject()
  args.set_obj(2, held2)
  let held3 = listener.as_consumer().as_jobject()
  args.set_obj(3, held3)
  let value = m_surface_control_transaction__set_trusted_presentation_callback.invoke_obj(self.0, args)
  m_surface_control_transaction__set_trusted_presentation_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::set_trusted_presentation_callback_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_surface_control_transaction__set_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"setVisibility", b"(Landroid/view/SurfaceControl;Z)Landroid/view/SurfaceControl$Transaction;", false)
/// Toggle the visibility of a given Layer and it's sub-tree.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#setVisibility(android.view.SurfaceControl,%20boolean)>
pub fn[T : IsSurfaceControl] SurfaceControl_Transaction::set_visibility(self : SurfaceControl_Transaction, sc : T, visible : Bool) -> SurfaceControl_Transaction raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_surface_control_transaction__set_visibility.borrow_args(2)
  let held0 = sc.as_surface_control().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, visible)
  let value = m_surface_control_transaction__set_visibility.invoke_obj(self.0, args)
  m_surface_control_transaction__set_visibility.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Transaction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
  }
}
pub fn SurfaceControl_Transaction::set_visibility_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_surface_control_transaction__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceControl$Transaction", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false)
/// Writes the transaction to parcel, clearing the transaction as if it had been applied so it can be used to store future transactions.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Transaction#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] SurfaceControl_Transaction::write_to_parcel(self : SurfaceControl_Transaction, dest : T, flags : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_surface_control_transaction__write_to_parcel.borrow_args(2)
  let held0 = dest.as_parcel().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  m_surface_control_transaction__write_to_parcel.invoke_void(self.0, args)
  m_surface_control_transaction__write_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
}
pub fn SurfaceControl_Transaction::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

pub fn[T : @JniRuntime.JavaObject] SurfaceControl_Transaction::cast(obj : T) -> SurfaceControl_Transaction? {
  @JniRuntime.cast(obj.as_jobject())
}

