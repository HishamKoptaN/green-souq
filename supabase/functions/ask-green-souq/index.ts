import "jsr:@supabase/functions-js/edge-runtime.d.ts";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
};

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: corsHeaders });
  try {
    const { question } = await req.json();
    if (!question || typeof question !== "string") {
      return Response.json({ error: "question is required" }, { status: 400, headers: corsHeaders });
    }

    const apiKey = Deno.env.get("GEMINI_API_KEY");
    if (!apiKey) {
      return Response.json({ error: "GEMINI_API_KEY is not set" }, { status: 500, headers: corsHeaders });
    }

    const prompt = `أنت مساعد زراعي لتطبيق السوق الأخضر. أجب بالعربية بشكل واضح ومختصر وعملي.\nسؤال المستخدم: ${question}`;
    const geminiRes = await fetch(
      `https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=${apiKey}`,
      {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ contents: [{ parts: [{ text: prompt }] }] }),
      },
    );

    if (!geminiRes.ok) {
      const err = await geminiRes.text();
      return Response.json({ error: "AI request failed", details: err }, { status: 502, headers: corsHeaders });
    }

    const json = await geminiRes.json();
    const answer = json?.candidates?.[0]?.content?.parts?.[0]?.text ?? "لم أتمكن من توليد رد.";
    return Response.json({ answer }, { headers: corsHeaders });
  } catch (e) {
    return Response.json({ error: String(e) }, { status: 500, headers: corsHeaders });
  }
});