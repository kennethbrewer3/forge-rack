# 3D Asset Library Manager

## Software Requirements Specification (SRS)

### Version

1.0

### Status

Draft

### Target Platform

Serverpod + Flutter

---

# 1. Overview

## 1.1 Purpose

The 3D Asset Library Manager is a self-hosted application designed to organize, catalog, search, preview, and manage collections of 3D assets.

The application targets:

* 3D printing enthusiasts
* Makerspaces
* Game developers
* Digital artists
* CAD designers

The system shall provide a cross-platform Flutter client and a Serverpod backend.

Supported client platforms include:

* Web
* Windows
* Linux
* macOS
* Android
* iOS

---

# 2. Goals

The system shall:

* Organize 3D assets into categories and subcategories.
* Store related files together.
* Provide searchable metadata.
* Generate previews and thumbnails.
* Support large libraries efficiently.
* Minimize storage consumption.
* Support optional archival compression of infrequently used assets.

---

# 3. High-Level Architecture

## 3.1 Client

Flutter application.

Responsibilities:

* Browse assets
* Search assets
* Upload assets
* Preview assets
* Manage metadata
* Manage categories

## 3.2 Server

Serverpod backend.

Responsibilities:

* Authentication
* Metadata storage
* Search indexing
* Thumbnail generation
* Preview generation
* Compression management
* Asset storage

## 3.3 Database

PostgreSQL

Responsibilities:

* Metadata
* Categories
* Keywords
* Search indexes
* User data
* Asset relationships

## 3.4 Storage

Filesystem-based storage.

The original files shall be stored on disk.

Database records shall reference filesystem locations.

---

# 4. Asset Storage Structure

Each asset shall be stored within its own directory.

Example:

```text
Assets/
└── Dragon Statue/
    ├── dragon.stl
    ├── dragon.glb
    ├── dragon.webp
    ├── assembly.pdf
    ├── photos/
    └── metadata.json
```

The system shall support:

* STL
* 3MF
* OBJ
* FBX
* GLTF
* GLB
* STEP
* PDF
* JPG
* PNG
* WEBP
* ZIP

Additional formats may be added later.

---

# 5. Metadata

Each asset shall contain metadata.

Required:

* Asset ID
* Name
* Created Date
* Updated Date

Optional:

* Description
* Keywords
* Author
* Source URL
* License
* Notes
* Print Settings
* Material Recommendations

---

# 6. Categories

The system shall support hierarchical categories.

Example:

```text
Miniatures
├── Fantasy
│   ├── Dragons
│   └── Orcs
└── Sci-Fi
```

Requirements:

* Unlimited nesting
* Rename categories
* Move categories
* Delete categories
* Drag-and-drop organization

---

# 7. Search

The system shall provide:

## 7.1 Keyword Search

Search by:

* Name
* Description
* Keywords

## 7.2 Advanced Search

Search by:

* Category
* File type
* Author
* License
* Date added
* Date modified

## 7.3 Full Text Search

The backend shall index:

* Asset name
* Description
* Keywords
* Notes

---

# 8. Asset Preview System

## 8.1 Requirements

The system shall display interactive previews of supported 3D models.

Supported preview formats:

* GLB
* GLTF
* OBJ
* STL

---

## 8.2 Preview Generation

Preview models shall be generated during upload.

Generated assets:

* Thumbnail image
* Preview model
* Metadata

---

## 8.3 Performance Requirements

The application shall avoid loading all previews simultaneously.

The UI shall use:

* Pagination
* Virtual scrolling
* Lazy loading
* Thumbnail-first rendering

The UI shall never attempt to render every model in the library simultaneously.

---

## 8.4 Preview Loading Strategy

Grid view:

1. Load metadata only.
2. Load thumbnail when visible.
3. Load 3D preview only when selected.
4. Unload preview when closed.

Only one interactive preview shall be active by default.

---

# 9. Thumbnail Generation

The system shall generate:

* Small thumbnail
* Medium thumbnail
* Large thumbnail

Formats:

* WEBP preferred
* PNG fallback

---

# 10. Compression and Archival

## 10.1 Purpose

Reduce disk usage for infrequently accessed assets.

---

## 10.2 User-Controlled Compression

Users may manually archive assets.

Archive formats:

* ZIP
* 7Z (future)

---

## 10.3 Automatic Compression

Optional future feature.

Rules:

* Compress assets not accessed for N days.
* Maintain metadata.
* Preserve thumbnails.

---

## 10.4 Archive Restoration

When an archived asset is opened:

1. Detect archive.
2. Restore asset.
3. Open asset.

---

# 11. Asset Statistics

The system shall track:

* File count
* Total size
* Last accessed date
* Last modified date
* View count

---

# 12. Upload Workflow

1. User uploads files.
2. Files stored in asset directory.
3. Metadata extracted.
4. Thumbnail generated.
5. Preview generated.
6. Search index updated.

---

# 13. Future AI Features

Planned features:

* Automatic keyword generation
* Automatic categorization
* Duplicate detection
* Similar model recommendations
* Natural language search

---

# 14. Security

The system shall support:

* Local accounts
* OAuth providers
* Role-based permissions

Roles:

* Administrator
* Editor
* Viewer

---

# 15. Backup Requirements

The system shall support:

* Filesystem backups
* Database backups
* Export/import

---

# 16. Performance Targets

Library Size:

* 100,000+ assets

Search Response:

* Less than 500 ms

Thumbnail Load:

* Less than 200 ms

Preview Open:

* Less than 2 seconds

Memory Usage:

* No full-library preview rendering

---

# 17. Technology Stack

Frontend:

* Flutter

Backend:

* Serverpod

Database:

* PostgreSQL

Storage:

* Filesystem

Preview Engine:

* GLB-based rendering

Thumbnail Engine:

* Blender CLI or equivalent renderer

Deployment:

* Docker
* Linux
* Self-hosted

---

# 18. MVP Scope

Version 1.0 shall include:

* Asset upload
* Categories
* Search
* Keywords
* Descriptions
* Thumbnail generation
* 3D preview
* Filesystem storage
* Compression
* Docker deployment

Excluded:

* AI features
* Collaboration
* Multi-user permissions
* Cloud synchronization

