package com.tostoapps.christmas.countdown.christmascountdown.ads

import android.content.Context
import android.graphics.Color
import android.graphics.drawable.GradientDrawable
import android.util.TypedValue
import android.view.Gravity
import android.view.ViewGroup
import android.widget.Button
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.TextView
import com.google.android.gms.ads.nativead.NativeAd
import com.google.android.gms.ads.nativead.NativeAdView
import io.flutter.plugins.googlemobileads.NativeAdFactory

/**
 * Builds the native ad view entirely in code (no XML layout) to keep this
 * one file self-contained. Height must stay in sync with
 * `NativeAdCard.height` (120dp) on the Dart side — that's the "Ad view
 * too small/wide" failure mode the megaprompt spec calls out; a mismatch
 * here is the most common cause of it.
 *
 * Registered from `MainActivity.configureFlutterEngine` with
 * `factoryId = "christmasListTile"`, matching `nativeAdFactoryId` in
 * `native_ad_manager.dart`.
 */
class ChristmasNativeAdFactory(private val context: Context) : NativeAdFactory {

    override fun createNativeAd(
        nativeAd: NativeAd,
        customOptions: MutableMap<String, Any>?,
    ): NativeAdView {
        val adView = NativeAdView(context)

        val dp = { value: Int ->
            TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, value.toFloat(), context.resources.displayMetrics).toInt()
        }

        val background = GradientDrawable().apply {
            cornerRadius = dp(20).toFloat()
            setColor(Color.parseColor("#1A0A1128"))
        }

        val root = LinearLayout(context).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(dp(12), dp(12), dp(12), dp(12))
            setBackground(background)
            layoutParams = ViewGroup.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT)
        }

        val icon = ImageView(context).apply {
            layoutParams = LinearLayout.LayoutParams(dp(48), dp(48))
            scaleType = ImageView.ScaleType.CENTER_CROP
        }

        val textColumn = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f).apply {
                marginStart = dp(12)
                marginEnd = dp(12)
            }
        }

        val adLabel = TextView(context).apply {
            text = "Ad"
            setTextColor(Color.parseColor("#D4AF37"))
            textSize = 10f
        }

        val headline = TextView(context).apply {
            setTextColor(Color.WHITE)
            textSize = 15f
            maxLines = 1
        }

        val body = TextView(context).apply {
            setTextColor(Color.parseColor("#CCFFFFFF"))
            textSize = 12f
            maxLines = 2
        }

        val cta = Button(context).apply {
            setTextColor(Color.parseColor("#0A1128"))
            setBackground(
                GradientDrawable().apply {
                    cornerRadius = dp(14).toFloat()
                    setColor(Color.parseColor("#D4AF37"))
                },
            )
            setPadding(dp(16), dp(6), dp(16), dp(6))
            textSize = 12f
        }

        textColumn.addView(adLabel)
        textColumn.addView(headline)
        textColumn.addView(body)
        root.addView(icon)
        root.addView(textColumn)
        root.addView(cta)
        adView.addView(root)

        headline.text = nativeAd.headline
        adView.headlineView = headline

        if (nativeAd.body != null) {
            body.text = nativeAd.body
            adView.bodyView = body
        } else {
            body.visibility = android.view.View.GONE
        }

        if (nativeAd.callToAction != null) {
            cta.text = nativeAd.callToAction
            adView.callToActionView = cta
        } else {
            cta.visibility = android.view.View.GONE
        }

        if (nativeAd.icon != null) {
            icon.setImageDrawable(nativeAd.icon?.drawable)
            adView.iconView = icon
        } else {
            icon.visibility = android.view.View.GONE
        }

        adView.setNativeAd(nativeAd)
        return adView
    }
}
