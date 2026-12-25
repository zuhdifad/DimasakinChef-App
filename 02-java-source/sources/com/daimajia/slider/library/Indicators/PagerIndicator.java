package com.daimajia.slider.library.Indicators;

import android.content.Context;
import android.content.res.TypedArray;
import android.database.DataSetObserver;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.LayerDrawable;
import android.util.AttributeSet;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.viewpager.widget.PagerAdapter;
import com.daimajia.slider.library.R;
import com.daimajia.slider.library.SliderAdapter;
import com.daimajia.slider.library.Tricks.InfinitePagerAdapter;
import com.daimajia.slider.library.Tricks.ViewPagerEx;
import java.util.ArrayList;
import java.util.Iterator;

public class PagerIndicator extends LinearLayout implements ViewPagerEx.OnPageChangeListener {
    private DataSetObserver dataChangeObserver;
    /* access modifiers changed from: private */
    public Context mContext;
    private int mDefaultSelectedColor;
    private float mDefaultSelectedHeight;
    private float mDefaultSelectedWidth;
    private int mDefaultUnSelectedColor;
    private float mDefaultUnSelectedHeight;
    private float mDefaultUnSelectedWidth;
    private Shape mIndicatorShape;
    /* access modifiers changed from: private */
    public ArrayList<ImageView> mIndicators;
    /* access modifiers changed from: private */
    public int mItemCount;
    private float mPadding_bottom;
    private float mPadding_left;
    private float mPadding_right;
    private float mPadding_top;
    /* access modifiers changed from: private */
    public ViewPagerEx mPager;
    private ImageView mPreviousSelectedIndicator;
    private int mPreviousSelectedPosition;
    private Drawable mSelectedDrawable;
    private GradientDrawable mSelectedGradientDrawable;
    private LayerDrawable mSelectedLayerDrawable;
    private float mSelectedPadding_Bottom;
    private float mSelectedPadding_Left;
    private float mSelectedPadding_Right;
    private float mSelectedPadding_Top;
    private GradientDrawable mUnSelectedGradientDrawable;
    private LayerDrawable mUnSelectedLayerDrawable;
    /* access modifiers changed from: private */
    public float mUnSelectedPadding_Bottom;
    /* access modifiers changed from: private */
    public float mUnSelectedPadding_Left;
    /* access modifiers changed from: private */
    public float mUnSelectedPadding_Right;
    /* access modifiers changed from: private */
    public float mUnSelectedPadding_Top;
    /* access modifiers changed from: private */
    public Drawable mUnselectedDrawable;
    private int mUserSetSelectedIndicatorResId;
    private int mUserSetUnSelectedIndicatorResId;
    private IndicatorVisibility mVisibility;

    public enum IndicatorVisibility {
        Visible,
        Invisible
    }

    public enum Shape {
        Oval,
        Rectangle
    }

    public enum Unit {
        DP,
        Px
    }

    public void onPageScrollStateChanged(int i) {
    }

    public void onPageScrolled(int i, float f, int i2) {
    }

    public PagerIndicator(Context context) {
        this(context, (AttributeSet) null);
    }

    public PagerIndicator(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mItemCount = 0;
        this.mIndicatorShape = Shape.Oval;
        this.mVisibility = IndicatorVisibility.Visible;
        this.mIndicators = new ArrayList<>();
        this.dataChangeObserver = new DataSetObserver() {
            public void onChanged() {
                int i;
                PagerAdapter adapter = PagerIndicator.this.mPager.getAdapter();
                if (adapter instanceof InfinitePagerAdapter) {
                    i = ((InfinitePagerAdapter) adapter).getRealCount();
                } else {
                    i = adapter.getCount();
                }
                if (i > PagerIndicator.this.mItemCount) {
                    for (int i2 = 0; i2 < i - PagerIndicator.this.mItemCount; i2++) {
                        ImageView imageView = new ImageView(PagerIndicator.this.mContext);
                        imageView.setImageDrawable(PagerIndicator.this.mUnselectedDrawable);
                        imageView.setPadding((int) PagerIndicator.this.mUnSelectedPadding_Left, (int) PagerIndicator.this.mUnSelectedPadding_Top, (int) PagerIndicator.this.mUnSelectedPadding_Right, (int) PagerIndicator.this.mUnSelectedPadding_Bottom);
                        PagerIndicator.this.addView(imageView);
                        PagerIndicator.this.mIndicators.add(imageView);
                    }
                } else if (i < PagerIndicator.this.mItemCount) {
                    for (int i3 = 0; i3 < PagerIndicator.this.mItemCount - i; i3++) {
                        PagerIndicator pagerIndicator = PagerIndicator.this;
                        pagerIndicator.removeView((View) pagerIndicator.mIndicators.get(0));
                        PagerIndicator.this.mIndicators.remove(0);
                    }
                }
                int unused = PagerIndicator.this.mItemCount = i;
                PagerIndicator.this.mPager.setCurrentItem((PagerIndicator.this.mItemCount * 20) + PagerIndicator.this.mPager.getCurrentItem());
            }

            public void onInvalidated() {
                super.onInvalidated();
                PagerIndicator.this.redraw();
            }
        };
        this.mContext = context;
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.PagerIndicator, 0, 0);
        int i = obtainStyledAttributes.getInt(R.styleable.PagerIndicator_visibility, IndicatorVisibility.Visible.ordinal());
        IndicatorVisibility[] values = IndicatorVisibility.values();
        int length = values.length;
        int i2 = 0;
        while (true) {
            if (i2 >= length) {
                break;
            }
            IndicatorVisibility indicatorVisibility = values[i2];
            if (indicatorVisibility.ordinal() == i) {
                this.mVisibility = indicatorVisibility;
                break;
            }
            i2++;
        }
        int i3 = obtainStyledAttributes.getInt(R.styleable.PagerIndicator_shape, Shape.Oval.ordinal());
        Shape[] values2 = Shape.values();
        int length2 = values2.length;
        int i4 = 0;
        while (true) {
            if (i4 >= length2) {
                break;
            }
            Shape shape = values2[i4];
            if (shape.ordinal() == i3) {
                this.mIndicatorShape = shape;
                break;
            }
            i4++;
        }
        this.mUserSetSelectedIndicatorResId = obtainStyledAttributes.getResourceId(R.styleable.PagerIndicator_selected_drawable, 0);
        this.mUserSetUnSelectedIndicatorResId = obtainStyledAttributes.getResourceId(R.styleable.PagerIndicator_unselected_drawable, 0);
        this.mDefaultSelectedColor = obtainStyledAttributes.getColor(R.styleable.PagerIndicator_selected_color, Color.rgb(255, 255, 255));
        this.mDefaultUnSelectedColor = obtainStyledAttributes.getColor(R.styleable.PagerIndicator_unselected_color, Color.argb(33, 255, 255, 255));
        this.mDefaultSelectedWidth = obtainStyledAttributes.getDimension(R.styleable.PagerIndicator_selected_width, (float) ((int) pxFromDp(6.0f)));
        this.mDefaultSelectedHeight = (float) obtainStyledAttributes.getDimensionPixelSize(R.styleable.PagerIndicator_selected_height, (int) pxFromDp(6.0f));
        this.mDefaultUnSelectedWidth = (float) obtainStyledAttributes.getDimensionPixelSize(R.styleable.PagerIndicator_unselected_width, (int) pxFromDp(6.0f));
        this.mDefaultUnSelectedHeight = (float) obtainStyledAttributes.getDimensionPixelSize(R.styleable.PagerIndicator_unselected_height, (int) pxFromDp(6.0f));
        this.mSelectedGradientDrawable = new GradientDrawable();
        this.mUnSelectedGradientDrawable = new GradientDrawable();
        this.mPadding_left = (float) obtainStyledAttributes.getDimensionPixelSize(R.styleable.PagerIndicator_padding_left, (int) pxFromDp(3.0f));
        this.mPadding_right = (float) obtainStyledAttributes.getDimensionPixelSize(R.styleable.PagerIndicator_padding_right, (int) pxFromDp(3.0f));
        this.mPadding_top = (float) obtainStyledAttributes.getDimensionPixelSize(R.styleable.PagerIndicator_padding_top, (int) pxFromDp(0.0f));
        this.mPadding_bottom = (float) obtainStyledAttributes.getDimensionPixelSize(R.styleable.PagerIndicator_padding_bottom, (int) pxFromDp(0.0f));
        this.mSelectedPadding_Left = (float) obtainStyledAttributes.getDimensionPixelSize(R.styleable.PagerIndicator_selected_padding_left, (int) this.mPadding_left);
        this.mSelectedPadding_Right = (float) obtainStyledAttributes.getDimensionPixelSize(R.styleable.PagerIndicator_selected_padding_right, (int) this.mPadding_right);
        this.mSelectedPadding_Top = (float) obtainStyledAttributes.getDimensionPixelSize(R.styleable.PagerIndicator_selected_padding_top, (int) this.mPadding_top);
        this.mSelectedPadding_Bottom = (float) obtainStyledAttributes.getDimensionPixelSize(R.styleable.PagerIndicator_selected_padding_bottom, (int) this.mPadding_bottom);
        this.mUnSelectedPadding_Left = (float) obtainStyledAttributes.getDimensionPixelSize(R.styleable.PagerIndicator_unselected_padding_left, (int) this.mPadding_left);
        this.mUnSelectedPadding_Right = (float) obtainStyledAttributes.getDimensionPixelSize(R.styleable.PagerIndicator_unselected_padding_right, (int) this.mPadding_right);
        this.mUnSelectedPadding_Top = (float) obtainStyledAttributes.getDimensionPixelSize(R.styleable.PagerIndicator_unselected_padding_top, (int) this.mPadding_top);
        this.mUnSelectedPadding_Bottom = (float) obtainStyledAttributes.getDimensionPixelSize(R.styleable.PagerIndicator_unselected_padding_bottom, (int) this.mPadding_bottom);
        this.mSelectedLayerDrawable = new LayerDrawable(new Drawable[]{this.mSelectedGradientDrawable});
        this.mUnSelectedLayerDrawable = new LayerDrawable(new Drawable[]{this.mUnSelectedGradientDrawable});
        setIndicatorStyleResource(this.mUserSetSelectedIndicatorResId, this.mUserSetUnSelectedIndicatorResId);
        setDefaultIndicatorShape(this.mIndicatorShape);
        setDefaultSelectedIndicatorSize(this.mDefaultSelectedWidth, this.mDefaultSelectedHeight, Unit.Px);
        setDefaultUnselectedIndicatorSize(this.mDefaultUnSelectedWidth, this.mDefaultUnSelectedHeight, Unit.Px);
        setDefaultIndicatorColor(this.mDefaultSelectedColor, this.mDefaultUnSelectedColor);
        setIndicatorVisibility(this.mVisibility);
        obtainStyledAttributes.recycle();
    }

    public void setDefaultIndicatorShape(Shape shape) {
        if (this.mUserSetSelectedIndicatorResId == 0) {
            if (shape == Shape.Oval) {
                this.mSelectedGradientDrawable.setShape(1);
            } else {
                this.mSelectedGradientDrawable.setShape(0);
            }
        }
        if (this.mUserSetUnSelectedIndicatorResId == 0) {
            if (shape == Shape.Oval) {
                this.mUnSelectedGradientDrawable.setShape(1);
            } else {
                this.mUnSelectedGradientDrawable.setShape(0);
            }
        }
        resetDrawable();
    }

    public void setIndicatorStyleResource(int i, int i2) {
        this.mUserSetSelectedIndicatorResId = i;
        this.mUserSetUnSelectedIndicatorResId = i2;
        if (i == 0) {
            this.mSelectedDrawable = this.mSelectedLayerDrawable;
        } else {
            this.mSelectedDrawable = this.mContext.getResources().getDrawable(this.mUserSetSelectedIndicatorResId);
        }
        if (i2 == 0) {
            this.mUnselectedDrawable = this.mUnSelectedLayerDrawable;
        } else {
            this.mUnselectedDrawable = this.mContext.getResources().getDrawable(this.mUserSetUnSelectedIndicatorResId);
        }
        resetDrawable();
    }

    public void setDefaultIndicatorColor(int i, int i2) {
        if (this.mUserSetSelectedIndicatorResId == 0) {
            this.mSelectedGradientDrawable.setColor(i);
        }
        if (this.mUserSetUnSelectedIndicatorResId == 0) {
            this.mUnSelectedGradientDrawable.setColor(i2);
        }
        resetDrawable();
    }

    public void setDefaultSelectedIndicatorSize(float f, float f2, Unit unit) {
        if (this.mUserSetSelectedIndicatorResId == 0) {
            if (unit == Unit.DP) {
                f = pxFromDp(f);
                f2 = pxFromDp(f2);
            }
            this.mSelectedGradientDrawable.setSize((int) f, (int) f2);
            resetDrawable();
        }
    }

    public void setDefaultUnselectedIndicatorSize(float f, float f2, Unit unit) {
        if (this.mUserSetUnSelectedIndicatorResId == 0) {
            if (unit == Unit.DP) {
                f = pxFromDp(f);
                f2 = pxFromDp(f2);
            }
            this.mUnSelectedGradientDrawable.setSize((int) f, (int) f2);
            resetDrawable();
        }
    }

    public void setDefaultIndicatorSize(float f, float f2, Unit unit) {
        setDefaultSelectedIndicatorSize(f, f2, unit);
        setDefaultUnselectedIndicatorSize(f, f2, unit);
    }

    private float dpFromPx(float f) {
        return f / getContext().getResources().getDisplayMetrics().density;
    }

    private float pxFromDp(float f) {
        return f * getContext().getResources().getDisplayMetrics().density;
    }

    public void setIndicatorVisibility(IndicatorVisibility indicatorVisibility) {
        if (indicatorVisibility == IndicatorVisibility.Visible) {
            setVisibility(0);
        } else {
            setVisibility(4);
        }
        resetDrawable();
    }

    public void destroySelf() {
        ViewPagerEx viewPagerEx = this.mPager;
        if (viewPagerEx != null && viewPagerEx.getAdapter() != null) {
            SliderAdapter realAdapter = ((InfinitePagerAdapter) this.mPager.getAdapter()).getRealAdapter();
            if (realAdapter != null) {
                realAdapter.unregisterDataSetObserver(this.dataChangeObserver);
            }
            removeAllViews();
        }
    }

    public void setViewPager(ViewPagerEx viewPagerEx) {
        if (viewPagerEx.getAdapter() != null) {
            this.mPager = viewPagerEx;
            viewPagerEx.addOnPageChangeListener(this);
            ((InfinitePagerAdapter) this.mPager.getAdapter()).getRealAdapter().registerDataSetObserver(this.dataChangeObserver);
            return;
        }
        throw new IllegalStateException("Viewpager does not have adapter instance");
    }

    private void resetDrawable() {
        Iterator<ImageView> it = this.mIndicators.iterator();
        while (it.hasNext()) {
            View next = it.next();
            ImageView imageView = this.mPreviousSelectedIndicator;
            if (imageView == null || !imageView.equals(next)) {
                ((ImageView) next).setImageDrawable(this.mUnselectedDrawable);
            } else {
                ((ImageView) next).setImageDrawable(this.mSelectedDrawable);
            }
        }
    }

    public void redraw() {
        this.mItemCount = getShouldDrawCount();
        this.mPreviousSelectedIndicator = null;
        Iterator<ImageView> it = this.mIndicators.iterator();
        while (it.hasNext()) {
            removeView(it.next());
        }
        for (int i = 0; i < this.mItemCount; i++) {
            ImageView imageView = new ImageView(this.mContext);
            imageView.setImageDrawable(this.mUnselectedDrawable);
            imageView.setPadding((int) this.mUnSelectedPadding_Left, (int) this.mUnSelectedPadding_Top, (int) this.mUnSelectedPadding_Right, (int) this.mUnSelectedPadding_Bottom);
            addView(imageView);
            this.mIndicators.add(imageView);
        }
        setItemAsSelected(this.mPreviousSelectedPosition);
    }

    private int getShouldDrawCount() {
        if (this.mPager.getAdapter() instanceof InfinitePagerAdapter) {
            return ((InfinitePagerAdapter) this.mPager.getAdapter()).getRealCount();
        }
        return this.mPager.getAdapter().getCount();
    }

    private void setItemAsSelected(int i) {
        ImageView imageView = this.mPreviousSelectedIndicator;
        if (imageView != null) {
            imageView.setImageDrawable(this.mUnselectedDrawable);
            this.mPreviousSelectedIndicator.setPadding((int) this.mUnSelectedPadding_Left, (int) this.mUnSelectedPadding_Top, (int) this.mUnSelectedPadding_Right, (int) this.mUnSelectedPadding_Bottom);
        }
        ImageView imageView2 = (ImageView) getChildAt(i + 1);
        if (imageView2 != null) {
            imageView2.setImageDrawable(this.mSelectedDrawable);
            imageView2.setPadding((int) this.mSelectedPadding_Left, (int) this.mSelectedPadding_Top, (int) this.mSelectedPadding_Right, (int) this.mSelectedPadding_Bottom);
            this.mPreviousSelectedIndicator = imageView2;
        }
        this.mPreviousSelectedPosition = i;
    }

    public IndicatorVisibility getIndicatorVisibility() {
        return this.mVisibility;
    }

    public void onPageSelected(int i) {
        if (this.mItemCount != 0) {
            setItemAsSelected(i - 1);
        }
    }

    public int getSelectedIndicatorResId() {
        return this.mUserSetSelectedIndicatorResId;
    }

    public int getUnSelectedIndicatorResId() {
        return this.mUserSetUnSelectedIndicatorResId;
    }
}
