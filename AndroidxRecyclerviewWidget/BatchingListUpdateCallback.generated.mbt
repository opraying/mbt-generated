/// Wraps a `ListUpdateCallback` callback and batches operations that can be merged.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/BatchingListUpdateCallback>
/// java: androidx.recyclerview.widget.BatchingListUpdateCallback
pub struct BatchingListUpdateCallback(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for BatchingListUpdateCallback with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for BatchingListUpdateCallback with from_jobject(obj) {
  BatchingListUpdateCallback(obj)
}

pub impl @JniRuntime.JavaObject for BatchingListUpdateCallback with static_class_name() {
  Some(b"androidx/recyclerview/widget/BatchingListUpdateCallback")
}

pub impl Eq for BatchingListUpdateCallback with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for BatchingListUpdateCallback with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for BatchingListUpdateCallback with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend BatchingListUpdateCallback with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend BatchingListUpdateCallback with Eq::{equal, not_equal}

pub extend BatchingListUpdateCallback with Hash::{hash_combine, hash}

pub extend BatchingListUpdateCallback with Show::{output, to_string}

pub impl @debug.Debug for BatchingListUpdateCallback with to_repr(self) {
  @debug.Repr::opaque_("BatchingListUpdateCallback", @debug.Repr::literal(self.0.to_string()))
}

pub extend BatchingListUpdateCallback with @debug.Debug::{to_repr}

pub(open) trait IsBatchingListUpdateCallback {
  as_batching_list_update_callback(Self) -> BatchingListUpdateCallback
}

pub impl IsBatchingListUpdateCallback for BatchingListUpdateCallback with as_batching_list_update_callback(self) {
  self
}

pub extend BatchingListUpdateCallback with IsBatchingListUpdateCallback::{as_batching_list_update_callback}

pub impl IsListUpdateCallback for BatchingListUpdateCallback with as_list_update_callback(self) {
  ListUpdateCallback::from_jobject(self.0)
}

pub extend BatchingListUpdateCallback with IsListUpdateCallback::{as_list_update_callback}

pub impl @JavaLang.IsObject for BatchingListUpdateCallback with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend BatchingListUpdateCallback with @JavaLang.IsObject::{as_object}

let m_batching_list_update_callback__dispatch_last_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/BatchingListUpdateCallback", b"dispatchLastEvent", b"()V", false)
/// BatchingListUpdateCallback holds onto the last event to see if it can be merged with the next one.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/BatchingListUpdateCallback#dispatchLastEvent()>
pub fn BatchingListUpdateCallback::dispatch_last_event(self : BatchingListUpdateCallback) -> Unit {
  m_batching_list_update_callback__dispatch_last_event.invoke_void_0(self.0)
}

let m_batching_list_update_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/BatchingListUpdateCallback", b"<init>", b"(Landroidx/recyclerview/widget/ListUpdateCallback;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/BatchingListUpdateCallback#BatchingListUpdateCallback(androidx.recyclerview.widget.ListUpdateCallback)>
pub fn[T : IsListUpdateCallback] BatchingListUpdateCallback::new(callback : T) -> BatchingListUpdateCallback {
  let made = m_batching_list_update_callback__new.invoke_new_obj(callback.as_list_update_callback().as_jobject())
  match made {
    Some(obj) => BatchingListUpdateCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BatchingListUpdateCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_batching_list_update_callback__on_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/BatchingListUpdateCallback", b"onChanged", b"(IILjava/lang/Object;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/BatchingListUpdateCallback#onChanged(int,%20int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BatchingListUpdateCallback::on_changed(self : BatchingListUpdateCallback, position : Int, count : Int, payload : T) -> Unit {
  let args = m_batching_list_update_callback__on_changed.borrow_args(3)
  args.set_i32(0, position)
  args.set_i32(1, count)
  let held2 = payload.as_object().as_jobject()
  args.set_obj(2, held2)
  m_batching_list_update_callback__on_changed.invoke_void(self.0, args)
  m_batching_list_update_callback__on_changed.release_args()
  @JniRuntime.keepalive(held2)
}

let m_batching_list_update_callback__on_inserted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/BatchingListUpdateCallback", b"onInserted", b"(II)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/BatchingListUpdateCallback#onInserted(int,%20int)>
pub fn BatchingListUpdateCallback::on_inserted(self : BatchingListUpdateCallback, position : Int, count : Int) -> Unit {
  let args = m_batching_list_update_callback__on_inserted.borrow_args(2)
  args.set_i32(0, position)
  args.set_i32(1, count)
  m_batching_list_update_callback__on_inserted.invoke_void(self.0, args)
  m_batching_list_update_callback__on_inserted.release_args()
}

let m_batching_list_update_callback__on_moved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/BatchingListUpdateCallback", b"onMoved", b"(II)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/BatchingListUpdateCallback#onMoved(int,%20int)>
pub fn BatchingListUpdateCallback::on_moved(self : BatchingListUpdateCallback, from_position : Int, to_position : Int) -> Unit {
  let args = m_batching_list_update_callback__on_moved.borrow_args(2)
  args.set_i32(0, from_position)
  args.set_i32(1, to_position)
  m_batching_list_update_callback__on_moved.invoke_void(self.0, args)
  m_batching_list_update_callback__on_moved.release_args()
}

let m_batching_list_update_callback__on_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/BatchingListUpdateCallback", b"onRemoved", b"(II)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/BatchingListUpdateCallback#onRemoved(int,%20int)>
pub fn BatchingListUpdateCallback::on_removed(self : BatchingListUpdateCallback, position : Int, count : Int) -> Unit {
  let args = m_batching_list_update_callback__on_removed.borrow_args(2)
  args.set_i32(0, position)
  args.set_i32(1, count)
  m_batching_list_update_callback__on_removed.invoke_void(self.0, args)
  m_batching_list_update_callback__on_removed.release_args()
}

pub fn[T : @JniRuntime.JavaObject] BatchingListUpdateCallback::cast(obj : T) -> BatchingListUpdateCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

