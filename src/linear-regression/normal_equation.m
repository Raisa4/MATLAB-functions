function [Theta] = normal_equation(FeatureMatrix, Y, tol, iter)
  % FeatureMatrix -> the matrix with all training examples
  % Y -> the vector with all actual values
  % tol -> the learning rate
  % iter -> the number of iterations
  % tol -> the tolerance level for convergence of the conjugate gradient method
  % Theta -> the vector of weights

 x=zeros(size(FeatureMatrix,2),1);
 A=FeatureMatrix;
 Y=A'*Y;
 A=A'*A;
 %verificam ca a poz def
 [~, p] = chol(A);
  if p ~= 0
   Theta=[0;x];
  else
   %r=reziduu
    r=Y-A*x;
    v=r;
    tol=tol^2;
    k=1;
    while k <= iter && r'*r>tol
      t=(r'*r)/(v'*A*v);
      %actualizam x
      x=x+t*v;
      %pastram r in r_prev pt a il putea folosi
      r_prev=r;
      r=r-t*A*v;
      s=(r'*r)/(r_prev'*r_prev);
      v=r+s*v;
      k=k+1;
    end
    Theta=[0;x];
  end
end
