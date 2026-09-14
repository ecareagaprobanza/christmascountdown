"""Fills Google Play's Data Safety bulk-import CSV for Christmas Countdown,
replacing the sample file's illustrative placeholder answers with the real
ones for this app, based on what's actually in the codebase:

- No accounts/login of any kind (PrepList/settings data is Hive-local only,
  never uploaded anywhere).
- google_mobile_ads (AdMob, real ads live) — Google's own guidance for apps
  using the Mobile Ads SDK is to disclose approximate location, device/
  advertising IDs, and app interactions as collected + shared, for
  advertising/analytics/fraud-prevention/personalization purposes.
- onesignal_flutter (push notifications) — the per-device push
  subscription ID is a "Device or other ID" collected + shared with
  OneSignal for the app-functionality purpose (delivering notifications).
- Nothing else in the dependency list (Hive, home_widget, just_audio,
  flutter_local_notifications, share_plus, url_launcher, http for fetching
  the public playlist.json, in_app_review, etc.) transmits user data
  off-device.

Every other data type row is left blank (not collected), matching the
existing pattern for unselected options in the source file.
"""

import csv

SRC = r"C:\Users\Ekare\Downloads\data_safety_sample (2).csv"
DST = r"C:\Users\Ekare\Downloads\data_safety_sample (2) - Christmas Countdown v2.csv"

# (Question ID, Response ID) -> "true". Response ID is "" for single-value
# questions. Every row not listed here gets its Response value cleared.
TRUE_CELLS = {
    ("PSL_DATA_COLLECTION_COLLECTS_PERSONAL_DATA", ""): "true",
    ("PSL_DATA_COLLECTION_ENCRYPTED_IN_TRANSIT", ""): "true",
    ("PSL_SUPPORTED_ACCOUNT_CREATION_METHODS", "PSL_ACM_NONE"): "true",
    ("PSL_SUPPORT_DATA_DELETION_BY_USER", "DATA_DELETION_NO"): "true",
    # Data type flags actually collected.
    ("PSL_DATA_TYPES_LOCATION", "PSL_APPROX_LOCATION"): "true",
    ("PSL_DATA_TYPES_APP_ACTIVITY", "PSL_USER_INTERACTION"): "true",
    ("PSL_DATA_TYPES_IDENTIFIERS", "PSL_DEVICE_ID"): "true",
}


def usage_block(data_type: str, purposes: list[str]) -> None:
    """Registers the standard 19-row usage-response block for a collected
    data type: collected + shared, not ephemeral, required (no per-item
    opt-out), and the given purposes for both collection and sharing.

    PSL_DATA_USAGE_EPHEMERAL has an empty Response ID (column 2) — it's a
    direct true/false value in column 3, not a multi-choice group like the
    others below. Its Answer requirement is MAYBE_REQUIRED, which becomes
    *actually* required as soon as the parent data type is marked
    collected — leaving it blank (as opposed to writing "false") is what
    Play Console's importer flagged as "not answered".
    """
    prefix = f"PSL_DATA_USAGE_RESPONSES:{data_type}"
    TRUE_CELLS[(f"{prefix}:PSL_DATA_USAGE_COLLECTION_AND_SHARING", "PSL_DATA_USAGE_ONLY_COLLECTED")] = "true"
    TRUE_CELLS[(f"{prefix}:PSL_DATA_USAGE_COLLECTION_AND_SHARING", "PSL_DATA_USAGE_ONLY_SHARED")] = "true"
    TRUE_CELLS[(f"{prefix}:PSL_DATA_USAGE_EPHEMERAL", "")] = "false"
    TRUE_CELLS[(f"{prefix}:DATA_USAGE_USER_CONTROL", "PSL_DATA_USAGE_USER_CONTROL_REQUIRED")] = "true"
    for purpose in purposes:
        TRUE_CELLS[(f"{prefix}:DATA_USAGE_COLLECTION_PURPOSE", purpose)] = "true"
        TRUE_CELLS[(f"{prefix}:DATA_USAGE_SHARING_PURPOSE", purpose)] = "true"


usage_block("PSL_APPROX_LOCATION", ["PSL_ADVERTISING", "PSL_ANALYTICS", "PSL_FRAUD_PREVENTION_SECURITY", "PSL_PERSONALIZATION"])
usage_block("PSL_USER_INTERACTION", ["PSL_ADVERTISING", "PSL_ANALYTICS"])
usage_block(
    "PSL_DEVICE_ID",
    ["PSL_APP_FUNCTIONALITY", "PSL_ADVERTISING", "PSL_ANALYTICS", "PSL_FRAUD_PREVENTION_SECURITY", "PSL_PERSONALIZATION"],
)

with open(SRC, encoding="utf-8-sig", newline="") as f:
    rows = list(csv.reader(f))

header, body = rows[0], rows[1:]
for row in body:
    question_id, response_id = row[0], row[1]
    row[2] = TRUE_CELLS.get((question_id, response_id), "")

with open(DST, "w", encoding="utf-8", newline="") as f:
    writer = csv.writer(f, quoting=csv.QUOTE_MINIMAL)
    writer.writerow(header)
    writer.writerows(body)

print(f"wrote {DST}")
print(f"true cells set: {len(TRUE_CELLS)}")
