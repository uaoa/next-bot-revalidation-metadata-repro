import { Suspense } from 'react';
import { cacheLife } from 'next/cache';
import { connection } from 'next/server';

export const metadata = { title: 'Home', description: 'Repro' };

async function Stamp() {
  'use cache';
  cacheLife({ stale: 30, revalidate: 2, expire: 600 });
  return <p id="stamp">{new Date().toISOString()}</p>;
}

async function Dynamic() {
  await connection();
  return <p id="dynamic">dynamic</p>;
}

export default function Page() {
  return (
    <main>
      <h1>Hello</h1>
      <Stamp />
      <Suspense fallback={null}><Dynamic /></Suspense>
    </main>
  );
}
