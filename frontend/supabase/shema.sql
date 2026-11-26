-- WARNING: This schema is for context only and is not meant to be run.
-- Table order and constraints may not be valid for execution.

-- ADMIN_EMAIL=admin@nwssu.edu.ph
-- ADMIN_PASSWORD=@JLL0ydT#0804

CREATE TABLE public.profiles (
  id uuid NOT NULL,
  full_name text,
  role text NOT NULL DEFAULT 'user'::text CHECK (role = ANY (ARRAY['user'::text, 'admin'::text])),
  created_at timestamp with time zone NOT NULL DEFAULT now(),
  updated_at timestamp with time zone NOT NULL DEFAULT now(),
  email text,
  CONSTRAINT profiles_pkey PRIMARY KEY (id),
  CONSTRAINT profiles_id_fkey FOREIGN KEY (id) REFERENCES auth.users(id)
);
CREATE TABLE public.departments (
  id text NOT NULL,
  name text NOT NULL,
  abbr text NOT NULL UNIQUE,
  color text,
  photo text,
  programs ARRAY NOT NULL DEFAULT '{}'::text[],
  faculty ARRAY NOT NULL DEFAULT '{}'::text[],
  officers ARRAY NOT NULL DEFAULT '{}'::text[],
  organizations ARRAY NOT NULL DEFAULT '{}'::text[],
  created_at timestamp with time zone NOT NULL DEFAULT now(),
  updated_at timestamp with time zone NOT NULL DEFAULT now(),
  offices ARRAY NOT NULL DEFAULT '{}'::text[],
  CONSTRAINT departments_pkey PRIMARY KEY (id)
);
CREATE TABLE public.buildings (
  id text NOT NULL,
  name text NOT NULL,
  abbr text NOT NULL,
  type text NOT NULL CHECK (type = ANY (ARRAY['academic'::text, 'admin'::text, 'facility'::text])),
  color text,
  emoji text,
  lat double precision,
  lng double precision,
  photo text,
  description text,
  location text,
  hours text,
  offices ARRAY NOT NULL DEFAULT '{}'::text[],
  programs ARRAY NOT NULL DEFAULT '{}'::text[],
  department_id text,
  created_at timestamp with time zone NOT NULL DEFAULT now(),
  updated_at timestamp with time zone NOT NULL DEFAULT now(),
  images jsonb NOT NULL DEFAULT '[]'::jsonb CHECK (jsonb_typeof(images) = 'array'::text),
  pathway_link jsonb,
  CONSTRAINT buildings_pkey PRIMARY KEY (id),
  CONSTRAINT buildings_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.departments(id)
);
CREATE TABLE public.activity_log (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  admin_id uuid,
  action text NOT NULL CHECK (action = ANY (ARRAY['created'::text, 'updated'::text, 'deleted'::text])),
  entity text NOT NULL,
  record_label text,
  created_at timestamp with time zone NOT NULL DEFAULT now(),
  CONSTRAINT activity_log_pkey PRIMARY KEY (id),
  CONSTRAINT activity_log_admin_id_fkey FOREIGN KEY (admin_id) REFERENCES public.profiles(id)
);
CREATE TABLE public.admin_active_session (
  id integer NOT NULL DEFAULT 1 CHECK (id = 1),
  user_id uuid,
  device_id text,
  email text,
  last_seen timestamp with time zone,
  CONSTRAINT admin_active_session_pkey PRIMARY KEY (id),
  CONSTRAINT admin_active_session_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id)
);
CREATE TABLE public.tour_overrides (
  node_id text NOT NULL,
  yaw double precision,
  links jsonb NOT NULL DEFAULT '[]'::jsonb,
  updated_at timestamp with time zone NOT NULL DEFAULT now(),
  labels jsonb NOT NULL DEFAULT '[]'::jsonb,
  CONSTRAINT tour_overrides_pkey PRIMARY KEY (node_id)
);
CREATE TABLE public.site_settings (
  key text NOT NULL,
  value jsonb NOT NULL DEFAULT '{}'::jsonb,
  updated_at timestamp with time zone NOT NULL DEFAULT now(),
  CONSTRAINT site_settings_pkey PRIMARY KEY (key)
);