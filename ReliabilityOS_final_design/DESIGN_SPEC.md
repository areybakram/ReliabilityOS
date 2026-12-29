# ReliabilityOS final design spec
The architecture document wins on behaviour. Names and numbers in the screens are samples.

## Look
- Background #000000 with three faint green glows behind the glass. Green family only.
- Greens: #C4FFDF (highest emphasis), #5CF2A8 (primary), #2FC47F, #1E8A5A, #14603F, #0C3A27. Text #F1FBF5, muted #93AC9F.
- Glass: white-green gradient 12% to 4%, 1px border 13%, top inner highlight, BackdropFilter blur 24, radius 24. Floating nav radius 40 with labels.
- Font: Outfit 300/400/500/600, tabular figures. Big numbers weight 300.
- Mobile 393x852 logical (PNG at 3x). Web 1440x900 (PNG at 1.5x).

## Severity without red (always text + bar count + fill)
SEV1 solid mint with glow, 4 bars. SEV2 solid green, 3 bars. SEV3 outline, 2 bars. SEV4 grey outline, 1 bar.

## Charts
Plot only what ReliabilityOS stores: alerts, incidents, pages, attempts, timestamps, targets, action items, ingest timing.
No CPU, latency of client systems, error budget, deployment or availability charts.
Show median and p90. Each chart needs loading and empty states and a screen-reader summary.
Charts need aggregate API endpoints that the document does not list yet.

## Behaviour
Never show acknowledged before the server confirms. Never say delivered without proof. Client reports need approval and never contain internal notes.
Observers get no action dock. Do not promise to override silent mode.
Offer a solid (no blur) fallback for slow devices and high contrast; avoid one BackdropFilter per list row.

## Additions that go beyond the document (confirm or remove)
Recovery codes; override approval; pages-by-hour and on-call hours charts; request-time chart in Integrations; re-page toggle default off.

## Screens

### 1. Sign in and setup
- M01 Sign in
- M02 Two-step code
- M03 Forgot password
- M04 Accept invitation
- M05 Set up two-step sign-in
- M06 Verify phone
- M07 Allow notifications
- M08 Switch organisation

### 2. Overview and insights
- M09 Overview
- M10 Overview, all quiet
- M11 Insights: response
- M12 Insights: volume and load

### 3. Finding and creating incidents
- M13 Incident list
- M14 Filters
- M15 Declare an incident
- M16 Page alert (full screen)

### 4. Responding to an incident
- M17 Triggered
- M18 Confirming acknowledgement
- M19 Timeline
- M20 Responders and roles
- M21 Linked alerts
- M22 Alert detail
- M23 Assign
- M24 Change severity
- M25 Add note
- M26 Merge duplicate
- M27 Resolve
- M28 Resolved, can reopen

### 5. On-call and escalation
- M29 On-call now
- M30 Schedule and rotation
- M31 Request override
- M32 Escalation policy

### 6. Services and clients
- M33 Services
- M34 Service detail
- M35 Client and targets

### 7. Reviews and actions
- M36 Reviews and actions
- M37 Review detail
- M38 Update action item

### 8. Profile and notifications
- M39 Profile
- M40 Notification health
- M41 Test page result
- M42 Quiet hours
- M43 Devices and sessions

### 9. Offline, permissions and errors
- M44 Offline, ack not sent
- M45 Already acknowledged
- M46 Observer, view only
- M47 Loading
- M48 Empty list
- M49 Load error
- M50 Access removed
- M51 Session expired
- M52 Update required

### 10. Web: sign up and onboarding
- W01 Register agency
- W02 Web sign in
- W03 Onboarding wizard

### 11. Web: dashboard and incidents
- W04 Dashboard
- W05 Incident workspace

### 12. Web: clients, services and integrations
- W06 Clients and targets
- W07 Service catalog
- W08 Integrations
- W09 Failed events and replay

### 13. Web: on-call, escalation and people
- W10 Schedules and overrides
- W11 Escalation policy and preview
- W12 Members, roles and teams

### 14. Web: reports, billing and security
- W13 Client report approval
- W14 Billing and plan
- W15 Security and organisation

### 15. Web: later-phase features
- W16 Analytics
- W17 Maintenance windows
- W18 Post-incident review editor
- W19 Status updates
- W20 Audit log
- W21 Public status page
- W22 Client portal
