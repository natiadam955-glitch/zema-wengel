# Studio backend contract

The Flutter app submits recordings to a trusted service configured with the
`STUDIO_API_BASE_URL` Dart define. For example:

```bash
flutter run --dart-define=STUDIO_API_BASE_URL=https://studio.example.org
```

The service must implement:

```http
POST /v1/studio/conversions
Content-Type: multipart/form-data
Accept: application/json
```

Multipart fields:

| Field | Type | Purpose |
| --- | --- | --- |
| `audio` | file | User-selected source recording |
| `prompt` | string | User-authored accompaniment direction |
| `lyrics` | string | User-supplied lyrics, for alignment/context only |
| `kignit` | string | `4th Kignit (Ezel)`, `Tizita`, `Ambasel`, `Anchi Hoye`, `Bati Major`, or `Bati Minor` |

Return HTTP `202 Accepted` (or `200 OK`) with JSON containing a non-empty job
identifier, such as `{"job_id":"job_123","status":"queued"}`. The app reports the
job identifier; polling and result playback are not yet implemented.

QVAC is a local AI SDK with JavaScript/TypeScript and Python interfaces, not a
hosted Flutter API. A backend adapter must run QVAC and provide this HTTP
contract. Do not put backend credentials or model-provider secrets in the
mobile app. Require authenticated, authorized uploads and HTTPS in production.

The studio is intended for assistive processing of user-created recordings and
user-supplied lyrics. Do not use the service to automatically author liturgical
lyrics or melodies, or to generate complete songs. Preserve the source melody
and use generated accompaniment only where the user has rights to the source
material.
