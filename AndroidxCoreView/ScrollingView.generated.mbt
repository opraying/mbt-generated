/// An interface that can be implemented by Views to provide scroll related APIs.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ScrollingView>
/// java: androidx.core.view.ScrollingView
pub struct ScrollingView(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ScrollingView with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ScrollingView with from_jobject(obj) {
  ScrollingView(obj)
}

pub impl @JniRuntime.JavaObject for ScrollingView with static_class_name() {
  Some(b"androidx/core/view/ScrollingView")
}

pub impl Eq for ScrollingView with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ScrollingView with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ScrollingView with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ScrollingView with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ScrollingView with Eq::{equal, not_equal}

pub extend ScrollingView with Hash::{hash_combine, hash}

pub extend ScrollingView with Show::{output, to_string}

pub impl @debug.Debug for ScrollingView with to_repr(self) {
  @debug.Repr::opaque_("ScrollingView", @debug.Repr::literal(self.0.to_string()))
}

pub extend ScrollingView with @debug.Debug::{to_repr}

pub(open) trait IsScrollingView {
  as_scrolling_view(Self) -> ScrollingView
}

pub impl IsScrollingView for ScrollingView with as_scrolling_view(self) {
  self
}

pub extend ScrollingView with IsScrollingView::{as_scrolling_view}

pub impl @JavaLang.IsObject for ScrollingView with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ScrollingView with @JavaLang.IsObject::{as_object}

let m_scrolling_view__compute_horizontal_scroll_extent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/ScrollingView", b"computeHorizontalScrollExtent", b"()I", false)
/// Compute the horizontal extent of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ScrollingView#computeHorizontalScrollExtent()>
pub fn ScrollingView::compute_horizontal_scroll_extent(self : ScrollingView) -> Int {
  let value = m_scrolling_view__compute_horizontal_scroll_extent.invoke_i32_0(self.0)
  value
}

let m_scrolling_view__compute_horizontal_scroll_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/ScrollingView", b"computeHorizontalScrollOffset", b"()I", false)
/// Compute the horizontal offset of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ScrollingView#computeHorizontalScrollOffset()>
pub fn ScrollingView::compute_horizontal_scroll_offset(self : ScrollingView) -> Int {
  let value = m_scrolling_view__compute_horizontal_scroll_offset.invoke_i32_0(self.0)
  value
}

let m_scrolling_view__compute_horizontal_scroll_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/ScrollingView", b"computeHorizontalScrollRange", b"()I", false)
/// Compute the horizontal range that the horizontal scrollbar represents.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ScrollingView#computeHorizontalScrollRange()>
pub fn ScrollingView::compute_horizontal_scroll_range(self : ScrollingView) -> Int {
  let value = m_scrolling_view__compute_horizontal_scroll_range.invoke_i32_0(self.0)
  value
}

let m_scrolling_view__compute_vertical_scroll_extent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/ScrollingView", b"computeVerticalScrollExtent", b"()I", false)
/// Compute the vertical extent of the vertical scrollbar's thumb within the vertical range.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ScrollingView#computeVerticalScrollExtent()>
pub fn ScrollingView::compute_vertical_scroll_extent(self : ScrollingView) -> Int {
  let value = m_scrolling_view__compute_vertical_scroll_extent.invoke_i32_0(self.0)
  value
}

let m_scrolling_view__compute_vertical_scroll_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/ScrollingView", b"computeVerticalScrollOffset", b"()I", false)
/// Compute the vertical offset of the vertical scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ScrollingView#computeVerticalScrollOffset()>
pub fn ScrollingView::compute_vertical_scroll_offset(self : ScrollingView) -> Int {
  let value = m_scrolling_view__compute_vertical_scroll_offset.invoke_i32_0(self.0)
  value
}

let m_scrolling_view__compute_vertical_scroll_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/ScrollingView", b"computeVerticalScrollRange", b"()I", false)
/// Compute the vertical range that the vertical scrollbar represents.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ScrollingView#computeVerticalScrollRange()>
pub fn ScrollingView::compute_vertical_scroll_range(self : ScrollingView) -> Int {
  let value = m_scrolling_view__compute_vertical_scroll_range.invoke_i32_0(self.0)
  value
}

pub fn[T : @JniRuntime.JavaObject] ScrollingView::cast(obj : T) -> ScrollingView? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.ScrollingView`.
pub fn ScrollingView::implement(compute_horizontal_scroll_range? : () -> Int raise?, compute_horizontal_scroll_offset? : () -> Int raise?, compute_horizontal_scroll_extent? : () -> Int raise?, compute_vertical_scroll_range? : () -> Int raise?, compute_vertical_scroll_offset? : () -> Int raise?, compute_vertical_scroll_extent? : () -> Int raise?) -> ScrollingView raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"androidx/core/view/ScrollingView"], (__sig, _args) => {
    if __sig == "computeHorizontalScrollRange()I" {
      match compute_horizontal_scroll_range {
        None => Some(@JniRuntime.box_int(0))
        Some(__cb) => {
          Some(@JniRuntime.box_int(__cb()))
        }
      }
    } else if __sig == "computeHorizontalScrollOffset()I" {
      match compute_horizontal_scroll_offset {
        None => Some(@JniRuntime.box_int(0))
        Some(__cb) => {
          Some(@JniRuntime.box_int(__cb()))
        }
      }
    } else if __sig == "computeHorizontalScrollExtent()I" {
      match compute_horizontal_scroll_extent {
        None => Some(@JniRuntime.box_int(0))
        Some(__cb) => {
          Some(@JniRuntime.box_int(__cb()))
        }
      }
    } else if __sig == "computeVerticalScrollRange()I" {
      match compute_vertical_scroll_range {
        None => Some(@JniRuntime.box_int(0))
        Some(__cb) => {
          Some(@JniRuntime.box_int(__cb()))
        }
      }
    } else if __sig == "computeVerticalScrollOffset()I" {
      match compute_vertical_scroll_offset {
        None => Some(@JniRuntime.box_int(0))
        Some(__cb) => {
          Some(@JniRuntime.box_int(__cb()))
        }
      }
    } else if __sig == "computeVerticalScrollExtent()I" {
      match compute_vertical_scroll_extent {
        None => Some(@JniRuntime.box_int(0))
        Some(__cb) => {
          Some(@JniRuntime.box_int(__cb()))
        }
      }
    } else {
      None
    }
  })
  ScrollingView::from_jobject(__proxy)
}

