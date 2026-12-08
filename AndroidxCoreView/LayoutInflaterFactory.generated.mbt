///|
/// Used with `LayoutInflaterCompat.setFactory()`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/LayoutInflaterFactory>
/// java: androidx.core.view.LayoutInflaterFactory
pub struct LayoutInflaterFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutInflaterFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutInflaterFactory with fn from_jobject(
  obj,
) {
  LayoutInflaterFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutInflaterFactory with fn static_class_name() {
  Some(b"androidx/core/view/LayoutInflaterFactory")
}

///|
pub impl Eq for LayoutInflaterFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutInflaterFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutInflaterFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutInflaterFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutInflaterFactory with Eq::{equal, not_equal}

///|
pub extend LayoutInflaterFactory with Hash::{hash_combine, hash}

///|
pub extend LayoutInflaterFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutInflaterFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutInflaterFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutInflaterFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutInflaterFactory {
  fn as_layout_inflater_factory(Self) -> LayoutInflaterFactory
}

///|
pub impl IsLayoutInflaterFactory for LayoutInflaterFactory with fn as_layout_inflater_factory(
  self,
) {
  self
}

///|
pub extend LayoutInflaterFactory with IsLayoutInflaterFactory::{
  as_layout_inflater_factory,
}

///|
pub impl @JavaLang.IsObject for LayoutInflaterFactory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutInflaterFactory with @JavaLang.IsObject::{as_object}

///|
let m_layout_inflater_factory__on_create_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/LayoutInflaterFactory", b"onCreateView", b"(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;",
  false,
)

///|
/// Hook you can supply that is called when inflating from a LayoutInflater.
/// Docs: <https://developer.android.com/reference/androidx/core/view/LayoutInflaterFactory#onCreateView(android.view.View,%20java.lang.String,%20android.content.Context,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidView.IsView,
  T2 : @AndroidContent.IsContext,
  T3 : @AndroidUtil.IsAttributeSet,
] LayoutInflaterFactory::on_create_view(
  self : LayoutInflaterFactory,
  parent : T0,
  name : String,
  context : T2,
  attrs : T3,
) -> @AndroidView.View? {
  let args = m_layout_inflater_factory__on_create_view.borrow_args(4)
  let held0 = parent.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let held2 = context.as_context().as_jobject()
  args.set_obj(2, held2)
  let held3 = attrs.as_attribute_set().as_jobject()
  args.set_obj(3, held3)
  let value = m_layout_inflater_factory__on_create_view.invoke_obj(self.0, args)
  args.drop_locals()
  m_layout_inflater_factory__on_create_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutInflaterFactory::cast(
  obj : T,
) -> LayoutInflaterFactory? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.LayoutInflaterFactory.onCreateView`.
pub fn LayoutInflaterFactory::implement(
  on_create_view : (
    @AndroidView.View?,
    String?,
    @AndroidContent.Context?,
    @AndroidUtil.AttributeSet?,
  ) -> @AndroidView.View? raise?,
) -> LayoutInflaterFactory raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/LayoutInflaterFactory"],
    (__sig, __args) => {
      if __sig ==
        "onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;" &&
        __args.length() >= 4 {
        let __a0 : @AndroidView.View? = match __args[0] {
          None => None
          Some(obj) => Some(@AndroidView.View::from_jobject(obj))
        }
        let __a1 : String? = match __args[1] {
          None => None
          Some(obj) => Some(obj.as_string())
        }
        let __a2 : @AndroidContent.Context? = match __args[2] {
          None => None
          Some(obj) => Some(@AndroidContent.Context::from_jobject(obj))
        }
        let __a3 : @AndroidUtil.AttributeSet? = match __args[3] {
          None => None
          Some(obj) => Some(@AndroidUtil.AttributeSet::from_jobject(obj))
        }
        match on_create_view(__a0, __a1, __a2, __a3) {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  LayoutInflaterFactory::from_jobject(__proxy)
}
