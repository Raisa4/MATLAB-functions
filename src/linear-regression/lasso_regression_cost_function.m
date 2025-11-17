function [Error] = lasso_regression_cost_function(Theta, Y, FeatureMatrix, lambda)
  % Theta -> the vector of weights
  % Y -> the vector with all actual values
  % FeatureMatrix -> the matrix with all training examples
  % lambda -> regularization parameter that controls the amount of
  %           shrinkage applied to the regression coefficients

  % Error -> the error of the regularized cost function
  %rows=m din formula
  %cols=n din formula
  [rows,cols]=size(FeatureMatrix);
  suma=0;
  norm_t=0;
  %calculam norma
  for k=1:cols
    norm_t=norm_t+norm(Theta(k),1);
  endfor

for i=1:rows
  %x este linia curenta pt simplitate
  x=FeatureMatrix(i,:);
  h=0;
  for j=1:cols
    h=h+Theta(j+1)*x(j)
  end
  suma=suma+((h-Y(i))^2);
end
%calculam eroare
Error=suma/rows+lambda*norm_t;
end
