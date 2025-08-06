% this function calculates dp/dt and du/dt. works for both right and left 
% states

function[dpdtans, dudtans] = dpdtdudt(p, u, pbar, aexp, eta, w1, w2)
    dpdtans = ((p*u)*(1-((p/pbar)^aexp)) - (eta*p) - w1);
    dudtans = ((u*w1) - w2)/p;
end