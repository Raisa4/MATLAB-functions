function [Theta] = gradient_descent(FeatureMatrix, Y, n, m, alpha, iter)
  % FeatureMatrix -> the matrix with all training examples
  % Y -> the vector with all actual values
  % n -> the number of predictors
  % m -> the number of trainings
  % alpha -> the learning rate
  % iter -> the number of iterations
  % Theta -> the vector of weights
  Theta=zeros(n,1);
  for it=1:iter
    for j=1:n
      s=0;
      for i=1:m
        x=FeatureMatrix(i,:);
        %calculam h=predictia pe linia i
        h=x*Theta;
        s=s+(h-Y(i))*x(j);
      endfor
      %aflam derivata
      deriv=s/m;
      %actualizam theta
      Theta(j)=Theta(j)-alpha*deriv;
    endfor
  endfor
  %adaugam theta0 in vector
  Theta=[0;Theta];
end
