///|
/// Listener for when the current List is updated.
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListDiffer.ListListener>
/// java: androidx.recyclerview.widget.AsyncListDiffer$ListListener
pub struct AsyncListDiffer_ListListener[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for AsyncListDiffer_ListListener[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for AsyncListDiffer_ListListener[T] with fn from_jobject(
  obj,
) {
  AsyncListDiffer_ListListener(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for AsyncListDiffer_ListListener[T] with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/AsyncListDiffer$ListListener")
}

///|
pub impl[T] Eq for AsyncListDiffer_ListListener[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for AsyncListDiffer_ListListener[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for AsyncListDiffer_ListListener[T] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AsyncListDiffer_ListListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AsyncListDiffer_ListListener with Eq::{equal, not_equal}

///|
pub extend AsyncListDiffer_ListListener with Hash::{hash_combine, hash}

///|
pub extend AsyncListDiffer_ListListener with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for AsyncListDiffer_ListListener[T] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AsyncListDiffer_ListListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AsyncListDiffer_ListListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAsyncListDiffer_ListListener {
  fn as_async_list_differ_list_listener(Self) -> AsyncListDiffer_ListListener[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsAsyncListDiffer_ListListener for AsyncListDiffer_ListListener[T] with fn as_async_list_differ_list_listener(
  self,
) {
  AsyncListDiffer_ListListener::from_jobject(self.0)
}

///|
pub extend AsyncListDiffer_ListListener with IsAsyncListDiffer_ListListener::{
  as_async_list_differ_list_listener,
}

///|
pub impl[T] @JavaLang.IsObject for AsyncListDiffer_ListListener[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AsyncListDiffer_ListListener with @JavaLang.IsObject::{as_object}

///|
let m_async_list_differ_list_listener__on_current_list_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncListDiffer$ListListener", b"onCurrentListChanged",
  b"(Ljava/util/List;Ljava/util/List;)V", false,
)

///|
/// Called after the current List has been updated.
/// signature: (Ljava/util/List<TT;>;Ljava/util/List<TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListDiffer.ListListener#onCurrentListChanged(java.util.List,%20java.util.List)>
pub fn[T, T0 : @JavaUtil.IsList, T1 : @JavaUtil.IsList] AsyncListDiffer_ListListener::on_current_list_changed(
  self : AsyncListDiffer_ListListener[T],
  previous_list : T0,
  current_list : T1,
) -> Unit {
  m_async_list_differ_list_listener__on_current_list_changed.invoke_void_obj_obj(
    self.0,
    previous_list.as_list().as_jobject(),
    current_list.as_list().as_jobject(),
  )
}

///|
pub fn[W : @JniRuntime.JavaObject, T] AsyncListDiffer_ListListener::cast(
  obj : W,
) -> AsyncListDiffer_ListListener[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.recyclerview.widget.AsyncListDiffer$ListListener.onCurrentListChanged`.
pub fn[T] AsyncListDiffer_ListListener::implement(
  on_current_list_changed : (
    @JavaUtil.List[@JniRuntime.JObject],
    @JavaUtil.List[@JniRuntime.JObject],
  ) -> Unit raise?,
) -> AsyncListDiffer_ListListener[T] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/recyclerview/widget/AsyncListDiffer$ListListener"],
    (__sig, __args) => {
      if __sig == "onCurrentListChanged(Ljava/util/List;Ljava/util/List;)V" &&
        __args.length() >= 2 {
        let __a0 : @JavaUtil.List[@JniRuntime.JObject] = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @JavaUtil.List::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @JavaUtil.List::from_jobject(obj)
        }
        let __a1 : @JavaUtil.List[@JniRuntime.JObject] = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            @JavaUtil.List::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @JavaUtil.List::from_jobject(obj)
        }
        on_current_list_changed(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  AsyncListDiffer_ListListener::from_jobject(__proxy)
}
