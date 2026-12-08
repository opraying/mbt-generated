///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveDataKt>
/// java: androidx.lifecycle.LiveDataKt
pub struct LiveDataKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LiveDataKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LiveDataKt with fn from_jobject(obj) {
  LiveDataKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for LiveDataKt with fn static_class_name() {
  Some(b"androidx/lifecycle/LiveDataKt")
}

///|
pub impl Eq for LiveDataKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LiveDataKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LiveDataKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LiveDataKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LiveDataKt with Eq::{equal, not_equal}

///|
pub extend LiveDataKt with Hash::{hash_combine, hash}

///|
pub extend LiveDataKt with Show::{output, to_string}

///|
pub impl @debug.Debug for LiveDataKt with fn to_repr(self) {
  @debug.Repr::opaque_("LiveDataKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LiveDataKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsLiveDataKt {
  fn as_live_data_kt(Self) -> LiveDataKt
}

///|
pub impl IsLiveDataKt for LiveDataKt with fn as_live_data_kt(self) {
  self
}

///|
pub extend LiveDataKt with IsLiveDataKt::{as_live_data_kt}

///|
pub impl @JavaLang.IsObject for LiveDataKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LiveDataKt with @JavaLang.IsObject::{as_object}

///|
let m_live_data_kt__observe : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LiveDataKt", b"observe", b"(Landroidx/lifecycle/LiveData;Landroidx/lifecycle/LifecycleOwner;Lkotlin/jvm/functions/Function1;)Landroidx/lifecycle/Observer;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;>(Landroidx/lifecycle/LiveData<TT;>;Landroidx/lifecycle/LifecycleOwner;Lkotlin/jvm/functions/Function1<-TT;Lkotlin/Unit;>;)Landroidx/lifecycle/Observer<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LiveDataKt#observe(androidx.lifecycle.LiveData,%20androidx.lifecycle.LifecycleOwner,%20kotlin.jvm.functions.Function1)>
pub fn[T, T1 : IsLifecycleOwner, T2 : @KotlinJvmFunctions.IsFunction1] LiveDataKt::observe(
  receiver : LiveData[T],
  owner : T1,
  on_changed : T2,
) -> Observer[T] {
  let args = m_live_data_kt__observe.borrow_args(3)
  let held0 = receiver.as_jobject()
  args.set_obj(0, held0)
  let held1 = owner.as_lifecycle_owner().as_jobject()
  args.set_obj(1, held1)
  let held2 = on_changed.as_function1().as_jobject()
  args.set_obj(2, held2)
  let value = m_live_data_kt__observe.invoke_static_obj(args)
  m_live_data_kt__observe.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      Observer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Observer::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LiveDataKt::cast(obj : T) -> LiveDataKt? {
  @JniRuntime.cast(obj.as_jobject())
}
