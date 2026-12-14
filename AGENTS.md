<!-- LOVABLE:BEGIN -->
> [!IMPORTANT]
> This project is connected to [Lovable](https://lovable.dev). Avoid rewriting
> published git history — force pushing, or rebasing/amending/squashing commits
> that are already pushed — as it rewrites history on Lovable's side and the
> user will likely lose their project history.
>
> Commits you push to the connected branch sync back to Lovable and show up in
> the editor, so keep the branch in a working state.

## What Lovable manages

Rules outside this block are the project's own. Change the pieces below in
Lovable, not by hand. With the [Lovable MCP](https://mcp.lovable.dev)
connected, `send_message` asks Lovable to do it; otherwise ask the user to
use the editor.

- **Database.** Do not add or edit `supabase/migrations/` or `drizzle/`.
  Ask Lovable to change the schema.
- **Generated files.** Do not edit a file whose header says it is automatically
  generated.
- **AI gateway.** Keep model calls on Lovable's gateway, and keep
  `LOVABLE_API_KEY` out of browser code.
- **Connectors.** Lovable provides native connectors. `list_connectors` shows
  which are enabled; `get_connector_setup_url` only returns the dashboard link. When a
  connector is enabled, calls go through the connector gateway and need
  `LOVABLE_API_KEY`. When Lovable does not provide one, users can bring their
  own key and store it in Secrets.
- **Secrets.** Lovable manages them. Do not put secret values in the repo.
<!-- LOVABLE:END -->

## Application architecture
- Keep private workspace pages under the authenticated pathless layout; root is an explicitly simulated example workspace so no visitor sees another user's records.
- Load workspace data through bounded authenticated server functions and TanStack Query; use the generated Cloud bearer middleware so ownership policies remain the security boundary.
- Keep model calls server-side and parse strict visual-screening contracts; do not treat approximate regions as segmentation or measurements.
- Preserve original inspection media in private storage with owner-prefixed paths; use expiring signed URLs for reading.
- Generate preliminary PDFs with the edge-compatible report helper from saved inspection evidence; approval and certification must never be inferred.
- Load point-cloud rendering after hydration using Three.js loaders and dispose every viewer on navigation to avoid browser resource leaks.
- Accept reserved account-role invitations only through the authenticated sign-in hook and a service-role-only atomic database function; consume each invitation once so revoked roles never reappear.
- Treat insufficient visual evidence as inconclusive rather than good condition; model outputs cannot substitute for inspection-quality evidence.
- The Android package is a standalone WebView shell of the published HTTPS app with a native bridge (SafespanAndroid.save) for downloads; the server runtime stays on the web. Why: users want an app window, not a browser tab.
- Findings carry optional approximate contours and crack descriptions; reports draw them as visual traces, never measurements. Why: detailed reports without fabricated dimensions.
- Visual tokens follow the Swiss Modernism palette in src/styles.css; components use tokens only. Why: one coherent identity across web and Android.
- Editorial studio look: warm bone ground, near-black ink, oxide pigment only for type/rules/markers, Instrument Serif display + Azeret Mono data, square corners, no shadows or gradients. Why: user's chosen template.
