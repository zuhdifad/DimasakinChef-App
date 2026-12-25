package com.daimajia.slider.library;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import androidx.viewpager.widget.PagerAdapter;
import com.daimajia.slider.library.SliderTypes.BaseSliderView;
import java.util.ArrayList;
import java.util.Iterator;

public class SliderAdapter extends PagerAdapter implements BaseSliderView.ImageLoadListener {
    private Context mContext;
    private ArrayList<BaseSliderView> mImageContents = new ArrayList<>();

    public int getItemPosition(Object obj) {
        return -2;
    }

    public boolean isViewFromObject(View view, Object obj) {
        return view == obj;
    }

    public void onStart(BaseSliderView baseSliderView) {
    }

    public SliderAdapter(Context context) {
        this.mContext = context;
    }

    public <T extends BaseSliderView> void addSlider(T t) {
        t.setOnImageLoadListener(this);
        this.mImageContents.add(t);
        notifyDataSetChanged();
    }

    public BaseSliderView getSliderView(int i) {
        if (i < 0 || i >= this.mImageContents.size()) {
            return null;
        }
        return this.mImageContents.get(i);
    }

    public <T extends BaseSliderView> void removeSlider(T t) {
        if (this.mImageContents.contains(t)) {
            this.mImageContents.remove(t);
            notifyDataSetChanged();
        }
    }

    public void removeSliderAt(int i) {
        if (this.mImageContents.size() > i) {
            this.mImageContents.remove(i);
            notifyDataSetChanged();
        }
    }

    public void removeAllSliders() {
        this.mImageContents.clear();
        notifyDataSetChanged();
    }

    public int getCount() {
        return this.mImageContents.size();
    }

    public void destroyItem(ViewGroup viewGroup, int i, Object obj) {
        viewGroup.removeView((View) obj);
    }

    public Object instantiateItem(ViewGroup viewGroup, int i) {
        View view = this.mImageContents.get(i).getView();
        viewGroup.addView(view);
        return view;
    }

    public void onEnd(boolean z, BaseSliderView baseSliderView) {
        if (baseSliderView.isErrorDisappear() && !z) {
            Iterator<BaseSliderView> it = this.mImageContents.iterator();
            while (it.hasNext()) {
                if (it.next().equals(baseSliderView)) {
                    removeSlider(baseSliderView);
                    return;
                }
            }
        }
    }
}
