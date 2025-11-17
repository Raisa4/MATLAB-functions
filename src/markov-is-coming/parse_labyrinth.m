function [Labyrinth] = parse_labyrinth(file_path)

  f = fopen(file_path, 'r');

%citire dimensiuni
dimensions_labyrinth = fscanf(f, '%d', 2);
rows = dimensions_labyrinth(1);
columns= dimensions_labyrinth(2);

%citire labirint
aux = fscanf(f, '%d', [columns, rows])';
Labyrinth=aux;

fclose(f);

end
