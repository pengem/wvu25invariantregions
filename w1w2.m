% this is for the W1 and W2 function, assuming a(t)=0
% it takes in values of p and u and outputs two values, w1 and w2. 
% this is going to be used for both the left and right states.

function[w1val, w2val] = w1w2(p, u, pbar, aexp, eta)
    w1val = (p*u)*(1-((p/pbar)^aexp)) - (eta*p);
    w2val = (p*(u^2))*(1-((p/pbar)^aexp)) - (eta*p*u); 
end