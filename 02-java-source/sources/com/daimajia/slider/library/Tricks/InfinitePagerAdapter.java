package com.daimajia.slider.library.Tricks;

import android.os.Parcelable;
import android.view.View;
import android.view.ViewGroup;
import androidx.viewpager.widget.PagerAdapter;
import com.daimajia.slider.library.SliderAdapter;

public class InfinitePagerAdapter extends PagerAdapter {
    private static final boolean DEBUG = false;
    private static final String TAG = "InfinitePagerAdapter";
    private SliderAdapter adapter;

    private void debug(String str) {
    }

    public int getCount() {
        return Integer.MAX_VALUE;
    }

    public InfinitePagerAdapter(SliderAdapter sliderAdapter) {
        this.adapter = sliderAdapter;
    }

    public SliderAdapter getRealAdapter() {
        return this.adapter;
    }

    public int getRealCount() {
        return this.adapter.getCount();
    }

    public Object instantiateItem(ViewGroup viewGroup, int i) {
        if (getRealCount() == 0) {
            return null;
        }
        int realCount = i % getRealCount();
        debug("instantiateItem: real position: " + i);
        debug("instantiateItem: virtual position: " + realCount);
        return this.adapter.instantiateItem(viewGroup, realCount);
    }

    public void destroyItem(ViewGroup viewGroup, int i, Object obj) {
        if (getRealCount() != 0) {
            int realCount = i % getRealCount();
            debug("destroyItem: real position: " + i);
            debug("destroyItem: virtual position: " + realCount);
            this.adapter.destroyItem(viewGroup, realCount, obj);
        }
    }

    public void finishUpdate(ViewGroup viewGroup) {
        this.adapter.finishUpdate(viewGroup);
    }

    public boolean isViewFromObject(View view, Object obj) {
        return this.adapter.isViewFromObject(view, obj);
    }

    public void restoreState(Parcelable parcelable, ClassLoader classLoader) {
        this.adapter.restoreState(parcelable, classLoader);
    }

    public Parcelable saveState() {
        return this.adapter.saveState();
    }

    public void startUpdate(ViewGroup viewGroup) {
        this.adapter.startUpdate(viewGroup);
    }
}
