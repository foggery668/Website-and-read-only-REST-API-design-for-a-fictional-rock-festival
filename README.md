# Iron Roots Festival 2026

A website and a read-only REST API design for a three-day rock festival in Prague (July 24–26, 2026). The project focuses on data modelling: a single XML source is validated with XSD and transformed into JSON API responses with XSLT.

## Data Flow
`festival.xml` → validated by `festival.xsd` → transformed by XSLT → JSON responses described by JSON Schema

## Features
- Website with Home, Programme, Performers and Practical Info pages
- Festival data: 2 stages, 60 performers, 60 events and 3 ticket types
- Event filtering by day, venue and performer
- Pagination for performer and event lists
- Related resources connected through links in API responses

## API Endpoints
| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/festival` | Festival details and tickets |
| GET | `/api/venues` | All stages |
| GET | `/api/venues/{id}` | One stage with its event count |
| GET | `/api/performers` | Paginated performer list |
| GET | `/api/performers/{id}` | One performer with their events |
| GET | `/api/events` | Filtered, paginated event list |
| GET | `/api/events/{id}` | One event with stage and performer details |

## Tech Stack
- **HTML5** and **CSS3**
- **JSON-LD** (schema.org) structured data
- **XML** and **XSD**
- **XSLT 1.0**
- **OpenAPI 3.1**
- **JSON** and **JSON Schema** (draft 2020-12)

## Usage
Generate a response with `xsltproc`:

```bash
xsltproc get-festival.xslt festival.xml
xsltproc --stringparam id P01 get-performer-by-id.xslt festival.xml
```

## Disclaimer
This is a fictional festival created as a project. It is not affiliated with any of the artists mentioned. The repository describes the API and generates its responses, but does not include a running server.