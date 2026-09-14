import GoogleMobileAds
import UIKit

/// Builds the native ad view entirely in code (no xib) to keep this one
/// file self-contained — mirrors
/// `android/.../ads/ChristmasNativeAdFactory.kt`. Height must stay in
/// sync with `NativeAdCard.height` (120pt) on the Dart side; a mismatch
/// here is the "Ad view too small/wide" failure mode the megaprompt spec
/// warns about.
///
/// Registered from `AppDelegate.swift` with
/// `factoryId = "christmasListTile"`, matching `nativeAdFactoryId` in
/// `native_ad_manager.dart`.
class ChristmasNativeAdFactory: NSObject, FLTNativeAdFactory {
    func createNativeAd(
        _ nativeAd: GADNativeAd,
        customOptions: [AnyHashable: Any]? = nil
    ) -> GADNativeAdView? {
        let adView = GADNativeAdView()
        adView.backgroundColor = UIColor(red: 0x0A / 255, green: 0x11 / 255, blue: 0x28 / 255, alpha: 0.1)
        adView.layer.cornerRadius = 20
        adView.clipsToBounds = true

        let iconView = UIImageView()
        iconView.contentMode = .scaleAspectFill
        iconView.layer.cornerRadius = 8
        iconView.clipsToBounds = true
        iconView.translatesAutoresizingMaskIntoConstraints = false

        let adLabel = UILabel()
        adLabel.text = "Ad"
        adLabel.font = .systemFont(ofSize: 10, weight: .semibold)
        adLabel.textColor = UIColor(red: 0xD4 / 255, green: 0xAF / 255, blue: 0x37 / 255, alpha: 1)

        let headlineLabel = UILabel()
        headlineLabel.font = .systemFont(ofSize: 15, weight: .semibold)
        headlineLabel.textColor = .white
        headlineLabel.numberOfLines = 1

        let bodyLabel = UILabel()
        bodyLabel.font = .systemFont(ofSize: 12)
        bodyLabel.textColor = UIColor.white.withAlphaComponent(0.8)
        bodyLabel.numberOfLines = 2

        let ctaButton = UIButton(type: .system)
        ctaButton.titleLabel?.font = .systemFont(ofSize: 12, weight: .semibold)
        ctaButton.setTitleColor(UIColor(red: 0x0A / 255, green: 0x11 / 255, blue: 0x28 / 255, alpha: 1), for: .normal)
        ctaButton.backgroundColor = UIColor(red: 0xD4 / 255, green: 0xAF / 255, blue: 0x37 / 255, alpha: 1)
        ctaButton.layer.cornerRadius = 14
        ctaButton.contentEdgeInsets = UIEdgeInsets(top: 6, left: 16, bottom: 6, right: 16)
        ctaButton.isUserInteractionEnabled = false // GADNativeAdView.callToActionView handles taps.

        let textColumn = UIStackView(arrangedSubviews: [adLabel, headlineLabel, bodyLabel])
        textColumn.axis = .vertical
        textColumn.spacing = 2
        textColumn.translatesAutoresizingMaskIntoConstraints = false

        let root = UIStackView(arrangedSubviews: [iconView, textColumn, ctaButton])
        root.axis = .horizontal
        root.alignment = .center
        root.spacing = 12
        root.isLayoutMarginsRelativeArrangement = true
        root.layoutMargins = UIEdgeInsets(top: 12, left: 12, bottom: 12, right: 12)
        root.translatesAutoresizingMaskIntoConstraints = false

        adView.addSubview(root)
        NSLayoutConstraint.activate([
            root.leadingAnchor.constraint(equalTo: adView.leadingAnchor),
            root.trailingAnchor.constraint(equalTo: adView.trailingAnchor),
            root.topAnchor.constraint(equalTo: adView.topAnchor),
            root.bottomAnchor.constraint(equalTo: adView.bottomAnchor),
            iconView.widthAnchor.constraint(equalToConstant: 48),
            iconView.heightAnchor.constraint(equalToConstant: 48),
        ])

        headlineLabel.text = nativeAd.headline
        adView.headlineView = headlineLabel

        if let body = nativeAd.body {
            bodyLabel.text = body
            adView.bodyView = bodyLabel
        } else {
            bodyLabel.isHidden = true
        }

        if let cta = nativeAd.callToAction {
            ctaButton.setTitle(cta, for: .normal)
            adView.callToActionView = ctaButton
        } else {
            ctaButton.isHidden = true
        }

        if let icon = nativeAd.icon {
            iconView.image = icon.image
            adView.iconView = iconView
        } else {
            iconView.isHidden = true
        }

        adView.nativeAd = nativeAd
        return adView
    }
}
