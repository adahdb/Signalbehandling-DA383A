/* IIR part (feedback sum, Direct Form I), added after the FIR sum from Lab 3.
 * Not a complete file: fir_sum, ybuff[], a[] and N are defined in the surrounding program. */

    //IIR Filter
    float iir_sum = 0;
    for(int i = 1; i <= N; i++){
        iir_sum += ybuff[i] * a[i];
    }

    for (int i = N; i > 1; i--){
        ybuff[i] = ybuff[i-1];
    }

    //Sum of IIR and FIR
    float sum = fir_sum + iir_sum;
    ybuff[1] = sum;
