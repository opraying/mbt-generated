///|
/// Adds space between pages via the `ViewPager2.PageTransformer` API.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/widget/MarginPageTransformer>
/// java: androidx.viewpager2.widget.MarginPageTransformer
pub struct MarginPageTransformer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MarginPageTransformer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MarginPageTransformer with fn from_jobject(
  obj,
) {
  MarginPageTransformer(obj)
}

///|
pub impl @JniRuntime.JavaObject for MarginPageTransformer with fn static_class_name() {
  Some(b"androidx/viewpager2/widget/MarginPageTransformer")
}

///|
pub impl Eq for MarginPageTransformer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MarginPageTransformer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MarginPageTransformer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MarginPageTransformer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MarginPageTransformer with Eq::{equal, not_equal}

///|
pub extend MarginPageTransformer with Hash::{hash_combine, hash}

///|
pub extend MarginPageTransformer with Show::{output, to_string}

///|
pub impl @debug.Debug for MarginPageTransformer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MarginPageTransformer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MarginPageTransformer with @debug.Debug::{to_repr}

///|
pub(open) trait IsMarginPageTransformer {
  fn as_margin_page_transformer(Self) -> MarginPageTransformer
}

///|
pub impl IsMarginPageTransformer for MarginPageTransformer with fn as_margin_page_transformer(
  self,
) {
  self
}

///|
pub extend MarginPageTransformer with IsMarginPageTransformer::{
  as_margin_page_transformer,
}

///|
pub impl IsViewPager2_PageTransformer for MarginPageTransformer with fn as_view_pager2_page_transformer(
  self,
) {
  ViewPager2_PageTransformer::from_jobject(self.0)
}

///|
pub extend MarginPageTransformer with IsViewPager2_PageTransformer::{
  as_view_pager2_page_transformer,
}

///|
pub impl @JavaLang.IsObject for MarginPageTransformer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MarginPageTransformer with @JavaLang.IsObject::{as_object}

///|
let m_margin_page_transformer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/widget/MarginPageTransformer", b"<init>", b"(I)V", false,
)

///|
/// Creates a `MarginPageTransformer`.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/widget/MarginPageTransformer#MarginPageTransformer(int)>
pub fn MarginPageTransformer::new(margin_px : Int32) -> MarginPageTransformer {
  let made = m_margin_page_transformer__new.invoke_new_i32(margin_px)
  match made {
    Some(obj) => MarginPageTransformer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MarginPageTransformer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_margin_page_transformer__transform_page : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/widget/MarginPageTransformer", b"transformPage", b"(Landroid/view/View;F)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/widget/MarginPageTransformer#transformPage(android.view.View,%20float)>
pub fn[T : @AndroidView.IsView] MarginPageTransformer::transform_page(
  self : MarginPageTransformer,
  page : T,
  position : Float,
) -> Unit {
  let args = m_margin_page_transformer__transform_page.borrow_args(2)
  let held0 = page.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, position)
  m_margin_page_transformer__transform_page.invoke_void(self.0, args)
  m_margin_page_transformer__transform_page.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] MarginPageTransformer::cast(
  obj : T,
) -> MarginPageTransformer? {
  @JniRuntime.cast(obj.as_jobject())
}
