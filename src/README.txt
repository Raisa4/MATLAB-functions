Bahaciu Raisa-Georgiana 313CC


MARKOV IS COMING
parse_labyrinth
  Functia deschide fisierul,citeste dimensiunile labirintului labirintului
  de pe prima linie, iar dupa citeste linie cu linie ficare linie din
  labirint in aux si o adauga in matricea finala
get_adjacency_matrix
  Functia creeaza matricea de adiacenta. Matricea de stari retine numarul
  nodului cand numaram pe linii pentru a gasi numarul nodului. Cream matricea
  de adiacenta cu tot cu nodurile win si lose.Creem si matricea in care salvam
  numerele din matrice in binar pentru a putea verifica usor peretii.
  Dupa cream matricea de adiacenta.
get_link_matrix
  Cream matricea link impartind fiecare legatura la nr de legaturi
  pe care le are nodul
get_Jacobi_parameters
  Extragem matricea G si vecotrul c
perform_iterative
  Folosind metoda Jacobi aproximam solutia folosind ultima aproximare
heuristic_greedy
  Functia gaseste drumul spre win facand "guess"-uri si vazand daca ajunge
  in starea de win
decode_path
  Recream matricea de stari pentru a putea gasi nodul corect dupa
  matricea de adiacenta,salvand drumul in decoded_path

LINEAR REGRESSION
parse_data_set_file
  Functia foloseste textscan pt a citii o linie de cell uri si
  apoi se adauga linia in matricea auxiliara care retine Y si InitialMatrix.
  Acestea sunt dupa luate din matrice. Y devine vector iar InitialMatrix
  devine un cell matrice
prepare_for_regression
  Inlocuim cuvintele cu numerele corespunzatoare
linear_regression_cost_function
  Functia implementeaza formula regresiei liniare a functiei cost calculand h
  pt fiecare linie din matrice,calculand suma si eroarea
parse_csv_file
  Citirea se face asemanator cu citirea de la prima functie parse
gradient_descent
  Calculam vectorul weights(Theta) prin metoda gradientului descendent
  calculand h si Theta si adaugand la final theta0 in vectorul returnat
normal_equation
  Functia rezolva sistemul normal A'x = A'Y folosind metoda gradient
  conjugat. Se verifica daca matricea A este pozitiv definita folosind chol.
  Daca nu e pozitiv definita, returneaza solutia 0. Daca e, se foloseste
  algoritmul conjugate gradient actualizand x la fiecare pas pana la
  o toleranta data sau un numar maxim de iteratii,
  apoi se adauga theta0 in Theta
lasso_regression_cost_function
  Functia calculeaza eroarea la regresia Lasso.Se parcurg toate
  exemplele si se calculeaza h. Se aduna eroarea patrata
  si norma 1 a lui Theta. Returneaza eroarea si regularizata cu lambda.
ridge_regression_cost_function
  Functia calculeaza eroarea pentru Ridge Regression
  adunand eroarea patrata dintre predictii si valorile reale
  si suma patratelor coeficientilor Theta. La final returneaza eroarea
  impartita la 2*m plus termenul de regularizare inmultit cu lambda.

MNIST 101
load_dataset
  Citim datele din fisierul trimis in functie
load_dataset
  Impartim datele in test si train dupa numarul trimis
  in variabila percent
