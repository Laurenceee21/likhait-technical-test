/**
 * Custom hook for fetching categories and creating new ones
 */

import { useCallback, useEffect, useState } from "react";
import { fetchCategories, createCategory } from "../services/api";

export interface CategoryOption {
  id: number;
  name: string;
}

export function useCategories() {
  const [categories, setCategories] = useState<CategoryOption[]>([]);
  const [isLoading, setIsLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  const loadCategories = useCallback(async () => {
    setIsLoading(true);
    try {
      const data = await fetchCategories();
      setCategories(data);
      setError(null);
    } catch (err) {
      setError("Failed to load categories");
    } finally {
      setIsLoading(false);
    }
  }, []);

  useEffect(() => {
    loadCategories();
  }, [loadCategories]);

  const addCategory = useCallback(
    async (name: string) => {
      const newCategory = await createCategory(name);
      await loadCategories();
      return newCategory;
    },
    [loadCategories],
  );

  return { categories, isLoading, error, addCategory, refreshCategories: loadCategories };
}
