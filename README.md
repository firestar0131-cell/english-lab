# English Lab v0.1

A buildless personal English practice PWA. Traditional Chinese navigation, English exercises, local learning history, speaking timer, optional browser speech synthesis and microphone recording, manual correction notes, spaced review, JSON backup/restore, and offline caching.

Run `node server.cjs` and visit http://127.0.0.1:4173. Node 20+ is suitable. No dependencies or API keys. Run `node --test tests/*.test.js` for core data validation and scheduling checks.

Deploy on Vercel using Framework Preset **Other**, no build command, output directory **.**. Repository contains only original starter content and source links. Downloaded official materials and personal records are excluded. All 13 built-in exercises are AI-generated and require continuing editorial review. IELTS/TOEFL exercises are supplemental practice, not official mock exams or score predictions. TOEFL 2026 support currently includes email, interview, academic discussion practice only.

Records use localStorage on the current origin. Clearing site data removes them. Export a backup before changing devices or deployment domains. Import replaces current records after confirmation. There is no cloud sync, account login or AI grading. Microphone capture is optional and browser-dependent; recordings are temporary and must be downloaded before closing the practice dialog. Speaking audio is not automatically uploaded or transcribed. Browser text-to-speech may use device or browser-provider services.

Sources and licensing are listed in content.json and the app's Resource Desk. Copyrighted test downloads are not redistributed. Open corpora not successfully downloaded are not represented as built-in material.

