% slopefieldgen Script
% this script generates two figures: the right and left state slope fields
% in initvars, the user can also input mulitple p,u values to plot the associated
% solution with it. note that depending on what is happening, if the
% solution curve goes off into the negative rho region, the solution will
% not plot. the user might have to change t_step and t_end for different
% cases.

clear all;
clc; 
close all;

% call initial variables
initvars

eta_val = eta(pR, uR, pL, uL, pbar, aexp);

% calculating w1,w2 for left and right states
[w1Rval, w2Rval] = w1w2(pR, uR, pbar, aexp, eta_val);
[w1Lval, w2Lval] = w1w2(pL, uL, pbar, aexp, eta_val);

for i = 1:Nu

    for j = 1:Np 

        p = puAll(i, j, 1);
        u = puAll(i, j, 2);

        % calculting dp/dt and du/dt for both states and storing it in a
        % separate array. can delete the last two lines in block once done
        % checking
        [dpR, duR] = dpdtdudt(p, u, pbar, aexp, eta_val, w1Rval, w2Rval);
        [dpL, duL] = dpdtdudt(p, u, pbar, aexp, eta_val, w1Lval, w2Lval);
        dpR_all(i,j) = dpR; 
        duR_all(i,j) = duR;
        dpL_all(i,j) = dpL; 
        duL_all(i,j) = duL;

        % dudpR(i,j) = dudtR/dpdtR;
        % dudpL(i,j) = dudtL/dpdtL;
    end

end

% this actually never gets used when plotting, but uncomment if you want
% the actual values:
% % dudpR = duR_all ./ dpR_all;
% % dudpL = duL_all ./ dpL_all;

% NaN out the slope of left and right states because i don't want to plot 
% them. finds the index of the points.
[indpR,induR]=find(puAll(:,:,1) == pR & puAll(:,:,2) == uR);
[indpL,induL]=find(puAll(:,:,1) == pL & puAll(:,:,2) == uL);

dpR_all(indpR, induR) = NaN;
duR_all(indpR, induR) = NaN;
dpL_all(indpL, induL) = NaN;
duL_all(indpL, induL) = NaN;

% call plotgraphs to plot
plotgraphs;