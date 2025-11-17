function [Error] = ridge_regression_cost_function(Theta, Y, FeatureMatrix, lambda)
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
  sum_t=0;
  %aflam suma patratelor nr din theta
  for j=1:cols
    sum_t=sum_t+Theta(j)^2;
  endfor

for i=1:rows
  x=FeatureMatrix(i,:);
  h=0;
  for j=1:cols
    h=h+Theta(j+1)*x(j)
  end
  suma=suma+((h-Y(i))^2);
end
Error=suma/(2*rows) + lambda*sum_t;
end
