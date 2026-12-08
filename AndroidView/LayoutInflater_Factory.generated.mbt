///|
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater.Factory>
/// java: android.view.LayoutInflater$Factory
pub struct LayoutInflater_Factory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutInflater_Factory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutInflater_Factory with fn from_jobject(
  obj,
) {
  LayoutInflater_Factory(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutInflater_Factory with fn static_class_name() {
  Some(b"android/view/LayoutInflater$Factory")
}

///|
pub impl Eq for LayoutInflater_Factory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutInflater_Factory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutInflater_Factory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutInflater_Factory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutInflater_Factory with Eq::{equal, not_equal}

///|
pub extend LayoutInflater_Factory with Hash::{hash_combine, hash}

///|
pub extend LayoutInflater_Factory with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutInflater_Factory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutInflater_Factory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutInflater_Factory with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutInflater_Factory {
  fn as_layout_inflater_factory(Self) -> LayoutInflater_Factory
}

///|
pub impl IsLayoutInflater_Factory for LayoutInflater_Factory with fn as_layout_inflater_factory(
  self,
) {
  self
}

///|
pub extend LayoutInflater_Factory with IsLayoutInflater_Factory::{
  as_layout_inflater_factory,
}

///|
pub impl @JavaLang.IsObject for LayoutInflater_Factory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutInflater_Factory with @JavaLang.IsObject::{as_object}

///|
let m_layout_inflater_factory__on_create_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/LayoutInflater$Factory", b"onCreateView", b"(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;",
  false,
)

///|
/// Hook you can supply that is called when inflating from a LayoutInflater.
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater.Factory#onCreateView(java.lang.String,%20android.content.Context,%20android.util.AttributeSet)>
pub fn[T1 : @AndroidContent.IsContext, T2 : @AndroidUtil.IsAttributeSet] LayoutInflater_Factory::on_create_view(
  self : LayoutInflater_Factory,
  name : String,
  context : T1,
  attrs : T2,
) -> View? {
  let args = m_layout_inflater_factory__on_create_view.borrow_args(3)
  args.set_string(0, name)
  let held1 = context.as_context().as_jobject()
  args.set_obj(1, held1)
  let held2 = attrs.as_attribute_set().as_jobject()
  args.set_obj(2, held2)
  let value = m_layout_inflater_factory__on_create_view.invoke_obj(self.0, args)
  args.drop_locals()
  m_layout_inflater_factory__on_create_view.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutInflater_Factory::cast(
  obj : T,
) -> LayoutInflater_Factory? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.LayoutInflater$Factory.onCreateView`.
pub fn LayoutInflater_Factory::implement(
  on_create_view : (String, @AndroidContent.Context, @AndroidUtil.AttributeSet) -> View? raise?,
) -> LayoutInflater_Factory raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/LayoutInflater$Factory"],
    (__sig, __args) => {
      if __sig ==
        "onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;" &&
        __args.length() >= 3 {
        let __a0 : String = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            ""
          }
          Some(obj) => obj.as_string()
        }
        let __a1 : @AndroidContent.Context = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            @AndroidContent.Context::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @AndroidContent.Context::from_jobject(obj)
        }
        let __a2 : @AndroidUtil.AttributeSet = match __args[2] {
          None => {
            @JniRuntime.abort_null()
            @AndroidUtil.AttributeSet::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @AndroidUtil.AttributeSet::from_jobject(obj)
        }
        match on_create_view(__a0, __a1, __a2) {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  LayoutInflater_Factory::from_jobject(__proxy)
}
