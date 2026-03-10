# External Integrations Plan Phase 2

As outligned in the main architecture, the Travel Admin platform will integrate deeply with Google Workspace and external servers to augment the AI capabilities.

## 1. Google Calendar & Sheets Integration

To allow the platform to read and write to the company's shared Google calendars and financial spreadsheets, we need to configure a Google Cloud Service Account.

### Preparation Steps:
1. Go to the [Google Cloud Console](https://console.cloud.google.com/).
2. Create a new Project.
3. Enable the **Google Calendar API** and the **Google Sheets API**.
4. Navigate to **IAM & Admin -> Service Accounts**.
5. Create a Service Account (e.g., `travel-admin-bot`).
6. Generate and download a JSON key for this service account (`credentials.json`).
7. Share the target Google Calendar and Google Sheets with the service account's generated email address securely.

### Implementation in Flutter:
The Flutter backend will use `googleapis` and `googleapis_auth`.

```dart
// Placeholder execution flow
import 'package:googleapis/calendar/v3.dart' as calendar;
import 'package:googleapis_auth/auth_io.dart';

final scopes = [calendar.CalendarApi.calendarScope];
// Load credentials.json securely from an environment variable or Secret Manager
// final credentials = ServiceAccountCredentials.fromJson(jsonString);
// final client = await clientViaServiceAccount(credentials, scopes);
// final calendarApi = calendar.CalendarApi(client);
```

## 2. GitHub & Local MCP Connectors

The Model Context Protocol (MCP) enables LLMs to read internal tools securely.

### Proposed Integrations:

1. **GitHub MCP Server**
   - **Purpose:** Connects to the company's private GitHub repository containing historical templates (PDFs, Markdown) of old, successful itinerary quotes.
   - **Usage:** When drafting a new itinerary in the flutter app, the bot can be instructed to pull "The standard 4-day Bangkok incentive template."

2. **PostgreSQL MCP Server**
   - **Purpose:** Connects the AI directly to the Supabase Postgres instance via read-only credentials.
   - **Usage:** "Generate a chart showing the average margin percentage we made on Korean Golf tours last quarter." 

3. **Google Drive MCP Server (Alternative to direct API)**
   - **Purpose:** Allows the AI to seamlessly search through client briefs (Word Docs or PDFs) loaded in Drive.
   - **Usage:** The operator pastes a Drive link into the Quotation Builder's AI prompt: "Draft an event plan based on the client requirements in this doc."

### Setup Requirement for MCP
These MCP servers run as local sidecars (Node.js/Python) or via tools like Claude Desktop. In a production cloud environment, they would be containerized alongside the Flutter backend or exposed via secure Server-Sent Events (SSE).
