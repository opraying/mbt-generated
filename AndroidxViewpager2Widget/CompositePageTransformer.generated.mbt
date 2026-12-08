///|
/// Allows for combining multiple `PageTransformer` objects.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/widget/CompositePageTransformer>
/// java: androidx.viewpager2.widget.CompositePageTransformer
pub struct CompositePageTransformer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CompositePageTransformer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CompositePageTransformer with fn from_jobject(
  obj,
) {
  CompositePageTransformer(obj)
}

///|
pub impl @JniRuntime.JavaObject for CompositePageTransformer with fn static_class_name() {
  Some(b"androidx/viewpager2/widget/CompositePageTransformer")
}

///|
pub impl Eq for CompositePageTransformer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CompositePageTransformer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CompositePageTransformer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CompositePageTransformer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CompositePageTransformer with Eq::{equal, not_equal}

///|
pub extend CompositePageTransformer with Hash::{hash_combine, hash}

///|
pub extend CompositePageTransformer with Show::{output, to_string}

///|
pub impl @debug.Debug for CompositePageTransformer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CompositePageTransformer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CompositePageTransformer with @debug.Debug::{to_repr}

///|
pub(open) trait IsCompositePageTransformer {
  fn as_composite_page_transformer(Self) -> CompositePageTransformer
}

///|
pub impl IsCompositePageTransformer for CompositePageTransformer with fn as_composite_page_transformer(
  self,
) {
  self
}

///|
pub extend CompositePageTransformer with IsCompositePageTransformer::{
  as_composite_page_transformer,
}

///|
pub impl IsViewPager2_PageTransformer for CompositePageTransformer with fn as_view_pager2_page_transformer(
  self,
) {
  ViewPager2_PageTransformer::from_jobject(self.0)
}

///|
pub extend CompositePageTransformer with IsViewPager2_PageTransformer::{
  as_view_pager2_page_transformer,
}

///|
pub impl @JavaLang.IsObject for CompositePageTransformer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CompositePageTransformer with @JavaLang.IsObject::{as_object}

///|
let m_composite_page_transformer__add_transformer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/widget/CompositePageTransformer", b"addTransformer", b"(Landroidx/viewpager2/widget/ViewPager2$PageTransformer;)V",
  false,
)

///|
/// Adds a page transformer to the list.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/widget/CompositePageTransformer#addTransformer(androidx.viewpager2.widget.ViewPager2.PageTransformer)>
pub fn[T : IsViewPager2_PageTransformer] CompositePageTransformer::add_transformer(
  self : CompositePageTransformer,
  transformer : T,
) -> Unit {
  m_composite_page_transformer__add_transformer.invoke_void_obj(
    self.0,
    transformer.as_view_pager2_page_transformer().as_jobject(),
  )
}

///|
let m_composite_page_transformer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/widget/CompositePageTransformer", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/widget/CompositePageTransformer#CompositePageTransformer()>
pub fn CompositePageTransformer::new() -> CompositePageTransformer {
  let made = m_composite_page_transformer__new.invoke_new_0()
  match made {
    Some(obj) => CompositePageTransformer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CompositePageTransformer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_composite_page_transformer__remove_transformer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/widget/CompositePageTransformer", b"removeTransformer", b"(Landroidx/viewpager2/widget/ViewPager2$PageTransformer;)V",
  false,
)

///|
/// Removes a page transformer from the list.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/widget/CompositePageTransformer#removeTransformer(androidx.viewpager2.widget.ViewPager2.PageTransformer)>
pub fn[T : IsViewPager2_PageTransformer] CompositePageTransformer::remove_transformer(
  self : CompositePageTransformer,
  transformer : T,
) -> Unit {
  m_composite_page_transformer__remove_transformer.invoke_void_obj(
    self.0,
    transformer.as_view_pager2_page_transformer().as_jobject(),
  )
}

///|
let m_composite_page_transformer__transform_page : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/widget/CompositePageTransformer", b"transformPage", b"(Landroid/view/View;F)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/widget/CompositePageTransformer#transformPage(android.view.View,%20float)>
pub fn[T : @AndroidView.IsView] CompositePageTransformer::transform_page(
  self : CompositePageTransformer,
  page : T,
  position : Float,
) -> Unit {
  let args = m_composite_page_transformer__transform_page.borrow_args(2)
  let held0 = page.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, position)
  m_composite_page_transformer__transform_page.invoke_void(self.0, args)
  m_composite_page_transformer__transform_page.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] CompositePageTransformer::cast(
  obj : T,
) -> CompositePageTransformer? {
  @JniRuntime.cast(obj.as_jobject())
}
