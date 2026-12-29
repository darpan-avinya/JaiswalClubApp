# Jaiswal Club App – Project Rules

Claude એ આ project નો કોઈ પણ task શરૂ કરતાં પહેલાં આ નિયમો પાળવાના.

## 1. કામ કરવાના નિયમો (ફરજિયાત)

1. **કંઈ છુપાવવું કે skip કરવું નહીં.** નાનો issue, warning, અધૂરું કામ કે ન ચકાસેલી વાત હોય તો પણ જણાવવી, સાથે ઉકેલ સૂચવવો.
2. **જરૂર પડે ત્યાં પૂછવું.** Client/Sir નો નિર્ણય, API details, key/password, design પસંદગી: જાતે ધારી ન લેવું. જે કામ રાહ ન જોવે તે ચાલુ રાખવું.
3. **Task પૂરો ગણતાં પહેલાં:** `dart format lib test`, `flutter analyze` (0 issue), `flutter test` (બધા pass), અને UI બદલાયું હોય તો simulator પર જોવું.
4. **દરેક task પછી** [docs/task-tracker-gu.md](docs/task-tracker-gu.md) update કરવી: status, તારીખ, summary ની ગણતરી, ફેરફાર Log, પ્રશ્નો.
   - દર્પણ દિવસના અંતે update માગે ત્યારે [docs/daily-updates.md](docs/daily-updates.md) માં Slack માટે **English માં** title અને description સાથે નવી entry સૌથી ઉપર ઉમેરવી.
   - કોઈ API app માં જોડાય કે સાચા server પર ચકાસાય ત્યારે [docs/api-status.md](docs/api-status.md) માં એની સ્થિતિ update કરવી.
5. **Commit / push ફક્ત દર્પણ કહે ત્યારે.** File delete કરતાં પહેલાં પૂછવું.
6. જવાબ **ગુજરાતીમાં**, સરળ ભાષામાં. Code, comment અને commit message English માં.
7. Proposal માં ફેરફાર થાય તો **ત્રણેય theme** (A, B, C) ની PDF અને video સાથે update કરવા.

## 2. Project Structure

```
lib/
  main.dart, app.dart          App શરૂઆત, theme, ભાષા, router
  l10n/                        app_en.arb, app_gu.arb, app_hi.arb (બાકીની file generated)
  core/
    access/                    કઈ screen કોણ ખોલી શકે (Access enum)
    constants/  di/  error/  localization/
    network/                   Dio client, interceptor, endpoints
    router/                    route_names, app_router, pending_screens
    storage/  theme/
  shared/widgets/              બધા feature માં વપરાતા widget
  features/<feature>/
    bloc/  models/  repository/  screens/  widgets/
test/                          core/ માં unit test, app_flow_test.dart માં આખો flow
docs/                          Scope, estimation, tracker, proposal
assets/images/                 લોગો
```

## 3. Code નિયમો

- **State:** Bloc/Cubit. **Navigation:** go_router. **DI:** get_it (`sl`).
- **Data flow:** Screen → Bloc → Repository (abstract) → DataSource (Remote અને Mock). Screen માંથી સીધો API call નહીં.
- **Pagination (ફરજિયાત):** API `page` / `pageSize` આપે તે દરેક list માં pagination implement કરવું (`core/pagination/paged.dart`, `PagedCubit` / `PagedContentView`, `AppLoadMore`). બધું એક સાથે ન માંગવું.
- **Data:** App માં બધો data API માંથી જ. `lib/` માં mock કે sample data ન મૂકવો. API ન હોય ત્યાં screen ખાલી / "coming soon" રાખવી. Test માટે નકલી data source `test/support/` માં (`initTestDependencies()`).
- **API log:** debug build માં `ApiLogInterceptor` URL, request, response પૂરેપૂરા છાપે છે (token, OTP, phone પણ; development માટે). Release build કંઈ છાપતી નથી.
- **Widget import:** `package:material_ui/material_ui.dart` (`package:flutter/material.dart` નહીં).
- **લખાણ (ફરજિયાત):** UI ના કોઈ પણ label કે text **ત્રણેય ભાષા (ગુજરાતી, હિન્દી, English) સાથે જ** implement કરવા. ભાષા બદલો એટલે આખી app એ જ ભાષામાં દેખાવી જોઈએ.
  - આમાં બધું આવે: title, button, label, hint, validation message, error, snackbar, dialog, popup, empty state, menu, tooltip, notification, receipt.
  - Screen માં સીધું લખાણ નહીં. પહેલાં `app_en.arb`, `app_gu.arb`, `app_hi.arb` માં ઉમેરવું, `flutter gen-l10n` ચલાવવું, પછી `AppLocalizations.of(context)` વાપરવું.
  - Error: Bloc state માં `Failure` રાખવી, UI માં `failureMessage()` થી બતાવવી. API ને `Accept-Language` header જાય છે.
  - તારીખ, સમય અને રકમ `intl` થી પસંદ કરેલી ભાષા મુજબ format કરવી.
  - અપવાદ ફક્ત: ભાષા પસંદગીમાં ભાષાના પોતાના નામ, અને API/યુઝરનો data (નામ, નોટિસ વગેરે). આપણે code માં લખેલાં નામ (જેમ કે developer નું નામ) પણ ભાષા મુજબ, ARB માંથી.
  - `test/core/localization_test.dart` આ તપાસે છે. એને બંધ કે ઢીલો કરવો નહીં.
- **Common UI (ફરજિયાત):** એક જ પ્રકારની વસ્તુ આખી app માં એક જ widget થી બનાવવી. Screen માં પોતાનો અલગ snackbar, dialog, popup કે bottomsheet ન બનાવવો.
  - Snackbar: `AppSnackBar.show(context, message, type: ...)` (floating). રંગ: `info` ઘેરો (સામાન્ય સૂચના), `success` લીલો (કામ થઈ ગયું), `warning` કેસરી (ધ્યાન આપો), `error` લાલ (ભૂલ / નિષ્ફળ).
  - Confirm (logout, delete વગેરે): હંમેશા `showAppConfirmSheet()` (bottomsheet). પાછું ન ફરે એવા કામ કે logout માટે `destructive: true`.
  - Dialog: `showAppDialog()` ફક્ત માહિતી આપવા (એક OK button).
  - બીજી કોઈ bottomsheet: `showAppBottomSheet()`.
  - Popup menu: `PopupMenuButton` ચાલે, દેખાવ theme (`popupMenuTheme`) થી જ; screen માં style ન બદલવી.
  - Button હંમેશા pill (સંપૂર્ણ ગોળ) આકારના. આકાર અને ઊંચાઈ theme માંથી આવે છે; screen માં `shape` કે `minimumSize` ન આપવા.
  - Search box: હંમેશા `AppSearchField`; કાચું search `TextField` નહીં.
  - WhatsApp: બધે `WhatsAppIcon` (svg); message icon નહીં.
  - Button, text field, loading, error: `shared/widgets` ના `AppButton`, `AppTextField`, `AppLoadingIndicator`, `AppErrorView`.
  - Loader: હંમેશા `AppLoader` / `AppLoadingIndicator` (`loading_animation_widget`); કાચું `CircularProgressIndicator` નહીં.
  - Shimmer: દર્પણ કહે તે જગ્યાએ `AppShimmer`, જે લોડ થાય છે તેના જ size નું (હાલ: banner, gallery album, album ના photo, server ની છબીઓ, map). બાકી બધે loader.
  - નવી screen અને કોઈ pattern બે જગ્યાએ વપરાય તો પહેલાં `shared/widgets` માં common widget બનાવવો. ખૂણા, અંતર અને રંગ theme માં બદલવા, screen માં નહીં.
  - `test/shared_widgets_test.dart` કાચા `SnackBar` / `showDialog` / `showModalBottomSheet` પકડે છે. એને ઢીલો ન કરવો.
  - Bottom tabs વાળી નવી shell માં `BackToHomeScope` વાપરવો (બીજી tab પરથી back = Home; Home પર બે વાર back = બહાર).
- **રંગ:** ફક્ત `Theme.of(context)` / `AppColors`. Screen માં `Color(0x..)` નહીં.
- **Log:** token, OTP, phone number ફક્ત `ApiLogInterceptor` (debug) માં; બીજે ક્યાંય કે release log માં છાપવા નહીં.
- નવો package ઉમેરતાં પહેલાં કારણ જણાવવું.

## 4. નવી screen બનાવવાની રીત

1. `features/<feature>/screens/` માં screen બનાવવી.
2. `core/router/pending_screens.dart` માંથી એની entry કાઢીને `app_router.dart` માં સાચો `GoRoute` મૂકવો, અને `accessFor` માં access રાખવો.
3. Proposal ([docs/proposal](docs/proposal)) ના design મુજબ UI બનાવવું.
4. ત્રણેય ભાષાની string અને test (નકલી data `test/support/` માં) ઉમેરવા.

## 5. User અને Access

| User            | શું ખોલી શકે                                              |
| --------------- | ------------------------------------------------------------------- |
| Guest           | Public screens, Events (RSVP અને Feedback સિવાય)            |
| Paid non-member | Public + Matrimony, Profile                                         |
| Member          | બધું (Reports ફક્ત `Reports.View` permission હોય તો; Benefits ફક્ત approved member ને) |

## 6. ચલાવવા માટે

```
flutter run                      # UAT server (સાચી API)
flutter run --dart-define=API_BASE_URL=https://...   # બીજો server
```

Login: મોબાઇલ નંબર + **4 અંકનો OTP** (email/password નથી). UAT માં OTP `1234` fix છે. નવા નંબરથી registration કરો તો server પર સાચો user બને છે.
