%% Question 4
% Composite Trapezoidal Rule for integral of sin(x) from 0 to pi

exact = 2;              % Exact value
nValues = [10 100 1000];

for k = 1:length(nValues)

    n = nValues(k);
    h = pi/n;

    sumTerms = 0;

    % Interior points
    for i = 1:n-1
        x = i*h;
        sumTerms = sumTerms + sin(x);
    end

    % Trapezoidal rule
    I = (h/2) * (sin(0) + 2*sumTerms + sin(pi));

    % Absolute error
    error = abs(exact - I);

    fprintf('n = %d\n', n);
    fprintf('Approximation = %.10f\n', I);
    fprintf('Absolute Error = %.10e\n\n', error);

end

% Comment:
% As n increases by a factor of 10,
% the error decreases significantly.
% The composite trapezoidal rule has
% second-order accuracy O(h^2), so
% reducing h by 10 approximately
% reduces the error by 100.