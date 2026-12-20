void sort_ad3(int *);
void sort_b3(int *);
void sort_p10155_3(int *);
void sort_p5623_3(int *);
void sort_p9890_3(int *);
void sort_q4791_3(int *);
void sort_a4(int *);
void sort_ad4(int *);
void sort_b4(int *);
void sort_p6117_4(int *);
void sort_p8973_4(int *);
void sort_q4867_4(int *);
void sort_q5034_4(int *);
void sort_a5(int *);
void sort_ad5(int *);
void sort_b5(int *);
void sort_p4098_5(int *);
void sort_p5058_5(int *);
void sort_q1453_5(int *);
void sort_q2415_5(int *);
void lcc_sort3(int *);
void lcc_sort4(int *);
void lcc_sort5(int *);
void lcg_sort3(int *);
void lcg_sort4(int *);
void lcg_sort5(int *);
static struct { const char *name; void (*f)(int *); int n, count; } SORTS[] = {
  {"ad3", sort_ad3, 3, 17},
  {"b3", sort_b3, 3, 15},
  {"p10155_3", sort_p10155_3, 3, 17},
  {"p5623_3", sort_p5623_3, 3, 18},
  {"p9890_3", sort_p9890_3, 3, 18},
  {"q4791_3", sort_q4791_3, 3, 16},
  {"a4", sort_a4, 4, 28},
  {"ad4", sort_ad4, 4, 28},
  {"b4", sort_b4, 4, 26},
  {"p6117_4", sort_p6117_4, 4, 27},
  {"p8973_4", sort_p8973_4, 4, 29},
  {"q4867_4", sort_q4867_4, 4, 27},
  {"q5034_4", sort_q5034_4, 4, 27},
  {"a5", sort_a5, 5, 42},
  {"ad5", sort_ad5, 5, 43},
  {"b5", sort_b5, 5, 40},
  {"p4098_5", sort_p4098_5, 5, 43},
  {"p5058_5", sort_p5058_5, 5, 45},
  {"q1453_5", sort_q1453_5, 5, 45},
  {"q2415_5", sort_q2415_5, 5, 45},
  {"lcc3", lcc_sort3, 3, 0},
  {"lcc4", lcc_sort4, 4, 0},
  {"lcc5", lcc_sort5, 5, 0},
  {"lcg3", lcg_sort3, 3, 0},
  {"lcg4", lcg_sort4, 4, 0},
  {"lcg5", lcg_sort5, 5, 0},
};
