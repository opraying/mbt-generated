///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Transformations>
/// java: androidx.lifecycle.Transformations
pub struct Transformations(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Transformations with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Transformations with fn from_jobject(obj) {
  Transformations(obj)
}

///|
pub impl @JniRuntime.JavaObject for Transformations with fn static_class_name() {
  Some(b"androidx/lifecycle/Transformations")
}

///|
pub impl Eq for Transformations with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Transformations with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Transformations with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Transformations with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Transformations with Eq::{equal, not_equal}

///|
pub extend Transformations with Hash::{hash_combine, hash}

///|
pub extend Transformations with Show::{output, to_string}

///|
pub impl @debug.Debug for Transformations with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Transformations",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Transformations with @debug.Debug::{to_repr}

///|
pub(open) trait IsTransformations {
  fn as_transformations(Self) -> Transformations
}

///|
pub impl IsTransformations for Transformations with fn as_transformations(self) {
  self
}

///|
pub extend Transformations with IsTransformations::{as_transformations}

///|
pub impl @JavaLang.IsObject for Transformations with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Transformations with @JavaLang.IsObject::{as_object}

///|
let m_transformations__distinct_until_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Transformations", b"distinctUntilChanged", b"(Landroidx/lifecycle/LiveData;)Landroidx/lifecycle/LiveData;",
  true,
)

///|
/// signature: <X:Ljava/lang/Object;>(Landroidx/lifecycle/LiveData<TX;>;)Landroidx/lifecycle/LiveData<TX;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Transformations#distinctUntilChanged(androidx.lifecycle.LiveData)>
pub fn[X] Transformations::distinct_until_changed(
  receiver : LiveData[X],
) -> LiveData[X] {
  let value = m_transformations__distinct_until_changed.invoke_static_obj_obj(
    receiver.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LiveData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LiveData::from_jobject(obj)
  }
}

///|
let m_transformations__map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Transformations", b"map", b"(Landroidx/lifecycle/LiveData;Lkotlin/jvm/functions/Function1;)Landroidx/lifecycle/LiveData;",
  true,
)

///|
/// signature: <X:Ljava/lang/Object;Y:Ljava/lang/Object;>(Landroidx/lifecycle/LiveData<TX;>;Lkotlin/jvm/functions/Function1<TX;TY;>;)Landroidx/lifecycle/LiveData<TY;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Transformations#map(androidx.lifecycle.LiveData,%20kotlin.jvm.functions.Function1)>
pub fn[X, Y, T : IsLiveData] Transformations::map(
  receiver : T,
  transform : @KotlinJvmFunctions.Function1[X, Y],
) -> LiveData[Y] {
  let args = m_transformations__map.borrow_args(2)
  let held0 = receiver.as_live_data().as_jobject()
  args.set_obj(0, held0)
  let held1 = transform.as_jobject()
  args.set_obj(1, held1)
  let value = m_transformations__map.invoke_static_obj(args)
  m_transformations__map.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LiveData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LiveData::from_jobject(obj)
  }
}

///|
let m_transformations__switch_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Transformations", b"switchMap", b"(Landroidx/lifecycle/LiveData;Lkotlin/jvm/functions/Function1;)Landroidx/lifecycle/LiveData;",
  true,
)

///|
/// signature: <X:Ljava/lang/Object;Y:Ljava/lang/Object;>(Landroidx/lifecycle/LiveData<TX;>;Lkotlin/jvm/functions/Function1<TX;Landroidx/lifecycle/LiveData<TY;>;>;)Landroidx/lifecycle/LiveData<TY;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Transformations#switchMap(androidx.lifecycle.LiveData,%20kotlin.jvm.functions.Function1)>
pub fn[X, Y, T : IsLiveData] Transformations::switch_map(
  receiver : T,
  transform : @KotlinJvmFunctions.Function1[X, LiveData[Y]],
) -> LiveData[Y] {
  let args = m_transformations__switch_map.borrow_args(2)
  let held0 = receiver.as_live_data().as_jobject()
  args.set_obj(0, held0)
  let held1 = transform.as_jobject()
  args.set_obj(1, held1)
  let value = m_transformations__switch_map.invoke_static_obj(args)
  m_transformations__switch_map.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LiveData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LiveData::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Transformations::cast(
  obj : T,
) -> Transformations? {
  @JniRuntime.cast(obj.as_jobject())
}
