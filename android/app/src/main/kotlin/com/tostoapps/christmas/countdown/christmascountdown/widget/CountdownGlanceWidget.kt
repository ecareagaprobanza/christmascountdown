package com.tostoapps.christmas.countdown.christmascountdown.widget

import android.content.Context
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.LinearGradient
import android.graphics.Paint
import android.graphics.Path
import android.graphics.RadialGradient
import android.graphics.Shader
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.DpSize
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.glance.GlanceId
import androidx.glance.GlanceModifier
import androidx.glance.GlanceTheme
import androidx.glance.ImageProvider
import androidx.glance.LocalContext
import androidx.glance.LocalSize
import androidx.glance.action.actionStartActivity
import androidx.glance.action.clickable
import androidx.glance.appwidget.GlanceAppWidget
import androidx.glance.appwidget.SizeMode
import androidx.glance.appwidget.cornerRadius
import androidx.glance.appwidget.provideContent
import androidx.glance.background
import androidx.glance.currentState
import androidx.glance.layout.Alignment
import androidx.glance.layout.Box
import androidx.glance.layout.Column
import androidx.glance.layout.ContentScale
import androidx.glance.layout.fillMaxSize
import androidx.glance.layout.fillMaxWidth
import androidx.glance.layout.padding
import androidx.glance.Image
import androidx.glance.state.GlanceStateDefinition
import androidx.glance.text.FontFamily
import androidx.glance.text.FontWeight
import androidx.glance.text.Text
import androidx.glance.text.TextAlign
import androidx.glance.text.TextStyle
import androidx.glance.unit.ColorProvider
import es.antonborri.home_widget.HomeWidgetGlanceState
import es.antonborri.home_widget.HomeWidgetGlanceStateDefinition
import java.util.Calendar
import java.util.concurrent.TimeUnit
import kotlin.math.max

/**
 * Shared responsive size set — every skin below uses it.
 */
private val responsiveSizes = SizeMode.Responsive(
    setOf(
        DpSize(110.dp, 110.dp), // small: square (2x2)
        DpSize(280.dp, 110.dp), // wide (4x2) — matches minWidth in countdown_widget_info_wide.xml/_dark.xml
    ),
)
// Deliberately only short/landscape-ish breakpoints (max height 110dp): the
// taller large/square-large breakpoints that used to exist here also meant
// the widget was already at (or near) full device width once placed,
// leaving no room for the OS to offer a *horizontal* resize handle — only a
// vertical one, which looked like a bug but was really just "no room to
// grow wider." Keeping every breakpoint short avoids that trap entirely.

/**
 * Home screen countdown widget — "Verde Pro" skin. One [GlanceAppWidget]
 * handles both sizes (small/wide) via [SizeMode.Responsive] —
 * [CountdownContent] switches layout based on [LocalSize] rather than
 * needing two separate widget *implementations*. The two
 * `CountdownGlanceWidgetReceiver*` classes/manifest entries pointing at
 * this same class only exist so the OS "add widget" picker offers two
 * differently shaped entries.
 *
 * Background is a runtime-generated vertical gradient bitmap (pine green ->
 * night blue, see [gradientBitmap]) rather than a static PNG banner, so the
 * same drawing code stays the single source of truth for the look instead
 * of a designer-authored asset going stale.
 *
 * Data flow: the Flutter app writes the resolved target date, theme, and
 * every localized label string via `HomeWidget.saveWidgetData` (see
 * `home_widget_service.dart`) into the `HomeWidgetPreferences`
 * SharedPreferences file, which [HomeWidgetGlanceStateDefinition] exposes
 * here as [HomeWidgetGlanceState]. The Advent door *number* is computed
 * natively from wall-clock time on every refresh (see [computeAdventDay])
 * so it can never go stale even if the app stays closed all December — only
 * the surrounding sentence template comes from Dart. Refreshes are driven
 * by `HomeWidget.scheduleWidgetUpdates` (an AlarmManager schedule the Dart
 * side re-arms periodically) rather than a fixed `updatePeriodMillis`.
 */
class CountdownGlanceWidget : GlanceAppWidget() {
    override val stateDefinition: GlanceStateDefinition<*> = HomeWidgetGlanceStateDefinition()
    override val sizeMode = responsiveSizes

    override suspend fun provideGlance(context: Context, id: GlanceId) {
        provideContent {
            GlanceTheme {
                CountdownContent(background = WidgetSkins.tree)
            }
        }
    }
}

/**
 * Second skin: "Corona Navideña & Velas" (wreath & candles) — a deep
 * maroon/brown gradient with a 🕯️ motif, matching `WidgetSkin.wreath` in
 * the Flutter gallery preview (`widget_skin.dart`).
 */
class CountdownGlanceWidgetDark : GlanceAppWidget() {
    override val stateDefinition: GlanceStateDefinition<*> = HomeWidgetGlanceStateDefinition()
    override val sizeMode = responsiveSizes

    override suspend fun provideGlance(context: Context, id: GlanceId) {
        provideContent {
            GlanceTheme {
                CountdownContent(background = WidgetSkins.wreath)
            }
        }
    }
}

/**
 * Sixth skin: "Aurora Nocturna" — the moodiest of the set, navy -> violet
 * -> a hint of gold near the bottom, matching the in-app night-sky
 * gradient's own color stops for a "premium dark mode" look.
 */
class CountdownGlanceWidgetAurora : GlanceAppWidget() {
    override val stateDefinition: GlanceStateDefinition<*> = HomeWidgetGlanceStateDefinition()
    override val sizeMode = responsiveSizes

    override suspend fun provideGlance(context: Context, id: GlanceId) {
        provideContent {
            GlanceTheme {
                CountdownContent(background = WidgetSkins.aurora)
            }
        }
    }
}

/** Third skin: "Muñeco de Nieve Festivo" — icy navy gradient, ⛄ motif. */
class CountdownGlanceWidgetSnowman : GlanceAppWidget() {
    override val stateDefinition: GlanceStateDefinition<*> = HomeWidgetGlanceStateDefinition()
    override val sizeMode = responsiveSizes

    override suspend fun provideGlance(context: Context, id: GlanceId) {
        provideContent {
            GlanceTheme {
                CountdownContent(background = WidgetSkins.snowman)
            }
        }
    }
}

/** Fourth skin: "Trineo de Santa" — near-black night blue, 🛷 motif, warm
 * lit-window accent color instead of gold. */
class CountdownGlanceWidgetSleigh : GlanceAppWidget() {
    override val stateDefinition: GlanceStateDefinition<*> = HomeWidgetGlanceStateDefinition()
    override val sizeMode = responsiveSizes

    override suspend fun provideGlance(context: Context, id: GlanceId) {
        provideContent {
            GlanceTheme {
                CountdownContent(background = WidgetSkins.sleigh)
            }
        }
    }
}

/** Fifth skin: "Casa de Jengibre" — warm brown gradient, 🍪 motif. */
class CountdownGlanceWidgetGingerbread : GlanceAppWidget() {
    override val stateDefinition: GlanceStateDefinition<*> = HomeWidgetGlanceStateDefinition()
    override val sizeMode = responsiveSizes

    override suspend fun provideGlance(context: Context, id: GlanceId) {
        provideContent {
            GlanceTheme {
                CountdownContent(background = WidgetSkins.gingerbread)
            }
        }
    }
}

private data class CountdownData(
    val daysRemaining: Long,
    val isCelebrationDay: Boolean,
    // False only when the Flutter side has never written a target date yet
    // (fresh install, widget placed before the app's first sync). Distinct
    // from isCelebrationDay=true (data present, target already arrived) —
    // without this, "no data yet" rendered as a misleading "0 days"
    // instead of a setup prompt. iOS's CountdownWidget.swift mirrors this.
    val isConfigured: Boolean,
    val targetLabel: String,
    val adventLine: String?,
    val localeCode: String,
    val labelDaysCaption: String,
    val labelCelebration: String,
    val labelNotConfigured: String,
)

/** Mirrors `CountdownStatus.compute` in the Flutter app, on a much smaller
 * surface: the widget only needs whole days, not a live seconds tick
 * (Android widgets can't refresh once a second, and showing anything finer
 * that's visibly wrong between refreshes would be worse than not showing
 * it). */
private fun computeCountdown(state: HomeWidgetGlanceState): CountdownData {
    val prefs = state.preferences
    val targetEpochMs = prefs.getLong(WIDGET_KEY_TARGET_EPOCH_MS, -1L)
    val nowMs = System.currentTimeMillis()

    val targetLabel = prefs.getString(WIDGET_KEY_TARGET_LABEL, null) ?: "Christmas"
    val localeCode = prefs.getString(WIDGET_KEY_LOCALE_CODE, null) ?: "en"
    val labelDaysCaption = prefs.getString(WIDGET_KEY_LABEL_DAYS_CAPTION, null) ?: "days to go"
    val labelCelebration = prefs.getString(WIDGET_KEY_LABEL_CELEBRATION, null) ?: "Merry Christmas!"
    val labelNotConfigured = prefs.getString(WIDGET_KEY_LABEL_NOT_CONFIGURED, null)
        ?: "Open the app to set up your countdown"
    val adventLine = computeAdventLine(prefs)

    if (targetEpochMs <= 0L) {
        return CountdownData(
            0, false, isConfigured = false, targetLabel, adventLine, localeCode,
            labelDaysCaption, labelCelebration, labelNotConfigured,
        )
    }

    val remainingMs = targetEpochMs - nowMs
    if (remainingMs <= 0L) {
        return CountdownData(
            0, true, isConfigured = true, targetLabel, adventLine, localeCode,
            labelDaysCaption, labelCelebration, labelNotConfigured,
        )
    }

    val days = max(TimeUnit.MILLISECONDS.toDays(remainingMs), 0)
    return CountdownData(
        days, false, isConfigured = true, targetLabel, adventLine, localeCode,
        labelDaysCaption, labelCelebration, labelNotConfigured,
    )
}

/** Today's Advent door line ("Door {n} is open" / "Opens December 1st"),
 * fully localized text with the door *number* filled in from wall-clock
 * time — see the class doc comment on why the number is never Dart-pushed
 * stale state. Returns null outside November/December entirely (no line
 * at all, same as today's design). */
private fun computeAdventLine(prefs: android.content.SharedPreferences): String? {
    val now = Calendar.getInstance()
    if (now.get(Calendar.MONTH) != Calendar.DECEMBER) return null
    val day = now.get(Calendar.DAY_OF_MONTH)
    return if (day in 1..25) {
        val template = prefs.getString(WIDGET_KEY_LABEL_ADVENT_DOOR_TEMPLATE, null) ?: "Door %d is open"
        template.replace("%d", day.toString())
    } else {
        prefs.getString(WIDGET_KEY_LABEL_ADVENT_NOT_STARTED, null) ?: "Opens December 1st"
    }
}

@Composable
private fun CountdownContent(background: WidgetBackground) {
    val state = currentState<HomeWidgetGlanceState>()
    val data = computeCountdown(state)
    val size = LocalSize.current
    val context = LocalContext.current
    val launchComponent = context.packageManager.getLaunchIntentForPackage(context.packageName)?.component

    var rootModifier = GlanceModifier.fillMaxSize().cornerRadius(20.dp)
    if (launchComponent != null) {
        rootModifier = rootModifier.clickable(actionStartActivity(launchComponent))
    }

    // Both declared breakpoints share the same 110.dp height (see
    // responsiveSizes above) — only width tells the small square (2x2)
    // apart from the wide layout (4x2).
    val isWide = size.width >= 200.dp
    val tagline = background.tagline(data.localeCode)

    Box(modifier = rootModifier, contentAlignment = Alignment.Center) {
        Image(
            provider = ImageProvider(background.bitmap),
            contentDescription = null,
            contentScale = ContentScale.Crop,
            modifier = GlanceModifier.fillMaxSize(),
        )
        Column(modifier = GlanceModifier.fillMaxSize().padding(horizontal = 10.dp, vertical = 6.dp)) {
            Text(
                data.targetLabel,
                maxLines = 1,
                style = captionStyle(if (isWide) 11.sp else 9.sp, color = SnowWhite, align = TextAlign.Start),
            )
            Box(modifier = GlanceModifier.fillMaxWidth().padding(vertical = 2.dp), contentAlignment = Alignment.Center) {
                if (!data.isConfigured) {
                    MessageLayout(data.labelNotConfigured)
                } else if (data.isCelebrationDay) {
                    CelebrationLayout(data.labelCelebration, background.accent)
                } else if (isWide) {
                    ExpandedLayout(data, background.accent)
                } else {
                    CompactLayout(data, background.accent)
                }
            }
            if (data.isConfigured && !data.isCelebrationDay) {
                Text(
                    data.adventLine ?: tagline,
                    maxLines = 1,
                    style = captionStyle(if (isWide) 11.sp else 9.sp, color = if (data.adventLine != null) background.accent else SnowWhite),
                )
            }
        }
    }
}

@Composable
private fun CompactLayout(data: CountdownData, accent: Color) {
    Column(horizontalAlignment = Alignment.CenterHorizontally, modifier = pillBackground()) {
        Text("${data.daysRemaining}", style = dayNumberStyle(28.sp, accent))
        Text(data.labelDaysCaption, style = captionStyle(10.sp))
    }
}

@Composable
private fun ExpandedLayout(data: CountdownData, accent: Color) {
    Column(horizontalAlignment = Alignment.CenterHorizontally, modifier = pillBackground()) {
        Text("${data.daysRemaining}", style = dayNumberStyle(40.sp, accent))
        Text(data.labelDaysCaption, style = captionStyle(13.sp))
    }
}

@Composable
private fun CelebrationLayout(label: String, accent: Color) {
    Column(horizontalAlignment = Alignment.CenterHorizontally, modifier = pillBackground()) {
        Text("🎅🎁", style = TextStyle(fontSize = 26.sp))
        Text(label, style = dayNumberStyle(16.sp, accent))
    }
}

/** Fresh install / widget placed before the app has ever synced a target
 * date — mirrors the equivalent case in ios/WidgetExtension/CountdownWidget.swift. */
@Composable
private fun MessageLayout(message: String) {
    Column(horizontalAlignment = Alignment.CenterHorizontally, modifier = pillBackground()) {
        Text(message, style = captionStyle(12.sp, align = TextAlign.Center))
    }
}

/**
 * The big day-count number. Ideally this would use the app's bundled
 * `MountainsOfChristmas` cursive display font for a true brand match, but
 * Glance's `TextStyle.fontFamily` (androidx.glance.text) only accepts the
 * four generic families (Serif/SansSerif/Monospace/Cursive) — there's no
 * verified, on-device-testable way from this environment to wire in a
 * custom app font resource for RemoteViews-backed Glance text, so this
 * intentionally falls back to bold Serif (the closest generic family to a
 * festive display face) rather than shipping something unverified. Revisit
 * if a future pass can actually build + place the widget on a device.
 */
@Composable
private fun dayNumberStyle(size: androidx.compose.ui.unit.TextUnit, accent: Color) = TextStyle(
    fontSize = size,
    fontWeight = FontWeight.Bold,
    fontFamily = FontFamily.Serif,
    color = ColorProvider(accent),
    textAlign = TextAlign.Center,
)

@Composable
private fun captionStyle(size: androidx.compose.ui.unit.TextUnit, color: Color = SnowWhite, align: TextAlign = TextAlign.Center) =
    TextStyle(fontSize = size, color = ColorProvider(color), textAlign = align)

/** A soft dark scrim behind the countdown text so it stays legible over the
 * gradient regardless of skin. */
@Composable
private fun pillBackground(): GlanceModifier =
    GlanceModifier.background(ColorProvider(Color(0x33000000))).cornerRadius(16.dp).padding(horizontal = 14.dp, vertical = 8.dp)

/** Keys written by `home_widget_service.dart`; keep in sync with that file. */
internal const val WIDGET_KEY_TARGET_EPOCH_MS = "target_epoch_ms"
internal const val WIDGET_KEY_TARGET_LABEL = "target_label"
internal const val WIDGET_KEY_LOCALE_CODE = "locale_code"
internal const val WIDGET_KEY_LABEL_DAYS_CAPTION = "label_days_caption"
internal const val WIDGET_KEY_LABEL_ADVENT_DOOR_TEMPLATE = "label_advent_door_template"
internal const val WIDGET_KEY_LABEL_ADVENT_NOT_STARTED = "label_advent_not_started"
internal const val WIDGET_KEY_LABEL_CELEBRATION = "label_celebration"
internal const val WIDGET_KEY_LABEL_NOT_CONFIGURED = "label_not_configured"

private val SnowWhite = Color(0xFFFFFFFF)
private val WarmGold = Color(0xFFD4AF37)

/** A generated (not asset-file) background — gradient + a per-skin
 * procedural illustration + snow dots + a vignette, all baked into one
 * bitmap — plus the emoji badge, accent color, and per-language tagline
 * that round out each skin's identity. Mirrors `WidgetSkin` in the Flutter
 * gallery (`widget_skin.dart`) so the in-app preview matches what actually
 * lands on the home screen. The bitmap is built once per skin object
 * (`by lazy`) since the artwork never changes at runtime — only the text
 * drawn over it does. */
private class WidgetBackground(
    colors: IntArray,
    val emoji: String,
    private val taglines: Map<String, String>,
    val accent: Color = WarmGold,
    /** Extra atmosphere drawn *before* the emoji watermark — only Aurora
     * uses this (wavy bands); every other skin lets the colorful emoji
     * glyph itself (see [drawEmojiWatermark]) carry the illustration,
     * since it renders far better than a hand-drawn approximation of the
     * same subject ever did. */
    private val extraArt: (Canvas, Float, Float) -> Unit = { _, _, _ -> },
) {
    val bitmap: Bitmap by lazy { buildBackgroundBitmap(colors, emoji, extraArt) }

    fun tagline(localeCode: String): String = taglines[localeCode] ?: taglines.getValue("en")
}

private object WidgetSkins {
    /** "Árbol de Navidad" — pineGreen family, matching AppColors. */
    val tree = WidgetBackground(
        colors = intArrayOf(0xFF3FA34D.toInt(), 0xFF0B4F3E.toInt(), 0xFF0A1128.toInt()),
        emoji = "🎄",
        taglines = mapOf(
            "en" to "Light, peace, and home",
            "es" to "Luz, paz y hogar",
            "de" to "Licht, Frieden und Geborgenheit",
            "fr" to "Lumière, paix et chaleur du foyer",
            "it" to "Luce, pace e calore della casa",
            "pt" to "Luz, paz e aconchego do lar",
        ),
    )

    /** "Corona Navideña & Velas" — deep maroon/brown. */
    val wreath = WidgetBackground(
        colors = intArrayOf(0xFF6B2B2B.toInt(), 0xFF3A1414.toInt(), 0xFF1B0E0E.toInt()),
        emoji = "🕯️",
        taglines = mapOf(
            "en" to "Warmth in every corner",
            "es" to "Calidez en cada rincón",
            "de" to "Wärme in jeder Ecke",
            "fr" to "De la chaleur dans chaque coin",
            "it" to "Calore in ogni angolo",
            "pt" to "Calor em cada cantinho",
        ),
    )

    /** "Muñeco de Nieve Festivo" — icy navy. */
    val snowman = WidgetBackground(
        colors = intArrayOf(0xFF2A4A6B.toInt(), 0xFF10263F.toInt(), 0xFF0A1128.toInt()),
        emoji = "⛄",
        taglines = mapOf(
            "en" to "Hot cocoa & laughter",
            "es" to "Chocolate caliente y risas",
            "de" to "Heiße Schokolade & Lachen",
            "fr" to "Chocolat chaud et éclats de rire",
            "it" to "Cioccolata calda e risate",
            "pt" to "Chocolate quente e risadas",
        ),
    )

    /** "Trineo de Santa" — near-black night blue, warm lit-window accent
     * (AppColors.windowLightWarm) instead of gold. */
    val sleigh = WidgetBackground(
        colors = intArrayOf(0xFF16233D.toInt(), 0xFF0A1128.toInt(), 0xFF060B1E.toInt()),
        emoji = "🛷",
        taglines = mapOf(
            "en" to "The North Pole is getting ready",
            "es" to "El Polo Norte se prepara",
            "de" to "Der Nordpol bereitet sich vor",
            "fr" to "Le Pôle Nord se prépare",
            "it" to "Il Polo Nord si sta preparando",
            "pt" to "O Polo Norte está se preparando",
        ),
        accent = Color(0xFFFFC978),
    )

    /** "Casa de Jengibre" — warm brown. */
    val gingerbread = WidgetBackground(
        colors = intArrayOf(0xFF7A4A2A.toInt(), 0xFF4A2E1F.toInt(), 0xFF2A1810.toInt()),
        emoji = "🍪",
        taglines = mapOf(
            "en" to "Cinnamon, honey, happiness",
            "es" to "Canela, miel y felicidad",
            "de" to "Zimt, Honig und Glück",
            "fr" to "Cannelle, miel et bonheur",
            "it" to "Cannella, miele e felicità",
            "pt" to "Canela, mel e felicidade",
        ),
    )

    /** "Aurora Nocturna" — navy -> violet -> a hint of gold, matching
     * AppColors.nightSkyGradient. */
    val aurora = WidgetBackground(
        colors = intArrayOf(0xFF0A1128.toInt(), 0xFF1B1140.toInt(), 0xFF2E1A47.toInt(), 0xFF3D2350.toInt()),
        emoji = "🌌",
        taglines = mapOf(
            "en" to "Magic under the stars",
            "es" to "Magia bajo las estrellas",
            "de" to "Magie unter den Sternen",
            "fr" to "La magie sous les étoiles",
            "it" to "Magia sotto le stelle",
            "pt" to "Magia sob as estrelas",
        ),
        extraArt = ::decorateAuroraBands,
    )
}

/** Vertical gradient + [extraArt] (only Aurora uses this, for its wavy
 * bands) + a large colorful emoji watermark + a scattering of snow dots +
 * a soft edge vignette for text legibility, all baked into one square
 * bitmap (so [ContentScale.Crop] looks right cropped to either the small
 * square or wide breakpoint). */
private fun buildBackgroundBitmap(
    colors: IntArray,
    emoji: String,
    extraArt: (Canvas, Float, Float) -> Unit,
    size: Int = 480,
): Bitmap {
    val bitmap = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888)
    val canvas = Canvas(bitmap)
    val w = size.toFloat()
    val h = size.toFloat()

    canvas.drawRect(0f, 0f, w, h, Paint().apply {
        shader = LinearGradient(0f, 0f, 0f, h, colors, null, Shader.TileMode.CLAMP)
    })
    extraArt(canvas, w, h)
    drawEmojiWatermark(canvas, w, h, emoji)
    drawSnowDots(canvas, w, h)
    drawVignette(canvas, w, h)
    return bitmap
}

/**
 * The skin's emoji, drawn large and bottom-anchored as the widget's main
 * illustration. A hand-drawn Canvas approximation of a snowman/wreath/etc.
 * (an earlier version of this file) reliably looked worse than just
 * drawing the real, already-polished color emoji glyph at a bigger size —
 * this is also exactly what the Flutter gallery preview shows
 * (`widget_skin.dart`'s `emoji`), so the two now actually match.
 */
private fun drawEmojiWatermark(canvas: Canvas, w: Float, h: Float, emoji: String) {
    val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        textSize = w * 0.5f
        textAlign = Paint.Align.RIGHT
        alpha = 210
    }
    canvas.drawText(emoji, w * 0.98f, h * 0.94f, paint)
}

private fun drawSnowDots(canvas: Canvas, w: Float, h: Float) {
    val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = android.graphics.Color.argb(150, 255, 255, 255) }
    val dots = listOf(0.12f to 0.14f, 0.32f to 0.07f, 0.55f to 0.19f, 0.40f to 0.32f, 0.08f to 0.34f)
    for ((fx, fy) in dots) canvas.drawCircle(w * fx, h * fy, w * 0.007f, paint)
}

/** Darkens the edges slightly so the centered text stays legible regardless
 * of which part of the per-skin illustration ends up behind it. */
private fun drawVignette(canvas: Canvas, w: Float, h: Float) {
    val paint = Paint().apply {
        shader = RadialGradient(
            w / 2f, h / 2f, (maxOf(w, h) * 0.75f),
            android.graphics.Color.TRANSPARENT, android.graphics.Color.argb(100, 0, 0, 0),
            Shader.TileMode.CLAMP,
        )
    }
    canvas.drawRect(0f, 0f, w, h, paint)
}

private fun decorateAuroraBands(canvas: Canvas, w: Float, h: Float) {
    val bandColors = listOf(
        android.graphics.Color.argb(60, 63, 163, 77),
        android.graphics.Color.argb(55, 155, 110, 220),
        android.graphics.Color.argb(50, 212, 175, 55),
    )
    for ((i, c) in bandColors.withIndex()) {
        val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            color = c
            style = Paint.Style.STROKE
            strokeWidth = h * 0.05f
        }
        val baseY = h * (0.16f + i * 0.09f)
        val path = Path().apply {
            moveTo(-w * 0.1f, baseY)
            quadTo(w * 0.25f, baseY - h * 0.05f, w * 0.5f, baseY)
            quadTo(w * 0.75f, baseY + h * 0.05f, w * 1.1f, baseY)
        }
        canvas.drawPath(path, paint)
    }
    val starPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = android.graphics.Color.argb(170, 255, 255, 255) }
    for ((fx, fy) in listOf(0.12f to 0.55f, 0.30f to 0.68f, 0.75f to 0.60f, 0.85f to 0.72f, 0.55f to 0.75f)) {
        canvas.drawCircle(w * fx, h * fy, w * 0.006f, starPaint)
    }
}
