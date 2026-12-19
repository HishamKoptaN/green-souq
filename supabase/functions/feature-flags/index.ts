import "jsr:@supabase/functions-js/edge-runtime.d.ts";
import { createClient } from "jsr:@supabase/supabase-js@2";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "GET, PUT, OPTIONS",
};

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: corsHeaders });
  try {
    const url = Deno.env.get("SUPABASE_URL")!;
    const anonKey = Deno.env.get("SUPABASE_ANON_KEY")!;
    const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;

    // تحقق من هوية الطالب عبر JWT الخاص به.
    const authHeader = req.headers.get("Authorization") ?? "";
    const token = authHeader.replace(/^Bearer\s+/i, "");
    const caller = createClient(url, anonKey, {
      global: { headers: { Authorization: `Bearer ${token}` } },
    });
    const { data: userData, error: userError } = await caller.auth.getUser(token);
    if (userError || !userData.user) {
      return Response.json({ error: "Unauthorized" }, { status: 401, headers: corsHeaders });
    }

    const admin = createClient(url, serviceKey);
    if (req.method === "GET") {
      const { data, error } = await admin
        .from("feature_flags")
        .select("key,enabled,label_ar")
        .order("key");
      if (error) throw error;
      return Response.json({ data }, { headers: corsHeaders });
    }

    if (req.method === "PUT") {
      const urlParts = new URL(req.url).pathname.split("/").filter(Boolean);
      const key = decodeURIComponent(urlParts[urlParts.length - 1] ?? "");
      const { enabled } = await req.json();
      if (!key || typeof enabled !== "boolean") {
        return Response.json({ error: "key and enabled are required" }, { status: 400, headers: corsHeaders });
      }
      const { data, error } = await admin
        .from("feature_flags")
        .update({ enabled, updated_at: new Date().toISOString() })
        .eq("key", key)
        .select("key,enabled,label_ar")
        .maybeSingle();
      if (error) throw error;
      if (!data) {
        return Response.json({ error: "Unknown flag" }, { status: 404, headers: corsHeaders });
      }
      return Response.json({ data }, { headers: corsHeaders });
    }

    return Response.json({ error: "Method not allowed" }, { status: 405, headers: corsHeaders });
  } catch (e) {
    return Response.json({ error: String(e) }, { status: 500, headers: corsHeaders });
  }
});
