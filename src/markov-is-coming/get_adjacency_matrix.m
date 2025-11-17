function [Adj] = get_adjacency_matrix (Labyrinth)
  [n, m] = size(Labyrinth);
  %matrix_stari imi retine starea celulii de pe aceeasi pozitie in Labyrinth
  matrix_stari = reshape(1:(n*m), n, m)';
  if n!=m
    matrix_stari=reshape(matrix_stari',m,n);
    matrix_stari=matrix_stari';
  endif
  nr_stari = n * m + 2;
  %memoram coloane/linia pt win si lose
  win = nr_stari - 1;
  lose = nr_stari;
  %setam Adj ca matrice nula si initializam legaturile win-win si lose-lose
  Adj = sparse(nr_stari,nr_stari);
  Adj(win,win)=1;
  Adj(lose,lose)=1;
  matrix_binar = cell(n, m);

  %matric_binar va retine Labyrinthin binar pt a putea verifica peretii
  for i = 1:n
    for j = 1:m
      matrix_binar{i,j} = dec2bin(Labyrinth(i,j), 4);
    end
  end

  for i = 1:n
    for j = 1:m
      %retin nr binar intr un char pt a il putea accesa mai usor
      pereti_celula = matrix_binar{i,j};
      %retin starea celulii pe care o analizez curent
      starea_celulii = matrix_stari(i,j);

      %considerand reprezentarea din tema b3b2b1b0
      %analizez b3 pt peretele nord
      if pereti_celula(1) == '0'
        if i == 1
          Adj(starea_celulii, win) = 1;
        else
          Adj(starea_celulii, matrix_stari(i-1,j)) = 1;
        endif
      endif

      %analizez b2 pt peretele sud
      if pereti_celula(2) == '0'
        if i == n
          Adj(starea_celulii, win) = 1;
        else
          Adj(starea_celulii, matrix_stari(i+1,j)) = 1;
        endif
      endif

      %analizez b1 pt peretele dreapta
      if pereti_celula(3) == '0'
        if j == m
          Adj(starea_celulii, lose) = 1;
        else
          Adj(starea_celulii, matrix_stari(i,j+1)) = 1;
        endif
      endif

      %analizez b0 pt peretele stanga
      if pereti_celula(4) == '0'
        if j == 1
          Adj(starea_celulii, lose) = 1;
        else
          Adj(starea_celulii, matrix_stari(i,j-1)) = 1;
        endif
      endif
    endfor
  endfor
end

