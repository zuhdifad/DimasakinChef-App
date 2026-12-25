package com.daimajia.slider.library.Animations;

import android.view.View;
import com.daimajia.slider.library.R;
import com.nineoldandroids.animation.ObjectAnimator;
import com.nineoldandroids.view.ViewHelper;

public class DescriptionAnimation implements BaseAnimationInterface {
    public void onCurrentItemDisappear(View view) {
    }

    public void onPrepareCurrentItemLeaveScreen(View view) {
        if (view.findViewById(R.id.description_layout) != null) {
            view.findViewById(R.id.description_layout).setVisibility(4);
        }
    }

    public void onPrepareNextItemShowInScreen(View view) {
        if (view.findViewById(R.id.description_layout) != null) {
            view.findViewById(R.id.description_layout).setVisibility(4);
        }
    }

    public void onNextItemAppear(View view) {
        View findViewById = view.findViewById(R.id.description_layout);
        if (findViewById != null) {
            float y = ViewHelper.getY(findViewById);
            view.findViewById(R.id.description_layout).setVisibility(0);
            ObjectAnimator.ofFloat((Object) findViewById, "y", ((float) findViewById.getHeight()) + y, y).setDuration(500).start();
        }
    }
}
