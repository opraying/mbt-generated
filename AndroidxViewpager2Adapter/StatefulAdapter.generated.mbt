///|
/// `ViewPager2` adapters should implement this interface to be called during `View#onSaveInstanceState()` and `View#onRestoreInstanceState(Parcelable)`
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/StatefulAdapter>
/// java: androidx.viewpager2.adapter.StatefulAdapter
pub struct StatefulAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StatefulAdapter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StatefulAdapter with fn from_jobject(obj) {
  StatefulAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for StatefulAdapter with fn static_class_name() {
  Some(b"androidx/viewpager2/adapter/StatefulAdapter")
}

///|
pub impl Eq for StatefulAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StatefulAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StatefulAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StatefulAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StatefulAdapter with Eq::{equal, not_equal}

///|
pub extend StatefulAdapter with Hash::{hash_combine, hash}

///|
pub extend StatefulAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for StatefulAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StatefulAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StatefulAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsStatefulAdapter {
  fn as_stateful_adapter(Self) -> StatefulAdapter
}

///|
pub impl IsStatefulAdapter for StatefulAdapter with fn as_stateful_adapter(self) {
  self
}

///|
pub extend StatefulAdapter with IsStatefulAdapter::{as_stateful_adapter}

///|
pub impl @JavaLang.IsObject for StatefulAdapter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StatefulAdapter with @JavaLang.IsObject::{as_object}

///|
let m_stateful_adapter__restore_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/StatefulAdapter", b"restoreState", b"(Landroid/os/Parcelable;)V",
  false,
)

///|
/// Restores adapter state
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/StatefulAdapter#restoreState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] StatefulAdapter::restore_state(
  self : StatefulAdapter,
  saved_state : T,
) -> Unit {
  m_stateful_adapter__restore_state.invoke_void_obj(
    self.0,
    saved_state.as_parcelable().as_jobject(),
  )
}

///|
let m_stateful_adapter__save_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/adapter/StatefulAdapter", b"saveState", b"()Landroid/os/Parcelable;",
  false,
)

///|
/// Saves adapter state
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/StatefulAdapter#saveState()>
pub fn StatefulAdapter::save_state(
  self : StatefulAdapter,
) -> @AndroidOs.Parcelable {
  let value = m_stateful_adapter__save_state.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] StatefulAdapter::cast(
  obj : T,
) -> StatefulAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.viewpager2.adapter.StatefulAdapter`.
pub fn StatefulAdapter::implement(
  save_state~ : () -> @AndroidOs.Parcelable raise?,
  restore_state? : (@AndroidOs.Parcelable) -> Unit raise?,
) -> StatefulAdapter raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/viewpager2/adapter/StatefulAdapter"],
    (__sig, __args) => {
      if __sig == "saveState()Landroid/os/Parcelable;" {
        Some(save_state().as_jobject())
      } else if __sig == "restoreState(Landroid/os/Parcelable;)V" &&
        __args.length() >= 1 {
        match restore_state {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidOs.Parcelable = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidOs.Parcelable::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidOs.Parcelable::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  StatefulAdapter::from_jobject(__proxy)
}
