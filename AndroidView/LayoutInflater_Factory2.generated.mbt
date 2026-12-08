///|
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater.Factory2>
/// java: android.view.LayoutInflater$Factory2
pub struct LayoutInflater_Factory2(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutInflater_Factory2 with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutInflater_Factory2 with fn from_jobject(
  obj,
) {
  LayoutInflater_Factory2(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutInflater_Factory2 with fn static_class_name() {
  Some(b"android/view/LayoutInflater$Factory2")
}

///|
pub impl Eq for LayoutInflater_Factory2 with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutInflater_Factory2 with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutInflater_Factory2 with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutInflater_Factory2 with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutInflater_Factory2 with Eq::{equal, not_equal}

///|
pub extend LayoutInflater_Factory2 with Hash::{hash_combine, hash}

///|
pub extend LayoutInflater_Factory2 with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutInflater_Factory2 with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutInflater_Factory2",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutInflater_Factory2 with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutInflater_Factory2 {
  fn as_layout_inflater_factory2(Self) -> LayoutInflater_Factory2
}

///|
pub impl IsLayoutInflater_Factory2 for LayoutInflater_Factory2 with fn as_layout_inflater_factory2(
  self,
) {
  self
}

///|
pub extend LayoutInflater_Factory2 with IsLayoutInflater_Factory2::{
  as_layout_inflater_factory2,
}

///|
pub impl IsLayoutInflater_Factory for LayoutInflater_Factory2 with fn as_layout_inflater_factory(
  self,
) {
  LayoutInflater_Factory::from_jobject(self.0)
}

///|
pub extend LayoutInflater_Factory2 with IsLayoutInflater_Factory::{
  as_layout_inflater_factory,
}

///|
pub impl @JavaLang.IsObject for LayoutInflater_Factory2 with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutInflater_Factory2 with @JavaLang.IsObject::{as_object}

///|
let m_layout_inflater_factory2__on_create_view_view_string_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/LayoutInflater$Factory2", b"onCreateView", b"(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;",
  false,
)

///|
/// Version of `#onCreateView(String, Context, AttributeSet)` that also supplies the parent that the view created view will be placed in.
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater.Factory2#onCreateView(android.view.View,%20java.lang.String,%20android.content.Context,%20android.util.AttributeSet)>
pub fn[
  T0 : IsView,
  T2 : @AndroidContent.IsContext,
  T3 : @AndroidUtil.IsAttributeSet,
] LayoutInflater_Factory2::on_create_view_view_string_context_attribute_set(
  self : LayoutInflater_Factory2,
  parent : T0?,
  name : String,
  context : T2,
  attrs : T3,
) -> View? {
  let args = m_layout_inflater_factory2__on_create_view_view_string_context_attribute_set.borrow_args(
    4,
  )
  let held0 = match parent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string(1, name)
  let held2 = context.as_context().as_jobject()
  args.set_obj(2, held2)
  let held3 = attrs.as_attribute_set().as_jobject()
  args.set_obj(3, held3)
  let value = m_layout_inflater_factory2__on_create_view_view_string_context_attribute_set.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_layout_inflater_factory2__on_create_view_view_string_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutInflater_Factory2::cast(
  obj : T,
) -> LayoutInflater_Factory2? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Hook you can supply that is called when inflating from a LayoutInflater.
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater.Factory#onCreateView(java.lang.String,%20android.content.Context,%20android.util.AttributeSet)>
pub fn[T1 : @AndroidContent.IsContext, T2 : @AndroidUtil.IsAttributeSet] LayoutInflater_Factory2::on_create_view(
  self : LayoutInflater_Factory2,
  name : String,
  context : T1,
  attrs : T2,
) -> View? {
  self.as_layout_inflater_factory().on_create_view(name, context, attrs)
}

///|
/// Proxy implementing `android.view.LayoutInflater$Factory2`.
pub fn LayoutInflater_Factory2::implement(
  on_create_view_view_string_context_attribute_set? : (
    View?,
    String,
    @AndroidContent.Context,
    @AndroidUtil.AttributeSet,
  ) -> View? raise?,
  on_create_view? : (String, @AndroidContent.Context, @AndroidUtil.AttributeSet) -> View? raise?,
) -> LayoutInflater_Factory2 raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/LayoutInflater$Factory2"],
    (__sig, __args) => {
      if __sig ==
        "onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;" &&
        __args.length() >= 4 {
        match on_create_view_view_string_context_attribute_set {
          None => None
          Some(__cb) => {
            let __a0 : View? = match __args[0] {
              None => None
              Some(obj) => Some(View::from_jobject(obj))
            }
            let __a1 : String = match __args[1] {
              None => {
                @JniRuntime.abort_null()
                ""
              }
              Some(obj) => obj.as_string()
            }
            let __a2 : @AndroidContent.Context = match __args[2] {
              None => {
                @JniRuntime.abort_null()
                @AndroidContent.Context::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidContent.Context::from_jobject(obj)
            }
            let __a3 : @AndroidUtil.AttributeSet = match __args[3] {
              None => {
                @JniRuntime.abort_null()
                @AndroidUtil.AttributeSet::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) => @AndroidUtil.AttributeSet::from_jobject(obj)
            }
            match __cb(__a0, __a1, __a2, __a3) {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
          }
        }
      } else if __sig ==
        "onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;" &&
        __args.length() >= 3 {
        match on_create_view {
          None => None
          Some(__cb) => {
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
                @AndroidUtil.AttributeSet::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) => @AndroidUtil.AttributeSet::from_jobject(obj)
            }
            match __cb(__a0, __a1, __a2) {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
          }
        }
      } else {
        None
      }
    },
  )
  LayoutInflater_Factory2::from_jobject(__proxy)
}
