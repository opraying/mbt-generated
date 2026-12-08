///|
/// This class can be used by external clients of SimpleAdapter to bind values to views.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleAdapter.ViewBinder>
/// java: android.widget.SimpleAdapter$ViewBinder
pub struct SimpleAdapter_ViewBinder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SimpleAdapter_ViewBinder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SimpleAdapter_ViewBinder with fn from_jobject(
  obj,
) {
  SimpleAdapter_ViewBinder(obj)
}

///|
pub impl @JniRuntime.JavaObject for SimpleAdapter_ViewBinder with fn static_class_name() {
  Some(b"android/widget/SimpleAdapter$ViewBinder")
}

///|
pub impl Eq for SimpleAdapter_ViewBinder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SimpleAdapter_ViewBinder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SimpleAdapter_ViewBinder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SimpleAdapter_ViewBinder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SimpleAdapter_ViewBinder with Eq::{equal, not_equal}

///|
pub extend SimpleAdapter_ViewBinder with Hash::{hash_combine, hash}

///|
pub extend SimpleAdapter_ViewBinder with Show::{output, to_string}

///|
pub impl @debug.Debug for SimpleAdapter_ViewBinder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SimpleAdapter_ViewBinder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SimpleAdapter_ViewBinder with @debug.Debug::{to_repr}

///|
pub(open) trait IsSimpleAdapter_ViewBinder {
  fn as_simple_adapter_view_binder(Self) -> SimpleAdapter_ViewBinder
}

///|
pub impl IsSimpleAdapter_ViewBinder for SimpleAdapter_ViewBinder with fn as_simple_adapter_view_binder(
  self,
) {
  self
}

///|
pub extend SimpleAdapter_ViewBinder with IsSimpleAdapter_ViewBinder::{
  as_simple_adapter_view_binder,
}

///|
pub impl @JavaLang.IsObject for SimpleAdapter_ViewBinder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SimpleAdapter_ViewBinder with @JavaLang.IsObject::{as_object}

///|
let m_simple_adapter_view_binder__set_view_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleAdapter$ViewBinder", b"setViewValue", b"(Landroid/view/View;Ljava/lang/Object;Ljava/lang/String;)Z",
  false,
)

///|
/// Binds the specified data to the specified view.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleAdapter.ViewBinder#setViewValue(android.view.View,%20java.lang.Object,%20java.lang.String)>
pub fn[T0 : @AndroidView.IsView, T1 : @JavaLang.IsObject] SimpleAdapter_ViewBinder::set_view_value(
  self : SimpleAdapter_ViewBinder,
  view : T0,
  data : T1,
  text_representation : String,
) -> Bool {
  let args = m_simple_adapter_view_binder__set_view_value.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = data.as_object().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, text_representation)
  let value = m_simple_adapter_view_binder__set_view_value.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_simple_adapter_view_binder__set_view_value.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SimpleAdapter_ViewBinder::cast(
  obj : T,
) -> SimpleAdapter_ViewBinder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.SimpleAdapter$ViewBinder.setViewValue`.
pub fn SimpleAdapter_ViewBinder::implement(
  set_view_value : (@AndroidView.View?, @JavaLang.Object?, String?) -> Bool raise?,
) -> SimpleAdapter_ViewBinder raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/SimpleAdapter$ViewBinder"],
    (__sig, __args) => {
      if __sig ==
        "setViewValue(Landroid/view/View;Ljava/lang/Object;Ljava/lang/String;)Z" &&
        __args.length() >= 3 {
        let __a0 : @AndroidView.View? = match __args[0] {
          None => None
          Some(obj) => Some(@AndroidView.View::from_jobject(obj))
        }
        let __a1 : @JavaLang.Object? = match __args[1] {
          None => None
          Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
        }
        let __a2 : String? = match __args[2] {
          None => None
          Some(obj) => Some(obj.as_string())
        }
        Some(@JniRuntime.box_bool(set_view_value(__a0, __a1, __a2)))
      } else {
        None
      }
    },
  )
  SimpleAdapter_ViewBinder::from_jobject(__proxy)
}
