#include "matrixmult.h"

// Top function
void matrixmul(
    mat_t a[MAT_A_ROWS][MAT_A_COLS],
    mat_t b[MAT_B_ROWS][MAT_B_COLS],
    mat_t res[MAT_A_ROWS][MAT_B_COLS]
) {

#pragma HLS ARRAY_PARTITION variable=a complete dim=0
#pragma HLS ARRAY_PARTITION variable=b complete dim=0
#pragma HLS ARRAY_PARTITION variable=res complete dim=0

#pragma HLS INTERFACE ap_none port=a
#pragma HLS INTERFACE ap_none port=b
#pragma HLS INTERFACE ap_none port=res
#pragma HLS INTERFACE ap_ctrl_none port=return

#pragma HLS PIPELINE II=1
ROW:
    for (int i = 0; i < MAT_A_ROWS; i++) {
    COL:
        for (int j = 0; j < MAT_B_COLS; j++) {

            // Use a wider accumulator to reduce overflow risk when summing
            long long acc = 0;

        PROD:
            for (int k = 0; k < MAT_B_ROWS; k++) { // same as MAT_A_COLS
#pragma HLS UNROLL
                acc += a[i][k] * b[k][j];
            }

            res[i][j] = (mat_t)acc;
        }
    }
}
