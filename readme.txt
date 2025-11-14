Code for: "Computational study of irrational rotations via exact discontinuity tracking"
Author: Dr. Hannah Kravitz  
Journal: SIAM Journal on Scientific Computing (SISC)  
Date: November, 2025


This code was built to study the function

D_N(x,\rho) = \sum_{k=1}^N \left[ (x+k\rho) \mod{1} - \frac{1}{2}\right]

or alternatively, 

D_N(x,\rho) = Nx + \frac{N(N+1)}{2} \rho  - \frac{N}{2} - \sum_{k=1}^N \lfloor x + k \rho \rfloor 

with x in [0,1), \rho (typically irrational) in [0,1), and N a natural number.

Description: The code in this repository defines the exact discrepancy function D_N for a rotation, its corresponding probability density function, and associated statistics (support, variance, and kurtosis). It also computes the statistics over large N. Benchmarking in the form of accuracy-testing and timing compared to a naive sampling-based implementation are also provided.

The code was written in MATLAB R2025b, but should be largely compatible with earlier versions of MATLAB. Moreover, nothing in the algorithm itself is language-specific so it may be easily translated to other programming languages (please cite the author).

The structure of this repository is as follows:

driver.m: This is the main "driver" file. The user specifies a rotation number rho in (0,1) (irrational or rational, though irrational rotation numbers are the primary object of study in mathematics research). Even if the user enters a number>1, the code will use only the fractional part. The user also specifies the number of terms in the sum N_terms. I allowed the option filled_in=1 or filled_in=0 for the user the specify whether the pdf should be filled in to emphasize the shape (like Figures 7-9 in the paper), or not filled in to emphasize the intricate boundaries (as in Figure 2).

The driver runs the following functions:
1. The compute_branches.m function with inputs (rho, N_terms), which fully defines the branch structure of D_N, as described in Algorithm 2 in the paper. The outputs are [closed_circs_x, open_circs_x, closed_circs, open_circs], all vectors. "closed_circs" are the branch starting points (these points are realized by the function D_N), and "open_circs" are the branch endpoints (only reached in a limiting sense). D_N is fully defined by its discontinuity structure.
2. The compute_pdf.m function with inputs closed_circs, open_circs, N_terms (though N_terms) defines the exact piecewise-constant pdf function using a sweep algorithm. The outputs are [all_y, freq_vals] which fully define the pdf (the start/end values of the piecewise constant line segments are in all_y, and the heights are in freq_vals).
3. The compute_stats.m function with inputs (all_y, freq_vals) computes the support, variance, and kurtosis (single values for a fixed rho and N_terms).
4. plot_branches.m with inputs (closed_circs_x, open_circs_x, closed_circs, open_circs, N_terms). This function takes the function definition of D_N(x,rho) and plots it.
5. plot_pdf.m with inputs (all_y, freq_vals, N_terms,filled_in). This function takes the piecewise-constant definition of the pdf and plots it (either filled-in or not).

There are three other "drivers" included in the repository.

driver_manyN.m: We can compute the statistics of the pdf over many N. This allows us, for example, to see self-similar patterns with respect to multiples of the partial quotients. In this "driver," the user specifies N_list: a vector containing the N_terms values for which to compute the stats. The compute_branches, compute_pdf, and compute_stats functions are run in a loop. The results are saved in lists and plotted.

benchmarking_driver.m: This function tests the accuracy of the algorithm using the methodology described in the paper. In short, when rho=r/q (rational), the branches span [-1/2, 1/2]. The deviation from this span is the infinity-norm. A particular sampling scheme is provided, though others may be chosen. The error is fit to a linear regression.

timing.driver.m: This function times the compute_branches function when compared to naive implementations. The results of the timing are saved and then plotted. The naive algorithms are O(N^2), so to get a better idea of the true O(N) behavior of compute_branches, we can set time_all to zero to run only the compute_branches. Then N can be increased significantly. The results are fit to linear functions and plotted.
