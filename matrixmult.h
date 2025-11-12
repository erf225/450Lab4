#ifndef MATRIXMUL_H
#define MATRIXMUL_H

#ifdef __cplusplus
extern "C" {
#endif

// Set your sizes here (must satisfy MAT_A_COLS == MAT_B_ROWS)
#define MAT_A_ROWS  2
#define MAT_A_COLS  2
#define MAT_B_ROWS  2
#define MAT_B_COLS  2

// Optional: choose data type
typedef int mat_t;

// Function prototype
void matrixmul(
    mat_t a[MAT_A_ROWS][MAT_A_COLS],
    mat_t b[MAT_B_ROWS][MAT_B_COLS],
    mat_t res[MAT_A_ROWS][MAT_B_COLS]
);

#ifdef __cplusplus
}
#endif

#endif // MATRIXMUL_H
