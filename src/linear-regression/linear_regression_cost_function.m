function [Error] = linear_regression_cost_function(Theta, Y, FeatureMatrix)
  [rows,cols]=size(FeatureMatrix);
  suma=0;
for i=1:rows
  %retinem linia i in x pentru simplitate
  x=FeatureMatrix(i,:);
  h=0;
  %calculam h
  for j=1:cols
    h=h+Theta(j+1)*x(j)
  end
  %calcumal suma
  suma=suma+((h-Y(i))^2);
end
%calculam eroarea
Error=(1/(2*rows))*suma;
end
