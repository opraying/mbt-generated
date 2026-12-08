///|
/// EdgeEffectFactory lets you customize the over-scroll edge effect for RecyclerViews.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.EdgeEffectFactory>
/// java: androidx.recyclerview.widget.RecyclerView$EdgeEffectFactory
pub struct RecyclerView_EdgeEffectFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_EdgeEffectFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_EdgeEffectFactory with fn from_jobject(
  obj,
) {
  RecyclerView_EdgeEffectFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_EdgeEffectFactory with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$EdgeEffectFactory")
}

///|
pub impl Eq for RecyclerView_EdgeEffectFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_EdgeEffectFactory with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_EdgeEffectFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_EdgeEffectFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_EdgeEffectFactory with Eq::{equal, not_equal}

///|
pub extend RecyclerView_EdgeEffectFactory with Hash::{hash_combine, hash}

///|
pub extend RecyclerView_EdgeEffectFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for RecyclerView_EdgeEffectFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecyclerView_EdgeEffectFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_EdgeEffectFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecyclerView_EdgeEffectFactory {
  fn as_recycler_view_edge_effect_factory(Self) -> RecyclerView_EdgeEffectFactory
}

///|
pub impl IsRecyclerView_EdgeEffectFactory for RecyclerView_EdgeEffectFactory with fn as_recycler_view_edge_effect_factory(
  self,
) {
  self
}

///|
pub extend RecyclerView_EdgeEffectFactory with IsRecyclerView_EdgeEffectFactory::{
  as_recycler_view_edge_effect_factory,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_EdgeEffectFactory with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_EdgeEffectFactory with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.EdgeEffectFactory#DIRECTION_BOTTOM>
pub const RecyclerView_EdgeEffectFactory_DIRECTION_BOTTOM : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.EdgeEffectFactory#DIRECTION_LEFT>
pub const RecyclerView_EdgeEffectFactory_DIRECTION_LEFT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.EdgeEffectFactory#DIRECTION_RIGHT>
pub const RecyclerView_EdgeEffectFactory_DIRECTION_RIGHT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.EdgeEffectFactory#DIRECTION_TOP>
pub const RecyclerView_EdgeEffectFactory_DIRECTION_TOP : Int32 = 1

///|
let m_recycler_view_edge_effect_factory__create_edge_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$EdgeEffectFactory", b"createEdgeEffect",
  b"(Landroidx/recyclerview/widget/RecyclerView;I)Landroid/widget/EdgeEffect;", false,
)

///|
/// Create a new EdgeEffect for the provided direction.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.EdgeEffectFactory#createEdgeEffect(androidx.recyclerview.widget.RecyclerView,%20int)>
pub fn[T : IsRecyclerView] RecyclerView_EdgeEffectFactory::create_edge_effect(
  self : RecyclerView_EdgeEffectFactory,
  view : T,
  direction : Int32,
) -> @AndroidWidget.EdgeEffect {
  let args = m_recycler_view_edge_effect_factory__create_edge_effect.borrow_args(
    2,
  )
  let held0 = view.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, direction)
  let value = m_recycler_view_edge_effect_factory__create_edge_effect.invoke_obj(
    self.0,
    args,
  )
  m_recycler_view_edge_effect_factory__create_edge_effect.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWidget.EdgeEffect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidWidget.EdgeEffect::from_jobject(obj)
  }
}

///|
let m_recycler_view_edge_effect_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$EdgeEffectFactory", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.EdgeEffectFactory#EdgeEffectFactory()>
pub fn RecyclerView_EdgeEffectFactory::new() -> RecyclerView_EdgeEffectFactory {
  let made = m_recycler_view_edge_effect_factory__new.invoke_new_0()
  match made {
    Some(obj) => RecyclerView_EdgeEffectFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerView_EdgeEffectFactory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_EdgeEffectFactory::cast(
  obj : T,
) -> RecyclerView_EdgeEffectFactory? {
  @JniRuntime.cast(obj.as_jobject())
}
