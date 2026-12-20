void sort_ad3(int *);
void sort_b3(int *);
void sort_a4(int *);
void sort_ad4(int *);
void sort_b4(int *);
void sort_a5(int *);
void sort_ad5(int *);
void sort_b5(int *);
void sort_a6(int *);
void sort_ad6(int *);
void sort_b6(int *);
void sort_a7(int *);
void sort_ad7(int *);
void sort_b7(int *);
void sort_a8(int *);
void sort_ad8(int *);
void sort_b8(int *);
void lcc_sort3(int *);
void lcc_sort4(int *);
void lcc_sort5(int *);
void lcg_sort3(int *);
void lcg_sort4(int *);
void lcg_sort5(int *);
static struct { const char *name; void (*f)(int *); int n, count; } SORTS[] = {
  {"ad3", sort_ad3, 3, 17},
  {"b3", sort_b3, 3, 15},
  {"a4", sort_a4, 4, 28},
  {"ad4", sort_ad4, 4, 28},
  {"b4", sort_b4, 4, 26},
  {"a5", sort_a5, 5, 42},
  {"ad5", sort_ad5, 5, 43},
  {"b5", sort_b5, 5, 40},
  {"a6", sort_a6, 6, 56},
  {"ad6", sort_ad6, 6, 57},
  {"b6", sort_b6, 6, 54},
  {"a7", sort_a7, 7, 75},
  {"ad7", sort_ad7, 7, 76},
  {"b7", sort_b7, 7, 70},
  {"a8", sort_a8, 8, 90},
  {"ad8", sort_ad8, 8, 91},
  {"b8", sort_b8, 8, 86},
  {"lcc3", lcc_sort3, 3, 0},
  {"lcc4", lcc_sort4, 4, 0},
  {"lcc5", lcc_sort5, 5, 0},
  {"lcg3", lcg_sort3, 3, 0},
  {"lcg4", lcg_sort4, 4, 0},
  {"lcg5", lcg_sort5, 5, 0},
};
