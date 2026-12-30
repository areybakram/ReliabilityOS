CREATE TABLE "idempotency_keys" (
	"org_id" uuid NOT NULL,
	"scope" text NOT NULL,
	"key" text NOT NULL,
	"request_hash" text NOT NULL,
	"response" jsonb NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "idempotency_keys_org_id_scope_key_pk" PRIMARY KEY("org_id","scope","key")
);
--> statement-breakpoint
ALTER TABLE "idempotency_keys" ENABLE ROW LEVEL SECURITY;--> statement-breakpoint
CREATE TABLE "client_sla_targets" (
	"id" uuid PRIMARY KEY NOT NULL,
	"org_id" uuid NOT NULL,
	"client_id" uuid NOT NULL,
	"severity" text NOT NULL,
	"ack_minutes" integer NOT NULL,
	"resolve_minutes" integer NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
ALTER TABLE "client_sla_targets" ENABLE ROW LEVEL SECURITY;--> statement-breakpoint
CREATE TABLE "clients" (
	"id" uuid PRIMARY KEY NOT NULL,
	"org_id" uuid NOT NULL,
	"name" text NOT NULL,
	"archived_at" timestamp with time zone,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
ALTER TABLE "clients" ENABLE ROW LEVEL SECURITY;--> statement-breakpoint
CREATE TABLE "projects" (
	"id" uuid PRIMARY KEY NOT NULL,
	"org_id" uuid NOT NULL,
	"client_id" uuid NOT NULL,
	"name" text NOT NULL,
	"archived_at" timestamp with time zone,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
ALTER TABLE "projects" ENABLE ROW LEVEL SECURITY;--> statement-breakpoint
CREATE TABLE "service_dependencies" (
	"id" uuid PRIMARY KEY NOT NULL,
	"org_id" uuid NOT NULL,
	"service_id" uuid NOT NULL,
	"depends_on_service_id" uuid NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
ALTER TABLE "service_dependencies" ENABLE ROW LEVEL SECURITY;--> statement-breakpoint
CREATE TABLE "services" (
	"id" uuid PRIMARY KEY NOT NULL,
	"org_id" uuid NOT NULL,
	"client_id" uuid NOT NULL,
	"project_id" uuid NOT NULL,
	"name" text NOT NULL,
	"description" text,
	"type" text NOT NULL,
	"criticality" text NOT NULL,
	"owner_team" text,
	"environment" text NOT NULL,
	"repository_url" text,
	"dashboard_url" text,
	"runbook_url" text,
	"escalation_policy_id" uuid,
	"auto_resolve" boolean DEFAULT false NOT NULL,
	"archived_at" timestamp with time zone,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
ALTER TABLE "services" ENABLE ROW LEVEL SECURITY;--> statement-breakpoint
CREATE TABLE "integrations" (
	"id" uuid PRIMARY KEY NOT NULL,
	"org_id" uuid NOT NULL,
	"name" text NOT NULL,
	"type" text NOT NULL,
	"endpoint_id" uuid NOT NULL,
	"secret_hash" text NOT NULL,
	"default_service_id" uuid,
	"default_severity" text DEFAULT 'SEV3' NOT NULL,
	"enabled" boolean DEFAULT true NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	"secret_rotated_at" timestamp with time zone,
	"last_event_at" timestamp with time zone
);
--> statement-breakpoint
ALTER TABLE "integrations" ENABLE ROW LEVEL SECURITY;--> statement-breakpoint
CREATE TABLE "alert_occurrences" (
	"id" uuid PRIMARY KEY NOT NULL,
	"org_id" uuid NOT NULL,
	"alert_id" uuid NOT NULL,
	"occurred_at" timestamp with time zone NOT NULL,
	"count" integer DEFAULT 1 NOT NULL
);
--> statement-breakpoint
ALTER TABLE "alert_occurrences" ENABLE ROW LEVEL SECURITY;--> statement-breakpoint
CREATE TABLE "alerts" (
	"id" uuid PRIMARY KEY NOT NULL,
	"org_id" uuid NOT NULL,
	"integration_id" uuid NOT NULL,
	"service_id" uuid,
	"dedup_key" text NOT NULL,
	"provider" text NOT NULL,
	"external_id" text,
	"status" text NOT NULL,
	"title" text NOT NULL,
	"description" text NOT NULL,
	"severity" text NOT NULL,
	"service_key" text,
	"environment" text,
	"labels" jsonb DEFAULT '{}'::jsonb NOT NULL,
	"source_url" text,
	"started_at" timestamp with time zone,
	"ended_at" timestamp with time zone,
	"first_seen_at" timestamp with time zone NOT NULL,
	"last_seen_at" timestamp with time zone NOT NULL,
	"resolved_at" timestamp with time zone,
	"last_provider_at" timestamp with time zone,
	"count" integer DEFAULT 1 NOT NULL,
	"transition_window_started_at" timestamp with time zone,
	"transition_count" integer DEFAULT 0 NOT NULL,
	"flapping" boolean DEFAULT false NOT NULL,
	"is_test" boolean DEFAULT false NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
ALTER TABLE "alerts" ENABLE ROW LEVEL SECURITY;--> statement-breakpoint
CREATE TABLE "incident_alerts" (
	"id" uuid PRIMARY KEY NOT NULL,
	"org_id" uuid NOT NULL,
	"incident_id" uuid NOT NULL,
	"alert_id" uuid NOT NULL,
	"linked_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
ALTER TABLE "incident_alerts" ENABLE ROW LEVEL SECURITY;--> statement-breakpoint
CREATE TABLE "incident_counters" (
	"org_id" uuid PRIMARY KEY NOT NULL,
	"last_number" integer DEFAULT 0 NOT NULL
);
--> statement-breakpoint
ALTER TABLE "incident_counters" ENABLE ROW LEVEL SECURITY;--> statement-breakpoint
CREATE TABLE "incident_responders" (
	"id" uuid PRIMARY KEY NOT NULL,
	"org_id" uuid NOT NULL,
	"incident_id" uuid NOT NULL,
	"user_id" uuid NOT NULL,
	"role" text NOT NULL,
	"joined_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
ALTER TABLE "incident_responders" ENABLE ROW LEVEL SECURITY;--> statement-breakpoint
CREATE TABLE "incident_timeline_events" (
	"id" uuid PRIMARY KEY NOT NULL,
	"org_id" uuid NOT NULL,
	"incident_id" uuid NOT NULL,
	"seq" integer NOT NULL,
	"type" text NOT NULL,
	"actor_type" text NOT NULL,
	"actor_user_id" uuid,
	"note" text,
	"from_status" text,
	"to_status" text,
	"from_severity" text,
	"to_severity" text,
	"target_user_id" uuid,
	"reference_event_id" uuid,
	"merged_incident_id" uuid,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
ALTER TABLE "incident_timeline_events" ENABLE ROW LEVEL SECURITY;--> statement-breakpoint
CREATE TABLE "incidents" (
	"id" uuid PRIMARY KEY NOT NULL,
	"org_id" uuid NOT NULL,
	"number" integer NOT NULL,
	"title" text NOT NULL,
	"description" text NOT NULL,
	"status" text NOT NULL,
	"severity" text NOT NULL,
	"version" integer DEFAULT 1 NOT NULL,
	"service_id" uuid NOT NULL,
	"client_id" uuid NOT NULL,
	"environment" text NOT NULL,
	"integration_id" uuid,
	"dedup_key" text,
	"created_by_type" text NOT NULL,
	"created_by_user_id" uuid,
	"commander_user_id" uuid,
	"assignee_user_id" uuid,
	"acknowledged_at" timestamp with time zone,
	"acknowledged_by_user_id" uuid,
	"mitigated_at" timestamp with time zone,
	"resolved_at" timestamp with time zone,
	"reopened_at" timestamp with time zone,
	"merged_into_incident_id" uuid,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
ALTER TABLE "incidents" ENABLE ROW LEVEL SECURITY;--> statement-breakpoint
CREATE TABLE "event_receipts" (
	"id" uuid PRIMARY KEY NOT NULL,
	"org_id" uuid NOT NULL,
	"integration_id" uuid NOT NULL,
	"event_hash" text NOT NULL,
	"raw_event_id" uuid,
	"first_seen_at" timestamp with time zone NOT NULL,
	"last_seen_at" timestamp with time zone NOT NULL,
	"count" integer DEFAULT 1 NOT NULL
);
--> statement-breakpoint
ALTER TABLE "event_receipts" ENABLE ROW LEVEL SECURITY;--> statement-breakpoint
ALTER TABLE "client_sla_targets" ADD CONSTRAINT "client_sla_targets_client_id_clients_id_fk" FOREIGN KEY ("client_id") REFERENCES "public"."clients"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "projects" ADD CONSTRAINT "projects_client_id_clients_id_fk" FOREIGN KEY ("client_id") REFERENCES "public"."clients"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "service_dependencies" ADD CONSTRAINT "service_dependencies_service_id_services_id_fk" FOREIGN KEY ("service_id") REFERENCES "public"."services"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "service_dependencies" ADD CONSTRAINT "service_dependencies_depends_on_service_id_services_id_fk" FOREIGN KEY ("depends_on_service_id") REFERENCES "public"."services"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "services" ADD CONSTRAINT "services_client_id_clients_id_fk" FOREIGN KEY ("client_id") REFERENCES "public"."clients"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "services" ADD CONSTRAINT "services_project_id_projects_id_fk" FOREIGN KEY ("project_id") REFERENCES "public"."projects"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "alert_occurrences" ADD CONSTRAINT "alert_occurrences_alert_id_alerts_id_fk" FOREIGN KEY ("alert_id") REFERENCES "public"."alerts"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "incident_alerts" ADD CONSTRAINT "incident_alerts_alert_id_alerts_id_fk" FOREIGN KEY ("alert_id") REFERENCES "public"."alerts"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
CREATE UNIQUE INDEX "client_sla_targets_client_severity_unique" ON "client_sla_targets" USING btree ("client_id","severity");--> statement-breakpoint
CREATE INDEX "client_sla_targets_org_idx" ON "client_sla_targets" USING btree ("org_id");--> statement-breakpoint
CREATE UNIQUE INDEX "clients_org_name_unique" ON "clients" USING btree ("org_id","name");--> statement-breakpoint
CREATE INDEX "clients_org_idx" ON "clients" USING btree ("org_id");--> statement-breakpoint
CREATE UNIQUE INDEX "projects_client_name_unique" ON "projects" USING btree ("client_id","name");--> statement-breakpoint
CREATE INDEX "projects_org_idx" ON "projects" USING btree ("org_id");--> statement-breakpoint
CREATE UNIQUE INDEX "service_dependencies_edge_unique" ON "service_dependencies" USING btree ("service_id","depends_on_service_id");--> statement-breakpoint
CREATE INDEX "service_dependencies_org_idx" ON "service_dependencies" USING btree ("org_id");--> statement-breakpoint
CREATE UNIQUE INDEX "services_org_name_unique" ON "services" USING btree ("org_id","name");--> statement-breakpoint
CREATE INDEX "services_org_client_idx" ON "services" USING btree ("org_id","client_id");--> statement-breakpoint
CREATE UNIQUE INDEX "integrations_org_name_unique" ON "integrations" USING btree ("org_id","name");--> statement-breakpoint
CREATE UNIQUE INDEX "integrations_endpoint_id_unique" ON "integrations" USING btree ("endpoint_id");--> statement-breakpoint
CREATE INDEX "integrations_org_idx" ON "integrations" USING btree ("org_id");--> statement-breakpoint
CREATE INDEX "alert_occurrences_alert_time_idx" ON "alert_occurrences" USING btree ("alert_id","occurred_at");--> statement-breakpoint
CREATE INDEX "alert_occurrences_org_idx" ON "alert_occurrences" USING btree ("org_id");--> statement-breakpoint
CREATE UNIQUE INDEX "alerts_integration_dedup_unique" ON "alerts" USING btree ("integration_id","dedup_key");--> statement-breakpoint
CREATE INDEX "alerts_org_service_idx" ON "alerts" USING btree ("org_id","service_id");--> statement-breakpoint
CREATE INDEX "alerts_org_status_idx" ON "alerts" USING btree ("org_id","status");--> statement-breakpoint
CREATE UNIQUE INDEX "incident_alerts_incident_alert_unique" ON "incident_alerts" USING btree ("incident_id","alert_id");--> statement-breakpoint
CREATE INDEX "incident_alerts_org_incident_idx" ON "incident_alerts" USING btree ("org_id","incident_id");--> statement-breakpoint
CREATE INDEX "incident_alerts_alert_idx" ON "incident_alerts" USING btree ("alert_id");--> statement-breakpoint
CREATE UNIQUE INDEX "incident_responders_incident_user_unique" ON "incident_responders" USING btree ("incident_id","user_id");--> statement-breakpoint
CREATE INDEX "incident_responders_org_idx" ON "incident_responders" USING btree ("org_id");--> statement-breakpoint
CREATE UNIQUE INDEX "incident_timeline_incident_seq_unique" ON "incident_timeline_events" USING btree ("incident_id","seq");--> statement-breakpoint
CREATE INDEX "incident_timeline_org_incident_idx" ON "incident_timeline_events" USING btree ("org_id","incident_id");--> statement-breakpoint
CREATE UNIQUE INDEX "incidents_org_number_unique" ON "incidents" USING btree ("org_id","number");--> statement-breakpoint
CREATE UNIQUE INDEX "incidents_open_dedup_unique" ON "incidents" USING btree ("org_id","integration_id","dedup_key") WHERE "incidents"."status" <> 'resolved' and "incidents"."dedup_key" is not null and "incidents"."merged_into_incident_id" is null;--> statement-breakpoint
CREATE INDEX "incidents_org_status_created_idx" ON "incidents" USING btree ("org_id","status","created_at");--> statement-breakpoint
CREATE INDEX "incidents_org_service_idx" ON "incidents" USING btree ("org_id","service_id");--> statement-breakpoint
CREATE INDEX "incidents_org_client_idx" ON "incidents" USING btree ("org_id","client_id");--> statement-breakpoint
CREATE UNIQUE INDEX "event_receipts_integration_hash_unique" ON "event_receipts" USING btree ("integration_id","event_hash");--> statement-breakpoint
CREATE INDEX "event_receipts_org_idx" ON "event_receipts" USING btree ("org_id");--> statement-breakpoint
CREATE POLICY "idempotency_keys_tenant_isolation" ON "idempotency_keys" AS PERMISSIVE FOR ALL TO public USING ("idempotency_keys"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid) WITH CHECK ("idempotency_keys"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid);--> statement-breakpoint
CREATE POLICY "tenant_isolation" ON "client_sla_targets" AS PERMISSIVE FOR ALL TO public USING ("client_sla_targets"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid) WITH CHECK ("client_sla_targets"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid);--> statement-breakpoint
CREATE POLICY "tenant_isolation" ON "clients" AS PERMISSIVE FOR ALL TO public USING ("clients"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid) WITH CHECK ("clients"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid);--> statement-breakpoint
CREATE POLICY "tenant_isolation" ON "projects" AS PERMISSIVE FOR ALL TO public USING ("projects"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid) WITH CHECK ("projects"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid);--> statement-breakpoint
CREATE POLICY "tenant_isolation" ON "service_dependencies" AS PERMISSIVE FOR ALL TO public USING ("service_dependencies"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid) WITH CHECK ("service_dependencies"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid);--> statement-breakpoint
CREATE POLICY "tenant_isolation" ON "services" AS PERMISSIVE FOR ALL TO public USING ("services"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid) WITH CHECK ("services"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid);--> statement-breakpoint
CREATE POLICY "integrations_tenant_isolation" ON "integrations" AS PERMISSIVE FOR ALL TO public USING ("integrations"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid) WITH CHECK ("integrations"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid);--> statement-breakpoint
CREATE POLICY "alert_occurrences_tenant_isolation" ON "alert_occurrences" AS PERMISSIVE FOR ALL TO public USING ("alert_occurrences"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid) WITH CHECK ("alert_occurrences"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid);--> statement-breakpoint
CREATE POLICY "alerts_tenant_isolation" ON "alerts" AS PERMISSIVE FOR ALL TO public USING ("alerts"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid) WITH CHECK ("alerts"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid);--> statement-breakpoint
CREATE POLICY "incident_alerts_tenant_isolation" ON "incident_alerts" AS PERMISSIVE FOR ALL TO public USING ("incident_alerts"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid) WITH CHECK ("incident_alerts"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid);--> statement-breakpoint
CREATE POLICY "incident_counters_tenant_isolation" ON "incident_counters" AS PERMISSIVE FOR ALL TO public USING ("incident_counters"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid) WITH CHECK ("incident_counters"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid);--> statement-breakpoint
CREATE POLICY "incident_responders_tenant_isolation" ON "incident_responders" AS PERMISSIVE FOR ALL TO public USING ("incident_responders"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid) WITH CHECK ("incident_responders"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid);--> statement-breakpoint
CREATE POLICY "incident_timeline_tenant_isolation" ON "incident_timeline_events" AS PERMISSIVE FOR ALL TO public USING ("incident_timeline_events"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid) WITH CHECK ("incident_timeline_events"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid);--> statement-breakpoint
CREATE POLICY "incidents_tenant_isolation" ON "incidents" AS PERMISSIVE FOR ALL TO public USING ("incidents"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid) WITH CHECK ("incidents"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid);--> statement-breakpoint
CREATE POLICY "event_receipts_tenant_isolation" ON "event_receipts" AS PERMISSIVE FOR ALL TO public USING ("event_receipts"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid) WITH CHECK ("event_receipts"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid);
--> statement-breakpoint
ALTER TABLE "idempotency_keys" FORCE ROW LEVEL SECURITY;--> statement-breakpoint
ALTER TABLE "client_sla_targets" FORCE ROW LEVEL SECURITY;--> statement-breakpoint
ALTER TABLE "clients" FORCE ROW LEVEL SECURITY;--> statement-breakpoint
ALTER TABLE "projects" FORCE ROW LEVEL SECURITY;--> statement-breakpoint
ALTER TABLE "service_dependencies" FORCE ROW LEVEL SECURITY;--> statement-breakpoint
ALTER TABLE "services" FORCE ROW LEVEL SECURITY;--> statement-breakpoint
ALTER TABLE "integrations" FORCE ROW LEVEL SECURITY;--> statement-breakpoint
ALTER TABLE "alert_occurrences" FORCE ROW LEVEL SECURITY;--> statement-breakpoint
ALTER TABLE "alerts" FORCE ROW LEVEL SECURITY;--> statement-breakpoint
ALTER TABLE "incident_alerts" FORCE ROW LEVEL SECURITY;--> statement-breakpoint
ALTER TABLE "incident_counters" FORCE ROW LEVEL SECURITY;--> statement-breakpoint
ALTER TABLE "incident_responders" FORCE ROW LEVEL SECURITY;--> statement-breakpoint
ALTER TABLE "incident_timeline_events" FORCE ROW LEVEL SECURITY;--> statement-breakpoint
ALTER TABLE "incidents" FORCE ROW LEVEL SECURITY;--> statement-breakpoint
ALTER TABLE "event_receipts" FORCE ROW LEVEL SECURITY;--> statement-breakpoint
CREATE TABLE "raw_events" (
	"id" uuid NOT NULL,
	"org_id" uuid NOT NULL,
	"integration_id" uuid NOT NULL,
	"event_hash" text NOT NULL,
	"provider" text NOT NULL,
	"payload" jsonb NOT NULL,
	"normalized" jsonb NOT NULL,
	"state" text DEFAULT 'pending' NOT NULL,
	"attempts" integer DEFAULT 0 NOT NULL,
	"is_test" boolean DEFAULT false NOT NULL,
	"last_error" text,
	"received_at" timestamp with time zone NOT NULL,
	"processed_at" timestamp with time zone,
	"dead_lettered_at" timestamp with time zone,
	PRIMARY KEY ("id", "received_at")
) PARTITION BY RANGE ("received_at");--> statement-breakpoint
CREATE TABLE "raw_events_default" PARTITION OF "raw_events" DEFAULT;--> statement-breakpoint
ALTER TABLE "raw_events" ENABLE ROW LEVEL SECURITY;--> statement-breakpoint
ALTER TABLE "raw_events" FORCE ROW LEVEL SECURITY;--> statement-breakpoint
CREATE POLICY "raw_events_tenant_isolation" ON "raw_events" AS PERMISSIVE FOR ALL TO public USING ("raw_events"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid) WITH CHECK ("raw_events"."org_id" = nullif(current_setting('app.org_id', true), '')::uuid);--> statement-breakpoint
CREATE INDEX "raw_events_org_received_idx" ON "raw_events" ("org_id", "received_at" DESC);--> statement-breakpoint
CREATE INDEX "raw_events_id_idx" ON "raw_events" ("id");--> statement-breakpoint
CREATE INDEX "raw_events_pending_idx" ON "raw_events" ("state", "received_at") WHERE "state" = 'pending';--> statement-breakpoint
CREATE OR REPLACE FUNCTION public.integration_lookup_by_endpoint(p_endpoint_id uuid)
RETURNS TABLE (
  integration_id uuid,
  org_id uuid,
  type text,
  secret_hash text,
  default_service_id uuid,
  default_severity text,
  enabled boolean
)
LANGUAGE sql
SECURITY DEFINER
SET search_path = pg_catalog, public
AS $$
  SELECT i.id, i.org_id, i.type, i.secret_hash, i.default_service_id, i.default_severity, i.enabled
    FROM public.integrations i
   WHERE i.endpoint_id = p_endpoint_id
$$;--> statement-breakpoint
CREATE OR REPLACE FUNCTION public.incident_timeline_append_only()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
  RAISE EXCEPTION 'incident_timeline_events is append-only';
END
$$;--> statement-breakpoint
CREATE TRIGGER incident_timeline_append_only
BEFORE UPDATE OR DELETE ON public.incident_timeline_events
FOR EACH ROW EXECUTE FUNCTION public.incident_timeline_append_only();
