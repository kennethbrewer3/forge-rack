# 3D Asset Library Manager

## Technical Architecture Specification

### Version

1.0 Draft

---

# 1. Technology Stack

## Backend

* Serverpod
* Dart
* PostgreSQL
* Filesystem-based asset storage
* Background workers for preview, thumbnail, and compression jobs

## Frontend

* Flutter
* Material 3
* Responsive layout for web, desktop, tablet, and mobile

## Deployment

* Docker
* Docker Compose
* Nginx or Caddy reverse proxy
* Persistent volumes for database and asset storage

---

# 2. System Architecture

```text
Flutter Client
    |
    | Serverpod RPC
    |
Serverpod Backend
    |
    |-- PostgreSQL
    |-- Asset Storage Directory
    |-- Background Job Queue
    |-- Preview/Thumbnail Generator
    |-- Compression Manager
```

The backend owns all filesystem operations.
The Flutter client never directly writes to the asset storage directory.

---

# 3. Core Backend Modules

## 3.1 Asset Module

Responsible for:

* Creating asset records
* Updating asset metadata
* Listing assets
* Searching assets
* Deleting assets
* Tracking access statistics

## 3.2 File Module

Responsible for:

* Uploading files
* Downloading files
* Listing files belonging to an asset
* Validating file extensions
* Calculating file size and checksum

## 3.3 Category Module

Responsible for:

* Creating categories
* Creating subcategories
* Moving categories
* Renaming categories
* Deleting categories

## 3.4 Preview Module

Responsible for:

* Generating thumbnails
* Generating GLB preview files
* Tracking preview generation status
* Serving preview artifacts

## 3.5 Compression Module

Responsible for:

* Compressing selected assets
* Restoring archived assets
* Tracking archive status
* Preserving thumbnails and metadata while archived

## 3.6 Search Module

Responsible for:

* Keyword search
* Full-text search
* Category filtering
* File type filtering
* Date filtering

---

# 4. Filesystem Storage Layout

Root storage path:

```text
/data/assets
```

Each asset gets a unique directory based on its asset ID.

```text
/data/assets/
└── asset_000001/
    ├── originals/
    │   ├── model.stl
    │   ├── instructions.pdf
    │   └── reference.png
    ├── previews/
    │   ├── preview.glb
    │   └── preview_metadata.json
    ├── thumbnails/
    │   ├── thumb_small.webp
    │   ├── thumb_medium.webp
    │   └── thumb_large.webp
    ├── archives/
    │   └── asset_000001.zip
    └── metadata.json
```

## Storage Rules

* Original uploaded files must be preserved.
* Generated preview files must be stored separately.
* Thumbnails must remain available even if the asset is archived.
* Archived assets must keep database metadata intact.
* Asset folder names must not depend on user-provided asset names.

---

# 5. Database Schema

## 5.1 Asset

```yaml
class: Asset
table: asset
fields:
  name: String
  description: String?
  categoryId: int?
  primaryFileId: int?
  previewStatus: String
  archiveStatus: String
  totalSizeBytes: int
  viewCount: int
  lastAccessedAt: DateTime?
  createdAt: DateTime
  updatedAt: DateTime
```

## 5.2 AssetFile

```yaml
class: AssetFile
table: asset_file
fields:
  assetId: int
  fileName: String
  originalFileName: String
  relativePath: String
  fileExtension: String
  mimeType: String?
  fileSizeBytes: int
  checksumSha256: String?
  fileRole: String
  createdAt: DateTime
```

Recommended `fileRole` values:

```text
model
support
texture
image
pdf
preview
thumbnail
archive
other
```

## 5.3 Category

```yaml
class: Category
table: category
fields:
  name: String
  parentId: int?
  sortOrder: int
  createdAt: DateTime
  updatedAt: DateTime
```

## 5.4 Keyword

```yaml
class: Keyword
table: keyword
fields:
  value: String
  createdAt: DateTime
```

## 5.5 AssetKeyword

```yaml
class: AssetKeyword
table: asset_keyword
fields:
  assetId: int
  keywordId: int
```

## 5.6 AssetPreview

```yaml
class: AssetPreview
table: asset_preview
fields:
  assetId: int
  previewFileId: int?
  smallThumbnailFileId: int?
  mediumThumbnailFileId: int?
  largeThumbnailFileId: int?
  triangleCount: int?
  vertexCount: int?
  dimensionsX: double?
  dimensionsY: double?
  dimensionsZ: double?
  generatedAt: DateTime?
  errorMessage: String?
```

## 5.7 BackgroundJob

```yaml
class: BackgroundJob
table: background_job
fields:
  jobType: String
  assetId: int?
  status: String
  priority: int
  attempts: int
  maxAttempts: int
  errorMessage: String?
  createdAt: DateTime
  startedAt: DateTime?
  completedAt: DateTime?
```

Recommended `jobType` values:

```text
generatePreview
generateThumbnail
compressAsset
restoreAsset
extractMetadata
```

---

# 6. Endpoint Design

## 6.1 AssetEndpoint

### createAsset

Creates an empty asset record.

Input:

```dart
String name
String? description
int? categoryId
List<String> keywords
```

Returns:

```dart
Asset
```

---

### updateAsset

Updates asset metadata.

Input:

```dart
int assetId
String name
String? description
int? categoryId
List<String> keywords
```

Returns:

```dart
Asset
```

---

### getAsset

Fetches full asset details.

Input:

```dart
int assetId
```

Returns:

```dart
AssetDetail
```

---

### listAssets

Paginated asset listing.

Input:

```dart
int page
int pageSize
int? categoryId
String? sortBy
bool includeSubcategories
```

Returns:

```dart
PagedResult<AssetSummary>
```

---

### searchAssets

Searches metadata and keywords.

Input:

```dart
String query
int page
int pageSize
int? categoryId
List<String>? fileExtensions
```

Returns:

```dart
PagedResult<AssetSummary>
```

---

### deleteAsset

Deletes an asset record and associated files.

Input:

```dart
int assetId
```

Returns:

```dart
bool
```

---

# 7. Upload Architecture

Large files should not be sent as one giant RPC payload.

Use chunked upload.

## 7.1 Upload Flow

```text
1. Client creates asset.
2. Client starts upload session.
3. Client uploads file chunks.
4. Server assembles file.
5. Server validates file.
6. Server creates AssetFile record.
7. Server queues metadata/thumbnail/preview jobs.
```

## 7.2 UploadSession

```yaml
class: UploadSession
table: upload_session
fields:
  assetId: int
  fileName: String
  totalSizeBytes: int
  uploadedBytes: int
  tempPath: String
  status: String
  createdAt: DateTime
  completedAt: DateTime?
```

## 7.3 FileEndpoint

### startUpload

```dart
UploadSession startUpload(
  int assetId,
  String fileName,
  int totalSizeBytes,
)
```

### uploadChunk

```dart
bool uploadChunk(
  int uploadSessionId,
  int chunkIndex,
  ByteData chunk,
)
```

### completeUpload

```dart
AssetFile completeUpload(
  int uploadSessionId,
)
```

---

# 8. Preview and Thumbnail Pipeline

## 8.1 Canonical Preview Format

The canonical interactive preview format shall be:

```text
GLB
```

Original files may be STL, OBJ, 3MF, FBX, STEP, GLTF, or GLB.

The preview worker should convert compatible formats to GLB.

## 8.2 Preview Generation Flow

```text
Uploaded model file
    |
Metadata extraction job
    |
Preview conversion job
    |
Thumbnail render job
    |
Database update
```

## 8.3 Preview Status Values

```text
none
queued
processing
ready
failed
unsupported
archived
```

## 8.4 Client Loading Strategy

The client must not render every 3D model in a grid.

Asset grid behavior:

```text
Grid item visible:
    load thumbnail only

User selects asset:
    open detail page

Detail page opened:
    load metadata and support files

User opens preview tab:
    load one interactive 3D preview
```

Only one interactive preview should be active by default.

---

# 9. Compression Architecture

## 9.1 Archive Status Values

```text
none
queued
compressing
compressed
restoring
failed
```

## 9.2 Compression Rules

When an asset is compressed:

* Original files move into archive.
* Preview thumbnails remain uncompressed.
* Metadata remains in PostgreSQL.
* The asset remains searchable.
* The UI clearly shows archived status.

## 9.3 Restore Flow

```text
User opens archived asset
    |
System prompts to restore
    |
Restore job starts
    |
Archive extracted
    |
Asset status becomes available
```

---

# 10. Search Architecture

## 10.1 Searchable Fields

* Asset name
* Description
* Keywords
* Category name
* File names
* Notes

## 10.2 Search Strategy

Initial implementation:

* PostgreSQL `ILIKE`
* Keyword join table
* Category filter

Future implementation:

* PostgreSQL full-text search
* Trigram similarity
* Semantic search

---

# 11. Flutter Client Architecture

## 11.1 App Structure

```text
lib/
├── main.dart
├── app/
│   ├── router.dart
│   ├── theme.dart
│   └── dependency_registration.dart
├── features/
│   ├── assets/
│   ├── categories/
│   ├── upload/
│   ├── preview/
│   └── settings/
└── shared/
    ├── widgets/
    ├── models/
    └── utils/
```

---

# 12. Main Screens

## 12.1 Dashboard

Displays:

* Total assets
* Storage used
* Recently added assets
* Recently viewed assets
* Archived assets count

## 12.2 Asset Library

Displays:

* Search bar
* Category sidebar
* Paginated or virtualized asset grid
* Sort controls
* Filter controls

Grid cards display:

* Thumbnail
* Name
* Category
* File type
* Archive status

## 12.3 Asset Detail

Displays:

* Name
* Description
* Keywords
* Category
* Support files
* Preview tab
* Metadata tab
* Compression actions

## 12.4 Upload Screen

Supports:

* Drag-and-drop files
* Folder-style upload
* Metadata entry
* Category selection
* Keyword entry

## 12.5 Category Manager

Supports:

* Create category
* Rename category
* Move category
* Delete category
* Nested tree view

## 12.6 Settings

Supports:

* Storage path
* Preview generation settings
* Compression settings
* Maximum active previews
* Thumbnail quality

---

# 13. Performance Requirements

## 13.1 Asset Grid

The asset grid must use:

* Pagination or infinite scrolling
* Thumbnail-only cards
* Lazy image loading
* No active 3D renderers inside grid cards

## 13.2 Preview Viewer

The preview viewer must:

* Load only on demand
* Show loading progress
* Dispose renderer when closed
* Limit active previews to one by default
* Support fallback static thumbnail

## 13.3 Backend Jobs

Preview and compression jobs must:

* Run outside request/response lifecycle
* Track status in database
* Retry failed jobs
* Avoid blocking API requests

---

# 14. Serverpod Project Layout

```text
serverpod_project/
├── asset_manager_client/
├── asset_manager_flutter/
└── asset_manager_server/
    ├── lib/
    │   ├── src/
    │   │   ├── endpoints/
    │   │   ├── generated/
    │   │   ├── services/
    │   │   ├── workers/
    │   │   └── utils/
    │   └── server.dart
    └── config/
```

Recommended backend services:

```text
AssetService
FileStorageService
CategoryService
KeywordService
PreviewGenerationService
CompressionService
SearchService
BackgroundJobService
```

---

# 15. Background Worker Design

## 15.1 Job Polling

A background worker polls `background_job` for queued jobs.

```text
queued -> processing -> ready/failed
```

## 15.2 Retry Policy

Default:

```text
maxAttempts: 3
```

On failure:

* increment attempts
* store error message
* retry if attempts < maxAttempts
* mark failed otherwise

## 15.3 Job Priority

Higher priority jobs:

* User-requested restore
* User-requested preview generation

Lower priority jobs:

* Batch compression
* Library reindexing

---

# 16. Security

## 16.1 File Validation

The server must validate:

* File extension
* File size
* Path traversal attempts
* Duplicate names
* Upload session ownership

Reject paths containing:

```text
../
..\
absolute paths
null bytes
```

## 16.2 Permissions

Initial MVP may be single-user.

Future roles:

* Administrator
* Editor
* Viewer

---

# 17. Docker Deployment

## 17.1 Services

```text
server
postgres
redis optional
preview-worker optional
```

## 17.2 Volumes

```yaml
volumes:
  postgres_data:
  asset_storage:
```

## 17.3 Environment Variables

```text
DATABASE_HOST
DATABASE_PORT
DATABASE_NAME
DATABASE_USER
DATABASE_PASSWORD
ASSET_STORAGE_PATH
MAX_UPLOAD_SIZE_MB
PREVIEW_WORKER_ENABLED
THUMBNAIL_FORMAT
```

---

# 18. MVP Implementation Order

## Phase 1

* Serverpod project setup
* PostgreSQL schema
* Asset CRUD
* Category CRUD
* Keyword support

## Phase 2

* File upload
* Filesystem storage
* Asset file records
* Asset detail page

## Phase 3

* Search
* Filters
* Paginated asset grid
* Thumbnail placeholders

## Phase 4

* Thumbnail generation
* GLB preview support
* On-demand preview loading

## Phase 5

* Compression
* Restore flow
* Storage usage reporting

## Phase 6

* Docker deployment
* Backup documentation
* Import/export

---

# 19. Non-Goals for MVP

The MVP shall not include:

* AI categorization
* Real-time collaboration
* Cloud sync
* Public marketplace features
* Built-in model editing
* Built-in slicing
* Built-in game engine export

---

# 20. Cursor Implementation Guidance

Cursor should generate the project in vertical slices.

Recommended order:

```text
1. Database models
2. Serverpod endpoints
3. Storage service
4. Flutter asset list screen
5. Flutter asset detail screen
6. Upload workflow
7. Search workflow
8. Thumbnail placeholders
9. Preview viewer
10. Compression workflow
```

Avoid generating the entire application at once.

Each vertical slice should compile and run before starting the next slice.

