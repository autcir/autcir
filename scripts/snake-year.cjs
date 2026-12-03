const year = process.env.SNAKE_YEAR;

if (!/^20\d{2}$/.test(year ?? "")) {
  throw new Error("SNAKE_YEAR must be a four-digit year");
}

const calendarQuery = /\bcontributionsCollection\s*\{/;
const request = globalThis.fetch;

// The pinned renderer exposes the palette and output path but not the query dates.
globalThis.fetch = async (url, options) => {
  if (url !== "https://api.github.com/graphql" || options?.method !== "POST") {
    throw new Error("Unexpected request from the snake renderer");
  }
  const body = JSON.parse(options.body);
  if (!calendarQuery.test(body.query)) {
    throw new Error("The snake renderer's calendar query has changed");
  }

  const from = `${year}-01-01T00:00:00Z`;
  const yearEnd = `${year}-12-31T23:59:59Z`;
  const today = new Date().toISOString();
  const to = yearEnd < today ? yearEnd : today;
  body.query = body.query.replace(
    calendarQuery,
    `contributionsCollection(from: "${from}", to: "${to}") {`,
  );

  return request(url, {
    ...options,
    body: JSON.stringify(body),
    signal: AbortSignal.timeout(30_000),
  });
};
