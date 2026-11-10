import { useState, useEffect } from 'react';
import { Query, DocumentReference, onSnapshot, DocumentData, QuerySnapshot, DocumentSnapshot } from 'firebase/firestore';

export function useLiveCollection<T = DocumentData>(
  queryOrNull: Query<DocumentData> | null,
  dependencies: any[] = []
): { data: T[]; loading: boolean; error: Error | null } {
  const [data, setData] = useState<T[]>([]);
  const [loading, setLoading] = useState<boolean>(true);
  const [error, setError] = useState<Error | null>(null);

  useEffect(() => {
    if (!queryOrNull) {
      setData([]);
      setLoading(false);
      return;
    }

    setLoading(true);
    const unsubscribe = onSnapshot(
      queryOrNull,
      (snapshot: QuerySnapshot<DocumentData>) => {
        const items = snapshot.docs.map((d) => ({
          id: d.id,
          ...d.data()
        })) as unknown as T[];
        setData(items);
        setLoading(false);
        setError(null);
      },
      (err) => {
        console.error('useLiveCollection error:', err);
        setError(err);
        setLoading(false);
      }
    );

    return () => unsubscribe();
  }, dependencies);

  return { data, loading, error };
}

export function useLiveDocument<T = DocumentData>(
  docRefOrNull: DocumentReference<DocumentData> | null,
  dependencies: any[] = []
): { data: T | null; loading: boolean; error: Error | null } {
  const [data, setData] = useState<T | null>(null);
  const [loading, setLoading] = useState<boolean>(true);
  const [error, setError] = useState<Error | null>(null);

  useEffect(() => {
    if (!docRefOrNull) {
      setData(null);
      setLoading(false);
      return;
    }

    setLoading(true);
    const unsubscribe = onSnapshot(
      docRefOrNull,
      (snapshot: DocumentSnapshot<DocumentData>) => {
        if (snapshot.exists()) {
          setData({ id: snapshot.id, ...snapshot.data() } as unknown as T);
        } else {
          setData(null);
        }
        setLoading(false);
        setError(null);
      },
      (err) => {
        console.error('useLiveDocument error:', err);
        setError(err);
        setLoading(false);
      }
    );

    return () => unsubscribe();
  }, dependencies);

  return { data, loading, error };
}
