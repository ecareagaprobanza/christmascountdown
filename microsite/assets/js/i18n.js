// Christmas Countdown 2026 — microsite translations.
// Supported languages mirror the app itself (lib/l10n/*.arb): en, es, fr, de, it, pt.
// Structure: I18N[lang][page].key -> string. Missing keys fall back to English.

const SUPPORTED_LANGS = ["en", "es", "fr", "de", "it", "pt"];
const DEFAULT_LANG = "en";

const I18N = {
  en: {
    common: {
      nav_home: "Home",
      nav_faq: "FAQ",
      nav_privacy: "Privacy Policy",
      nav_terms: "Terms",
      footer_contact: "Contact",
      footer_rights: "© {year} TostoApps. All rights reserved.",
      back_home: "← Back to home",
    },
    home: {
      hero_kicker: "Support & Information",
      hero_title: "Christmas Countdown 2026",
      hero_tagline:
        "A cozy countdown to Christmas, with an Advent calendar, Christmas music, a wishlist and home screen widgets. This page answers common questions and links to our Privacy Policy and Terms.",
      features_title: "What's inside the app",
      features_sub: "A quick tour before the FAQ below.",
      feature_countdown_title: "Live Countdown",
      feature_countdown_desc:
        "A flip-clock style countdown to December 25th, always ticking on your home screen and lock screen.",
      feature_advent_title: "Advent Calendar",
      feature_advent_desc:
        "One door per day from December 1–24, each with a small surprise and an optional daily reminder.",
      feature_music_title: "Christmas Music",
      feature_music_desc:
        "A curated playlist of Christmas songs you can stream, with recently played tracks cached for offline listening.",
      feature_wishlist_title: "Wishlist",
      feature_wishlist_desc:
        "Keep track of the gifts you're hoping for, or planning to give, all in one place.",
      feature_widgets_title: "Home Screen Widgets",
      feature_widgets_desc:
        "Add the countdown straight to your home screen, in two sizes, so it's visible without opening the app.",
      feature_personalize_title: "Personalization",
      feature_personalize_desc:
        "Choose your background scene, snowfall density and reminder time to make the app feel like yours.",
      faq_title: "Frequently Asked Questions",
      faq_sub: "Didn't find your answer? Scroll to the contact section below.",
      faq_q1: "What is Christmas Countdown 2026?",
      faq_a1:
        "It's a festive countdown app for the holiday season: a live countdown to Christmas, a daily Advent calendar, a Christmas music player, a wishlist, and home screen widgets.",
      faq_q2: "Is the app free?",
      faq_a2:
        "Yes. The app is free to download and use. It's supported by ads, which you can read more about in our Privacy Policy.",
      faq_q3: "Does it work without an internet connection?",
      faq_a3:
        "The countdown, Advent calendar and wishlist all work fully offline. The music player streams songs online, but caches recently played tracks so you can keep listening offline afterwards.",
      faq_q4: "How does the Advent calendar work?",
      faq_a4:
        "Every day from December 1st to 24th unlocks a new door with a small surprise. You can turn on a daily reminder so you never miss a day.",
      faq_q5: "Why do I see ads in the app?",
      faq_a5:
        "Ads (served through Google AdMob) are what let us keep the app completely free. If you're in the EU/UK, you'll see a consent prompt the first time you open the app, and you can manage ad personalization from your device settings at any time.",
      faq_q6: "What data does the app collect about me?",
      faq_a6:
        "There's no account or sign-in, and we don't run servers that store a profile about you. Some anonymous, technical data is processed by our advertising and push-notification providers — see the Privacy Policy for the full details.",
      faq_q7: "How do I add the home screen widget?",
      faq_a7:
        "Long-press an empty area of your home screen, choose Widgets, find \"Christmas Countdown\", and drag it onto your screen.",
      faq_q8: "How do I turn notifications on or off?",
      faq_a8:
        "Open the app's Settings screen to control the daily Advent reminder, or manage notification permissions from your device's system settings at any time.",
      faq_q9: "What languages does the app support?",
      faq_a9:
        "English, Español, Français, Deutsch, Italiano and Português. The app automatically follows your device's language.",
      contact_title: "Still need help?",
      contact_sub: "We read every email ourselves — write to us any time.",
      contact_cta: "Email tostorifapps@proton.me",
    },
    privacy: {
      title: "Privacy Policy",
      updated_label: "Last updated",
      intro_p1:
        "This Privacy Policy explains how Christmas Countdown 2026 (\"the App\", \"we\", \"us\") handles information when you use it.",
      intro_p2:
        "The App works without an account, and we don't operate servers that store a personal profile about you. Some processing described below is carried out by third-party services the App relies on, such as advertising and push notifications.",
      s1_title: "1. Who is responsible",
      s1_p1:
        "The App is published by TostoApps, an independent developer team. For any privacy question or request, contact us at tostorifapps@proton.me.",
      s2_title: "2. Information the App processes",
      s2_li_prefs:
        "Local preferences (theme, snow density, background scene, reminder time, language) — stored only on your device, never sent to us.",
      s2_li_wishlist:
        "Wishlist entries and Advent calendar progress — also stored only on your device.",
      s2_li_push:
        "Push notification identifier — if you allow push notifications, our provider OneSignal assigns your device an anonymous subscription ID to deliver messages.",
      s2_li_ads:
        "Advertising identifiers — where consent is given (or where it isn't legally required), Google AdMob may process your device's advertising ID and related technical data to show and measure ads.",
      s2_li_logs:
        "Basic server logs — streaming Christmas music generates standard web server logs (such as IP address and timestamp), used only for security and operational purposes.",
      s3_title: "3. Third-party services we rely on",
      s3_li_admob:
        "Google AdMob / Google Mobile Ads SDK — shows ads inside the App and, subject to your consent (collected through Google's User Messaging Platform), may personalize them. See Google's Privacy Policy at policies.google.com/privacy.",
      s3_li_onesignal:
        "OneSignal — delivers the push notifications you opt into. See OneSignal's Privacy Policy at onesignal.com/privacy_policy.",
      s3_li_att:
        "Apple App Tracking Transparency (iOS) — before any tracking-related identifier is used on iOS, the App asks for your permission through Apple's system prompt. You can change your answer any time in Settings → Privacy → Tracking.",
      s3_li_store:
        "Your app store (Google Play / App Store) — installation and reviews are handled under their own respective privacy policies.",
      s4_title: "4. Your choices and rights",
      s4_p1:
        "You can disable ad personalization and withdraw notification permission from your device settings at any time, and remove all local app data simply by uninstalling the App. Under GDPR, UK GDPR and similar laws, you may also request access, correction, deletion, or object to processing carried out by the third parties listed above — the quickest way is to write to tostorifapps@proton.me, and we'll point you to the right channel if a request needs to go directly to a third party.",
      s5_title: "5. Children's privacy",
      s5_p1:
        "The App is not directed at children, and we do not knowingly collect personal data from children. If you believe a child has provided data through one of the third-party services above, please contact us and we will address it.",
      s6_title: "6. International data transfers",
      s6_p1:
        "Some third parties listed above (Google, OneSignal) may process data outside your country, under their own safeguards such as Standard Contractual Clauses. Refer to their privacy policies for details.",
      s7_title: "7. Data retention",
      s7_p1:
        "We do not retain personal data on our own servers, since we don't operate any. Data held by third-party providers is retained according to their own policies, linked above.",
      s8_title: "8. Changes to this policy",
      s8_p1:
        "We may update this Privacy Policy occasionally to reflect changes in the App or applicable law. The \"Last updated\" date above always reflects the latest revision.",
      s9_title: "9. Contact",
      s9_p1:
        "Questions, requests or complaints about this Privacy Policy can be sent to tostorifapps@proton.me.",
    },
    terms: {
      title: "Terms of Service",
      updated_label: "Last updated",
      intro_p1:
        "These Terms of Service (\"Terms\") govern your use of Christmas Countdown 2026 (the \"App\"). By downloading, installing or using the App, you agree to these Terms — if you don't agree, please don't use the App.",
      s1_title: "1. The App",
      s1_p1:
        "The App provides a holiday countdown, an Advent calendar, a Christmas music player, a wishlist and home screen widgets, intended for personal, non-commercial entertainment.",
      s2_title: "2. License",
      s2_p1:
        "We grant you a limited, personal, non-exclusive, non-transferable license to install and use the App on devices you own or control, for your own personal use, subject to these Terms and the terms of the store you downloaded it from (Google Play / App Store).",
      s3_title: "3. Acceptable use",
      s3_p1:
        "You agree not to reverse-engineer, decompile or extract the App's source code except where the law expressly allows it; not to use the App for any unlawful purpose; not to interfere with its ads, notifications or servers; and not to misuse the App in any way that could disable, overburden or impair it.",
      s4_title: "4. Content and intellectual property",
      s4_p1:
        "The App and its design, graphics, illustrations, sounds and text are owned by their respective authors or licensors and protected by intellectual property law. Music streamed inside the App is provided under the terms stated in the App itself; you may not extract, redistribute or resell it separately from the App.",
      s5_title: "5. Advertising and third-party services",
      s5_p1:
        "The App is supported by advertising served through Google AdMob, and uses OneSignal to deliver optional push notifications. Your use of ads and notifications is also subject to those providers' own terms. We are not responsible for the content of third-party ads.",
      s6_title: "6. No warranty",
      s6_p1:
        "The App is provided \"as is\" and \"as available\", without warranties of any kind, express or implied, including fitness for a particular purpose or uninterrupted, error-free operation. Countdown dates and Advent calendar content are provided for entertainment purposes.",
      s7_title: "7. Limitation of liability",
      s7_p1:
        "To the maximum extent permitted by law, we will not be liable for any indirect, incidental or consequential damages arising from your use of, or inability to use, the App.",
      s8_title: "8. Changes",
      s8_p1:
        "We may update the App or these Terms at any time. Continuing to use the App after an update means you accept the revised Terms; the \"Last updated\" date above reflects the latest version.",
      s9_title: "9. Termination",
      s9_p1:
        "We may suspend or discontinue the App, or your access to it, at any time — for example to comply with a store policy or applicable law.",
      s10_title: "10. Governing law",
      s10_p1:
        "These Terms are governed by the laws of Spain and the European Union, without prejudice to any mandatory consumer-protection rights you may have under the law of your country of residence.",
      s11_title: "11. Contact",
      s11_p1: "Questions about these Terms can be sent to tostorifapps@proton.me.",
    },
  },

  es: {
    common: {
      nav_home: "Inicio",
      nav_faq: "Preguntas frecuentes",
      nav_privacy: "Política de privacidad",
      nav_terms: "Términos",
      footer_contact: "Contacto",
      footer_rights: "© {year} TostoApps. Todos los derechos reservados.",
      back_home: "← Volver al inicio",
    },
    home: {
      hero_kicker: "Soporte e información",
      hero_title: "Christmas Countdown 2026",
      hero_tagline:
        "Una cuenta atrás para la Navidad, con calendario de Adviento, música navideña, lista de deseos y widgets para la pantalla de inicio. Esta página responde a las preguntas más comunes y enlaza a nuestra Política de privacidad y Términos.",
      features_title: "Qué incluye la app",
      features_sub: "Un vistazo rápido antes de las preguntas frecuentes.",
      feature_countdown_title: "Cuenta atrás en vivo",
      feature_countdown_desc:
        "Una cuenta atrás estilo reloj de dígitos hasta el 25 de diciembre, siempre visible en tu pantalla de inicio y de bloqueo.",
      feature_advent_title: "Calendario de Adviento",
      feature_advent_desc:
        "Una puerta cada día del 1 al 24 de diciembre, cada una con una pequeña sorpresa y un recordatorio diario opcional.",
      feature_music_title: "Música navideña",
      feature_music_desc:
        "Una lista de villancicos que puedes escuchar en streaming, con las últimas canciones reproducidas guardadas para escucharlas sin conexión.",
      feature_wishlist_title: "Lista de deseos",
      feature_wishlist_desc:
        "Lleva el control de los regalos que quieres recibir o que piensas hacer, todo en un mismo sitio.",
      feature_widgets_title: "Widgets de pantalla de inicio",
      feature_widgets_desc:
        "Añade la cuenta atrás directamente a tu pantalla de inicio, en dos tamaños, para verla sin abrir la app.",
      feature_personalize_title: "Personalización",
      feature_personalize_desc:
        "Elige tu escena de fondo, la densidad de nieve y la hora del recordatorio para que la app se sienta tuya.",
      faq_title: "Preguntas frecuentes",
      faq_sub: "¿No encuentras tu respuesta? Baja hasta la sección de contacto.",
      faq_q1: "¿Qué es Christmas Countdown 2026?",
      faq_a1:
        "Es una app de cuenta atrás navideña: una cuenta atrás en vivo hasta Navidad, un calendario de Adviento diario, un reproductor de música navideña, una lista de deseos y widgets para la pantalla de inicio.",
      faq_q2: "¿Es gratuita?",
      faq_a2:
        "Sí, es gratuita para descargar y usar. Se sostiene con publicidad, sobre la que puedes leer más en nuestra Política de privacidad.",
      faq_q3: "¿Funciona sin conexión a internet?",
      faq_a3:
        "La cuenta atrás, el calendario de Adviento y la lista de deseos funcionan completamente sin conexión. El reproductor de música transmite las canciones online, pero guarda las últimas reproducidas para poder escucharlas después sin conexión.",
      faq_q4: "¿Cómo funciona el calendario de Adviento?",
      faq_a4:
        "Cada día, del 1 al 24 de diciembre, se desbloquea una nueva puerta con una pequeña sorpresa. Puedes activar un recordatorio diario para no perderte ningún día.",
      faq_q5: "¿Por qué veo anuncios en la app?",
      faq_a5:
        "Los anuncios (servidos a través de Google AdMob) son lo que nos permite mantener la app totalmente gratuita. Si estás en la UE/Reino Unido, verás un aviso de consentimiento la primera vez que abras la app, y puedes gestionar la personalización de anuncios desde los ajustes de tu dispositivo en cualquier momento.",
      faq_q6: "¿Qué datos recoge la app sobre mí?",
      faq_a6:
        "No hay cuenta ni registro, y no tenemos servidores que guarden un perfil sobre ti. Algunos datos técnicos y anónimos son procesados por nuestros proveedores de publicidad y notificaciones push — consulta la Política de privacidad para el detalle completo.",
      faq_q7: "¿Cómo añado el widget a la pantalla de inicio?",
      faq_a7:
        "Mantén pulsada una zona vacía de tu pantalla de inicio, elige Widgets, busca \"Christmas Countdown\" y arrástralo a tu pantalla.",
      faq_q8: "¿Cómo activo o desactivo las notificaciones?",
      faq_a8:
        "Abre la pantalla de Ajustes de la app para controlar el recordatorio diario del Adviento, o gestiona los permisos de notificación desde los ajustes del sistema de tu dispositivo en cualquier momento.",
      faq_q9: "¿Qué idiomas soporta la app?",
      faq_a9:
        "Inglés, español, francés, alemán, italiano y portugués. La app sigue automáticamente el idioma de tu dispositivo.",
      contact_title: "¿Sigues necesitando ayuda?",
      contact_sub: "Leemos todos los correos personalmente — escríbenos cuando quieras.",
      contact_cta: "Escribir a tostorifapps@proton.me",
    },
    privacy: {
      title: "Política de privacidad",
      updated_label: "Última actualización",
      intro_p1:
        "Esta Política de privacidad explica cómo Christmas Countdown 2026 (\"la App\", \"nosotros\") trata la información cuando la usas.",
      intro_p2:
        "La App funciona sin necesidad de crear una cuenta, y no operamos servidores que almacenen un perfil personal sobre ti. Parte del tratamiento descrito a continuación lo realizan servicios de terceros de los que depende la App, como publicidad y notificaciones push.",
      s1_title: "1. Responsable del tratamiento",
      s1_p1:
        "La App está publicada por TostoApps, un equipo de desarrollo independiente. Para cualquier consulta o solicitud sobre privacidad, escríbenos a tostorifapps@proton.me.",
      s2_title: "2. Información que trata la App",
      s2_li_prefs:
        "Preferencias locales (tema, densidad de nieve, escena de fondo, hora del recordatorio, idioma) — almacenadas solo en tu dispositivo, nunca enviadas a nosotros.",
      s2_li_wishlist:
        "Elementos de la lista de deseos y progreso del calendario de Adviento — también almacenados solo en tu dispositivo.",
      s2_li_push:
        "Identificador de notificaciones push — si permites las notificaciones push, nuestro proveedor OneSignal asigna a tu dispositivo un identificador de suscripción anónimo para entregarte mensajes.",
      s2_li_ads:
        "Identificadores publicitarios — cuando das tu consentimiento (o cuando la ley no lo exige), Google AdMob puede tratar el identificador publicitario de tu dispositivo y datos técnicos relacionados para mostrar y medir anuncios.",
      s2_li_logs:
        "Registros básicos de servidor — transmitir música navideña genera registros estándar de servidor web (como la dirección IP y la marca de tiempo), usados solo con fines de seguridad y operativos.",
      s3_title: "3. Servicios de terceros que utilizamos",
      s3_li_admob:
        "Google AdMob / Google Mobile Ads SDK — muestra anuncios dentro de la App y, sujeto a tu consentimiento (recogido a través de la User Messaging Platform de Google), puede personalizarlos. Consulta la Política de privacidad de Google en policies.google.com/privacy.",
      s3_li_onesignal:
        "OneSignal — entrega las notificaciones push que decidas activar. Consulta la Política de privacidad de OneSignal en onesignal.com/privacy_policy.",
      s3_li_att:
        "App Tracking Transparency de Apple (iOS) — antes de usar cualquier identificador relacionado con el seguimiento en iOS, la App solicita tu permiso mediante el aviso del sistema de Apple. Puedes cambiar tu respuesta en cualquier momento en Ajustes → Privacidad → Seguimiento.",
      s3_li_store:
        "Tu tienda de aplicaciones (Google Play / App Store) — la instalación y las reseñas se gestionan según sus propias políticas de privacidad.",
      s4_title: "4. Tus opciones y derechos",
      s4_p1:
        "Puedes desactivar la personalización de anuncios y retirar el permiso de notificaciones desde los ajustes de tu dispositivo en cualquier momento, y eliminar todos los datos locales de la app simplemente desinstalándola. Conforme al RGPD y leyes similares, también puedes solicitar acceso, rectificación, supresión u oponerte al tratamiento realizado por los terceros indicados arriba — la vía más rápida es escribir a tostorifapps@proton.me, y te indicaremos el canal adecuado si la solicitud debe dirigirse directamente a un tercero.",
      s5_title: "5. Privacidad de los menores",
      s5_p1:
        "La App no está dirigida a menores, y no recopilamos conscientemente datos personales de menores. Si crees que un menor ha proporcionado datos a través de alguno de los servicios de terceros mencionados, contáctanos y lo resolveremos.",
      s6_title: "6. Transferencias internacionales de datos",
      s6_p1:
        "Algunos de los terceros mencionados (Google, OneSignal) pueden tratar datos fuera de tu país, bajo sus propias garantías, como las Cláusulas Contractuales Tipo. Consulta sus políticas de privacidad para más detalles.",
      s7_title: "7. Conservación de datos",
      s7_p1:
        "No conservamos datos personales en nuestros propios servidores, ya que no operamos ninguno. Los datos en poder de los proveedores de terceros se conservan según sus propias políticas, enlazadas arriba.",
      s8_title: "8. Cambios en esta política",
      s8_p1:
        "Podemos actualizar esta Política de privacidad ocasionalmente para reflejar cambios en la App o en la legislación aplicable. La fecha de \"Última actualización\" indicada arriba siempre corresponde a la revisión más reciente.",
      s9_title: "9. Contacto",
      s9_p1:
        "Las preguntas, solicitudes o reclamaciones sobre esta Política de privacidad pueden enviarse a tostorifapps@proton.me.",
    },
    terms: {
      title: "Términos de servicio",
      updated_label: "Última actualización",
      intro_p1:
        "Estos Términos de servicio (\"Términos\") rigen el uso de Christmas Countdown 2026 (la \"App\"). Al descargar, instalar o usar la App, aceptas estos Términos — si no estás de acuerdo, por favor no uses la App.",
      s1_title: "1. La App",
      s1_p1:
        "La App ofrece una cuenta atrás navideña, un calendario de Adviento, un reproductor de música navideña, una lista de deseos y widgets para la pantalla de inicio, pensados para entretenimiento personal y no comercial.",
      s2_title: "2. Licencia",
      s2_p1:
        "Te concedemos una licencia limitada, personal, no exclusiva e intransferible para instalar y usar la App en dispositivos que poseas o controles, para tu uso personal, sujeta a estos Términos y a los de la tienda desde la que la descargaste (Google Play / App Store).",
      s3_title: "3. Uso aceptable",
      s3_p1:
        "Aceptas no realizar ingeniería inversa, descompilar ni extraer el código fuente de la App salvo cuando la ley lo permita expresamente; no usar la App con fines ilícitos; no interferir con sus anuncios, notificaciones o servidores; y no hacer un uso indebido de la App que pueda inutilizarla, sobrecargarla o dañarla.",
      s4_title: "4. Contenido y propiedad intelectual",
      s4_p1:
        "La App y su diseño, gráficos, ilustraciones, sonidos y textos son propiedad de sus respectivos autores o licenciantes y están protegidos por la legislación de propiedad intelectual. La música que se transmite dentro de la App se ofrece según lo indicado en la propia App; no puedes extraerla, redistribuirla ni revenderla por separado de la App.",
      s5_title: "5. Publicidad y servicios de terceros",
      s5_p1:
        "La App se sostiene con publicidad servida a través de Google AdMob, y utiliza OneSignal para enviar notificaciones push opcionales. El uso de anuncios y notificaciones también está sujeto a los términos propios de esos proveedores. No somos responsables del contenido de los anuncios de terceros.",
      s6_title: "6. Sin garantía",
      s6_p1:
        "La App se ofrece \"tal cual\" y \"según disponibilidad\", sin garantías de ningún tipo, expresas o implícitas, incluyendo la idoneidad para un fin particular o un funcionamiento ininterrumpido y sin errores. Las fechas de la cuenta atrás y el contenido del calendario de Adviento se ofrecen con fines de entretenimiento.",
      s7_title: "7. Limitación de responsabilidad",
      s7_p1:
        "En la máxima medida permitida por la ley, no seremos responsables de ningún daño indirecto, incidental o consecuente derivado del uso, o la imposibilidad de uso, de la App.",
      s8_title: "8. Cambios",
      s8_p1:
        "Podemos actualizar la App o estos Términos en cualquier momento. Seguir usando la App tras una actualización supone la aceptación de los Términos revisados; la fecha de \"Última actualización\" indicada arriba refleja la versión más reciente.",
      s9_title: "9. Terminación",
      s9_p1:
        "Podemos suspender o interrumpir la App, o tu acceso a ella, en cualquier momento — por ejemplo, para cumplir con la política de una tienda o con la legislación aplicable.",
      s10_title: "10. Ley aplicable",
      s10_p1:
        "Estos Términos se rigen por las leyes de España y de la Unión Europea, sin perjuicio de los derechos de protección al consumidor que puedan corresponderte conforme a la legislación de tu país de residencia.",
      s11_title: "11. Contacto",
      s11_p1: "Las preguntas sobre estos Términos pueden enviarse a tostorifapps@proton.me.",
    },
  },

  fr: {
    common: {
      nav_home: "Accueil",
      nav_faq: "FAQ",
      nav_privacy: "Politique de confidentialité",
      nav_terms: "Conditions",
      footer_contact: "Contact",
      footer_rights: "© {year} TostoApps. Tous droits réservés.",
      back_home: "← Retour à l'accueil",
    },
    home: {
      hero_kicker: "Assistance et informations",
      hero_title: "Christmas Countdown 2026",
      hero_tagline:
        "Un compte à rebours douillet jusqu'à Noël, avec un calendrier de l'Avent, de la musique de Noël, une liste de souhaits et des widgets pour l'écran d'accueil. Cette page répond aux questions courantes et renvoie vers notre Politique de confidentialité et nos Conditions.",
      features_title: "Ce que contient l'application",
      features_sub: "Un aperçu rapide avant la FAQ ci-dessous.",
      feature_countdown_title: "Compte à rebours en direct",
      feature_countdown_desc:
        "Un compte à rebours façon horloge à volets jusqu'au 25 décembre, toujours visible sur votre écran d'accueil et de verrouillage.",
      feature_advent_title: "Calendrier de l'Avent",
      feature_advent_desc:
        "Une porte par jour du 1er au 24 décembre, chacune avec une petite surprise et un rappel quotidien optionnel.",
      feature_music_title: "Musique de Noël",
      feature_music_desc:
        "Une playlist de chants de Noël à écouter en streaming, avec les derniers titres écoutés mis en cache pour une écoute hors ligne.",
      feature_wishlist_title: "Liste de souhaits",
      feature_wishlist_desc:
        "Gardez une trace des cadeaux que vous espérez recevoir ou que vous prévoyez d'offrir, au même endroit.",
      feature_widgets_title: "Widgets d'écran d'accueil",
      feature_widgets_desc:
        "Ajoutez le compte à rebours directement sur votre écran d'accueil, en deux tailles, pour le voir sans ouvrir l'application.",
      feature_personalize_title: "Personnalisation",
      feature_personalize_desc:
        "Choisissez votre décor de fond, la densité de neige et l'heure du rappel pour que l'application vous ressemble.",
      faq_title: "Questions fréquentes",
      faq_sub: "Vous ne trouvez pas votre réponse ? Consultez la section contact ci-dessous.",
      faq_q1: "Qu'est-ce que Christmas Countdown 2026 ?",
      faq_a1:
        "C'est une application de compte à rebours festive : un compte à rebours en direct jusqu'à Noël, un calendrier de l'Avent quotidien, un lecteur de musique de Noël, une liste de souhaits et des widgets pour l'écran d'accueil.",
      faq_q2: "L'application est-elle gratuite ?",
      faq_a2:
        "Oui, elle est gratuite au téléchargement et à l'utilisation. Elle est financée par la publicité, sur laquelle vous pouvez en savoir plus dans notre Politique de confidentialité.",
      faq_q3: "Fonctionne-t-elle sans connexion internet ?",
      faq_a3:
        "Le compte à rebours, le calendrier de l'Avent et la liste de souhaits fonctionnent entièrement hors ligne. Le lecteur de musique diffuse les titres en ligne, mais met en cache les derniers titres écoutés pour pouvoir continuer à les écouter hors ligne.",
      faq_q4: "Comment fonctionne le calendrier de l'Avent ?",
      faq_a4:
        "Chaque jour, du 1er au 24 décembre, débloque une nouvelle porte avec une petite surprise. Vous pouvez activer un rappel quotidien pour ne manquer aucun jour.",
      faq_q5: "Pourquoi vois-je des publicités dans l'application ?",
      faq_a5:
        "Les publicités (diffusées via Google AdMob) nous permettent de garder l'application entièrement gratuite. Si vous êtes dans l'UE/au Royaume-Uni, une demande de consentement s'affichera à la première ouverture, et vous pouvez gérer la personnalisation des publicités à tout moment depuis les réglages de votre appareil.",
      faq_q6: "Quelles données l'application collecte-t-elle sur moi ?",
      faq_a6:
        "Il n'y a ni compte ni inscription, et nous n'exploitons aucun serveur stockant un profil vous concernant. Certaines données techniques et anonymes sont traitées par nos prestataires de publicité et de notifications push — voir la Politique de confidentialité pour le détail complet.",
      faq_q7: "Comment ajouter le widget à l'écran d'accueil ?",
      faq_a7:
        "Appuyez longuement sur une zone vide de votre écran d'accueil, choisissez Widgets, trouvez « Christmas Countdown » et faites-le glisser sur votre écran.",
      faq_q8: "Comment activer ou désactiver les notifications ?",
      faq_a8:
        "Ouvrez l'écran Réglages de l'application pour gérer le rappel quotidien de l'Avent, ou gérez les autorisations de notification depuis les réglages système de votre appareil à tout moment.",
      faq_q9: "Quelles langues l'application prend-elle en charge ?",
      faq_a9:
        "Anglais, espagnol, français, allemand, italien et portugais. L'application suit automatiquement la langue de votre appareil.",
      contact_title: "Besoin d'aide ?",
      contact_sub: "Nous lisons chaque e-mail personnellement — écrivez-nous quand vous voulez.",
      contact_cta: "Écrire à tostorifapps@proton.me",
    },
    privacy: {
      title: "Politique de confidentialité",
      updated_label: "Dernière mise à jour",
      intro_p1:
        "Cette Politique de confidentialité explique comment Christmas Countdown 2026 (« l'Application », « nous ») traite les informations lorsque vous l'utilisez.",
      intro_p2:
        "L'Application fonctionne sans compte, et nous n'exploitons aucun serveur stockant un profil personnel vous concernant. Certains traitements décrits ci-dessous sont effectués par des services tiers dont dépend l'Application, tels que la publicité et les notifications push.",
      s1_title: "1. Responsable du traitement",
      s1_p1:
        "L'Application est publiée par TostoApps, une équipe de développement indépendante. Pour toute question ou demande relative à la confidentialité, contactez-nous à tostorifapps@proton.me.",
      s2_title: "2. Informations traitées par l'Application",
      s2_li_prefs:
        "Préférences locales (thème, densité de neige, décor de fond, heure du rappel, langue) — stockées uniquement sur votre appareil, jamais transmises.",
      s2_li_wishlist:
        "Éléments de la liste de souhaits et progression du calendrier de l'Avent — également stockés uniquement sur votre appareil.",
      s2_li_push:
        "Identifiant de notification push — si vous autorisez les notifications push, notre prestataire OneSignal attribue à votre appareil un identifiant d'abonnement anonyme pour délivrer les messages.",
      s2_li_ads:
        "Identifiants publicitaires — lorsque vous donnez votre consentement (ou lorsque la loi ne l'exige pas), Google AdMob peut traiter l'identifiant publicitaire de votre appareil et des données techniques associées pour afficher et mesurer les publicités.",
      s2_li_logs:
        "Journaux de serveur basiques — la diffusion de musique de Noël génère des journaux de serveur web standards (adresse IP, horodatage), utilisés uniquement à des fins de sécurité et opérationnelles.",
      s3_title: "3. Services tiers utilisés",
      s3_li_admob:
        "Google AdMob / Google Mobile Ads SDK — affiche des publicités dans l'Application et, sous réserve de votre consentement (recueilli via la User Messaging Platform de Google), peut les personnaliser. Voir la Politique de confidentialité de Google sur policies.google.com/privacy.",
      s3_li_onesignal:
        "OneSignal — délivre les notifications push que vous choisissez d'activer. Voir la Politique de confidentialité de OneSignal sur onesignal.com/privacy_policy.",
      s3_li_att:
        "App Tracking Transparency d'Apple (iOS) — avant d'utiliser tout identifiant lié au suivi sur iOS, l'Application demande votre autorisation via l'invite système d'Apple. Vous pouvez modifier votre réponse à tout moment dans Réglages → Confidentialité → Suivi.",
      s3_li_store:
        "Votre magasin d'applications (Google Play / App Store) — l'installation et les avis sont gérés selon leurs propres politiques de confidentialité.",
      s4_title: "4. Vos choix et droits",
      s4_p1:
        "Vous pouvez à tout moment désactiver la personnalisation des publicités et retirer l'autorisation de notification depuis les réglages de votre appareil, et supprimer toutes les données locales de l'application simplement en la désinstallant. Conformément au RGPD et aux lois similaires, vous pouvez également demander l'accès, la rectification, la suppression ou vous opposer au traitement effectué par les tiers mentionnés ci-dessus — le plus rapide est d'écrire à tostorifapps@proton.me, et nous vous indiquerons le bon canal si une demande doit être adressée directement à un tiers.",
      s5_title: "5. Confidentialité des mineurs",
      s5_p1:
        "L'Application ne s'adresse pas aux mineurs, et nous ne collectons pas sciemment de données personnelles les concernant. Si vous pensez qu'un mineur a fourni des données via l'un des services tiers mentionnés, contactez-nous et nous y remédierons.",
      s6_title: "6. Transferts internationaux de données",
      s6_p1:
        "Certains tiers mentionnés ci-dessus (Google, OneSignal) peuvent traiter des données en dehors de votre pays, selon leurs propres garanties, telles que les clauses contractuelles types. Consultez leurs politiques de confidentialité pour plus de détails.",
      s7_title: "7. Conservation des données",
      s7_p1:
        "Nous ne conservons aucune donnée personnelle sur nos propres serveurs, puisque nous n'en exploitons aucun. Les données détenues par les prestataires tiers sont conservées selon leurs propres politiques, mentionnées ci-dessus.",
      s8_title: "8. Modifications de cette politique",
      s8_p1:
        "Nous pouvons occasionnellement mettre à jour cette Politique de confidentialité pour refléter des changements dans l'Application ou dans la loi applicable. La date de « Dernière mise à jour » ci-dessus reflète toujours la révision la plus récente.",
      s9_title: "9. Contact",
      s9_p1:
        "Les questions, demandes ou réclamations concernant cette Politique de confidentialité peuvent être envoyées à tostorifapps@proton.me.",
    },
    terms: {
      title: "Conditions d'utilisation",
      updated_label: "Dernière mise à jour",
      intro_p1:
        "Ces Conditions d'utilisation (les « Conditions ») régissent votre utilisation de Christmas Countdown 2026 (l'« Application »). En téléchargeant, installant ou utilisant l'Application, vous acceptez ces Conditions — si vous n'êtes pas d'accord, veuillez ne pas utiliser l'Application.",
      s1_title: "1. L'Application",
      s1_p1:
        "L'Application propose un compte à rebours de Noël, un calendrier de l'Avent, un lecteur de musique de Noël, une liste de souhaits et des widgets d'écran d'accueil, destinés à un divertissement personnel et non commercial.",
      s2_title: "2. Licence",
      s2_p1:
        "Nous vous accordons une licence limitée, personnelle, non exclusive et incessible pour installer et utiliser l'Application sur les appareils que vous possédez ou contrôlez, pour votre usage personnel, sous réserve des présentes Conditions et de celles du magasin depuis lequel vous l'avez téléchargée (Google Play / App Store).",
      s3_title: "3. Utilisation acceptable",
      s3_p1:
        "Vous vous engagez à ne pas décompiler, désassembler ou extraire le code source de l'Application, sauf lorsque la loi l'autorise expressément ; à ne pas utiliser l'Application à des fins illicites ; à ne pas interférer avec ses publicités, notifications ou serveurs ; et à ne pas faire un usage abusif de l'Application susceptible de la désactiver, de la surcharger ou de l'endommager.",
      s4_title: "4. Contenu et propriété intellectuelle",
      s4_p1:
        "L'Application ainsi que son design, ses graphismes, illustrations, sons et textes appartiennent à leurs auteurs ou concédants respectifs et sont protégés par le droit de la propriété intellectuelle. La musique diffusée dans l'Application est fournie selon les conditions indiquées dans l'Application elle-même ; vous ne pouvez pas l'extraire, la redistribuer ni la revendre séparément de l'Application.",
      s5_title: "5. Publicité et services tiers",
      s5_p1:
        "L'Application est financée par la publicité diffusée via Google AdMob, et utilise OneSignal pour délivrer des notifications push facultatives. Votre utilisation des publicités et notifications est également soumise aux conditions propres de ces prestataires. Nous ne sommes pas responsables du contenu des publicités tierces.",
      s6_title: "6. Absence de garantie",
      s6_p1:
        "L'Application est fournie « telle quelle » et « selon disponibilité », sans garantie d'aucune sorte, expresse ou implicite, y compris d'adéquation à un usage particulier ou de fonctionnement ininterrompu et sans erreur. Les dates du compte à rebours et le contenu du calendrier de l'Avent sont fournis à des fins de divertissement.",
      s7_title: "7. Limitation de responsabilité",
      s7_p1:
        "Dans toute la mesure permise par la loi, nous ne serons pas responsables des dommages indirects, accessoires ou consécutifs résultant de votre utilisation, ou de votre impossibilité d'utiliser, l'Application.",
      s8_title: "8. Modifications",
      s8_p1:
        "Nous pouvons mettre à jour l'Application ou ces Conditions à tout moment. Continuer à utiliser l'Application après une mise à jour vaut acceptation des Conditions révisées ; la date de « Dernière mise à jour » ci-dessus reflète la version la plus récente.",
      s9_title: "9. Résiliation",
      s9_p1:
        "Nous pouvons suspendre ou interrompre l'Application, ou votre accès à celle-ci, à tout moment — par exemple pour se conformer à la politique d'un magasin ou à la loi applicable.",
      s10_title: "10. Droit applicable",
      s10_p1:
        "Les présentes Conditions sont régies par le droit espagnol et le droit de l'Union européenne, sans préjudice des droits impératifs de protection des consommateurs dont vous pourriez bénéficier en vertu de la loi de votre pays de résidence.",
      s11_title: "11. Contact",
      s11_p1: "Les questions concernant ces Conditions peuvent être envoyées à tostorifapps@proton.me.",
    },
  },

  de: {
    common: {
      nav_home: "Start",
      nav_faq: "FAQ",
      nav_privacy: "Datenschutzerklärung",
      nav_terms: "Nutzungsbedingungen",
      footer_contact: "Kontakt",
      footer_rights: "© {year} TostoApps. Alle Rechte vorbehalten.",
      back_home: "← Zurück zur Startseite",
    },
    home: {
      hero_kicker: "Support & Informationen",
      hero_title: "Christmas Countdown 2026",
      hero_tagline:
        "Ein gemütlicher Countdown bis Weihnachten mit Adventskalender, Weihnachtsmusik, Wunschliste und Homescreen-Widgets. Diese Seite beantwortet häufige Fragen und verlinkt zu unserer Datenschutzerklärung und den Nutzungsbedingungen.",
      features_title: "Das steckt in der App",
      features_sub: "Ein kurzer Überblick vor den FAQ unten.",
      feature_countdown_title: "Live-Countdown",
      feature_countdown_desc:
        "Ein Countdown im Klappzahlen-Stil bis zum 25. Dezember, immer sichtbar auf Homescreen und Sperrbildschirm.",
      feature_advent_title: "Adventskalender",
      feature_advent_desc:
        "Ein Türchen pro Tag vom 1. bis 24. Dezember, jeweils mit einer kleinen Überraschung und optionaler täglicher Erinnerung.",
      feature_music_title: "Weihnachtsmusik",
      feature_music_desc:
        "Eine Playlist mit Weihnachtsliedern zum Streamen, wobei zuletzt gehörte Titel für die Offline-Wiedergabe zwischengespeichert werden.",
      feature_wishlist_title: "Wunschliste",
      feature_wishlist_desc:
        "Behalte die Geschenke im Blick, die du dir wünschst oder verschenken möchtest — alles an einem Ort.",
      feature_widgets_title: "Homescreen-Widgets",
      feature_widgets_desc:
        "Füge den Countdown direkt zu deinem Homescreen hinzu, in zwei Größen, damit er ohne Öffnen der App sichtbar ist.",
      feature_personalize_title: "Personalisierung",
      feature_personalize_desc:
        "Wähle Hintergrundszene, Schneedichte und Erinnerungszeit, damit sich die App wie deine eigene anfühlt.",
      faq_title: "Häufig gestellte Fragen",
      faq_sub: "Deine Antwort nicht gefunden? Scrolle zum Kontaktbereich weiter unten.",
      faq_q1: "Was ist Christmas Countdown 2026?",
      faq_a1:
        "Es ist eine festliche Countdown-App für die Weihnachtszeit: ein Live-Countdown bis Weihnachten, ein täglicher Adventskalender, ein Weihnachtsmusik-Player, eine Wunschliste und Homescreen-Widgets.",
      faq_q2: "Ist die App kostenlos?",
      faq_a2:
        "Ja, die App ist kostenlos zum Herunterladen und Nutzen. Sie finanziert sich über Werbung — mehr dazu in unserer Datenschutzerklärung.",
      faq_q3: "Funktioniert sie ohne Internetverbindung?",
      faq_a3:
        "Countdown, Adventskalender und Wunschliste funktionieren vollständig offline. Der Musikplayer streamt Titel online, speichert aber zuletzt gespielte Titel zwischen, damit du danach offline weiterhören kannst.",
      faq_q4: "Wie funktioniert der Adventskalender?",
      faq_a4:
        "Jeden Tag vom 1. bis 24. Dezember wird ein neues Türchen mit einer kleinen Überraschung freigeschaltet. Du kannst eine tägliche Erinnerung aktivieren, damit du keinen Tag verpasst.",
      faq_q5: "Warum sehe ich Werbung in der App?",
      faq_a5:
        "Werbung (über Google AdMob ausgeliefert) ermöglicht es uns, die App komplett kostenlos zu halten. In der EU/UK erscheint beim ersten Öffnen ein Einwilligungsdialog, und du kannst die Anzeigenpersonalisierung jederzeit in den Geräteeinstellungen verwalten.",
      faq_q6: "Welche Daten sammelt die App über mich?",
      faq_a6:
        "Es gibt kein Konto und keine Registrierung, und wir betreiben keine Server, die ein Profil über dich speichern. Einige anonyme, technische Daten werden von unseren Werbe- und Push-Benachrichtigungsanbietern verarbeitet — Details dazu in der Datenschutzerklärung.",
      faq_q7: "Wie füge ich das Homescreen-Widget hinzu?",
      faq_a7:
        "Halte einen leeren Bereich deines Homescreens gedrückt, wähle Widgets, suche „Christmas Countdown“ und ziehe es auf deinen Bildschirm.",
      faq_q8: "Wie schalte ich Benachrichtigungen ein oder aus?",
      faq_a8:
        "Öffne die Einstellungen der App, um die tägliche Advents-Erinnerung zu steuern, oder verwalte die Benachrichtigungsberechtigungen jederzeit in den Systemeinstellungen deines Geräts.",
      faq_q9: "Welche Sprachen unterstützt die App?",
      faq_a9:
        "Englisch, Spanisch, Französisch, Deutsch, Italienisch und Portugiesisch. Die App folgt automatisch der Sprache deines Geräts.",
      contact_title: "Brauchst du noch Hilfe?",
      contact_sub: "Wir lesen jede E-Mail persönlich — schreib uns jederzeit.",
      contact_cta: "An tostorifapps@proton.me schreiben",
    },
    privacy: {
      title: "Datenschutzerklärung",
      updated_label: "Zuletzt aktualisiert",
      intro_p1:
        "Diese Datenschutzerklärung erklärt, wie Christmas Countdown 2026 („die App“, „wir“) Informationen verarbeitet, wenn du sie nutzt.",
      intro_p2:
        "Die App funktioniert ohne Konto, und wir betreiben keine Server, die ein persönliches Profil über dich speichern. Ein Teil der unten beschriebenen Verarbeitung erfolgt durch Drittanbieterdienste, auf die die App angewiesen ist, etwa Werbung und Push-Benachrichtigungen.",
      s1_title: "1. Verantwortliche Stelle",
      s1_p1:
        "Die App wird von TostoApps, einem unabhängigen Entwicklerteam, veröffentlicht. Bei Fragen oder Anliegen zum Datenschutz erreichst du uns unter tostorifapps@proton.me.",
      s2_title: "2. Informationen, die die App verarbeitet",
      s2_li_prefs:
        "Lokale Einstellungen (Design, Schneedichte, Hintergrundszene, Erinnerungszeit, Sprache) — nur auf deinem Gerät gespeichert, niemals an uns übermittelt.",
      s2_li_wishlist:
        "Einträge der Wunschliste und Fortschritt des Adventskalenders — ebenfalls nur auf deinem Gerät gespeichert.",
      s2_li_push:
        "Push-Benachrichtigungs-ID — wenn du Push-Benachrichtigungen erlaubst, weist unser Anbieter OneSignal deinem Gerät eine anonyme Abonnement-ID zur Zustellung von Nachrichten zu.",
      s2_li_ads:
        "Werbekennungen — bei erteilter Einwilligung (oder wo dies gesetzlich nicht erforderlich ist) kann Google AdMob die Werbe-ID deines Geräts und zugehörige technische Daten verarbeiten, um Anzeigen zu zeigen und zu messen.",
      s2_li_logs:
        "Grundlegende Server-Logs — das Streamen von Weihnachtsmusik erzeugt übliche Webserver-Logs (z. B. IP-Adresse und Zeitstempel), die nur zu Sicherheits- und Betriebszwecken verwendet werden.",
      s3_title: "3. Von uns genutzte Drittanbieterdienste",
      s3_li_admob:
        "Google AdMob / Google Mobile Ads SDK — zeigt Anzeigen in der App und kann sie, vorbehaltlich deiner über die User Messaging Platform von Google eingeholten Einwilligung, personalisieren. Siehe die Datenschutzerklärung von Google unter policies.google.com/privacy.",
      s3_li_onesignal:
        "OneSignal — stellt die Push-Benachrichtigungen zu, die du aktivierst. Siehe die Datenschutzerklärung von OneSignal unter onesignal.com/privacy_policy.",
      s3_li_att:
        "Apple App Tracking Transparency (iOS) — bevor eine trackingbezogene Kennung unter iOS verwendet wird, fragt die App über den Systemdialog von Apple um Erlaubnis. Du kannst deine Antwort jederzeit unter Einstellungen → Datenschutz → Tracking ändern.",
      s3_li_store:
        "Dein App Store (Google Play / App Store) — Installation und Bewertungen unterliegen deren eigenen Datenschutzerklärungen.",
      s4_title: "4. Deine Wahlmöglichkeiten und Rechte",
      s4_p1:
        "Du kannst die Anzeigenpersonalisierung jederzeit in den Geräteeinstellungen deaktivieren und die Benachrichtigungsberechtigung widerrufen, und alle lokalen App-Daten einfach durch Deinstallation entfernen. Nach DSGVO und ähnlichen Gesetzen kannst du außerdem Auskunft, Berichtigung, Löschung verlangen oder der Verarbeitung durch die oben genannten Dritten widersprechen — am schnellsten geht das per E-Mail an tostorifapps@proton.me; wir verweisen dich an den richtigen Kanal, falls eine Anfrage direkt an einen Dritten gerichtet werden muss.",
      s5_title: "5. Datenschutz für Kinder",
      s5_p1:
        "Die App richtet sich nicht an Kinder, und wir erheben wissentlich keine personenbezogenen Daten von Kindern. Solltest du der Ansicht sein, dass ein Kind über einen der oben genannten Drittanbieterdienste Daten bereitgestellt hat, kontaktiere uns bitte — wir kümmern uns darum.",
      s6_title: "6. Internationale Datenübermittlungen",
      s6_p1:
        "Einige der oben genannten Dritten (Google, OneSignal) können Daten außerhalb deines Landes verarbeiten, unter eigenen Garantien wie Standardvertragsklauseln. Details findest du in deren Datenschutzerklärungen.",
      s7_title: "7. Datenspeicherung",
      s7_p1:
        "Wir speichern keine personenbezogenen Daten auf eigenen Servern, da wir keine betreiben. Bei Drittanbietern gespeicherte Daten werden gemäß deren eigenen, oben verlinkten Richtlinien aufbewahrt.",
      s8_title: "8. Änderungen dieser Erklärung",
      s8_p1:
        "Wir können diese Datenschutzerklärung gelegentlich aktualisieren, um Änderungen an der App oder geltendem Recht widerzuspiegeln. Das Datum „Zuletzt aktualisiert“ oben zeigt immer die neueste Fassung.",
      s9_title: "9. Kontakt",
      s9_p1:
        "Fragen, Anfragen oder Beschwerden zu dieser Datenschutzerklärung kannst du an tostorifapps@proton.me senden.",
    },
    terms: {
      title: "Nutzungsbedingungen",
      updated_label: "Zuletzt aktualisiert",
      intro_p1:
        "Diese Nutzungsbedingungen („Bedingungen“) regeln deine Nutzung von Christmas Countdown 2026 (die „App“). Durch das Herunterladen, Installieren oder Nutzen der App stimmst du diesen Bedingungen zu — falls nicht, nutze die App bitte nicht.",
      s1_title: "1. Die App",
      s1_p1:
        "Die App bietet einen Weihnachts-Countdown, einen Adventskalender, einen Weihnachtsmusik-Player, eine Wunschliste und Homescreen-Widgets für persönliche, nicht-kommerzielle Unterhaltung.",
      s2_title: "2. Lizenz",
      s2_p1:
        "Wir gewähren dir eine beschränkte, persönliche, nicht-exklusive und nicht übertragbare Lizenz, die App auf Geräten zu installieren und zu nutzen, die dir gehören oder die du kontrollierst, für deinen persönlichen Gebrauch, vorbehaltlich dieser Bedingungen sowie der Bedingungen des Stores, aus dem du sie heruntergeladen hast (Google Play / App Store).",
      s3_title: "3. Zulässige Nutzung",
      s3_p1:
        "Du verpflichtest dich, den Quellcode der App nicht zurückzuentwickeln, zu dekompilieren oder zu extrahieren, außer soweit das Gesetz dies ausdrücklich erlaubt; die App nicht für rechtswidrige Zwecke zu nutzen; ihre Anzeigen, Benachrichtigungen oder Server nicht zu stören; und die App nicht missbräuchlich zu nutzen, sodass sie deaktiviert, überlastet oder beeinträchtigt werden könnte.",
      s4_title: "4. Inhalte und geistiges Eigentum",
      s4_p1:
        "Die App sowie ihr Design, Grafiken, Illustrationen, Töne und Texte gehören ihren jeweiligen Urhebern oder Lizenzgebern und sind durch Gesetze zum geistigen Eigentum geschützt. In der App gestreamte Musik wird gemäß den in der App selbst genannten Bedingungen bereitgestellt; du darfst sie nicht getrennt von der App extrahieren, weiterverbreiten oder weiterverkaufen.",
      s5_title: "5. Werbung und Drittanbieterdienste",
      s5_p1:
        "Die App finanziert sich über Werbung, die über Google AdMob ausgeliefert wird, und nutzt OneSignal für optionale Push-Benachrichtigungen. Deine Nutzung von Anzeigen und Benachrichtigungen unterliegt auch den eigenen Bedingungen dieser Anbieter. Für den Inhalt von Drittanbieter-Anzeigen übernehmen wir keine Verantwortung.",
      s6_title: "6. Keine Gewährleistung",
      s6_p1:
        "Die App wird „wie besehen“ und „wie verfügbar“ bereitgestellt, ohne Gewährleistung jeglicher Art, weder ausdrücklich noch stillschweigend, einschließlich der Eignung für einen bestimmten Zweck oder eines unterbrechungs- und fehlerfreien Betriebs. Countdown-Daten und Inhalte des Adventskalenders dienen der Unterhaltung.",
      s7_title: "7. Haftungsbeschränkung",
      s7_p1:
        "Soweit gesetzlich zulässig, haften wir nicht für indirekte, beiläufig entstandene oder Folgeschäden, die sich aus deiner Nutzung der App oder der Unmöglichkeit ihrer Nutzung ergeben.",
      s8_title: "8. Änderungen",
      s8_p1:
        "Wir können die App oder diese Bedingungen jederzeit aktualisieren. Die weitere Nutzung der App nach einer Aktualisierung gilt als Zustimmung zu den überarbeiteten Bedingungen; das Datum „Zuletzt aktualisiert“ oben zeigt die neueste Fassung.",
      s9_title: "9. Kündigung",
      s9_p1:
        "Wir können die App oder deinen Zugang dazu jederzeit aussetzen oder einstellen — etwa um eine Store-Richtlinie oder geltendes Recht einzuhalten.",
      s10_title: "10. Anwendbares Recht",
      s10_p1:
        "Diese Bedingungen unterliegen dem Recht Spaniens und der Europäischen Union, unbeschadet zwingender verbraucherschützender Rechte, die dir nach dem Recht deines Wohnsitzlandes zustehen können.",
      s11_title: "11. Kontakt",
      s11_p1: "Fragen zu diesen Bedingungen kannst du an tostorifapps@proton.me senden.",
    },
  },

  it: {
    common: {
      nav_home: "Home",
      nav_faq: "FAQ",
      nav_privacy: "Informativa sulla privacy",
      nav_terms: "Termini",
      footer_contact: "Contatto",
      footer_rights: "© {year} TostoApps. Tutti i diritti riservati.",
      back_home: "← Torna alla home",
    },
    home: {
      hero_kicker: "Assistenza e informazioni",
      hero_title: "Christmas Countdown 2026",
      hero_tagline:
        "Un conto alla rovescia natalizio con calendario dell'Avvento, musica di Natale, lista dei desideri e widget per la schermata home. Questa pagina risponde alle domande più comuni e rimanda alla nostra Informativa sulla privacy e ai Termini.",
      features_title: "Cosa trovi nell'app",
      features_sub: "Una panoramica veloce prima delle domande frequenti qui sotto.",
      feature_countdown_title: "Conto alla rovescia live",
      feature_countdown_desc:
        "Un conto alla rovescia in stile flip-clock fino al 25 dicembre, sempre visibile sulla schermata home e di blocco.",
      feature_advent_title: "Calendario dell'Avvento",
      feature_advent_desc:
        "Una casella al giorno dal 1° al 24 dicembre, ciascuna con una piccola sorpresa e un promemoria giornaliero opzionale.",
      feature_music_title: "Musica di Natale",
      feature_music_desc:
        "Una playlist di canzoni natalizie in streaming, con gli ultimi brani ascoltati salvati in cache per l'ascolto offline.",
      feature_wishlist_title: "Lista dei desideri",
      feature_wishlist_desc:
        "Tieni traccia dei regali che speri di ricevere o che pensi di fare, tutto in un unico posto.",
      feature_widgets_title: "Widget per la schermata home",
      feature_widgets_desc:
        "Aggiungi il conto alla rovescia direttamente sulla schermata home, in due dimensioni, per vederlo senza aprire l'app.",
      feature_personalize_title: "Personalizzazione",
      feature_personalize_desc:
        "Scegli la scena di sfondo, la densità della neve e l'orario del promemoria per rendere l'app davvero tua.",
      faq_title: "Domande frequenti",
      faq_sub: "Non trovi la tua risposta? Scorri fino alla sezione contatti qui sotto.",
      faq_q1: "Cos'è Christmas Countdown 2026?",
      faq_a1:
        "È un'app di conto alla rovescia natalizio: un conto alla rovescia live fino a Natale, un calendario dell'Avvento giornaliero, un lettore di musica natalizia, una lista dei desideri e widget per la schermata home.",
      faq_q2: "L'app è gratuita?",
      faq_a2:
        "Sì, è gratuita da scaricare e utilizzare. È sostenuta dalla pubblicità, di cui puoi leggere di più nella nostra Informativa sulla privacy.",
      faq_q3: "Funziona senza connessione a internet?",
      faq_a3:
        "Il conto alla rovescia, il calendario dell'Avvento e la lista dei desideri funzionano completamente offline. Il lettore musicale trasmette i brani online, ma memorizza in cache gli ultimi ascoltati per continuare ad ascoltarli offline.",
      faq_q4: "Come funziona il calendario dell'Avvento?",
      faq_a4:
        "Ogni giorno, dal 1° al 24 dicembre, si sblocca una nuova casella con una piccola sorpresa. Puoi attivare un promemoria giornaliero per non perdere nessun giorno.",
      faq_q5: "Perché vedo pubblicità nell'app?",
      faq_a5:
        "Gli annunci (erogati tramite Google AdMob) ci permettono di mantenere l'app completamente gratuita. Se ti trovi nell'UE/Regno Unito, vedrai una richiesta di consenso al primo avvio, e puoi gestire la personalizzazione degli annunci in qualsiasi momento dalle impostazioni del tuo dispositivo.",
      faq_q6: "Quali dati raccoglie l'app su di me?",
      faq_a6:
        "Non c'è account né registrazione, e non gestiamo server che conservano un profilo su di te. Alcuni dati tecnici e anonimi vengono trattati dai nostri fornitori di pubblicità e notifiche push — consulta l'Informativa sulla privacy per i dettagli completi.",
      faq_q7: "Come aggiungo il widget alla schermata home?",
      faq_a7:
        "Tieni premuto su un'area vuota della schermata home, scegli Widget, cerca \"Christmas Countdown\" e trascinalo sullo schermo.",
      faq_q8: "Come attivo o disattivo le notifiche?",
      faq_a8:
        "Apri la schermata Impostazioni dell'app per gestire il promemoria giornaliero dell'Avvento, oppure gestisci i permessi di notifica dalle impostazioni di sistema del dispositivo in qualsiasi momento.",
      faq_q9: "Quali lingue supporta l'app?",
      faq_a9:
        "Inglese, spagnolo, francese, tedesco, italiano e portoghese. L'app segue automaticamente la lingua del tuo dispositivo.",
      contact_title: "Hai ancora bisogno di aiuto?",
      contact_sub: "Leggiamo personalmente ogni email — scrivici quando vuoi.",
      contact_cta: "Scrivi a tostorifapps@proton.me",
    },
    privacy: {
      title: "Informativa sulla privacy",
      updated_label: "Ultimo aggiornamento",
      intro_p1:
        "Questa Informativa sulla privacy spiega come Christmas Countdown 2026 (\"l'App\", \"noi\") tratta le informazioni quando la utilizzi.",
      intro_p2:
        "L'App funziona senza bisogno di un account, e non gestiamo server che conservano un profilo personale su di te. Parte del trattamento descritto di seguito è svolto da servizi di terze parti da cui l'App dipende, come pubblicità e notifiche push.",
      s1_title: "1. Titolare del trattamento",
      s1_p1:
        "L'App è pubblicata da TostoApps, un team di sviluppo indipendente. Per qualsiasi domanda o richiesta sulla privacy, scrivici a tostorifapps@proton.me.",
      s2_title: "2. Informazioni trattate dall'App",
      s2_li_prefs:
        "Preferenze locali (tema, densità della neve, scena di sfondo, orario del promemoria, lingua) — memorizzate solo sul tuo dispositivo, mai inviate a noi.",
      s2_li_wishlist:
        "Voci della lista dei desideri e progresso del calendario dell'Avvento — anch'essi memorizzati solo sul tuo dispositivo.",
      s2_li_push:
        "Identificativo per le notifiche push — se consenti le notifiche push, il nostro fornitore OneSignal assegna al tuo dispositivo un ID di sottoscrizione anonimo per recapitare i messaggi.",
      s2_li_ads:
        "Identificativi pubblicitari — quando presti il consenso (o quando la legge non lo richiede), Google AdMob può trattare l'ID pubblicitario del tuo dispositivo e dati tecnici correlati per mostrare e misurare gli annunci.",
      s2_li_logs:
        "Log di base del server — lo streaming della musica natalizia genera log standard del server web (come indirizzo IP e timestamp), usati solo per finalità di sicurezza e operative.",
      s3_title: "3. Servizi di terze parti utilizzati",
      s3_li_admob:
        "Google AdMob / Google Mobile Ads SDK — mostra annunci nell'App e, previo tuo consenso (raccolto tramite la User Messaging Platform di Google), può personalizzarli. Consulta l'Informativa sulla privacy di Google su policies.google.com/privacy.",
      s3_li_onesignal:
        "OneSignal — recapita le notifiche push che scegli di attivare. Consulta l'Informativa sulla privacy di OneSignal su onesignal.com/privacy_policy.",
      s3_li_att:
        "App Tracking Transparency di Apple (iOS) — prima di utilizzare qualsiasi identificativo legato al tracciamento su iOS, l'App richiede il tuo permesso tramite l'avviso di sistema di Apple. Puoi modificare la tua scelta in qualsiasi momento in Impostazioni → Privacy → Tracciamento.",
      s3_li_store:
        "Il tuo store di applicazioni (Google Play / App Store) — installazione e recensioni sono gestite secondo le loro rispettive informative sulla privacy.",
      s4_title: "4. Le tue scelte e i tuoi diritti",
      s4_p1:
        "Puoi disattivare la personalizzazione degli annunci e revocare il permesso di notifica dalle impostazioni del tuo dispositivo in qualsiasi momento, e rimuovere tutti i dati locali dell'app semplicemente disinstallandola. In base al GDPR e a leggi simili, puoi anche richiedere accesso, rettifica, cancellazione, oppure opporti al trattamento svolto dalle terze parti sopra indicate — il modo più rapido è scrivere a tostorifapps@proton.me, e ti indirizzeremo al canale giusto se una richiesta deve essere rivolta direttamente a una terza parte.",
      s5_title: "5. Privacy dei minori",
      s5_p1:
        "L'App non è rivolta ai minori, e non raccogliamo consapevolmente dati personali di minori. Se ritieni che un minore abbia fornito dati tramite uno dei servizi di terze parti sopra indicati, contattaci e provvederemo.",
      s6_title: "6. Trasferimenti internazionali di dati",
      s6_p1:
        "Alcune delle terze parti sopra indicate (Google, OneSignal) possono trattare dati al di fuori del tuo paese, secondo proprie garanzie come le Clausole Contrattuali Standard. Consulta le loro informative sulla privacy per i dettagli.",
      s7_title: "7. Conservazione dei dati",
      s7_p1:
        "Non conserviamo dati personali su nostri server, poiché non ne gestiamo alcuno. I dati detenuti dai fornitori terzi sono conservati secondo le loro rispettive politiche, collegate sopra.",
      s8_title: "8. Modifiche a questa informativa",
      s8_p1:
        "Potremmo aggiornare occasionalmente questa Informativa sulla privacy per riflettere modifiche all'App o alla legge applicabile. La data \"Ultimo aggiornamento\" sopra indicata riflette sempre la revisione più recente.",
      s9_title: "9. Contatto",
      s9_p1:
        "Domande, richieste o reclami relativi a questa Informativa sulla privacy possono essere inviati a tostorifapps@proton.me.",
    },
    terms: {
      title: "Termini di servizio",
      updated_label: "Ultimo aggiornamento",
      intro_p1:
        "Questi Termini di servizio (i \"Termini\") disciplinano l'uso di Christmas Countdown 2026 (l'\"App\"). Scaricando, installando o utilizzando l'App, accetti questi Termini — se non sei d'accordo, ti preghiamo di non utilizzare l'App.",
      s1_title: "1. L'App",
      s1_p1:
        "L'App offre un conto alla rovescia natalizio, un calendario dell'Avvento, un lettore di musica natalizia, una lista dei desideri e widget per la schermata home, pensati per intrattenimento personale e non commerciale.",
      s2_title: "2. Licenza",
      s2_p1:
        "Ti concediamo una licenza limitata, personale, non esclusiva e non trasferibile per installare e utilizzare l'App sui dispositivi che possiedi o controlli, per uso personale, soggetta a questi Termini e a quelli dello store da cui l'hai scaricata (Google Play / App Store).",
      s3_title: "3. Uso consentito",
      s3_p1:
        "Ti impegni a non decompilare, decodificare o estrarre il codice sorgente dell'App, salvo quando la legge lo consenta espressamente; a non utilizzare l'App per scopi illeciti; a non interferire con i suoi annunci, le notifiche o i server; e a non fare un uso improprio dell'App che possa disabilitarla, sovraccaricarla o comprometterla.",
      s4_title: "4. Contenuti e proprietà intellettuale",
      s4_p1:
        "L'App e il suo design, grafica, illustrazioni, suoni e testi appartengono ai rispettivi autori o licenzianti e sono protetti dalla legge sulla proprietà intellettuale. La musica trasmessa in streaming all'interno dell'App è fornita secondo i termini indicati nell'App stessa; non puoi estrarla, ridistribuirla o rivenderla separatamente dall'App.",
      s5_title: "5. Pubblicità e servizi di terze parti",
      s5_p1:
        "L'App è sostenuta dalla pubblicità erogata tramite Google AdMob, e utilizza OneSignal per recapitare notifiche push facoltative. Il tuo utilizzo di annunci e notifiche è soggetto anche ai termini propri di questi fornitori. Non siamo responsabili del contenuto degli annunci di terze parti.",
      s6_title: "6. Assenza di garanzia",
      s6_p1:
        "L'App è fornita \"così com'è\" e \"nella misura in cui disponibile\", senza garanzie di alcun tipo, espresse o implicite, inclusa l'idoneità a uno scopo particolare o un funzionamento ininterrotto e privo di errori. Le date del conto alla rovescia e i contenuti del calendario dell'Avvento sono forniti a scopo di intrattenimento.",
      s7_title: "7. Limitazione di responsabilità",
      s7_p1:
        "Nella misura massima consentita dalla legge, non saremo responsabili per danni indiretti, incidentali o consequenziali derivanti dall'uso, o dall'impossibilità di utilizzo, dell'App.",
      s8_title: "8. Modifiche",
      s8_p1:
        "Possiamo aggiornare l'App o questi Termini in qualsiasi momento. Continuare a utilizzare l'App dopo un aggiornamento implica l'accettazione dei Termini rivisti; la data \"Ultimo aggiornamento\" sopra indicata riflette la versione più recente.",
      s9_title: "9. Risoluzione",
      s9_p1:
        "Possiamo sospendere o interrompere l'App, o il tuo accesso ad essa, in qualsiasi momento — ad esempio per conformarci alla policy di uno store o alla legge applicabile.",
      s10_title: "10. Legge applicabile",
      s10_p1:
        "Questi Termini sono disciplinati dalle leggi della Spagna e dell'Unione Europea, fatti salvi i diritti inderogabili di tutela dei consumatori eventualmente spettanti in base alla legge del tuo paese di residenza.",
      s11_title: "11. Contatto",
      s11_p1: "Le domande su questi Termini possono essere inviate a tostorifapps@proton.me.",
    },
  },

  pt: {
    common: {
      nav_home: "Início",
      nav_faq: "Perguntas frequentes",
      nav_privacy: "Política de privacidade",
      nav_terms: "Termos",
      footer_contact: "Contacto",
      footer_rights: "© {year} TostoApps. Todos os direitos reservados.",
      back_home: "← Voltar ao início",
    },
    home: {
      hero_kicker: "Suporte e informações",
      hero_title: "Christmas Countdown 2026",
      hero_tagline:
        "Uma contagem decrescente acolhedora até ao Natal, com calendário do Advento, música de Natal, lista de desejos e widgets para o ecrã principal. Esta página responde às perguntas mais comuns e remete para a nossa Política de privacidade e Termos.",
      features_title: "O que a app inclui",
      features_sub: "Uma visão rápida antes das perguntas frequentes abaixo.",
      feature_countdown_title: "Contagem decrescente ao vivo",
      feature_countdown_desc:
        "Uma contagem decrescente em estilo relógio de dígitos até 25 de dezembro, sempre visível no ecrã principal e de bloqueio.",
      feature_advent_title: "Calendário do Advento",
      feature_advent_desc:
        "Uma porta por dia de 1 a 24 de dezembro, cada uma com uma pequena surpresa e um lembrete diário opcional.",
      feature_music_title: "Música de Natal",
      feature_music_desc:
        "Uma lista de músicas de Natal para ouvir em streaming, com as últimas faixas reproduzidas guardadas para ouvir offline.",
      feature_wishlist_title: "Lista de desejos",
      feature_wishlist_desc:
        "Acompanha os presentes que esperas receber ou que planeias oferecer, tudo num só lugar.",
      feature_widgets_title: "Widgets para o ecrã principal",
      feature_widgets_desc:
        "Adiciona a contagem decrescente diretamente ao teu ecrã principal, em dois tamanhos, para a veres sem abrir a app.",
      feature_personalize_title: "Personalização",
      feature_personalize_desc:
        "Escolhe o cenário de fundo, a densidade da neve e a hora do lembrete para que a app pareça mesmo tua.",
      faq_title: "Perguntas frequentes",
      faq_sub: "Não encontraste a tua resposta? Desce até à secção de contacto abaixo.",
      faq_q1: "O que é o Christmas Countdown 2026?",
      faq_a1:
        "É uma app de contagem decrescente festiva: uma contagem decrescente ao vivo até ao Natal, um calendário do Advento diário, um leitor de música de Natal, uma lista de desejos e widgets para o ecrã principal.",
      faq_q2: "A app é gratuita?",
      faq_a2:
        "Sim, é gratuita para descarregar e usar. É sustentada por publicidade, sobre a qual podes ler mais na nossa Política de privacidade.",
      faq_q3: "Funciona sem ligação à internet?",
      faq_a3:
        "A contagem decrescente, o calendário do Advento e a lista de desejos funcionam totalmente offline. O leitor de música transmite as faixas online, mas guarda em cache as últimas reproduzidas para continuares a ouvi-las offline.",
      faq_q4: "Como funciona o calendário do Advento?",
      faq_a4:
        "Todos os dias, de 1 a 24 de dezembro, desbloqueia uma nova porta com uma pequena surpresa. Podes ativar um lembrete diário para não perderes nenhum dia.",
      faq_q5: "Porque vejo anúncios na app?",
      faq_a5:
        "Os anúncios (fornecidos através do Google AdMob) são o que nos permite manter a app totalmente gratuita. Se estiveres na UE/Reino Unido, verás um pedido de consentimento na primeira abertura, e podes gerir a personalização de anúncios a qualquer momento nas definições do teu dispositivo.",
      faq_q6: "Que dados a app recolhe sobre mim?",
      faq_a6:
        "Não há conta nem registo, e não operamos servidores que guardem um perfil sobre ti. Alguns dados técnicos e anónimos são tratados pelos nossos fornecedores de publicidade e notificações push — consulta a Política de privacidade para todos os detalhes.",
      faq_q7: "Como adiciono o widget ao ecrã principal?",
      faq_a7:
        "Mantém premida uma área vazia do teu ecrã principal, escolhe Widgets, procura \"Christmas Countdown\" e arrasta-o para o ecrã.",
      faq_q8: "Como ativo ou desativo as notificações?",
      faq_a8:
        "Abre o ecrã de Definições da app para controlar o lembrete diário do Advento, ou gere as permissões de notificação nas definições do sistema do teu dispositivo a qualquer momento.",
      faq_q9: "Que idiomas a app suporta?",
      faq_a9:
        "Inglês, espanhol, francês, alemão, italiano e português. A app segue automaticamente o idioma do teu dispositivo.",
      contact_title: "Ainda precisas de ajuda?",
      contact_sub: "Lemos todos os emails pessoalmente — escreve-nos quando quiseres.",
      contact_cta: "Escrever para tostorifapps@proton.me",
    },
    privacy: {
      title: "Política de privacidade",
      updated_label: "Última atualização",
      intro_p1:
        "Esta Política de privacidade explica como o Christmas Countdown 2026 (\"a App\", \"nós\") trata as informações quando a utilizas.",
      intro_p2:
        "A App funciona sem necessidade de conta, e não operamos servidores que armazenem um perfil pessoal sobre ti. Parte do tratamento descrito abaixo é realizado por serviços de terceiros dos quais a App depende, como publicidade e notificações push.",
      s1_title: "1. Responsável pelo tratamento",
      s1_p1:
        "A App é publicada pela TostoApps, uma equipa de desenvolvimento independente. Para qualquer questão ou pedido sobre privacidade, contacta-nos em tostorifapps@proton.me.",
      s2_title: "2. Informações tratadas pela App",
      s2_li_prefs:
        "Preferências locais (tema, densidade de neve, cenário de fundo, hora do lembrete, idioma) — armazenadas apenas no teu dispositivo, nunca enviadas para nós.",
      s2_li_wishlist:
        "Itens da lista de desejos e progresso do calendário do Advento — também armazenados apenas no teu dispositivo.",
      s2_li_push:
        "Identificador de notificação push — se permitires notificações push, o nosso fornecedor OneSignal atribui ao teu dispositivo um ID de subscrição anónimo para entregar mensagens.",
      s2_li_ads:
        "Identificadores publicitários — quando dás o teu consentimento (ou quando a lei não o exige), o Google AdMob pode tratar o ID publicitário do teu dispositivo e dados técnicos relacionados para mostrar e medir anúncios.",
      s2_li_logs:
        "Registos básicos de servidor — transmitir música de Natal gera registos padrão de servidor web (como endereço IP e data/hora), usados apenas para fins de segurança e operacionais.",
      s3_title: "3. Serviços de terceiros que utilizamos",
      s3_li_admob:
        "Google AdMob / Google Mobile Ads SDK — mostra anúncios dentro da App e, sujeito ao teu consentimento (recolhido através da User Messaging Platform da Google), pode personalizá-los. Consulta a Política de privacidade da Google em policies.google.com/privacy.",
      s3_li_onesignal:
        "OneSignal — entrega as notificações push que escolhes ativar. Consulta a Política de privacidade da OneSignal em onesignal.com/privacy_policy.",
      s3_li_att:
        "App Tracking Transparency da Apple (iOS) — antes de qualquer identificador relacionado com rastreio ser usado no iOS, a App pede a tua permissão através do aviso do sistema da Apple. Podes alterar a tua resposta a qualquer momento em Definições → Privacidade → Rastreio.",
      s3_li_store:
        "A tua loja de aplicações (Google Play / App Store) — a instalação e as avaliações são geridas segundo as respetivas políticas de privacidade.",
      s4_title: "4. As tuas escolhas e direitos",
      s4_p1:
        "Podes desativar a personalização de anúncios e retirar a permissão de notificações nas definições do teu dispositivo a qualquer momento, e remover todos os dados locais da app simplesmente desinstalando-a. Ao abrigo do RGPD e leis semelhantes, também podes solicitar acesso, retificação, eliminação, ou opor-te ao tratamento realizado pelos terceiros acima indicados — a forma mais rápida é escrever para tostorifapps@proton.me, e indicaremos o canal certo caso o pedido tenha de ser dirigido diretamente a um terceiro.",
      s5_title: "5. Privacidade das crianças",
      s5_p1:
        "A App não é dirigida a crianças, e não recolhemos conscientemente dados pessoais de crianças. Se achas que uma criança forneceu dados através de um dos serviços de terceiros acima indicados, contacta-nos e trataremos do assunto.",
      s6_title: "6. Transferências internacionais de dados",
      s6_p1:
        "Alguns dos terceiros acima indicados (Google, OneSignal) podem tratar dados fora do teu país, sob as suas próprias garantias, como as Cláusulas Contratuais-Tipo. Consulta as respetivas políticas de privacidade para mais detalhes.",
      s7_title: "7. Conservação de dados",
      s7_p1:
        "Não conservamos dados pessoais nos nossos próprios servidores, uma vez que não operamos nenhum. Os dados na posse de fornecedores terceiros são conservados de acordo com as respetivas políticas, ligadas acima.",
      s8_title: "8. Alterações a esta política",
      s8_p1:
        "Podemos atualizar ocasionalmente esta Política de privacidade para refletir alterações na App ou na legislação aplicável. A data de \"Última atualização\" acima reflete sempre a revisão mais recente.",
      s9_title: "9. Contacto",
      s9_p1:
        "Perguntas, pedidos ou reclamações sobre esta Política de privacidade podem ser enviados para tostorifapps@proton.me.",
    },
    terms: {
      title: "Termos de serviço",
      updated_label: "Última atualização",
      intro_p1:
        "Estes Termos de Serviço (\"Termos\") regem a tua utilização do Christmas Countdown 2026 (a \"App\"). Ao descarregar, instalar ou utilizar a App, aceitas estes Termos — se não concordares, por favor não utilizes a App.",
      s1_title: "1. A App",
      s1_p1:
        "A App oferece uma contagem decrescente natalícia, um calendário do Advento, um leitor de música de Natal, uma lista de desejos e widgets para o ecrã principal, destinados a entretenimento pessoal e não comercial.",
      s2_title: "2. Licença",
      s2_p1:
        "Concedemos-te uma licença limitada, pessoal, não exclusiva e intransmissível para instalar e usar a App em dispositivos que possuas ou controles, para uso pessoal, sujeita a estes Termos e aos da loja de onde a descarregaste (Google Play / App Store).",
      s3_title: "3. Utilização aceitável",
      s3_p1:
        "Concordas em não fazer engenharia inversa, descompilar ou extrair o código-fonte da App, exceto quando a lei o permita expressamente; não usar a App para fins ilícitos; não interferir com os seus anúncios, notificações ou servidores; e não utilizar indevidamente a App de forma a desativá-la, sobrecarregá-la ou prejudicá-la.",
      s4_title: "4. Conteúdo e propriedade intelectual",
      s4_p1:
        "A App e o seu design, gráficos, ilustrações, sons e textos pertencem aos respetivos autores ou licenciadores e estão protegidos pela lei de propriedade intelectual. A música transmitida dentro da App é disponibilizada nos termos indicados na própria App; não podes extraí-la, redistribuí-la ou revendê-la separadamente da App.",
      s5_title: "5. Publicidade e serviços de terceiros",
      s5_p1:
        "A App é sustentada por publicidade fornecida através do Google AdMob, e utiliza a OneSignal para entregar notificações push opcionais. A tua utilização de anúncios e notificações está também sujeita aos termos próprios desses fornecedores. Não somos responsáveis pelo conteúdo de anúncios de terceiros.",
      s6_title: "6. Ausência de garantia",
      s6_p1:
        "A App é fornecida \"tal como está\" e \"conforme disponível\", sem garantias de qualquer tipo, expressas ou implícitas, incluindo adequação a um fim particular ou funcionamento ininterrupto e sem erros. As datas da contagem decrescente e o conteúdo do calendário do Advento são fornecidos para fins de entretenimento.",
      s7_title: "7. Limitação de responsabilidade",
      s7_p1:
        "Na máxima medida permitida por lei, não seremos responsáveis por quaisquer danos indiretos, incidentais ou consequenciais resultantes da tua utilização, ou incapacidade de utilização, da App.",
      s8_title: "8. Alterações",
      s8_p1:
        "Podemos atualizar a App ou estes Termos a qualquer momento. Continuar a usar a App após uma atualização significa que aceitas os Termos revistos; a data de \"Última atualização\" acima reflete a versão mais recente.",
      s9_title: "9. Cessação",
      s9_p1:
        "Podemos suspender ou descontinuar a App, ou o teu acesso a ela, a qualquer momento — por exemplo, para cumprir a política de uma loja ou a legislação aplicável.",
      s10_title: "10. Lei aplicável",
      s10_p1:
        "Estes Termos regem-se pelas leis de Espanha e da União Europeia, sem prejuízo de quaisquer direitos imperativos de proteção do consumidor que te assistam ao abrigo da lei do teu país de residência.",
      s11_title: "11. Contacto",
      s11_p1: "Perguntas sobre estes Termos podem ser enviadas para tostorifapps@proton.me.",
    },
  },
};

const LANG_NATIVE_NAMES = {
  en: "English",
  es: "Español",
  fr: "Français",
  de: "Deutsch",
  it: "Italiano",
  pt: "Português",
};

function resolveI18n(lang, dotKey) {
  const [page, key] = dotKey.split(".");
  const fromLang = I18N[lang]?.[page]?.[key];
  if (fromLang != null) return fromLang;
  return I18N[DEFAULT_LANG]?.[page]?.[key] ?? "";
}

function detectInitialLang() {
  try {
    const stored = localStorage.getItem("cc2026_lang");
    if (stored && SUPPORTED_LANGS.includes(stored)) return stored;
  } catch (_) {
    /* localStorage unavailable — fall through to browser detection */
  }
  const nav = (navigator.language || navigator.userLanguage || "en").slice(0, 2).toLowerCase();
  return SUPPORTED_LANGS.includes(nav) ? nav : DEFAULT_LANG;
}

function applyI18n(lang) {
  document.querySelectorAll("[data-i18n]").forEach((el) => {
    const val = resolveI18n(lang, el.getAttribute("data-i18n"));
    if (val) el.textContent = val;
  });

  const rightsEl = document.querySelector("[data-i18n-rights]");
  if (rightsEl) {
    const template = resolveI18n(lang, "common.footer_rights");
    rightsEl.textContent = template.replace("{year}", new Date().getFullYear());
  }

  document.querySelectorAll("[data-i18n-updated]").forEach((el) => {
    const page = el.getAttribute("data-i18n-updated");
    const label = resolveI18n(lang, `${page}.updated_label`);
    const date = new Date(2026, 8, 10); // 2026-09-10, kept in sync with the last real edit below.
    const formatted = new Intl.DateTimeFormat(lang, { year: "numeric", month: "long", day: "numeric" }).format(date);
    el.textContent = `${label}: ${formatted}`;
  });

  document.documentElement.lang = lang;
  try {
    localStorage.setItem("cc2026_lang", lang);
  } catch (_) {
    /* ignore — language just won't persist across visits */
  }

  document.querySelectorAll(".lang-menu button").forEach((btn) => {
    btn.setAttribute("aria-current", btn.dataset.lang === lang ? "true" : "false");
  });
  const currentLabel = document.querySelector("[data-current-lang-label]");
  if (currentLabel) currentLabel.textContent = LANG_NATIVE_NAMES[lang];
}

function initLangSwitcher() {
  const toggle = document.querySelector("[data-lang-toggle]");
  const menu = document.querySelector(".lang-menu");
  if (!toggle || !menu) return;

  toggle.addEventListener("click", (event) => {
    event.stopPropagation();
    menu.classList.toggle("open");
  });
  document.addEventListener("click", () => menu.classList.remove("open"));
  menu.addEventListener("click", (event) => event.stopPropagation());

  menu.querySelectorAll("button[data-lang]").forEach((btn) => {
    btn.addEventListener("click", () => {
      applyI18n(btn.dataset.lang);
      menu.classList.remove("open");
    });
  });
}

function initSnow(count = 28) {
  const layer = document.querySelector(".bg-snow");
  if (!layer) return;
  for (let i = 0; i < count; i++) {
    const flake = document.createElement("span");
    const size = 3 + Math.random() * 4;
    flake.style.left = `${Math.random() * 100}%`;
    flake.style.width = `${size}px`;
    flake.style.height = `${size}px`;
    flake.style.opacity = String(0.4 + Math.random() * 0.5);
    flake.style.animationDuration = `${10 + Math.random() * 14}s`;
    flake.style.animationDelay = `-${Math.random() * 20}s`;
    layer.appendChild(flake);
  }
}

document.addEventListener("DOMContentLoaded", () => {
  initSnow();
  initLangSwitcher();
  applyI18n(detectInitialLang());
});
