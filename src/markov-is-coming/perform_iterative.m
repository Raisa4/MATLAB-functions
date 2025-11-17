function [x, err, steps] = perform_iterative(G, c, x0, tol, max_steps)
  %aflam lungimea lui c
  n=length(c);
  %initializam vectorul de solutii
  x = zeros(n, 1);
  for steps = 1:max_steps
      %aproximam solutia pe pasul curent
      x = G * x0 + c;
      %calculam erroarea si vedem daca ne incadram in toleranta
      err = norm(x - x0);
      if norm(x - x0) < tol
        break;
      endif
      %daca nu ne incadram atunci continuam si x0 devine
      %solutia de la pasul curent
      x0 = x;
  endfor

end
