function [Y, InitialMatrix] = parse_csv_file(file_path)

    f = fopen(file_path, 'r');
    %eliminam numele coloanelor
    header = fgetl(f);
    columns = 13;
    %retinem cum arata o linie in matrice
    format_data = repmat('%s', 1, columns);
    mat_aux = cell(0,0);
    i=1;
    while ~feof(f)
        %citim un rand
        data = textscan(f, format_data, 1, 'Delimiter', ',', 'MultipleDelimsAsOne', true);
        mat_aux(i,:) = data;
        i++;
    end
    %mat_aux contine toata matricea din fisier
    fclose(f);
    %extragem Y
    Y = mat_aux(:, 1);\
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
