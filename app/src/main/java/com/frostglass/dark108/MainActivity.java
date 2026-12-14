package com.frostglass.dark108;

import android.app.Activity;
import android.graphics.Color;
import android.graphics.Typeface;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.LinearLayout;
import android.widget.TextView;

public class MainActivity extends Activity {
    private final Handler handler = new Handler(Looper.getMainLooper());
    private boolean infoShown = false;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        WebView intro = new WebView(this);
        intro.setBackgroundColor(Color.BLACK);
        intro.setVerticalScrollBarEnabled(false);
        intro.setHorizontalScrollBarEnabled(false);
        intro.setOverScrollMode(View.OVER_SCROLL_NEVER);
        intro.setWebViewClient(new WebViewClient());
        intro.loadUrl("file:///android_asset/intro.html");
        intro.setOnTouchListener((v, e) -> {
            showInfo();
            return true;
        });

        setContentView(intro);
        handler.postDelayed(this::showInfo, 6500);
    }

    private void showInfo() {
        if (infoShown) {
            return;
        }
        infoShown = true;
        handler.removeCallbacksAndMessages(null);

        LinearLayout layout = new LinearLayout(this);
        layout.setOrientation(LinearLayout.VERTICAL);
        layout.setGravity(Gravity.CENTER);
        layout.setBackgroundColor(Color.parseColor("#0B0F17"));
        layout.setPadding(64, 64, 64, 64);

        TextView title = new TextView(this);
        title.setText("Frosted HD Dark 2 IconPack");
        title.setTextSize(20);
        title.setTextColor(Color.WHITE);
        title.setTextSize(24);
        title.setTypeface(null, Typeface.BOLD);
        title.setGravity(Gravity.CENTER);

        TextView credit = new TextView(this);
        credit.setText("from G1itched");
        credit.setTextColor(Color.parseColor("#7DD3FC"));
        credit.setTextSize(14);
        credit.setGravity(Gravity.CENTER);

        TextView body = new TextView(this);
        body.setText("\nHow to apply in Lawnchair:\n\n"
                + "1. Long-press your Lawnchair home screen\n"
                + "2. Tap Home settings -> General -> Icon pack\n"
                + "3. Select Frosted HD Dark 2 IconPack\n\n"
                + "120 custom icons plus automatic frosted-glass masking for the remaining apps.\n\n"
                + "For a custom icon: long-press an app -> Edit -> tap its icon -> choose Frosted HD Dark 2 IconPack.");
        body.setTextColor(Color.parseColor("#CBD5E1"));
        body.setTextSize(15);
        body.setLineSpacing(8f, 1.15f);
        body.setGravity(Gravity.CENTER);

        layout.addView(title);
        layout.addView(credit);
        layout.addView(body);

        layout.setAlpha(0f);
        setContentView(layout);
        layout.animate().alpha(1f).setDuration(450).start();
    }

    @Override
    protected void onDestroy() {
        handler.removeCallbacksAndMessages(null);
        super.onDestroy();
    }
}
