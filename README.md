# 🌽 Bhutta Meter

A silly little website for rating street corn in Uttara.

Add a stall, score the cob, and see who's on top.

## What you can do

- Add a stall and where it is
- Rate it from 1 to 5 on char, masala and lime, juiciness and vendor vibes
- Leave a short verdict
- See stalls ranked by average score, with titles from "Corn crime" to "Legendary cob"

## Built with

- HTML, CSS and JavaScript in one file (no build step)
- [Supabase](https://supabase.com) for the database
- [Vercel](https://vercel.com) for hosting

## Setup

1. Create a Supabase project.
2. Run `schema.sql` in the Supabase SQL Editor.
3. In `index.html`, set `SUPABASE_URL` and `SUPABASE_KEY` to your project URL and anon (publishable) key.
4. Push to GitHub and import the repo in Vercel. Choose "Other" as the framework and leave the build command empty.

To run it locally, open `index.html` in a browser after step 3.

## A note on safety

- The anon or publishable key is meant to be public. Never commit the secret or `service_role` key.
- Anyone with the site link can add stalls and ratings.
- The site can't edit or delete entries. Use Supabase's Table Editor for that.
