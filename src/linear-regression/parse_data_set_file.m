function [Y, InitialMatrix] = parse_data_set_file(file_path)
    f = fopen(file_path, 'r');
    %citim linii si coloane
    dimensions_data = fscanf(f, '%d', 2);
    rows = dimensions_data(1);
    columns = dimensions_data(2);
    format_data = repmat('%s', 1, columns + 1);
    mat_aux = cell(rows, columns + 1);
    for i = 1:rows
        data = textscan(f, format_data, 1, 'Delimiter', ' ', 'MultipleDelimsAsOne', true);
        mat_aux(i, :) = data;
    end
    %mat_aux contine toata matricea din fisier
    fclose(f);
    %extragem Y
    Y = mat_aux(:, 1);
    %facem Y vector simplu, numeric
    Y = cellfun(@(c) c{1}, Y, 'UniformOutput', false);
    Y=cellfun(@str2double, Y);
    %extragem matricea
    X = mat_aux(:, 2:end);
    InitialMatrix = cell(size(X));
    %facem matricea ceruta cell de materce si nu cell de matrice de cell uri
    for i = 1:size(X,1)
       for j = 1:size(X,2)
        InitialMatrix{i,j} = X{i,j}{1};
        end
     end

end

