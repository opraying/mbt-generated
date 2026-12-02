/// An interface that can receive Update operations that are applied to a list.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ListUpdateCallback>
/// java: androidx.recyclerview.widget.ListUpdateCallback
pub struct ListUpdateCallback(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ListUpdateCallback with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ListUpdateCallback with from_jobject(obj) {
  ListUpdateCallback(obj)
}

pub impl @JniRuntime.JavaObject for ListUpdateCallback with static_class_name() {
  Some(b"androidx/recyclerview/widget/ListUpdateCallback")
}

pub impl Eq for ListUpdateCallback with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ListUpdateCallback with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ListUpdateCallback with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ListUpdateCallback with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ListUpdateCallback with Eq::{equal, not_equal}

pub extend ListUpdateCallback with Hash::{hash_combine, hash}

pub extend ListUpdateCallback with Show::{output, to_string}

pub impl @debug.Debug for ListUpdateCallback with to_repr(self) {
  @debug.Repr::opaque_("ListUpdateCallback", @debug.Repr::literal(self.0.to_string()))
}

pub extend ListUpdateCallback with @debug.Debug::{to_repr}

pub(open) trait IsListUpdateCallback {
  as_list_update_callback(Self) -> ListUpdateCallback
}

pub impl IsListUpdateCallback for ListUpdateCallback with as_list_update_callback(self) {
  self
}

pub extend ListUpdateCallback with IsListUpdateCallback::{as_list_update_callback}

pub impl @JavaLang.IsObject for ListUpdateCallback with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ListUpdateCallback with @JavaLang.IsObject::{as_object}

let m_list_update_callback__on_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/ListUpdateCallback", b"onChanged", b"(IILjava/lang/Object;)V", false)
/// Called when `count` number of items are updated at the given position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ListUpdateCallback#onChanged(int,%20int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ListUpdateCallback::on_changed(self : ListUpdateCallback, position : Int, count : Int, payload : T?) -> Unit {
  let args = m_list_update_callback__on_changed.borrow_args(3)
  args.set_i32(0, position)
  args.set_i32(1, count)
  let held2 = match payload {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(2, held2)
  m_list_update_callback__on_changed.invoke_void(self.0, args)
  m_list_update_callback__on_changed.release_args()
  @JniRuntime.keepalive(held2)
}

let m_list_update_callback__on_inserted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/ListUpdateCallback", b"onInserted", b"(II)V", false)
/// Called when `count` number of items are inserted at the given position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ListUpdateCallback#onInserted(int,%20int)>
pub fn ListUpdateCallback::on_inserted(self : ListUpdateCallback, position : Int, count : Int) -> Unit {
  m_list_update_callback__on_inserted.invoke_void_i32_i32(self.0, position, count)
}

let m_list_update_callback__on_moved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/ListUpdateCallback", b"onMoved", b"(II)V", false)
/// Called when an item changes its position in the list.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ListUpdateCallback#onMoved(int,%20int)>
pub fn ListUpdateCallback::on_moved(self : ListUpdateCallback, from_position : Int, to_position : Int) -> Unit {
  m_list_update_callback__on_moved.invoke_void_i32_i32(self.0, from_position, to_position)
}

let m_list_update_callback__on_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/ListUpdateCallback", b"onRemoved", b"(II)V", false)
/// Called when `count` number of items are removed from the given position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ListUpdateCallback#onRemoved(int,%20int)>
pub fn ListUpdateCallback::on_removed(self : ListUpdateCallback, position : Int, count : Int) -> Unit {
  m_list_update_callback__on_removed.invoke_void_i32_i32(self.0, position, count)
}

pub fn[T : @JniRuntime.JavaObject] ListUpdateCallback::cast(obj : T) -> ListUpdateCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.recyclerview.widget.ListUpdateCallback`.
pub fn ListUpdateCallback::implement(on_inserted? : (Int, Int) -> Unit raise?, on_removed? : (Int, Int) -> Unit raise?, on_moved? : (Int, Int) -> Unit raise?, on_changed? : (Int, Int, @JavaLang.Object?) -> Unit raise?) -> ListUpdateCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"androidx/recyclerview/widget/ListUpdateCallback"], (__sig, __args) => {
    if __sig == "onInserted(II)V" && __args.length() >= 2 {
      match on_inserted {
        None => None
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          let __a1 = @JniRuntime.unbox_int(__args[1])
          __cb(__a0, __a1)
          None
        }
      }
    } else if __sig == "onRemoved(II)V" && __args.length() >= 2 {
      match on_removed {
        None => None
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          let __a1 = @JniRuntime.unbox_int(__args[1])
          __cb(__a0, __a1)
          None
        }
      }
    } else if __sig == "onMoved(II)V" && __args.length() >= 2 {
      match on_moved {
        None => None
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          let __a1 = @JniRuntime.unbox_int(__args[1])
          __cb(__a0, __a1)
          None
        }
      }
    } else if __sig == "onChanged(IILjava/lang/Object;)V" && __args.length() >= 3 {
      match on_changed {
        None => None
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          let __a1 = @JniRuntime.unbox_int(__args[1])
          let __a2 : @JavaLang.Object? = match __args[2] {
            None => None
            Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
          }
          __cb(__a0, __a1, __a2)
          None
        }
      }
    } else {
      None
    }
  })
  ListUpdateCallback::from_jobject(__proxy)
}

