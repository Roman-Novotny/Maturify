"use client";

import { useState } from "react";
import { Card, Input, Label } from "@/components/ui";
import { cn, plural } from "@/lib/utils";
import { formatIp, parseIp, subnetOf } from "@/lib/visuals";

/** Dělení sítě /24: posuvník prefixu, bloky podsítí a bity adresy. */
export function SubnetLab() {
  const [text, setText] = useState("192.168.1.77");
  const [prefix, setPrefix] = useState(26);
  const [block, setBlock] = useState<number | null>(null);
  const ip = parseIp(text);
  const base = ip === null ? null : subnetOf(ip, 24).network;
  const count = 2 ** (prefix - 24);
  const own = ip === null || base === null ? 0 : Math.floor((ip - base) / 2 ** (32 - prefix));
  const shown = block !== null && block < count ? block : own;
  const net = base === null ? null : subnetOf(base + shown * 2 ** (32 - prefix), prefix);
  const bits = ip === null ? "" : ip.toString(2).padStart(32, "0");
  const magic = 2 ** (32 - prefix);

  return (
    <div className="grid gap-4 lg:grid-cols-[1.4fr_1fr]">
      <Card className="space-y-5">
        <div>
          <Label htmlFor="ip">IP adresa</Label>
          <Input id="ip" value={text} inputMode="decimal" aria-invalid={ip === null} onChange={(e) => { setText(e.target.value.replace(",", ".")); setBlock(null); }} className="w-44" />
          {ip === null && <p role="alert" className="mt-1 text-sm text-danger">Zadej čtyři čísla 0–255 oddělená tečkou.</p>}
        </div>
        <div>
          <label htmlFor="prefix" className="mb-1.5 flex justify-between text-sm font-medium">
            Prefix <span className="tabular-nums">/{prefix}</span>
          </label>
          <input id="prefix" type="range" min={24} max={30} value={prefix} onChange={(e) => { setPrefix(Number(e.target.value)); setBlock(null); }} className="h-8 w-full accent-[var(--primary)]" />
        </div>
        {base !== null && (
          <>
            <div>
              <p className="mb-2 text-sm">
                Síť {formatIp(base)}/24 rozdělená na <strong>{count}</strong> {plural(count, ["podsíť", "podsítě", "podsítí"])}
              </p>
              <div key={prefix} className="flex h-14 gap-0.5">
                {Array.from({ length: count }, (_, i) => (
                  <button key={i} type="button" onClick={() => setBlock(i)} aria-pressed={i === shown} aria-label={`Podsíť ${formatIp(base + i * magic)}/${prefix}`}
                    className={cn("split min-w-0 flex-1 rounded-md text-xs tabular-nums", i === shown ? "bg-primary text-primary-fg" : "bg-panel-2 text-muted")}>
                    {count <= 8 ? `.${i * magic}` : ""}
                  </button>
                ))}
              </div>
              <p className="mt-2 text-xs text-muted">Klepni na podsíť. Skáče se po {magic}, protože 256 − {256 - magic} (poslední číslo masky) = {magic}.</p>
            </div>
            <div>
              <p className="mb-2 text-sm">Bity adresy: <span className="text-primary">síť</span> a <span className="text-warning">hosté</span></p>
              <div className="flex flex-wrap gap-x-3 gap-y-1.5 font-mono text-sm" aria-hidden>
                {[0, 1, 2, 3].map((o) => (
                  <span key={o} className="flex gap-0.5">
                    {[...bits.slice(o * 8, o * 8 + 8)].map((b, j) => (
                      <span key={j} className="bit grid h-6 w-4 place-items-center rounded" style={{ background: `color-mix(in srgb, var(${o * 8 + j < prefix ? "--primary" : "--warning"}) 26%, transparent)` }}>{b}</span>
                    ))}
                  </span>
                ))}
              </div>
            </div>
          </>
        )}
      </Card>
      {net && (
        <Card>
          <h2 className="mb-3 font-semibold">{shown === own ? "Podsíť tvojí adresy" : "Vybraná podsíť"}</h2>
          <dl key={`${net.network}-${prefix}`} className="flip-in space-y-2.5 text-sm">
            {([
              ["Adresa sítě", `${formatIp(net.network)}/${prefix}`],
              ["První host", formatIp(net.first)],
              ["Poslední host", formatIp(net.last)],
              ["Broadcast", formatIp(net.broadcast)],
              ["Maska", formatIp(net.mask)],
              ["Počet hostů", `2^${32 - prefix} − 2 = ${net.hosts}`],
            ] as const).map(([k, v]) => (
              <div key={k} className="flex justify-between gap-3">
                <dt className="text-muted">{k}</dt>
                <dd className="font-medium tabular-nums">{v}</dd>
              </div>
            ))}
          </dl>
          <p className="mt-4 text-xs text-muted">Dvě adresy se odečítají: první je adresa sítě, poslední broadcast.</p>
        </Card>
      )}
    </div>
  );
}
