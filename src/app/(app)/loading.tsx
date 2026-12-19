// Okamžitá odezva po kliknutí: kostra stránky, než server pošle data.
export default function Loading() {
  return (
    <div className="space-y-6" aria-busy="true" aria-label="Načítám…">
      <div className="space-y-2">
        <div className="h-7 w-48 animate-pulse rounded-lg bg-panel-2" />
        <div className="h-4 w-72 max-w-full animate-pulse rounded bg-panel-2" />
      </div>
      <div className="grid gap-4 md:grid-cols-2">
        {[0, 1, 2, 3].map((i) => (
          <div key={i} className="h-32 animate-pulse rounded-2xl border border-border bg-panel" />
        ))}
      </div>
    </div>
  );
}
