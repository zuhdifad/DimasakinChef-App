package com.daimajia.slider.library.Transformers;

import android.os.Build;
import android.view.View;
import com.daimajia.slider.library.Tricks.ViewPagerEx;
import com.nineoldandroids.view.ViewHelper;

public class FlipPageViewTransformer extends BaseTransformer {
    /* access modifiers changed from: protected */
    public void onTransform(View view, float f) {
        float abs = 1.0f - Math.abs(f);
        if (Build.VERSION.SDK_INT >= 13) {
            view.setCameraDistance(12000.0f);
        }
        setVisibility(view, f);
        setTranslation(view);
        setSize(view, f, abs);
        setRotation(view, f, abs);
    }

    private void setVisibility(View view, float f) {
        double d = (double) f;
        if (d >= 0.5d || d <= -0.5d) {
            view.setVisibility(4);
        } else {
            view.setVisibility(0);
        }
    }

    private void setTranslation(View view) {
        ViewHelper.setTranslationX(view, (float) (((ViewPagerEx) view.getParent()).getScrollX() - view.getLeft()));
    }

    private void setSize(View view, float f, float f2) {
        int i = (f > 0.0f ? 1 : (f == 0.0f ? 0 : -1));
        ViewHelper.setScaleX(view, (i == 0 || f == 1.0f) ? 1.0f : f2);
        if (i == 0 || f == 1.0f) {
            f2 = 1.0f;
        }
        ViewHelper.setScaleY(view, f2);
    }

    private void setRotation(View view, float f, float f2) {
        if (f > 0.0f) {
            ViewHelper.setRotationY(view, (f2 + 1.0f) * -180.0f);
        } else {
            ViewHelper.setRotationY(view, (f2 + 1.0f) * 180.0f);
        }
    }
}
